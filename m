Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339455;
	b=VGite2M3sWl6G2zSrbv+Ox9YiIuGhza6fVNzk5vpaMz5hsUpoeI56SVyte4i1TCWFi3V
	 k1d7Bmk4G1lSu78anjrA7LrnVPaBVwQd/95UA2/vEP0jPBYoDln0sG65mRon+ZEBNUwmZ
	 D6CYKOxsU1MaOgstMk1YCKdOBWVKYirbwKYG3d47hhcezBae9pJL1tUkDbm7wn0OL5Jyx
	 gMONP9hApvqRQU6Zx2Y1DhPnvrQKiHKYSGjxPhNLGQH5qsHddWFbvbXe+VP84a9B+pfMw
	 LSE6MwoRMFXU7sbedxPgAjnMgCTZP7NRjP0PM8tg/Db6eCgOg5hAuAkoEfU4zwQBSRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RSEwVnHVPXIwKuRzRlKAKI052diHX7U11u8oPX1KHaI=;
	b=b/jhqlL35Bs8E7agKFCYCAgZkLlw4VP3xvvlSP52ZDaU1NyppXPtd5yqRfyfMF/4yZ7N
	 Q0T/zlWVNkUO3vJfS8RnHV4Y4VHIsgGP5edIBzp4dF6Gl+pQpK9vEY2jy7dkeEcfYNhnB
	 AK3GdOvS1YKUTV5NJN93b0eKJmG7bUTwSiw7vGHhXxt8a096MBsuX/c+VZN38Lz64S7Fj
	 byoYREaoPXtIu7f9RmlMkU7QFZN4L1Z1i6D96T8bOZCIVZfgYtPEzNwOchKoGcVYpW95J
	 48enOLbXaoMvOeNXHk5koTr/AytxwC6eUh0mVWSuffUmzYpcYNi6Lq2KKblZXl+npNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="zZjf57u/";
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D06E3606A685
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D06E3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zZjf57u/
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so1124395a12.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 04:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339453; x=1797944253; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RSEwVnHVPXIwKuRzRlKAKI052diHX7U11u8oPX1KHaI=;
        b=zZjf57u/6rSIOBnJdOK33UhWz8yWKu6ZKhzFcvSGPRPaUu/cK6xARUb6eNZvokBqMn
         2wVG3paxzfPIkFuHPqV4f7him2xflCn18dpeXVKrJJlAVR/tQeQHUzZnthSc+lXatRd/
         IyHgbmjDfABqoO61oP4W2emJSpbtkJ++Q8lClTTFuEJ+Fer1vm0DvA9Ta98nZfJQZ3SI
         7FeT/RXxegLL1KBxTELC1c5uRoc7V/yKXjeweU0p8K1YcQUVdph145iL5y4/AF0B5mGm
         37c7B8kHMb1udk1UkU4xYgwNNLRlWj4ObJzFNwor7lz4nN8NxUNbi/v2aSlCu8OnX26j
         5PZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339453; x=1797944253;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RSEwVnHVPXIwKuRzRlKAKI052diHX7U11u8oPX1KHaI=;
        b=pkzyp0W9vhqua7mpu/9sU0z+2By8IM3PPn0lv69jClASdZuz8qR0BG1GtJhOmb66D5
         cxRz6+zaJzLV5GqDj/2smOQKqiLqasfTc0bEx9FqmGRD7mV31a7OFZwGklbFJfEokmgJ
         0JjOVBKU9JAC4hCL0tTP3dCLLvm8mhBo6gAVOoanm5tReTJfP7lqeApBmYYR4wXduQFR
         53llcsOZDtJeS1vg0OXTeqBofk7li+maaEv8y0bgKB4MnFFacLSZWiKxj2+mAl8ySaVw
         H5UgYjvjSy4LgBI7N2+9zjJY9Uv4dcxvLIE+aIQmdzjXHMBsCqhTsGWvH6p3vcgYYskf
         mIhA==
