Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314403;
	b=VE7JHUO0ChtGATfWR9jhWUxYtv7dY0a4ALYicCmolZYvmyK49IaLlr0ktF2alA88SaTJ
	 T20NCl0R8UMZdsFJRQPbT4/zScPV9AOdsreCZvZO7D2+rb/Tw1h5iVrvZnalQ9vWBDzAB
	 m4B+q56t2+ULeHfgqDtuK0xiU9TaeU+AB5G5OxDNemfWBj4wEIJbL+mxp44JEaiu19tLA
	 7E8rMCndnPQ5aKjaGAzjf8ZRtIpI9nnmFjutPmgOl+HyA3HtimxQBAcoHqn6g/Lqc3Bf6
	 B2Bak5CfAnrDuKM+3haPGbXEbJs3ba0buAEssUKBJy++gskdfPj6dLD0CkUywKb2HFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314403;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=O/upBeWGwyQ2x7dkhhem6QRG5veB4Apn8hwUopAwSEk=;
	b=BOWpLwj6Us6gtAsXImakuluMG4sv5ELTRfZ58zOBqM4vbZTtoGkkCWWenNmSnpb+/fVg
	 2GlKiXuB3mbk+EF4dMXHgzCXyenyer9Xi31ejy9qbVZmr+I1zKnCjUJN+4vbAis7w+mzZ
	 MPVwrNudDoNIGvq8P+N4mAHDxsAOA+zSIES58PUXMNvU6axWird9ixaJSAVpycXAcsW1h
	 BO2gV8Lx4wej/YHAaPoxjFAx5pjLjc2S1nOCFJTq5bjxQlmyKO9S0+Vex1ejF1tV+hDqZ
	 d1pL5bdLaaB3mj/KdDDwWxfc3V3SMErVCFZoacVAM+jSiqKMiz70BqHDUfn1S8VVNpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McWvXmEd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78630606A32D;
	Thu,  3 Dec 2026 16:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McWvXmEd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C53FF1F00893;
	Thu,  3 Dec 2026 16:13:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314403;
	bh=O/upBeWGwyQ2x7dkhhem6QRG5veB4Apn8hwUopAwSEk=;
	h=From:To:Cc:Subject:Date;
	b=McWvXmEdzkkFeQ0f2NEQIpJgs6gf8O67n6cm7WLZr1y3gvr+47STH2nCpiDT2cztX
	 sQ4ogXyfSBGS2/d9WHe4zqm+e40rYQkXky/nhMxUiUbJFkPaFvZ0Y2J/8PCU5JAHMh
	 WLIKJzt+UFrqaOKU2oXlOg+fuMqvbioO9Dgk7s6qHK2BrZFVjDjIckhsYWdAJU1+MU
	 Dm4FkpVO0vUlG+G3SDTkJl6OApYNxMqnJlBx8ygCS7gxue9kwYa4kAyHo+guku+wPA
	 86lmQ6vxe0nSwJqgYFkdEQ3lBorQ5pSFckAjGQrRNldqt6kqeLe1T4ZxEk72MyTmKG
	 9v4qMCTgOKC9A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Andrew F. Davis" <afd@ti.com>,
	"Mark A. Greer" <mgreer@animalcreek.com>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Anish Kumar <yesanishhere@gmail.com>,
	Anton Vorontsov <cbou@mail.ru>,
	Arun R Murthy <arun.murthy@stericsson.com>,
	Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
	Grazvydas Ignotas <notasas@gmail.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Ian Molton <spyro@f2s.com>,
	Johan Palsson <johan.palsson@stericsson.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Karl Komierowski <karl.komierowski@stericsson.com>,
	Ladislav Michl <ladis@linux-mips.org>,
	Lars-Peter Clausen <lars@metafoo.de>,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rhyland Klein <rklein@nvidia.com>,
	Sebastian Reichel <sre@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Tony Lindgren <tony@atomide.com>,
	Xu Rao <raoxu@uniontech.com>
Subject: [PATCH 00/10] power: supply: Fix Critical and High issues reported by Sashiko
Date: Thu,  3 Dec 2026 16:12:21 +0000
Message-ID: <20261203161316.319090-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

Cc: "Andrew F. Davis" <afd@ti.com>
Cc: "Mark A. Greer" <mgreer@animalcreek.com>
Cc: "Pali Rohár" <pali@kernel.org>
Cc: "Uwe Kleine-König (The Capable Hub)" <u.kleine-koenig@baylibre.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Anish Kumar <yesanishhere@gmail.com>
Cc: Anton Vorontsov <cbou@mail.ru>
Cc: Arun R Murthy <arun.murthy@stericsson.com>
Cc: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Cc: Grazvydas Ignotas <notasas@gmail.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Ian Molton <spyro@f2s.com>
Cc: Johan Palsson <johan.palsson@stericsson.com>
Cc: Jonathan Cameron <jic23@kernel.org>
Cc: Karl Komierowski <karl.komierowski@stericsson.com>
Cc: Ladislav Michl <ladis@linux-mips.org>
Cc: Lars-Peter Clausen <lars@metafoo.de>
Cc: Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-pm@vger.kernel.org
Cc: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Rhyland Klein <rklein@nvidia.com>
Cc: Sebastian Reichel <sre@kernel.org>
Cc: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Xu Rao <raoxu@uniontech.com>

Lee Jones (10):
  power: supply: bq27xxx: Check for short i2c_transfer() in
    bq27xxx_battery_i2c_read()
  power: supply: generic-adc-battery: Initialise bat_work before
    registering supply
  power: supply: bq24190: Manage teardown order with devm to prevent UAF
  power: supply: gpio-charger: Avoid printing uninitialised chargetype
  power: supply: ab8500_btemp: Remove unused global device list
  power: supply: core: Pack supplied_from densely and bound writes
  power: supply: core: Reject empty ocv-capacity-table properties
  power: supply: cpcap-battery: Release battery info in
    cpcap_battery_update_battery_data()
  power: supply: qcom_battmgr: Hold battmgr->lock in
    qcom_battmgr_enable_worker()
  power: supply: sbs-battery: Always cancel delayed work on suspend

 drivers/power/supply/ab8500_btemp.c        |   6 -
 drivers/power/supply/bq24190_charger.c     | 122 +++++++++++----------
 drivers/power/supply/bq27xxx_battery_i2c.c |   2 +
 drivers/power/supply/cpcap-battery.c       |   2 +
 drivers/power/supply/generic-adc-battery.c |  40 +++++--
 drivers/power/supply/gpio-charger.c        |   2 +-
 drivers/power/supply/power_supply_core.c   |  29 +++--
 drivers/power/supply/qcom_battmgr.c        |   8 +-
 drivers/power/supply/sbs-battery.c         |   3 +-
 9 files changed, 124 insertions(+), 90 deletions(-)

-- 
2.56.1.911.g883d8bcb20-goog

