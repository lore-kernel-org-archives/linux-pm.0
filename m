Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662396;
	b=QfhkKLCav9FDc5+4DPLUtztYOkrmjLPaFyKNZBwwXqRIbZAXwWJM+ze3vj9ZYEYt8NFw
	 x+/DF0ZRUTucGfGvg+Rrm6dWbEmoOhx90E7fnO/Lm9+9SlsUOyfgCpMRaKNmdPbnMhrDw
	 3Fzw0W6GdmEvX2CoiUNoMsVMIkZX+6HTBcEsLX/tTLNhlQ4s2Pc/r9Us6mzxtdgNYfmU7
	 HeApF3wExaEUSFnLRS7ChT9yvSe2X1BjZlBQ6pak/mu7NJps/9njSwr+JuDX2UslXkEOG
	 dgEGxj7pdTfJgpkCSnMv2G0JQKQUPJs0WszmzJ//NgHEUUjbDI0nG5Qxwg1F+2CS6Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=sFYpkiAp6EhYYflM5Qveht/2Qs4jpqpLGlwacCMTD7I=;
	b=GIFK96ROo1HPT6VqymZKfIbHFDOX8qCpAI5ZTKQk7C6nZDNyTyOxys/aG9nA56Wm5BWE
	 wosEBBZbaKYkHa3tMObl+l+tU3zDZ6aL0Q+zQeN6OMiQqJVPLYC5ltxghHGozV/tDqH/k
	 Hp6jniLjaKKVP+TsYGaxxm74ub1/lerjVpOBmhVvAxJfN2tC//0v58GIcrJaPKCHw/h1I
	 gdzMURk/aJzcICui++m2GuzOJLgGfPcMbiPWJn0DXrDyxLMy+6LqVt8NDauE1JEQ6zC6d
	 adkJ1zzsqJTEGLMKpUcdx/IV4ZToiY5cCo216MjNUX0GrpyY/HoQJ655RgOFd7hprVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vqEhrkCk;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192EE60A2611
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 16:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 192EE60A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vqEhrkCk
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso5073238a12.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 08:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662394; x=1797267194; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sFYpkiAp6EhYYflM5Qveht/2Qs4jpqpLGlwacCMTD7I=;
        b=vqEhrkCkDulffedf+Y9IZrMLp7VvvUQ5PWhw3IMqFxIGUMgh591eYwlPRHTsgeaFmO
         4MYyQlfuEvVBwnOX4/rheKy1dJLXkuuSJMEx20OyKUJqP+ZnShmdilLYx844tEFzk3PE
         BVrdUItgrynZUyAvXr8Dk8BsVFuLzKZv72gefay3HN4beJASP24AYM0sa5WW1E+N7NdW
         f8+iyrjNu0jVhXIe8tkZOdyyKPtXwkRK4+2wMIVROiPuO0hOGmb8PK4cKxaiMwwTz3c1
         YnouSFE3cFbq+pHvM4DCCNDSxoZvORv5jpdeVDWwIOMCNmRQFYwRxFxEGYTe0wUuDr5B
         w+Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662394; x=1797267194;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sFYpkiAp6EhYYflM5Qveht/2Qs4jpqpLGlwacCMTD7I=;
        b=aGIHORev4MEMMklZZUt4Ty2oKx72gIdYcDzlXF2ICLpRq0lejcJC4rgPG/KYFtd2QA
         jQiEUyYOo/+ICKBDpjAknZUIN+c8SpXzarlifGufxYDSVvLIv8vl/CEUTzllwEI1PgBv
         IMVbBa24DlldJAa1a2VfrBM2323ypoFSsTXsp9s9LKGbhcujnjPXSSDKT/xujN+vm0ke
         1cVcGzM8SQD3oSDDWnKUjehuEa94TcKdiEAluQJOT9PYlGvn2uqd/MgYSrIgrnVSjalH
         LXjkqRQGkq+7go/eIDe6Rz4roH/1tBgfsP9Ow0biJmtIddqi0mBCJEEh3oUPsZdz0UY4
         RCjw==
