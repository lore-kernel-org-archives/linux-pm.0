Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024899;
	b=XHxU0lc67KB6zpFH8fO1wjXAG9b9ALHgFsSwXiA3Jj1sxag/Gz1Zk+Zp/CiM8s8f3UlV
	 gSzoCmLIuy/PrvbI1hOpKOUnfLYJ+ing5FP17LAtFWqy/21+iaNKhega6B3oXAGxrhBEY
	 jZqLadmZ1rHFufo5qGFCpt2FliSJTV850fvDTcuveUwV4Jts4HHbuKdClFuw7h5X/2Ozy
	 P9baevbD7TBluB52QI3QHtMV+FoekkSN4ZY3ZNjOv4HD9HZ3rB816j3hbfysDIAW/3diM
	 y+fRaF84QvdscqhU5H/RbkRXhRHalErTDm0nBeI2QB+ZZvNVBjpiy7+dwdk/+Wv6Kig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GI2sEimi5dsKX/bWve/Q2tg6ozYEnD0E9Ul3QrLq7Xw=;
	b=hd67Diq4sB/DFW5rqSRTWL2y8D0h82s7iOpHB0G6M1udrrlLQSmqfnw2yOjc6p/7j0mi
	 iJ9g3Mwi9Ov8hlBptJgREpyHDNq41QddiHd6tm96t6uQ0jypcAVZvrhYGVSBPpBn+Bra3
	 XnOBImMFmXa4YEx6mGKn15NidgsO+bDjIkyQjBbpXM1WEMy6ZvUwmaRo2u6Mr4vl3QCRI
	 MIZQqe46bAX/mEaRbCr5kfoCvp9p8ZvKwBBSTgw9WJJpdmYU+5dkut9xE2tYHToVGQqdn
	 V27UeiyMnRK/JPbTs69NqTosJE0jN8fWnHG2kP6Xb/56oa7D79csgp+/VCw4Sv4PXKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YeLCkEhq;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BC19606A31A
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 11:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BC19606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YeLCkEhq
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so319175f8f.3
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 03:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024898; x=1798629698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GI2sEimi5dsKX/bWve/Q2tg6ozYEnD0E9Ul3QrLq7Xw=;
        b=YeLCkEhqt+xpklCIdNUYPCnNyx0D1a7cL0mvkEqf0HHYt0obfo479ENJ4DR+vuXrQs
         ove9vvq9tbY2QxnXcqeLxsWOsOh93eTaOgqznXf+GiUIewfhzLY62offIeHXfcMTQvDf
         KmWd2bbFFUxkpHzeDBNHywUsEKrV77r03g9XCbeFGwMd0ZSNnKvKDuzfRGqooJgDipIj
         ueYVtAiEytPi/UxIkVYFpERkAORPPTtMOTt1Nq5Jq/ASd3MDtgveWHHY5IQIPdAnIWtz
         ZHPfJ6cT0L2Yuuhd9Fo5FtTk7ge8tINVwyMCIUuGWtZCJoA8NUYMvhWbP5twTmzEqSP4
         Ct7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024898; x=1798629698;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GI2sEimi5dsKX/bWve/Q2tg6ozYEnD0E9Ul3QrLq7Xw=;
        b=cN9jCV6L7I3N09Js5IPaQCurcql+C7AxHPPwEjP3uNIfSjNORsbWHJ+9hVZTDrwxbg
         MAdOad0a1w0dWqI+VTyskbF2RJPrPiIkxVNo2amTCKxXVJTk7523uLLDw4osz15ittFY
         S15jGq1BZFMdzQN4kBfakHaVQpfySw/K2eNRxIfAozaTrpNHMt4L+Li8C4dN3f4L2P6O
         AuzsM03/MplrR7lS7eiE6wtWQ5RW/5NszHKdTCG0JCUwVWNbehhI4OLB0//uqv14alCF
         gMoC1IDuem+zIZl0OR+6RAZvVaWiv0fEieJvCMhZ/kSPSGPoQL87FfWDOHpwQmiiYp63
         l78Q==
X-Forwarded-Encrypted: i=1; AL+hErF9WwIoOw0XninJkY2iX9/n8vBTybf2tP9zJr+10PJkSf8z//aUnIEhpMz4khzF1kI8/lFhsWgpAA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGLj/xJdFN+d+X24kBJagUhTSAVM3V9ctmE6qjxSBHRI3DKFcDF
	uQA3OhbRl9BqN1UGe2FDZJ5WiJKy0JajUjJF4hZxex5iXiMdqO02bBq5
