Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796656967;
	b=gYorhpAahLSHzEmgN2LeK8HotDr3dWcQqAMN6O7CDxuVeIoNMMyDjqrsZNrVnGZXfsUv
	 xz5jSSVC/hjXdBwAZT7APPnJ0Uf31o1MIaKrEaowailP1B3Z1mlaNn1ckccjcp2I1RJLR
	 BXfh7ukCXVAB6PkaPJBCUXe7k5dWlsK/j07k5P/ab81ER9lsItmXiLJBWxgsP+N+Cr8+p
	 M0L5VMmNzYaK4n8sgPnXmOZv6d0SrAKEcvcOTaeSGlkj2q5//axWH6qbpYwf2JbZjHok5
	 h3tAar8ciKJsE7GTH3dHJX5Yahkktbd70UhYyvgE7ZoD0nSi8dC5xyWE3XN+RobVhKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656967;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=O5CqmsUME9E7SL3gS67tz6Wc3Y0rbJpv74D96qx6WZ0=;
	b=TNlRK3rwFrMeGJq6pPfhfi8/1jOxqf4pN8czPXirg1W2bDQtdQxvZwG5UekeYZOLwnMw
	 W9WzRccnyY+8spCQDWCnMtffahVdPNFvRIPVUm23GYhk3h9w6mBXn3ruep+Bv7kA6uOAY
	 jlvf+hxzjO48Qa4H9hv3SRIGVOf1UpRvj7utL5MSs9K+GujeiarN5cMjVVjk+0pW4WidO
	 7WnYlLhZVoe/kQ6rUHyCKY6lBnlvr3tDp8tOmiMtgXlUBZZ7vUqjdSpkOCRWya6RR0VwA
	 5R1CIMjZ28Cd9U3robR+1DpN0U5ti18S54otz7YGPJBOt30fuamACY0R7LZGrVetZmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AwVMFT/z";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE468606A6B8;
	Mon,  7 Dec 2026 15:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwVMFT/z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796656967;
	b=iZN/7hEUTs8Ytd8g/4lpCsNFPKkqjsSZQ1b9ctW5EQrKOgdP6bh0YT0mKiByrvhqOP5f
	 otZAQyG4rxLM0QtMv9Dcx5fVfEuaSW3KUodyyj8jOaUecNR0V+OLIvzmlKoUgGJCu1hDa
	 dj2Sx6eGV4K2TKog+H0XQ9LMF2CoOyjmHwxsZvfsXGe/s0b707Fj/xEE2TaN4sCRiqnoK
	 ZyLKm0JEUoUUg4prNZk3zvRyCQOeoG4KvTkwmowTvqHROli4id8r8ZU3ZIb345ouBegzt
	 LppSKEke3901uUZJD5LWFBj/D6qp3T/QVmqA0FNZFBa0WSojKtS9FE+r2EKPQTgOlUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796656967;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=O5CqmsUME9E7SL3gS67tz6Wc3Y0rbJpv74D96qx6WZ0=;
	b=MeGi3537rU6bCDT0fUix4A6Y3YDZcUAl18pI/joZsjWFDxG/HVM0O2Y74VEnX2OzBybS
	 Kbs7MWHeG2tnp/GK+/3S9Sfz61sZtWgGX5JK4UZcX7rODSNzmdn/XVibeU57ANrm2ldAD
	 FP4c968iLwdq9cU7JarOHzBKJQixB23MTEBosV/G57/ARyv+Wbv3MkCdZcQlY/C/NcLvq
	 HA6oXMgNlaSKy61i8CvGYbp3WQS5IolMX2546hAgzzIz6sfan2b62p0ziVP6oiVeeWF7l
	 qC/v0Q3kPjelQUIZBF+Ey37qh201h/nwXNjVqiYcerjWv9huq3PXoWievsjrXqQRp8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D10AD1F00936;
	Mon,  7 Dec 2026 15:22:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656967;
	bh=O5CqmsUME9E7SL3gS67tz6Wc3Y0rbJpv74D96qx6WZ0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=AwVMFT/zZzbphjQkV38yfcZ3EugcS/oTa1Th2WsgZkkzwpvO0y0hUX5PERRzK9QwD
	 V4Ts9JOAqOuWAKYEE5ANEyA2iNUGU4BTf63Xht7wzCNqZjGWcMYjS3wNSdwn7nemKr
	 gZO9Z1x8D0ArGWXxjKoH1aAKHl6MhEfUYUL9oR9Uo/bvIk2fzDXlXb6cHSZOFInRRY
	 yI6HargT9EK36c1tpY87oA9wV61UitQ5yWlhu5wQYQCjYMGPAzF3a24xebD8Fn3Thu
	 0IrqnzWbqMj9/IV19WTCpI0MYyZqiDleAbL5XCWsAZ5oE2OjK5WqRFM6i1b5mnjQ9U
	 5RuUTUfQjXxNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2E5EE50DBB;
	Mon,  7 Dec 2026 15:22:46 +0000 (UTC)
From: Lars Schellhas van Kisfeld via B4 Relay <devnull+lars.schellhas-van-kisfeld.schellhasconsulting.de@kernel.org>
Subject: [PATCH 0/8] platform/surface: Surface Book 3 thermal sensors and
 fans, DPTF battery data