X-Forwarded-Encrypted: i=1; AL+hErFwu/74qzXcy9ht5mAP/WPS7I/LFiaaJgpEp4RiJAs7Ojg9vX9bmqBeZHaORSf0xc0ybKcxqm9Xzw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE8/YFGPDRpNWPJsU3M6rABSRY7YODPQrfGPmGMv7Y1wmn6TFpH
	EfTE+b2NCs/hN0Aa5nqd2/el2yCdf7HFqeO7sGFzQ3I7Qcexx60JIn9DRnEyM0ehwQY=
X-Gm-Gg: AZFdTZfFSlcC6mb0jnb2MpC1wsntXk0mCP5xqrTWGrKQYYtvc8F76bAvsidWtS+7A8g
	Cp3iTfxWU0P/ihWrxFRoG8fTAQ8dr9T6Q8WY6qYpuQ0Co8HFv5NwLHY+mhHsPFXjL6mYIJpkFMV
	1zIdSyDfvjKmNm4UiDPRjBre5smKb6yliL2T7oZ4wWinAtojpNaEUrIYnrEPAJuC1bQbhv8MHkT
	OBOhNQLpFsm7+p6M7pI/8gm6ZWAFDsXmXbydwpOLRTuWiz1gxXxsULuG6/9i/HzVcTGJXKaWIQx
	1CbKMvIveohc5wgKldqJcdi2BNJTiffJOfGG3u9WSQQoznBSpXcIAgDtz4qBYdA8LRXMDtkm22W
	sSFiCYQhkVNqNYC8j95xQwC7Rz9D4jyISrMoSeJLd0HgBZ7/sFLhi0fYiTvP75oqA5nvEgkNTgw
	6nasmNZl4GOgSnQwJ9XKPFVT7Phw0QmPZ+yQjSKYZX3ikutPQSdP3FwNrcPqcgnhYBPQVIa30O/
	LiZ80kOkeDzTbqgs61nGF/zAhN8WaGoFOzuXxq1vyS6UWHXRopBEPrvZ63QP8d+Tr8Q9wPLUk20
	9G8Zptu2vnO1xQODJCejBs4KRK3137UrzdmTun/89dEPMj/sDY4GmhIfgDU1KRDo0t9w3mEKtNq
	DtrYAl20wbeXjHbtLQlAnYxAzyH68b+mIX9MrBko=
X-Received: by 2002:a05:6402:1d52:b0:6bc:9242:fa82 with SMTP id 4fb4d7f45d1cf-6bcc163db13mr5624063a12.34.1796662394524;
        Mon, 07 Dec 2026 08:53:14 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:14 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:05 +0000
