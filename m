Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797235921;
	b=gRnol4wc3zaHWmaqSGqLwKnmHhOpsr0bn1/5l/4+ojZZqi3OkiBKCEnGFyncAjTJR+Vi
	 jxhmFUiOSOu7sCK5WWups0mUfK7xZRLhIZhScuVsoFcTCbe7naXYe53fIFFzqBfqWCYPQ
	 b14EFYPvt4CKVxnWOTcEXQ0R/3+tgw8wRfnzjXnZPEMMcoesmzPPdj3fz1+Tlxgl2KaQx
	 LosgTN16KloXK4zO5IPENVKs/gp+EER8qHg9jWpL7gqxso3Q5NZvpiFuqXK3fp9Jk1yCd
	 4VRHHyDr6Ro/RnQHaNrS9N744eO+0BAZ8mLG4iYlVmaPcIFI3U+kacuKJTave/Sf/8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235921;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=uzRKeQTglcgIrcvge9HJeKAkq+hw5VpaT3zEo/lvbgY=;
	b=0wUwuzsnloNqRgLmrUp6IgnxP2V9Zcpu8l4lhcTtmcu36baAy3wQtjcF1a3fkJSPq1jm
	 echVJX/Xq4sF0ly65+Je2R09qrk8xW3qoKK6fspAIzmNP9q8c2jo20v/9jzyUgBun/LQt
	 tKZDguEBT5M11Vf0tUkTjVtaKuQ53iDUjfvvIJJVQ8KQpfUMvxW4hhL7R0OC/JPWXOyCm
	 CNITeolM3iV6mQKAoVYhEEkpgGXvulIDYUuZpEQCcs25gUENjUw/4jIuyfomAkSN5CloH
	 rsugb4KLqLgghkflwzpo+T7M+K69kaBGrgFXqmhtKthOqY2lRx1LQmYz5oh8+y2KCRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URnuu6j5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D296D606A31D;
	Mon, 14 Dec 2026 08:12:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URnuu6j5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797235921;
	b=DRJ7hXdYHqYA+mze20q33aGnCS91NxSVlVfYVqwv1cPzsyFzn7+BZHPGMm4N2dEDxTPP
	 AxUtB567AL/gmsPMMq8S1BuLUhGvIbQc1J6naCs5HpTplegbry60wTshEblSVTmDFB0gW
	 GkgVpY9KNeeIBfZT/35OSj6+LiTKNGM52KNv6h5QNkosijL3d7bjSDsfaX3cW9Z9Z85Db
	 DftOR+SsMqpFoJWC0oeH/nzVvB9TcpxIb7Tfg1uq8SaxGBr0kWt5oTOPbNW10zaCXPXK7
	 SI6Y+ij1OFVstGhD3GVIVjmzllsfWqnCmCUGHjKr3JT1hMHr22WEvkCZqDJyUrKZ3nQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797235921;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=uzRKeQTglcgIrcvge9HJeKAkq+hw5VpaT3zEo/lvbgY=;
	b=LXbJcIa+XlMvvC2cwTy1W147Do9MSxanBF+AvjHCysBER+YIAPSQCC8N7CRPJAEZE15C
	 GILBxyi+yVQdYxQjftcpO3AQS/x1SqvPcTJREYOiAEOBQ8cGJuUN65tZ6ZgvbCJKEs5ID
	 gp9EL8tFVZvUcammkw8aB41y7XHoOj+w6nuLq9q38Ybl/y0YZQyrwGE+QF228ldlfD4vT
	 XWnGZo4TcuVOtgyu2yGDwxchoWAhnZNjwvbowKlxWceG+/Tag8ePkz5Ho7QIwuw/neQ8k
	 +Cm4WgpJvCMBpZitb+NeW4VN7IrWW+/JuAr+RU7H62e+zH97wk0oudq/ekXx/tKKFBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 099F51F00936;
	Mon, 14 Dec 2026 08:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235921;
	bh=uzRKeQTglcgIrcvge9HJeKAkq+hw5VpaT3zEo/lvbgY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=URnuu6j56Dpkobl5Ryc1hnlHbOUWKfPsu3Sg8SFHQLDp6YZTDTG18bqksQ0lo9hoD
	 jpmSTYbg8v2Gfo+NDWPcxHZhoOeobR/m5x5lbE4r6Ut513QgUQOTn16e9/ghkTUvRp
	 vo/CK784A/IIFiumIVzXxKGSTmalPU7qAJPm/Do6Dn/z0wEEMtJN+wxXSXGLNWnq0S
	 jeRdO1a2vifSxRKInd74ys3/tZCj0G8z6TRI8q6amzGFh+VHYVDDM/rqvuidbb31yB
	 nOayidV89P5ZCBeMBdPz1P+2m/lB8ffHfttgQ11xdJWL9f7LRgRa/q9L0D36EUmDO5
	 HuO1iDvhzCYrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E51C53A61;
	Mon, 14 Dec 2026 08:12:00 +0000 (UTC)