X-Gm-Gg: AZFdTZfrwFTsxq4XAdl13wD1GzWvvhxihk0dwUE+T8sf9vq6QV7wkGCNQdonBddTCpC
	j3MtfwuXTS9InwUV6sYClq7rHFaBrXSfK+QoGadd73cVT3V5faV5elCiho5XTdkAjsUOHCmIR2N
	jLyMSsjEhnSOCNrQ0ZwprZmBu3+DeNEbbXWmXDul93U9sgpGDtJYvl2/LZocJL3+M7NuGsnbIqj
	mz//It72YzbBCSqn6pLreSFhZFM8Zrsp0AwUTWeTAx8H8n4/qU8ivMZlGd9zeyvvat2vAYxZPCK
	rZ9+wk+LjrZyIP+tL7ZS2yizr71+Di6BQf9qN5qtQ4rzE62SJaiYfoYQaL7VwUjaBndOtiUQh0l
	OYY2FjNthj1couY52jtMgwXp5u92MtAtozVsUff5xuSWbeC8REG3NzmVHVLhKg8c3fXLdMYJQbL
	i5jz39jk1Azk9vq6BbT94Akn+uBg3QBvRiwnRPL7PVPcTWrW6BuC2ZF2P2YKw4chOeJtkZ1QvRh
	d0byJy//LAzo2SuqPQcM7+jmcPVpW8/iD1Hbz6AVscxO7gxzhy6XU70bQ5D6hyo18eYqUOKBqRR
	eCe+9H5+ILEjLgAqneq3JaF+up8HgcH1qnqo5tSyzbydWlzRtvtzN7ifWFU5T3Y+NsqMhO0A/b2
	/4P/6XjCMcQGVO41NXrdJ2CT3VZQzkERFHKi+rQ+jKpt4T9pV1Rx+Xhnm/Z15
X-Received: by 2002:a05:6000:26cc:b0:4f0:5c4f:31be with SMTP id ffacd0b85a97d-4f05c4f3398mr9468055f8f.8.1798024897439;
        Wed, 23 Dec 2026 03:21:37 -0800 (PST)
Received: from al.lan ([2a00:23c8:73de:301:ff5a:531a:9575:1c0d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm25770507f8f.58.2026.12.23.03.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:21:37 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: rafael@kernel.org
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	linux-pm@vger.kernel.org,
	Aaron Lloyd <aaron@iterationlab.io>
Subject: [PATCH] thermal: intel: int340x: Keep user-set auxiliary trip temperatures
Date: Wed, 23 Dec 2026 11:21:27 +0000
Message-ID: <20261223112127.138636-1-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Aaron Lloyd <aaron@iterationlab.io>

INT3403 sensors can have auxiliary passive trips, counted by PATC. User
space sets their temperatures, which the driver passes to the firmware
through PATx.

When the firmware reports a trip point change with event 0x81,
int340x_thermal_update_trips() reads the trip temperatures again from
ACPI. That function skipped auxiliary trips until commit cd3c00e77609
("thermal: int340x: Use thermal_zone_for_each_trip()") made it walk all
trips in the zone. As the auxiliary trips are passive too, they now get
the _PSV temperature, or THERMAL_TEMP_INVALID if there is no _PSV. The
values set by user space are lost while the firmware still uses them.

Coreboot sends event 0x81 on a tablet mode switch on several Chromebooks.
One is the Samsung Galaxy Chromebook (Kohaku), whose sensors have two
auxiliary trips each.

Skip trips with THERMAL_TRIP_FLAG_RW_TEMP, which this driver sets only
on auxiliary trips.

Fixes: cd3c00e77609 ("thermal: int340x: Use thermal_zone_for_each_trip()")
Cc: stable@vger.kernel.org
Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
---

Notes:
    Tested in QEMU with a mock INT3403 sensor. Auxiliary trips set to 60 C
    and 70 C both became 90 C after event 0x81, while the firmware still had
    60 C and 70 C. With this change they keep their values and the _PSV trip
    still follows the firmware.
    
    Not tested on a Chromebook. The tablet mode case comes from reading the
    coreboot source.

 drivers/thermal/intel/int340x_thermal/int340x_thermal_zone.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/thermal/intel/int340x_thermal/int340x_thermal_zone.c b/drivers/thermal/intel/int340x_thermal/int340x_thermal_zone.c
index 9451fea1f65c..cb90edbf251c 100644
--- a/drivers/thermal/intel/int340x_thermal/int340x_thermal_zone.c
+++ b/drivers/thermal/intel/int340x_thermal/int340x_thermal_zone.c
@@ -207,6 +207,10 @@ static int int340x_update_one_trip(struct thermal_trip *trip, void *arg)
 	struct acpi_device *zone_adev = int34x_zone->adev;
 	int temp, err;
 
+	/* Auxiliary trips are set by user space, not by _PSV. */
+	if (trip->flags & THERMAL_TRIP_FLAG_RW_TEMP)
+		return 0;
+
 	switch (trip->type) {
 	case THERMAL_TRIP_CRITICAL:
 		err = thermal_acpi_critical_trip_temp(zone_adev, &temp);

base-commit: d07087a96e3c6b823f7257ab162401fba4537682
-- 
2.53.0

