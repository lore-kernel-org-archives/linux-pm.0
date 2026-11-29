Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795934662;
	b=ZriDnu246FpuIscDbKRYEjCIm8yKRA9uDSPVWhcQuoX/dCPSrt3zVcursA/O8Cao+sIw
	 X3nLckdpPBKj1ziLOms6GMuUW/OlU8pbwsbrCuiEOshNXrDPkyBIPYpWp7kSOjYTOiLNT
	 aypxBb8o0v/A0yeYFccYOpeQnfYHTiF4jAHnIdeXoYdMa+m6nAvbRVmOqHgpCEt6raSwl
	 e82VgCJJMHELa7L3ylD+Hj7WZ0qC/rGu2MlwYTmj4eMWYhtJ8BErQWdm+DA3G5Vvxk0M7
	 YtDHxkLOpqAEdb3H0/Qruhg73/QG/9FaeXOf9AtpYgO+objVX7YuMk0RvuJ0snLH9FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795934662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B2TQwJsyW5826Hr8LUWk/a7Eb4P0esuvBKc6AiI9Rdw=;
	b=yEo+LKv1eyWAFv9dekwl8IRn8uxO3xVpU5RufrwwGdMPhvtGwDB+aXVtqHCobRuQRudX
	 mEk3UlyPCPZ7jZVRb9bqQdFWXEEJEVcAc5qm42a7YMJClxyOhA6C5ZGQEe6/sR7cUJpbk
	 dT1e5V2MPDZkiOT9ACo5rLQv+MIpnHiUzgEo1YelFIN38U99cK6i/AYxnAKYP28uUB6eI
	 TNN4+CcUkNVV4aqU9fLVZBG2Nzfc8+o66guYqHh/mGleJKVhCLvlOzoZEvtsaNbKy2Vut
	 G7oeww+ENaOunXMTSspWLPPwrMWqHE/Ey0NSmToX4iBRvsJ8HbYRSS2gsVaJEabpe4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0q9IFyWN;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 400A8606A325
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 06:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 400A8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0q9IFyWN
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so6034460b3a.0
        for <linux-pm@vger.kernel.org>; Sat, 28 Nov 2026 22:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795934660; x=1796539460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B2TQwJsyW5826Hr8LUWk/a7Eb4P0esuvBKc6AiI9Rdw=;
        b=0q9IFyWNuog46audeIJIVsGS/RrwuPKBEOH0j8XtArCcMN71VxBWvrAthpLKFUHEw2
         k9/ah2f28g9CcMQ87zDaoXJt+pfahLc8e1f14kq/tUeinkMFTX9bpH+OMXAQk611xLz1
         O7MAIN0VEyHYrboO4i/CMeVSInq60qutM5UezUe7DzpQlBw0viAPcNjjBC49e3clG07a
         Hm+N2KF41NWGU4+ySfMt33T6cqvUin+F9KltEbmb4bByPyMdVrk8BhkoDBUr/A70f+Xy
         3aVdQMg3dAN2Cx5t6ilO0a1LYtvA9kKKBINxaplFqkaXoy2rAYbmU54gJ26qjPrJLDqP
         WQrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795934660; x=1796539460;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2TQwJsyW5826Hr8LUWk/a7Eb4P0esuvBKc6AiI9Rdw=;
        b=FNSPv/9KSy6Ub7IH/EOq/x1E4FKTnQyPMPJc1HKHdGSY+31hM7q6fD7rFe5RlC9BKe
         Z5TUCVCQ59358A006mcXNI4BjNgxWmH9C2dHDK78evdqFVQfpemGea4tU6DFa7CgPxcn
         ZIFe50/LHw6qMT+BxjpvQcdmG/zqboYwilYrf0ihQsEC9mJ9UQcoaEpG6/KXBcoWBxtK
         N6s+wBZslh4Vor4/cdqV7T52D1g4ua3klx92eSqai8I4oAEccxTI6rNPZIuf4GxB8DBw
         U72XXXbgGJgUjB9KpndPSsdtvJCKlBYldHPfK1Q/A+dWeLKyd7yUZbACInEuwGeVD65j
         U6WQ==
