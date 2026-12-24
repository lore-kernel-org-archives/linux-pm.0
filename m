Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103501;
	b=OhRVcJ7gEJkVxDkvEXYVZwtSbc62GQXGoUncW6yFuGnvWRYrmqtBWF5jncdIPqYO8y3q
	 OolELaoyk77WdxIlHal0lQRtsyJtoYHBvb8/PtYDwYpWZvkP2w3x3whMP5qXohqKHVHua
	 jFtxJnM25TXdxoWlUtF7bmLZ2k47l8bv3CKJ6b1BDYMaAxdJ6blM3Aql3tNOO24Y30yVV
	 u3whvf+MJ7yjgGUvQ4bWg/5COanp9fNxstbRkRjRPtjVH3LKQKSpwoQ4OD89myK+qRqdU
	 BdtfesiHZtUp27W3gESlsbURpYh069R6nmklBO2FxOxf84V9Skv50BBSvwItq6BUdFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103501;
	h=Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gy88mvK4WYoKTxsNFQGvNXgVRcGVCyVIbvjALrerIu8=;
	b=J4+0vskSmfUcGLGDNE74AM9YFQzXf0jSee2ugJUD64DpF+QQ4opQ2mXTJX9BPRbMVzxG
	 sH/P3A7nEPWws/HTxnwFmQRXEgEm8Ps5/U9yJ4+W5Nh8RDIENLOadrPHw0CLxDq0+MDPR
	 ptJuP4/qLGZ74uhVxPwg6f1OnMEQt+qWVluaNOIBAattj9uTiAVZxb4SYJmxmnYg0b4kV
	 VapO0DKx50gG1sk+4hTmGG6yOwfIp+oMcPvBEZPvLQL71ow/fCBOB0d623fCQJ4TVQJVb
	 VIY9siATAMpHBtxo8PKst8leL7fY/Hk4SQBRK/cZnJ9HfW3Xq7c5biLatUtmW5A/gGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91731606A31A
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 09:11:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5605C1F000DD;
	Thu, 24 Dec 2026 09:11:41 +0000 (UTC)
Received: by mai.box.freepro.com (Postfix, from userid 1000)
	id 1C668601F8; Thu, 24 Dec 2026 10:11:39 +0100 (CET)
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: daniel.lezcano@oss.qualcomm.com,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	linux-pm@vger.kernel.org
Subject: [PATCH v1 00/13] thermal: Hold a reference on thermal zones looked up by name
Date: Thu, 24 Dec 2026 10:11:26 +0100
Message-ID: <20261224091139.193182-1-daniel.lezcano@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

thermal_zone_get_zone_by_name() returns a pointer to a thermal zone
without taking a reference on it. Its users are drivers which do not own
the zone they look up: the zone owner can be unbound or unloaded at any
time, thermal_zone_device_unregister() then frees the zone and the user
is left with a dangling pointer.

Five of the eight users store the pointer at probe time and read the
temperature later from a worker, an interrupt thread, a power supply
callback or debugfs, so unbinding the driver owning the zone is enough
to make them use freed memory. A sixth one, ti-soc-thermal, does the
same for a zone that no in-tree platform registers. The two others look
the zone up before each use and have a narrower race between the lookup
and the use.

This series makes the by-name lookup return a reference and converts
all the users.

thermal_zone_device_unregister() waits for all the references to be
dropped before freeing the zone, so a reference held for the lifetime of
the user would block the zone owner unbind or module removal until the
user goes away. The references are therefore short-lived: the users
keep the zone name, look the zone up when they need it and drop the
reference right after. When the probe used to fail or defer because the
zone is missing, the probe-time lookup is kept and its reference is
released immediately, so the probe behavior does not change.

A reference keeps the zone object alive, not operational: the zone may
be in the middle of its unregistration when the reference is used.
Patch 2 makes thermal_zone_get_temp() return -ENODEV for a zone being
unregistered, so that a user holding a reference does not call into the
owner .get_temp() callback while the zone is torn down. Readers keep
being allowed while the zone is suspended, as some users read the
temperature from their system PM callbacks.