X-Forwarded-Encrypted: i=1; AL+hErHY22bFOWqj1zDHpCN0jQ5YULKpsbTFYzk7KrphBzVkl5HxuUqHkVtjjDuE2n4wxCcUz+WDkRuSfw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHWUUcNdMzAIuO2iFwpECqiwwux2+x+ObGkxlqq9tl5Ev7IiIs0
	p9yA7iwuqgGwFe1a7UU6LPWbnppuxVINNh6ignV3abmaYvSmrz9f/ItregBChfaT8L4=
X-Gm-Gg: AZFdTZfiexjlkYhMcCmu4JpwiTMGDudtsoMf1kbDq/kWJiAbHkSsxIpgV+is+rcmxGd
	2c+82DNM925v0T2dZ65+ZY4VwkwrguQxMBPGOAlPPNV58D9GobOdAmPRdALCCLP5vbh+rYy2HTM
	gijT9opqZqx2rWUrhNybwXPA+6Esw1mo6kTef3jqn5OE9n/7GWaE8cZOoPSeq9XMRrybEWGQ5bV
	w43aJXrq1syu40FsWFlmcI0H5cvvVFfhmk/pe7vFg6xq/RrE5ruBaUHTwCFeLyyt3HKPASZHpsn
	JF78bKs1R0rgwzUZVLRAO2B4lmOWL4OTYBzmp7umGs2awGQn7GbvV2p/MIvId/Xr72gakVtlQF5
	fFN/MFkyZ22UiVCWa7EJV9wa8HKGixaTrKWm5TgA/ImS3tvLmMIMbOuNXNcnGidS6hM58eq9SfF
	K/g2juS2J3qP1iN7Bmgg7unPd3P1cISym1p87GuOcABve6pxtPoMA29R0GQBTd11rAw41oIOW0D
	CyqjGX11dikbwNsZC1VJjpzk03r+tKGkm/GZyvFzDnER8wIM1G2fYgoaa5Mp42lAYkLPGTkbqao
	6w3SDgdQRGRMFkm8IZeO5oFZGlvCf7birIiWiuubebIm2Puup7Qj7uil1L7vG91iPVejvp8ggot
	C2sOOcWUTrq/AD8m9rpyhkYZBFBWveCDraZUreVv1UD77R7OtyYGXoOu88S0T
X-Received: by 2002:a05:6402:cd83:20b0:6c2:4941:74a0 with SMTP id 4fb4d7f45d1cf-6c7fa1b27b7mr907721a12.24.1797339453268;
        Tue, 15 Dec 2026 04:57:33 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:32 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:29 +0000
Subject: [PATCH v4 4/7] thermal/drivers/samsung: acpm-tmu: add .get_trend()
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
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-4-46402d9fa4d8@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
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
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.14.3

Cluster temperatures on GS101 swing by 15 K or more between consecutive
sensor readings (about 13 ms apart), both when heating under load and
when hardware-throttling at the hot trip. Because the thermal core's
default two-sample trend delta compares consecutive polls, step_wise
drops a cooling state on any small dip while still above a trip
(e.g. 82 to 81 °C above an 80 °C trip) and holds cooling on any flat
reading. Under 250 ms passive polling on an all-core load, the big
cluster hovers around 96 °C and repeatedly hits its 100 °C hot trip.

A trip-relative .get_trend() makes step_wise hold a zone at its passive
trip: with all eight cores loaded, the big cluster settles at 90 °C
instead of 96 °C and no longer reaches the hot trip, and the mid and
little clusters run faster (numbers below). (power_allocator does not
call get_tz_trend(), so it is unaffected; step_wise is the only in-tree
caller.)

The thermal core's copy of the zone temperature is in
struct thermal_zone_device, which is private to the core. Cache the
last .get_temp() reading in sensor->temp under the thermal zone lock
instead and compare it against trip->temperature:

- above the trip:  THERMAL_TREND_RAISING (increase throttling)
- at the trip:     THERMAL_TREND_STABLE (hold the current state)
- below the trip:  THERMAL_TREND_DROPPING (reduce throttling)