From: Lars Schellhas van Kisfeld via B4 Relay <devnull+lars.schellhas-van-kisfeld.schellhasconsulting.de@kernel.org>
Subject: [PATCH v2 0/8] platform/surface: Surface Book 3 thermal sensors
 and fans, DPTF battery data
Date: Mon, 14 Dec 2026 09:11:50 +0100
Message-Id: <20261214-surface-sb3-dptf-v2-0-7d845d21032c@schellhasconsulting.de>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMakH2sC/32Nyw6DIBQFf8WwLg3gs131PxoXPC5CY8Bw0bQx/
 nvV7rucZM6clSAkD0juxUoSLB59DDuIS0G0k2EA6s3ORDDRcMFainOyUgNFVVIzZUtbCVrVXVO
 x0pB9NiWw/n0mn/2PcVYv0PnoHIbzmGP6nJ8LP7w/+YVTRqsbZ6KWSle2e6B2MI5Ooo4B5zH7M
 FwNkH7bti/dpK+SzwAAAA==
X-Change-ID: 20261207-surface-sb3-dptf-7aecb586403d
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Maximilian Luz <luzmaximilian@gmail.com>, 
 Guenter Roeck <linux@roeck-us.net>, Sebastian Reichel <sre@kernel.org>, 
 Ivor Wanders <ivor@iwanders.net>
Cc: platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235919; l=6670;
 i=lars.schellhas-van-kisfeld@schellhasconsulting.de; s=20261207;
 h=from:subject:message-id;
 bh=EolrCh1rYtmli7Js/7nsHWMnD6S2pLclxImhQQ5B/20=;
 b=tF3X1t4TizRa+5HsD0E5klDEr2hYt9S68hUK8JlJBcahV133juEsF8/fSkOiMto+equBLdmBk
 cBFxFqE9yXPA2nX0RAa+4LV74QcYhrxn6bnMyr5jyLs7LhiRXzXJgI+
X-Developer-Key: i=lars.schellhas-van-kisfeld@schellhasconsulting.de;
 a=ed25519; pk=mSRCyYurZdwIu/eF39qDn4p3VlBLoMsUxko24cXSMck=
X-Endpoint-Received: by B4 Relay for
 lars.schellhas-van-kisfeld@schellhasconsulting.de/20261207 with
 auth_id=1782
X-Original-From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Reply-To: lars.schellhas-van-kisfeld@schellhasconsulting.de

This series adds two things for Surface devices with a Surface Aggregator
Module (SSAM) EC:

1. Surface Book 3: the thermal sensors of the main controller (SAM) and
   of the base (KIP) for both sizes (nine sensors each on the 15" model),
   and on the 15" model the speeds of its three fans (one on SAM, two in
   the base), as hwmon devices (patches 1-5).

2. The DPTF data of the battery subsystem: the battery data (EC command
   0x53, as request and event) and the adapter rating (command 0x0f), as
   a "dptf" attribute group on the battery and AC devices (patches 6-8).
   ECs that do not support these commands do not answer and the request
   times out, so the drivers only use them on devices that have the new
   "has_dptf" registry property. The commit message of patch 6 lists the
   devices and the evidence for each of them.

User space uses this to reproduce the Windows power management on Linux
(for example the platform power limit from the available input power, or
the base skin temperature that limits the dGPU on the Surface Book 3).

Routing: the registry patches (1, 3, 5, 6) are for platform-drivers-x86,
patches 2 and 4 for hwmon and 7 and 8 for power-supply. There is no
build-time dependency between the subsystems, and each side can be merged
on its own: the temperature sensor and fan nodes on SAM (patches 1 and 5)
bind to the existing surface_temp and surface_fan drivers right away, the
KIP nodes (patches 3 and 5) stay unbound until patches 2 and 4 are in,
and the DPTF requests are only sent once patch 6 and patches 7 and 8 are
present. The registry patches depend on each other textually, so 6
applies on top of 1-5. If it is easier, the hwmon and power-supply patches
could go through pdx86 with an ack; I am happy to split the series instead
if you prefer.