Subject: [PATCH v3 5/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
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
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-5-cf7a288d17cb@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

The driver raises a continuous stream of interrupts whenever a thermal
zone is inside its [low, high] trip window or at or above its hot trip.
On Pixel 6, 8 s of load on the two Cortex-X1 cores under power_allocator
cause up to 2650 TMU interrupts, each of which makes the thermal core
evaluate the zone again.

Three properties of the hardware and the firmware cause this:

1. ACPM_TMU_INTEN enables both the rising (BIT(i)) and the falling
   (BIT(i + 16)) comparator of each slot i in the mask, with
   FALL[i] = threshold[i] - hysteresis[i] and a default hysteresis of
   5 K. With low in slot 0 and high in slot 1, both RISE[0] (at low)
   and FALL[1] (at high - 5 K) sit inside the window and fire
   repeatedly while the zone operates there.
2. All three GS101 CPU sensor groups consist of several probes (5, 2
   and 2). In 3315 logged ACPM_TMU_READ_TEMP replies, the firmware
   always returned the maximum across the group's probes, while each
   probe has its own INTPEND register on the shared IRQ line and
   ACPM_TMU_INTEN applies one mask to the whole group. A cooler probe
   can therefore fire a falling interrupt at low while the reported
   zone temperature remains above low: even in a single-slot test
   (RISE[0] = high, FALL[0] = low), the zone read 2-10 K above low
   (81-101 °C) right after 32 of 35 sampled FALL[0] interrupts.
3. The firmware always sets BIT(8) in the interrupt enable register,
   whatever mask is requested. BIT(8) was only seen pending around the
   slot 7 threshold (zone readings of 98-105 °C with the threshold at
   100 °C), where it fires repeatedly. thermal_zone_device_update()
   runs for any pending bit.

Use slot 0 alone for the window: program RISE[0] = high (rounded up with
DIV_ROUND_UP() so fractional-degree thresholds do not fire immediately
at the truncated degree) and set hysteresis[0] = high via
set_hysteresis(). The firmware then parks FALL[0] at its lowest code
(0x0a4, roughly 10 °C extrapolated from 30-100 °C; behaviour with
probes colder than ~10 °C is untested). Give slot 7 the hot trip's
hysteresis, and unused slots 0 K so their falling comparators do not
wrap to the highest code. Notify the thermal core only if RISE[0]
(BIT(0)) is pending, so that neither BIT(8) nor the parked FALL[0] wake
it.

Consequently, .set_trips() ignores low and relies on polling to detect
cooling below low. Zones with polling-delay = <0> therefore need a
passive lowest trip with non-zero polling-delay-passive (satisfied by
gs101-tmu.dtsi), and while such a zone is not polled, the thermal core
does not learn that it cooled below low.
"thermal/drivers/samsung: acpm-tmu: honour low if unpolled" addresses
that.

This does not stop the BIT(8) interrupts themselves: while a zone sits
at its hot trip, every probe still raises BIT(8) each time it rises
above the slot 7 threshold. With the hot trip lowered to 85 °C and both
Cortex-X1 cores loaded, that is about 100 interrupts per second. The
handler clears BIT(8) and notifies the thermal core only if RISE[0] is
pending as well.

Stopping the interrupts also removes the sub-poll sampling that
step_wise relies on: with this patch alone, step_wise lets the big
cluster run into the hot trip, where the BIT(8) interrupts take over.
"thermal/drivers/samsung: acpm-tmu: add .get_trend()" addresses that.

Pixel 6, non-debug kernel, 250 ms polling, one boot, 2 to 3 runs per
cell. Columns are TMU interrupts, peak temperature of the big cluster
zone and the throughput of a busy loop on the two Cortex-X1 cores in
million iterations per second.

Both Cortex-X1 cores loaded for 8 s:

          step_wise                    power_allocator
  before  22-37  99-100 °C  1.14-1.18  312-1471 83-84 °C 0.51-0.69
  after   85-232 101-102 °C 0.87-1.10  28       82-83 °C 0.50-0.51

All eight cores loaded for 60 s under step_wise, after: 3700-4450
interrupts, 104-105 °C, 0.64-0.66 M iter/s.

Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver GS101")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 91 +++++++++++++++++++++++++-------------
 1 file changed, 61 insertions(+), 30 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index 56f0b6c70519..ff7a07dbd58a 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -12,6 +12,8 @@
 #include <linux/err.h>
 #include <linux/firmware/samsung/exynos-acpm-protocol.h>
 #include <linux/interrupt.h>
+#include <linux/limits.h>
+#include <linux/math.h>
 #include <linux/minmax.h>
 #include <linux/mod_devicetable.h>
 #include <linux/module.h>
@@ -42,6 +44,7 @@
 #define ACPM_TMU_NUM_THRESHOLDS		8
 /* Threshold 7 throttles the CPUs in hardware, regardless of the INTEN mask. */
 #define ACPM_TMU_HW_TRIP_THRESHOLD	7
+#define ACPM_TMU_INTPEND_RISE0		BIT(0)
 
 enum {
 	P0_INTPEND,
@@ -74,8 +77,7 @@ struct acpm_tmu_sensor {
 	struct acpm_tmu_priv *priv;
 	struct mutex lock; /* protects sensor state */
 	enum thermal_device_mode mode;
-	/* Last requested window, protected by the thermal zone lock */
-	int low;
+	/* Last requested upper bound, protected by the thermal zone lock */
 	int high;
 	bool enabled;
 };
@@ -236,6 +238,7 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
 
 static int acpm_tmu_update_thresholds(struct acpm_tmu_sensor *sensor,
 				      u8 thresholds[ACPM_TMU_NUM_THRESHOLDS],
+				      u8 hysteresis[ACPM_TMU_NUM_THRESHOLDS],
 				      u8 inten)
 {
 	struct acpm_tmu_priv *priv = sensor->priv;
@@ -258,10 +261,12 @@ static int acpm_tmu_update_thresholds(struct acpm_tmu_sensor *sensor,
 
 	ret = ops->set_threshold(handle, mbox_chan_id, acpm_sensor_id,
 				 thresholds, ACPM_TMU_NUM_THRESHOLDS);
-	if (!ret) {
+	if (!ret)
+		ret = ops->set_hysteresis(handle, mbox_chan_id, acpm_sensor_id,
+					  hysteresis, ACPM_TMU_NUM_THRESHOLDS);
+	if (!ret)
 		ret = ops->set_interrupt_enable(handle, mbox_chan_id,
 						acpm_sensor_id, inten);
-	}
 
 	if (was_enabled) {
 		restore_ret = acpm_tmu_op_tz_control(sensor, true);
@@ -278,15 +283,19 @@ static int acpm_tmu_update_thresholds(struct acpm_tmu_sensor *sensor,
 struct acpm_tmu_hot_trip {
 	const struct thermal_trip *updated;
 	int temperature;
+	int hysteresis;
 };
 
-static int acpm_tmu_get_hot_temp(struct thermal_trip *trip, void *arg)
+static int acpm_tmu_get_hot_trip(struct thermal_trip *trip, void *arg)
 {
 	struct acpm_tmu_hot_trip *hot = arg;
 
 	if (trip->type == THERMAL_TRIP_HOT && trip != hot->updated &&
-	    trip->temperature != THERMAL_TEMP_INVALID)
-		hot->temperature = min(hot->temperature, trip->temperature);
+	    trip->temperature != THERMAL_TEMP_INVALID &&
+	    trip->temperature < hot->temperature) {
+		hot->temperature = trip->temperature;
+		hot->hysteresis = trip->hysteresis;
+	}
 
 	return 0;
 }
@@ -296,36 +305,53 @@ static int acpm_tmu_program_thresholds(struct thermal_zone_device *tz,
 {
 	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
 	struct device *dev = sensor->priv->dev;
-	struct acpm_tmu_hot_trip hot = { trip, INT_MAX };
+	struct acpm_tmu_hot_trip hot = { trip, INT_MAX, 0 };
 	u8 thresholds[ACPM_TMU_NUM_THRESHOLDS] = {};
-	int low = sensor->low, high = sensor->high;
+	u8 hysteresis[ACPM_TMU_NUM_THRESHOLDS] = {};
+	int high = sensor->high;
 	u8 inten = 0;
 	int ret;
 
 	/* Exclude the trip being updated until the proposed value is considered. */
-	for_each_thermal_trip(tz, acpm_tmu_get_hot_temp, &hot);
-	if (temp != THERMAL_TEMP_INVALID)
-		hot.temperature = min(hot.temperature, temp);
-	thresholds[ACPM_TMU_HW_TRIP_THRESHOLD] =
-		clamp_val(hot.temperature / MILLIDEGREE_PER_DEGREE, 0, 255);
-
-	/* If a valid lower bound exists, set the threshold and enable its interrupt */
-	if (low > -INT_MAX) {
-		thresholds[0] = clamp_val(low / MILLIDEGREE_PER_DEGREE, 0, 255);
-		inten |= BIT(0);
+	for_each_thermal_trip(tz, acpm_tmu_get_hot_trip, &hot);
+	if (trip && temp != THERMAL_TEMP_INVALID && temp < hot.temperature) {
+		hot.temperature = temp;
+		hot.hysteresis = trip->hysteresis;
+	}
+
+	if (hot.temperature < INT_MAX) {
+		u8 hot_c = clamp_val(hot.temperature / MILLIDEGREE_PER_DEGREE,
+				     0, U8_MAX);
+
+		thresholds[ACPM_TMU_HW_TRIP_THRESHOLD] = hot_c;
+		hysteresis[ACPM_TMU_HW_TRIP_THRESHOLD] =
+			clamp_val(hot.hysteresis / MILLIDEGREE_PER_DEGREE,
+				  0, hot_c);
+	} else {
+		thresholds[ACPM_TMU_HW_TRIP_THRESHOLD] = U8_MAX;
 	}
 
-	/* If a valid upper bound exists, set the threshold and enable its interrupt */
+	/*
+	 * ACPM enables both RISE[i] and FALL[i] per bit in inten, and probes
+	 * fire independently, so cooler probes would trigger FALL at low while
+	 * the zone is above it. Park FALL[0] at its minimum code with
+	 * hysteresis = high; cooling below low relies on polling.
+	 */
 	if (high < INT_MAX) {
-		thresholds[1] = clamp_val(high / MILLIDEGREE_PER_DEGREE, 0, 255);
-		inten |= BIT(1);
+		u8 high_c = DIV_ROUND_UP(clamp(high, 0,
+					       U8_MAX * MILLIDEGREE_PER_DEGREE),
+					 MILLIDEGREE_PER_DEGREE);
+
+		thresholds[0] = high_c;
+		hysteresis[0] = high_c;
+		inten = BIT(0);
 	}
 
 	ret = pm_runtime_resume_and_get(dev);
 	if (ret)
 		return ret;
 
-	ret = acpm_tmu_update_thresholds(sensor, thresholds, inten);
+	ret = acpm_tmu_update_thresholds(sensor, thresholds, hysteresis, inten);
 
 	pm_runtime_put_autosuspend(dev);
 
@@ -336,8 +362,7 @@ static int acpm_tmu_set_trips(struct thermal_zone_device *tz, int low, int high)
 {
 	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
 
-	/* The core remembers this window even if programming fails. */
-	sensor->low = low;
+	/* The core remembers high even if programming fails; low relies on polling. */
 	sensor->high = high;
 
 	return acpm_tmu_program_thresholds(tz, NULL, INT_MAX);
@@ -350,7 +375,7 @@ static int acpm_tmu_set_trip_temp(struct thermal_zone_device *tz,
 		return 0;
 
 	if (temp != THERMAL_TEMP_INVALID &&
-	    (temp < 0 || temp > 255 * MILLIDEGREE_PER_DEGREE))
+	    (temp < 0 || temp > U8_MAX * MILLIDEGREE_PER_DEGREE))
 		return -EINVAL;
 
 	/*
@@ -442,14 +467,21 @@ static irqreturn_t acpm_tmu_thread_fn(int irq, void *id)
 
 	for (i = 0; i < priv->num_sensors; i++) {
 		struct acpm_tmu_sensor *sensor = &priv->sensors[i];
+		u32 pending;
+
+		if (!sensor->tzd)
+			continue;
 
-		if (!sensor->tzd || !acpm_tmu_clear_pending_irq(sensor))
+		pending = acpm_tmu_clear_pending_irq(sensor);
+		if (!pending)
 			continue;
 
 		handled = true;
 
-		thermal_zone_device_update(sensor->tzd,
-					   THERMAL_EVENT_UNSPECIFIED);
+		/* Ignore BIT(8) (forced enabled by firmware for slot 7) and parked FALL[0]. */
+		if (pending & ACPM_TMU_INTPEND_RISE0)
+			thermal_zone_device_update(sensor->tzd,
+						   THERMAL_EVENT_UNSPECIFIED);
 	}
 
 	pm_runtime_put_autosuspend(dev);
@@ -536,7 +568,6 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		mutex_init(&sensor->lock);
 		sensor->group = &data->sensor_groups[i];
 		sensor->priv = priv;
-		sensor->low = -INT_MAX;
 		sensor->high = INT_MAX;
 
 		tzd = devm_thermal_of_zone_register(dev, i, sensor,

-- 
2.56.1.915.g69d5ec7298-goog