Even if the sensor reading is momentarily dipping while still above the
trip, reporting THERMAL_TREND_RAISING keeps step_wise increasing cooling
until temperature returns to the trip setpoint (the same idea as
drivers/acpi/thermal.c with tc1 = 0). Reporting THERMAL_TREND_STABLE on
equality lets step_wise hold an intermediate cooling state rather than
stepping it up and down on every poll; it depends on
"thermal: gov_step_wise: avoid cur_state underflow" so a subsequent drop
into the hysteresis band with cur_state == 0 does not wrap to max state.

Also move sensor->enabled above the thermal zone lock comment, as
sensor->lock protects it instead.

Pixel 6, non-debug kernel on next-20261208, 250 ms polling, 115 °C
critical trips, one boot each. Columns are TMU interrupts, peak
big-cluster temperature and busy loop throughput (M iter/s;
big/mid/little for all-core).

Both Cortex-X1 cores loaded for 8 s (step_wise: 2 before, 3 after;
power_allocator: 2 each):

          step_wise                    power_allocator
  before  133-195 101 °C    1.08-1.16  214-464  83-90 °C 0.27-0.32
  after   56-123  98-99 °C  1.01-1.11  208-1304 84-91 °C 0.27-0.52

All eight cores loaded for 60 s under step_wise (2 runs each):

          irqs       peak       steady    M iter/s (big/mid/lit)
  before  1555-10789 102-103 °C ~94-97 °C 0.76/0.49-0.60/0.26-0.30
  after   75-252     95-97 °C   ~89-91 °C 0.61-0.65/0.66-0.69/0.30-0.33

IRQ-thread CPU time dropped from 429-3793 ms to 17-34 ms (kworker time
from 191-966 ms to 50-82 ms) and hot-trip hits from 13-67 to 0.
(Holding the big cluster at ~90 °C lowers big throughput while raising
mid and little.)

In an earlier same-boot KASAN+lockdep trace (next-20261202 with 10 ms
polling), returning THERMAL_TREND_STABLE instead of THERMAL_TREND_RAISING
at equality cut step_wise cdev_update transitions on cpucl2 from 503/506
and 494/496 to 223/498 and 174/506 (8 s dual-X1), and in 60 s all-core
from 3420/3427 to 1256/3518 (cpucl1: 1592/3437 to 1/3515; kworker CPU
2500 to 1782 ms).

Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver GS101")
Cc: stable+noautosel@kernel.org # depends on gov_step_wise fix, lowers big throughput
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 31 +++++++++++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index 08856d713d5d..4490602fa182 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -74,10 +74,11 @@ struct acpm_tmu_sensor {
 	struct acpm_tmu_priv *priv;
 	struct mutex lock; /* protects sensor state */
 	enum thermal_device_mode mode;
-	/* Last requested window, protected by the thermal zone lock */
+	bool enabled;
+	/* Protected by the thermal zone lock */
 	int low;
 	int high;
-	bool enabled;
+	int temp;
 };
 
 struct acpm_tmu_priv {
@@ -230,6 +231,30 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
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
+	if (sensor->temp > trip->temperature)
+		*trend = THERMAL_TREND_RAISING;
+	else if (sensor->temp < trip->temperature)
+		*trend = THERMAL_TREND_DROPPING;
+	else
+		*trend = THERMAL_TREND_STABLE;
 
 	return 0;
 }
@@ -389,6 +414,7 @@ static int acpm_tmu_change_mode(struct thermal_zone_device *tz,
 static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
 	.change_mode = acpm_tmu_change_mode,
 	.get_temp = acpm_tmu_get_temp,
+	.get_trend = acpm_tmu_get_trend,
 	.set_trips = acpm_tmu_set_trips,
 	.set_trip_temp = acpm_tmu_set_trip_temp,
 };
@@ -541,6 +567,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		sensor->priv = priv;
 		sensor->low = -INT_MAX;
 		sensor->high = INT_MAX;
+		sensor->temp = THERMAL_TEMP_INVALID;
 
 		tzd = devm_thermal_of_zone_register(dev, i, sensor,
 						    &acpm_tmu_sensor_ops);

-- 
2.56.1.987.g2ec0ab4260-goog

