Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378730;
	b=hAPCPi7u6iERtQJPm8L+RaAlPUN9/zRGZe+GJAQhD3yUFJ9bw6uRSDO0/K+sWYBgsnLI
	 9A7bCzbTa/DFSc82mteyabcKKDE0WEe1umMzp4rgngGuMvkSboQmBTbA8vQ5HYN6Y8uIo
	 NsYVPdijuU6b6DRpvCsE6O6pPg2cznxLMJ1BbFUTBnSNNVXSHwuLJJdcTfkcXcQggJttE
	 QROaV+9dTwnqZpNptzTbNKRFnVSGzy5o4MoO2+7Z4UewBtNexXBWOEtV9jxlgS/DsmL2h
	 kyur3SRWUneNBe1HGtEtf+BNbktRNppOS7Uz8CsqszKa2DfQoHaOvQ1pK5Ucgd/WrMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mMwC2R6Bas5j69prSVd13BJLcJR6cC5deLg5mJWvbPw=;
	b=bejriUMYz7EMX3XJVkTeCJvNWbKt5YCvZ6BpJyih8ZZLQAju5tKt2+KmoFyr2QbeAY1x
	 2BJZQRCN28qLiwP5FcdzA3EpJYWXfQ447asS59BuRpT6Lxc4Ms35HwMV3UFFY/nyuXkUH
	 IoWl/O9LfbZsvSKpn1JE8V6ILiWhx2YpO9mvbeFjuT5x7Zg3HHKL8So3TN/pSNb5r6sSH
	 JDtdKd6vLNGC8q4WqyIx8ldKvxy9rLb0Thz/a+UR+iL5iAruEbR+dTyomBOjoO8BDfEI9
	 A3i1zxjjnDRaFc9awsyerI+I+SpnJ5J/tkclKy3+yjUnBDMOXeF0cuxg5JKwhyyKW3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GjWKwNxu;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A5E60A260B
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 10:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A5E60A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GjWKwNxu
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so821134a12.1
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 02:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378729; x=1796983529; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mMwC2R6Bas5j69prSVd13BJLcJR6cC5deLg5mJWvbPw=;
        b=GjWKwNxuwRmmCuKjhLDi73m1qk1uSctopNuye6um4QiqBdmrUnRM9zaTB3rVdctNdw
         1uQ2QM8xB3PdTRRwcBNToLGOP1LZTomxhmZ3yek4y8QT34eTzXtjqOTCYh0NkG0MhImM
         JiWilhgmNFiyOJ/c2KTKBalRv/9Qwh8rO1Ua0d3s6BCsKZthmuK0pN35epe7r9lLmq4t
         WNLq4j+rhb78tMOTOAyykn+rwNS7W9xIHdLK7OLKQIe8vDCRyiZEDtL5Fj9LkA5wtO0P
         h0VBCG68bZSpu31iVpG0+0nwPE8V0JIfNRZd/d6KG7sPIsvjpEYBeK4jcUbKppdO1mQ7
         bkiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378729; x=1796983529;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMwC2R6Bas5j69prSVd13BJLcJR6cC5deLg5mJWvbPw=;
        b=LlS85scJqjibUPWsDXewLMnfdN51FUilJvy+1WMwZKZpnBRWQ+6nR8TMFRrzUZPkEs
         1q5QmlbsbWo8d7YH9F6AzZCqBR0Yc7/JIiTSFRjpLM1OAXWA+1Mi4iI86tcRFu/FWiNC
         10N9WkX9AagIrUeG4k9m4WV0WR9qfMswLTriPL1VG4AnyQy45szWZaSWp9/FtG/s8UTW
         p+u1LoB9XCEjBrs0o1c/INubKTw1KWovvdFTSfXPSPGfFo0/IN8Xgj1QUEd87BX9t4+a
         FW2haocLpg8IIuBYaI1WFgHUSs9qR0qU8bzrHIFEIARi38I1vqksVwMA3zMmEDEC/psC
         vCvw==
X-Forwarded-Encrypted: i=1; AL+hErFGzxMcG8NDoGaYrG0BeJ2ozoodG2VDD/yuFDE6kMzO7TrpaUfupYPHVZnooTvI4fnNfPK0yC6fPQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/C8itnv7+VRWV8+5UvqesAJWh3HyBT6AqWDU0eOYyGqBBVpUpS
	QnbJEMSX5L0+hI19r4qTACm7QsVJN84W8MRVnxIfm/qykq33OXkegf9UarrjGXzD4gQ=