Series layout:

 - Patches 1-4 are thermal core changes: internal reference helpers,
   rejection of temperature reads on exiting zones, export of
   thermal_zone_device_put() and the new thermal_zone_get_by_name(),
   which returns a reference.

 - Patches 5-11 convert the users, one patch per driver.

 - Patch 12 removes the "pcb" thermal zone support from ti-soc-thermal.
   No in-tree thermal zone can be named "pcb", and the zone cannot be
   looked up from the .get_temp() callback, which runs with the zone
   lock held and, at registration time, with thermal_list_lock held.

 - Patch 13 removes thermal_zone_get_zone_by_name().

The driver patches depend on patches 3 and 4, and patch 13 depends on
all the others. The simplest is to merge the series through the thermal
tree with acks from the maintainers of the other subsystems.
Alternatively, patches 1-4 can be merged first, the driver patches
through their respective trees and patch 13 one cycle later.

Other thermal zone life cycle issues found while working on this series
are not addressed here and will be handled separately, for instance the
user thresholds being flushed without the zone lock on unregistration,
or zone callbacks other than .get_temp() reachable while the zone is
being unregistered.

Testing: build tested only, no runtime testing. Each patch was built
with W=1 on x86_64 (COMPILE_TEST, all the converted drivers enabled) and
on arm (multi_v7_defconfig with AB8500_BM), and the converted drivers
which do not depend on CONFIG_THERMAL were also built with it disabled.
checkpatch.pl --strict is clean on all the patches.

Tool usage: this series was prepared with the help of an AI coding
assistant (OpenCode with the claude-opus-5.5 model). Patch 1 is mine,
reworked after a review by the assistant. Patches 2 to 13 and their
changelogs were written by the assistant from the following requests:
review patch 1, find the drivers impacted by the thermal zone life cycle
and how they use the zones, check whether the TZ_STATE_READY check
should move from __thermal_zone_device_update() to the temperature read
path, then make the by-name lookup return a reference, export
thermal_zone_device_put() and convert the users. The builds and the
checkpatch runs listed above were also done by the assistant.

Daniel Lezcano (13):
  thermal: core: Add thermal zone device reference helpers
  thermal: core: Reject temperature reads on exiting thermal zones
  thermal: core: Export thermal_zone_device_put()
  thermal: core: Add thermal_zone_get_by_name()
  mmc: sdhci-omap: Hold a reference on the thermal zone used for tuning
  drm/repaper: Do not keep a pointer to the thermal zone
  soc: mediatek: mtk-svs: Do not keep a pointer to the thermal zone
  power: supply: charger-manager: Do not keep a pointer to the thermal
    zone
  power: supply: ab8500_btemp: Do not keep a pointer to the thermal zone
  platform/x86: gpd pocket fan: Do not keep pointers to the thermal
    zones
  thermal: intel: bxt_pmic: Hold a reference on the zone being updated
  thermal/drivers/ti-soc-thermal: Remove the PCB thermal zone support
  thermal: core: Remove thermal_zone_get_zone_by_name()

 drivers/gpu/drm/tiny/repaper.c                | 26 +++++++---
 drivers/mmc/host/sdhci-omap.c                 |  3 +-
 drivers/platform/x86/gpd-pocket-fan.c         | 50 ++++++++++++++----
 drivers/power/supply/ab8500_btemp.c           | 38 +++++++++++---
 drivers/power/supply/charger-manager.c        | 34 +++++++++---
 drivers/soc/mediatek/mtk-svs.c                | 45 +++++++++++-----
 .../thermal/intel/intel_bxt_pmic_thermal.c    |  6 ++-
 drivers/thermal/thermal_core.c                | 52 +++++++++++++------
 drivers/thermal/thermal_core.h                | 26 +++++++++-
 drivers/thermal/thermal_helpers.c             |  6 ++-
 .../ti-soc-thermal/ti-thermal-common.c        | 29 +----------
 include/linux/power/charger-manager.h         |  4 +-
 include/linux/thermal.h                       |  9 ++--
 13 files changed, 234 insertions(+), 94 deletions(-)


base-commit: d07087a96e3c6b823f7257ab162401fba4537682
-- 
2.43.0