The series is based on pdx86/for-next. An earlier version of it was merged
into the linux-surface downstream kernel after review by Maximilian Luz
and is part of its releases since 7.3.5-1:
  https://github.com/linux-surface/kernel/pull/190
  https://github.com/linux-surface/kernel/pull/195

Testing:
- v2 on my Surface Book 3 (15", i7-1065G7), with the drivers built for
  linux-surface 7.3.6-1: the dptf attributes of both batteries and the
  adapter, and a PSU unplug and replug (available input power to 0 and
  back, adapter rating 120000 -> 0 -> 120000), with no kernel messages.
  The DMI table of patch 5 was checked with a test module: it matches
  on this device and not with the 13.5" SKU. The registry with patch 5
  has not been run.
  The request at probe time in patch 8 was added later and run on the
  same device: the attribute with and without the PSU, and, with the
  request forced to fail in a test build, a warning and no attribute.
- With the released linux-surface 7.3.6-1 kernel, which carries the
  downstream version of these patches, in daily use on the same machine.
- Testers reported answers to both DPTF commands on Surface Pro 7+, 8, 9
  and 10 through the downstream version of these drivers (linux-surface
  7.3.6), and on Surface Laptop 4 (15", Intel) with requests through the
  SSAM debug device:
  https://github.com/larsschellhas/linux-surface-power/issues
  https://github.com/linux-surface/surface-aggregator-module/issues/29
- On the base of this series (pdx86/for-next) built with W=1 after each
  patch and checked with checkpatch --strict. It has not been booted or
  run there.
- Not tested: the 13.5" Surface Book 3, which shares the ACPI ID
  (MSHW0117). It gets the sensor and DPTF nodes but no fan nodes. Its
  Windows power management configuration reads the same temperature
  sensors and the DPTF data.

The analysis, the patches and the changelogs were prepared with the help
of an AI coding assistant (Claude, Anthropic). It also ran the build and
checkpatch runs. I reviewed every change, and the device tests ran on my
own machine.

---
Changes in v2:
- Patch 1 adds only the thermal sensor node now; the fan nodes are all
  in patch 5.
- Patch 5: the fan nodes are in a second Surface Book 3 group that is
  selected by the DMI product SKU of the 15" model. An EC does not answer
  the fan speed request for a fan that does not exist (measured on the
  15" model: 3 s timeout per read), and the fans of the 13.5" model are
  not known. (Sashiko review)
- Patch 6: both Surface Book 3 groups get the property.
- Patch 7: the data is received into a local struct and copied only on
  success, so a short response cannot leave it half overwritten.
  (Sashiko review)
- Patch 7: the changelog, a code comment and the ABI text no longer say
  that all attribute names come from the DPTF battery participant, and
  the ABI text says that the values are per battery. (Sashiko review)
- Patch 8: the adapter rating is requested once at probe time, and the
  attribute is only created if that succeeds, as for the battery data in
  patch 7.
- The "dptf" interface is unchanged. My question on patch 7, whether the
  power supply side prefers standard properties where they exist, is
  still open: https://patch.msgid.link/BEZSPRMB00026E8D5FFAD209855C5A87E8562@BEZSPRMB0002.DEUP281.PROD.OUTLOOK.COM
- Link to v1: https://patch.msgid.link/20261207-surface-sb3-dptf-v1-0-491025abc4f8@schellhasconsulting.de

---
Lars Schellhas van Kisfeld (8):
      platform/surface: aggregator_registry: Add thermal sensors for Surface Book 3
      hwmon: surface_temp: Add support for the KIP thermal sensors
      platform/surface: aggregator_registry: Add base thermal sensors for Surface Book 3
      hwmon: surface_fan: Add support for the KIP fans
      platform/surface: aggregator_registry: Add fans for Surface Book 3 (15")
      platform/surface: aggregator_registry: Add has_dptf property for battery and AC
      power: supply: surface_battery: Add DPTF battery data
      power: supply: surface_charger: Add the adapter rating

 .../ABI/testing/sysfs-class-power-surface          | 110 ++++++++++++
 drivers/hwmon/surface_fan.c                        |   2 +
 drivers/hwmon/surface_temp.c                       |   1 +
 .../platform/surface/surface_aggregator_registry.c | 177 +++++++++++++++++---
 drivers/power/supply/surface_battery.c             | 186 ++++++++++++++++++++-
 drivers/power/supply/surface_charger.c             |  75 +++++++++
 6 files changed, 519 insertions(+), 32 deletions(-)
---
base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
change-id: 20261207-surface-sb3-dptf-7aecb586403d

Best regards,
--  
Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>