X-Gm-Gg: AZFdTZfZFP8bGfq1d0CBFIITrXK9X+dC5+3OYiwH0pNbjpaNfxLUJMzLzNzI/H6fH2T
	zP1K61JBzMl22p78jqP/kNSyOj6MeoU0NWlOSs/H97toQikR/7bfobi5x3f0BG3uqaokcB10DEY
	lbuEkOEoZpu+DgDzAvcyyqj1p1NIPukDmZkSLqJUSzrbX26kuv29trQOD1Vqg3irKQVFKHwmqGO
	CbGXarRad+oVQyXE8GJrGPmCl53/LVRzUpD15y1ln+l0kYd048p2HM3Dz4rJGCS5xd3LoVE8n/6
	SiNXwXuvozZRjLn1ZEELfIh90zDvQHYlJrcgesCkgeAwt/Mw0Xst66Qxm3hvlHvgv1J/fNiZX9C
	Xc4ghJUf/u+RGv5V5/CPndgHdFgZ4QGkpZxruskCw1B8rrGflP5gcD9HuEBPQOXC0weDQ5h4min
	GkXCf03HeWx1TiaUq7DmM08hp1P28fi1QePB9GitIOsqjfPX9QMCaWs5QiiTl80Q8WhoDOV95i9
	erk3bGZebmmez2o62FfR02hnL/BcYEyf0drvsJacyTmTWuTxW/q3XWwktQRMv905KdW+hoscsv9
	GIpbhROQ625jf9dJZ5tPRwoDGq0R/i34SrL8LdJv400MaHmhmpz/VFXjvdAkOUJg9r4YCuBWxU+
	KvVYh1bkrbA3dxiuC+Q==
X-Received: by 2002:a17:906:3718:b0:c52:6301:f577 with SMTP id a640c23a62f3a-c526301f6cfmr64155666b.30.1796378729053;
        Fri, 04 Dec 2026 02:05:29 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:28 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:28 +0000
Subject: [PATCH v2 6/6] thermal/drivers/samsung: acpm-tmu: add .get_trend()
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-6-614fe39140ce@linaro.org>
References: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
In-Reply-To: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

With only the upper bound of the trip window armed, the thermal core
only polls a CPU zone at its passive polling period while the zone is
inside its window. Because cluster temperatures swing by 15 K or more
within 15 ms (heating under load or hardware-throttling at the hot
trip), the core's two-sample trend lags the zone and step_wise lets the
big cluster run into the hot trip, where the hardware throttles it.

Add .get_trend() to report rising at or above the trip and dropping
below it, caching the last .get_temp() reading under tz->lock.

Pixel 6, non-debug kernel, 250 ms polling, one boot, 2 to 3 runs per
cell. Columns are TMU interrupts, peak temperature of the big cluster
zone and the throughput of a busy loop on the two Cortex-X1 cores in
million iterations per second.

Both Cortex-X1 cores loaded for 8 s:

          step_wise                    power_allocator
  before  85-232 101-102 °C 0.87-1.10  28 82-83 °C 0.50-0.51
  after   4-6    98-100 °C  1.03-1.06  28 83-85 °C 0.46-0.49

All eight cores loaded for 60 s under step_wise:

  before  3700-4450 104-105 °C 0.64-0.66
  after   9-95      100-101 °C 0.72-0.77

"arm64: dts: exynos: gs101: tune CPU thermal zones" tunes DT polling and
sustainable-power for power_allocator.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index ff7a07dbd58a..5c3285f0bd20 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -77,8 +77,9 @@ struct acpm_tmu_sensor {
 	struct acpm_tmu_priv *priv;
 	struct mutex lock; /* protects sensor state */
 	enum thermal_device_mode mode;
-	/* Last requested upper bound, protected by the thermal zone lock */
+	/* Protected by the thermal zone lock */
 	int high;
+	int temp;
 	bool enabled;
 };
 
@@ -232,6 +233,26 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
 		return ret;
 
 	*temp = acpm_temp * MILLIDEGREE_PER_DEGREE;
+	sensor->temp = *temp;
+
+	return 0;
+}
+
+static int acpm_tmu_get_trend(struct thermal_zone_device *tz,
+			      const struct thermal_trip *trip,
+			      enum thermal_trend *trend)
+{
+	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
+
+	if (sensor->temp == THERMAL_TEMP_INVALID)
+		return -EINVAL;
+
+	/*
+	 * Cluster temperatures swing faster than polling can track, so a
+	 * two-sample delta is unreliable.
+	 */
+	*trend = sensor->temp >= trip->temperature ? THERMAL_TREND_RAISING :
+						      THERMAL_TREND_DROPPING;
 
 	return 0;
 }
@@ -414,6 +435,7 @@ static int acpm_tmu_change_mode(struct thermal_zone_device *tz,
 static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
 	.change_mode = acpm_tmu_change_mode,
 	.get_temp = acpm_tmu_get_temp,
+	.get_trend = acpm_tmu_get_trend,
 	.set_trips = acpm_tmu_set_trips,
 	.set_trip_temp = acpm_tmu_set_trip_temp,
 };
@@ -569,6 +591,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		sensor->group = &data->sensor_groups[i];
 		sensor->priv = priv;
 		sensor->high = INT_MAX;
+		sensor->temp = THERMAL_TEMP_INVALID;
 
 		tzd = devm_thermal_of_zone_register(dev, i, sensor,
 						    &acpm_tmu_sensor_ops);

-- 
2.56.1.915.g69d5ec7298-goog