Date: Mon, 07 Dec 2026 16:22:06 +0100
Message-Id: <20261207-surface-sb3-dptf-v1-0-491025abc4f8@schellhasconsulting.de>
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
X-B4-Tracking: v=1; b=H4sIAB/PFmsC/yXMOQ6EMAxA0asg11gKYVjEVRBFFofxFIBiQEiIu
 0+A8hX/nyAUmQS67IRIOwvPU0KRZ+C+ZhoJ2SeDVroutGpQthiMIxRbol/WgI0hZ6u2/qjSQ8q
 WSIGPZ9kPr2WzP3Lr/YHr+gOBUO47dAAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796656965; l=5322;
 i=lars.schellhas-van-kisfeld@schellhasconsulting.de; s=20261207;
 h=from:subject:message-id;
 bh=HR9j9vOxhpst0zROWiCXUG4TI+pl1vO4xnjzcr8GDM0=;
 b=bchB6oEO4VZL9ylx/Umx5Tn0WVBTwykdgNupW6pCGEB+30N+CmpWiGDs/lERlerf36nb9ZZ55
 NQFzBzwa9ObDJcflCRlLTSdZE5kH6Z+C8OlV6X6KF/T/sdhAOw5Tx6o
X-Developer-Key: i=lars.schellhas-van-kisfeld@schellhasconsulting.de;
 a=ed25519; pk=mSRCyYurZdwIu/eF39qDn4p3VlBLoMsUxko24cXSMck=
X-Endpoint-Received: by B4 Relay for
 lars.schellhas-van-kisfeld@schellhasconsulting.de/20261207 with
 auth_id=1782
X-Original-From: Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>
Reply-To: lars.schellhas-van-kisfeld@schellhasconsulting.de

This series adds two things for Surface devices with a Surface Aggregator
Module (SSAM) EC:

1. Surface Book 3: the thermal sensors and fan speeds of the main
   controller (SAM) and of the base (KIP: nine sensors, two fans) as
   hwmon devices (patches 1-5).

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
build-time dependency between the subsystems: the registry nodes stay
unbound and the drivers send no new requests until both sides are
present. The registry patches depend on each other textually, so 6
applies on top of 1-5. If it is easier, the hwmon and power-supply
patches could go through pdx86 with an ack; I am happy to split the
series instead if you prefer.

The series is based on pdx86/for-next. It was merged into the
linux-surface downstream kernel in November 2026 after review by
Maximilian Luz, and is part of its releases since 7.3.5-1:
  https://github.com/linux-surface/kernel/pull/190
  https://github.com/linux-surface/kernel/pull/195

Changes compared to that version:
- Patch 6: the Surface Pro 9/10/11 group gets the property in place, and
  Surface Pro 12 (Intel) moves to a group of its own without it. The
  device list includes measurements that testers reported since the
  merge.
- Patches 1 and 5: a note on the 13.5" Surface Book 3.
- Patches 7 and 8: no "dptf" directory on devices without the property
  (SYSFS_GROUP_VISIBLE), the description of the adapter rating without an
  adapter corrected, and KernelVersion 7.5 in the ABI documentation.

Testing:
- On my Surface Book 3 (15", i7-1065G7), as described in the individual
  commit messages, and in daily use with the released linux-surface
  7.3.6-1 kernel: both sets of nine sensors, all three fans and the dptf
  attributes of both batteries and the adapter are present.
- The directory visibility of patches 7 and 8 is newer than that release.
  I checked it with both drivers built for 7.3.6-1 and, for a device
  without the property, with a build looking for another property name.
- Testers reported answers to both DPTF commands on Surface Pro 9 and 10
  through these drivers (linux-surface 7.3.6), and on Surface Pro 7+, 8
  and Laptop 4 (15", Intel) with requests through the SSAM debug device:
  https://github.com/larsschellhas/linux-surface-power/issues
- On the base of this series (pdx86/for-next) it was only built, with
  W=1 after each patch, and checked with checkpatch --strict. It has not
  been booted or run there.
- Not tested: the 13.5" Surface Book 3, which shares the ACPI ID
  (MSHW0117) with the 15" model and therefore gets the same new nodes.
  Its Windows power management configuration reads the same temperature
  sensors. Whether every 13.5" variant has all three fans is not known;
  surface_fan sends nothing at probe, so a missing fan would only affect
  reading that fan1_input.

The analysis, the patches and the changelogs were prepared with the help
of an AI coding assistant (Claude, Anthropic). It also rebased the series
onto pdx86/for-next, resolved the conflict in patch 6 and ran the build
and checkpatch runs. I reviewed every change, and the device tests ran on
my own machine.

---
Lars Schellhas van Kisfeld (8):
      platform/surface: aggregator_registry: Add thermal sensors and fan speed for Surface Book 3
      hwmon: surface_temp: Add support for the KIP thermal sensors
      platform/surface: aggregator_registry: Add base thermal sensors for Surface Book 3
      hwmon: surface_fan: Add support for the KIP fans
      platform/surface: aggregator_registry: Add base fans for Surface Book 3
      platform/surface: aggregator_registry: Add has_dptf property for battery and AC
      power: supply: surface_battery: Add DPTF battery data
      power: supply: surface_charger: Add the adapter rating

 .../ABI/testing/sysfs-class-power-surface          | 106 ++++++++++++
 drivers/hwmon/surface_fan.c                        |   2 +
 drivers/hwmon/surface_temp.c                       |   1 +
 .../platform/surface/surface_aggregator_registry.c | 139 +++++++++++++---
 drivers/power/supply/surface_battery.c             | 177 ++++++++++++++++++++-
 drivers/power/supply/surface_charger.c             |  67 ++++++++
 6 files changed, 460 insertions(+), 32 deletions(-)
---
base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
change-id: 20261207-surface-sb3-dptf-7aecb586403d

Best regards,
--  
Lars Schellhas van Kisfeld <lars.schellhas-van-kisfeld@schellhasconsulting.de>