X-Forwarded-Encrypted: i=1; AL+hErFC7O1FRqOOh+0Qm2XTsVMqJnQ4ODdyM73MkcfKvC7t1GxapJxoEs3O5ukCe9X96bDMPSvH7Ym9cA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+mUyxBjQtcclofwc/JxNjOlMAzjIFI4CTpT/l69tvXKZ5rAOyT
	5tbm3ylPbVOVVTDHHL8Vt6Z6JREtw+MyDDj+UiFl+hZxzJNXvox+vcUb
X-Gm-Gg: AZFdTZctKlOTl1ZNBi634G+79RXKOf33kMFrcLsyfTELQa8Rvkxke/3aZOH8Nlj26pl
	R0uqLSPjg/JzSEHPktaZAHSxJb1zzIyUun+n7q32Mrd82/GeMBH9ATeTPD+/MSCb4jVfF31mkuU
	6N7M4m2vZCyH32TsLgLd4XZYQ5BkY9y1Z8f533KKYr02m5DsqW04LQHU6cYpcvysouu8KyQVdb/
	HugJ5Kuf0tX8xqmk2vWHSKyARGyfoiZSR4vxs/OwxqYr8GNcWTbvQlnkQ/wpUKyRDINdQ2JUWKp
	BfijuFra0kITwvOM8ps2a9FBsNnZZxpLxTCkUZxcr/g5oZIUZS96Jw81kqCaMUz4Yx7bZSe9HG9
	ddpogaoa1Z118ThmoqPB7vkeiv4VyD/z8TrdPrXGH20U7Ox1XBS/T6B1KeIvTLV0jWdDFlQOr6Q
	qwCWXtI6ZQUVIGolf7ExQMVRUnu5L4lJ86/HRPzv1vkihoIkLzbKY4jPRTOAeQAwpAZW6RnCvO1
	hXFP1NBZTLyTHJgYbwNg6ghY6cNxVtBAJX8cvvUzwjEKhGXb22UQjtSmmu/yIcxKYCE8BsDIg/q
	sU7crP7U+DDNia9iC5AbSsywLnW945r8BLxnnZQI2l72uQVDRoJI/3SrWvhwuHKPnJ3D
X-Received: by 2002:a05:6a20:51a7:b0:40a:5639:4a6b with SMTP id adf61e73a8af0-40a56394b39mr8377012637.30.1795934660471;
        Sat, 28 Nov 2026 22:44:20 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm6872747a12.20.2026.11.28.22.44.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 22:44:20 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] thermal/drivers/imx: drop the runtime PM reference on early error returns
Date: Sun, 29 Nov 2026 13:44:12 +0700
Message-Id: <20261129064412.2874472-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

imx_get_temp() returns -EAGAIN and imx_set_trip_temp() returns -EINVAL
after taking a runtime PM reference, without dropping it. The usage count
stays raised, so the device can no longer runtime suspend.

Drop the reference before returning on those paths.

Fixes: 4cf2ddf16e17 ("thermal/drivers/imx: Implement runtime PM support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/thermal/imx_thermal.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/imx_thermal.c b/drivers/thermal/imx_thermal.c
index 1a57aa9dc900..3529b4a4cce1 100644
--- a/drivers/thermal/imx_thermal.c
+++ b/drivers/thermal/imx_thermal.c
@@ -266,8 +266,10 @@ static int imx_get_temp(struct thermal_zone_device *tz, int *temp)
 
 	regmap_read(map, soc_data->temp_data, &val);
 
-	if ((val & soc_data->temp_valid_mask) == 0)
+	if ((val & soc_data->temp_valid_mask) == 0) {
+		pm_runtime_put(data->dev);
 		return -EAGAIN;
+	}
 
 	n_meas = (val & soc_data->temp_value_mask)
 		>> soc_data->temp_value_shift;
@@ -342,8 +344,10 @@ static int imx_set_trip_temp(struct thermal_zone_device *tz,
 		return ret;
 
 	/* do not allow passive to be set higher than critical */
-	if (temp < 0 || temp > trips[IMX_TRIP_CRITICAL].temperature)
+	if (temp < 0 || temp > trips[IMX_TRIP_CRITICAL].temperature) {
+		pm_runtime_put(data->dev);
 		return -EINVAL;
+	}
 
 	imx_set_alarm_temp(data, temp);
 	trips[IMX_TRIP_PASSIVE].temperature = temp;
-- 
2.25.1

