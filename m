Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662397;
	b=Yy9Qi+QIlS1hat9wmxwdxZjYMfnQTHegOzuH5Niqyxmj/2wOkaVZi3f+LcsNrK/4XH+3
	 9pfZLtbIICdWj7qYcNFebJ86rleRodTgN+InB7a7tMl4UBlG4Y9CYxpE7dmm2TEsoVsgH
	 OVL/VX8wDgd1FlpWXqES5N7UU6kcvb3N9HFAeriqbFb4MITrAKlj5yAG8oQPnqnlGT4Ne
	 TafeNVQeX5XJbg/HAt/+gzFD6UFjDJalSnm3sNVxXwgMEshHL71QJmOmhDJfVFXdMTUD3
	 XHbrYbA4A+7BWNTjV+knFI8ngezuAlj7S8V1YI0GGjq59HEJZhvXBoKiel+mRVpljLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kf+whrGS1OySNbZlAgVOaeIhy0JSDvx3pu2GOWHyzO0=;
	b=LpmgOnrjn4qemZv3KizgNxcOgSaklejmYNt4hM5Ut8J1hJsP5sILToXk4P8jpmAMEjX+
	 Ztz2CjMKheLloB9fGmwRmfYy6w+wmcHxZ/gOeS5XyB1YzVm2mp3UJ2kQqWmJY06uzYp+n
	 SzHRz9QlmKAW5Sg+2VPuWc9b0dxM7d4klis61cvmyyovZsbpYffueUcoevDPlgZ5ioHzl
	 p5LOL3L8FT6/SdQtGGs3max5qAMbBDn4ySmeI1FVqTpkQeLqXhXWIejP0QUTQ4zlBu72V
	 twtG9B1S0WV2cqqFn0pds7f347ZZ/q6TV4TRxbyaLddnmbCahPkxf3sSS4qaylIhqVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Zbnvun2S;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE02360A261B
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 16:53:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE02360A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Zbnvun2S
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so4523382a12.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 08:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662395; x=1797267195; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kf+whrGS1OySNbZlAgVOaeIhy0JSDvx3pu2GOWHyzO0=;
        b=Zbnvun2SHVvm6hUqhdjr+FJBqXu/reQkqQI3yWY1Zk5qMwwU5wRuN265aJR+snm6W6
         T4AWmQQp9ig/TO5fvNmuTHfJOGKW4/EJmUQILts1Bu8qmj7/fG4BMDaekTfWiRkGRSor
         X3AT3GsG0b5MeAlq8jRnob8quNHmhNKzSU63/rDWALHY7EhficTrlmWwzylMoZz/o83k
         JnZ9ncZQ93Cyt9yyOQ4sCUGppLq32UL8QbvFa9VyeB9sGpPh+3yam9AxR2Nar1DLB3yF
         D9u3gAmU43rIFOz8iyHkOuVDzQomiQ7ljkOTc1Y7wpxumc5dXwsa66DlBjDYh2Bc6kuB
         F3NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662395; x=1797267195;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kf+whrGS1OySNbZlAgVOaeIhy0JSDvx3pu2GOWHyzO0=;
        b=qTaC+4FMqIEtEd82d0myCVBxpX8OfWPOo60IGMUq2DL715kOPwRE/ozn1Oeimgh6Ji
         sTQGpmDZRfgpiouPFXAdvfidlsIFaYPQ2HdKtdhRVD3OhSfz9d1jFUkdJ+alQk8F+EtT
         IC1/7LIubDMW6YgnufbfMHnIWfggzeAcpy+u+NGgDdBjnAWRpjlx7vOPlaK7VAQ1r8o+
         ZCY89Z+WpIKJ/ypLE2s90eqyD2VqmSHzWPeYx/E85pisGqTbS0tw0pRy37mqXzMPW4Yv
         MaapclOrGXFbseVtVS4TBDfoEALZZ7k+J6tqeIi8FDVdhRBz0pwWJhq3mF9AqXMaad7u
         rSQw==
X-Forwarded-Encrypted: i=1; AL+hErEPB6WG5pGqDXfuIDFs10WraCvNVWJAz3jNoOC1YarGfljZoTJwkncxiueDv0y1AyQxxte3ovb+rQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+b/Fvmcum3Uep+jMBO7UKC2yivmmSUCzKBeTTrfmbRQ07uKAX
	GeJmQolfP+vrtifqvY6dS/iXFpVx84pBgqeuo6rk2gfxF2mG1a6pSXDcWK8sD8CwISs=
X-Gm-Gg: AZFdTZfVD0fBYr//tYXRIOod2uLEc73XNR7w3zQqjBsQeFeUOu2lEiptEZUc/wzoKAM
	xHjfexKE2zTXCws2bDSZzUzVniQSRBieaAlcOdUTnHE5ASXuRnQKEYdBLz7UeZnQqIh64tlJkXM
	Y6WhMzF1ArD6xxrgyhCP8gF4nq6vGvc6QnllpSf1N0cUnPIVR0ZhA2cozxFVoSFWWIwiMYEqwv0
	i4gjUnOcnxQxckdQvJzJR0RuShG/Pm7wv3BFPPQ0/jQNAua51PCMKpcPDfpHQHg4RQu5IWCIt/S
	jcOYpPjDojxfehnif5HcuV3B2pqRNbtnzG6qFGh4XDNmADYFFFH/vrRftbQtSZiY+I5iT4rU58a
	uSN18ViDW4GR6fYkhJraJxeZ01WGyJPTYvLDmo3xhuLFTzzGjr3d4H8qoZh2XNqDED4flbiRxzR
	rghUYPaZNaInDsND/BHw7pChwr9SiGP11LelV4vtNHiivtH6dPmvdtyL9Pf4R9AgYBUR5E24Vxk
	tgaGX2U1RRp3DvW4BBZFsijkeAwJuUWBOzTy1/mLkc0s2NGqgLBoVHzFpltEfiCutMKvBblc7DB
	tMYEoBEueu7bsM1JhrAJthT/phE14u/3lQRuctTu31lLphwnBDVQjTjM7Ye4wCqZIDqqJnJlieT
	+Ovq95YRALAEAbxDqKw==
X-Received: by 2002:a05:6402:364a:b0:6ba:eb4c:487a with SMTP id 4fb4d7f45d1cf-6bcc1644269mr6165959a12.22.1796662395099;
        Mon, 07 Dec 2026 08:53:15 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:14 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:06 +0000
Subject: [PATCH v3 6/7] thermal/drivers/samsung: acpm-tmu: honour low if
 unpolled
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
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-6-cf7a288d17cb@linaro.org>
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

.set_trips() ignores low, so a zone that is not polled never tells the
thermal core that it left its trip window at the lower end. With
polling-delay = <0>, as in gs101-tmu.dtsi, a zone is only polled while
a passive trip is crossed. A hot trip that is moved below the lowest
passive trip via sysfs therefore stays crossed after the zone cools
down.

FALL[0] cannot simply follow low all the time: every probe of a sensor
group raises it on its own, while the zone reads as the hottest probe,
so cooler probes interrupt while the zone is still above low.

Arm FALL[0] only if low >= 0 and high is at or below the lowest valid
passive trip. While no passive trip is crossed, the lowest one caps
high, so this covers every time the zone may not be polled. Keep
FALL[0] parked otherwise, which leaves the behaviour under load as it
is. In the interrupt thread, read the zone when FALL[0] is pending,
and notify the thermal core only if the zone is at or below low or if
the read fails.

A falling comparator triggers when a probe drops below the programmed
value, not when it reaches it (slot 1, steps of up to two codes: 0 of
84 onto the programmed code, 74 of 74 from it or from above to below
it). Program floor(low / 1000) + 1 °C therefore, limited to high. The
firmware subtracts the hysteresis before it limits a threshold to its
range ((255, 210), (150, 105) and (45, 0) all give the falling code of
45 °C), so high == INT_MAX needs no special case.

The firmware neither programs nor reports temperatures below 10 °C:
falling thresholds of 1, 5 and 9 °C gave the same code as 10 °C on each
probe of the big cluster, 11 and 12 °C higher codes, and with the phone
in a freezer all three zones read 10 °C for an hour while the probe
codes kept falling. A lower bound below 10 °C is therefore never
reached, polled or not.

The core can skip .set_trips() when a trip moves but the window stays
the same, so reprogram from .set_trip_temp() for passive trips as
well. A write to a passive trip via sysfs now fails if the firmware
call fails.

sensor->fall_low is protected by sensor->lock. Move enabled next to
it, away from the comment about the thermal zone lock, which does not
protect it.

Pixel 6, hot trip moved below switch-on via sysfs, zone heated above
the hot trip and left to cool:

- Debug kernel (KASAN, lockdep), big cluster, hot trip at 71 °C,
  three load pulses: the interrupt thread updated the zone 19 times at
  61-65 °C (low: 65999) and 19 times at 71-75 °C, never in between,
  and the window alternated between 65999..88000 and below 71000.
- Non-debug kernel, earlier version of this patch with counters
  added: the window was restored in 5 of 5 cool-downs, with the zone
  reading one degree below FALL[0] each time (big cluster 3 times at
  44 °C, mid cluster at 45 °C, little cluster at 40 °C), after 5, 4,
  6, 1 and 7 FALL[0] interrupts that were dropped because the zone was
  still above low. 8 s of load on the two Cortex-X1 cores with the
  trips as shipped raised no FALL[0] interrupt under either governor.
- The same module with FALL[0] left parked, hot trip of the big
  cluster at 50 °C: the window stayed at 44999..70000 while the zone
  cooled to 41 °C.
- Non-debug kernel with CONFIG_THERMAL_NETLINK, user-space thresholds
  at 42.5 and 45 °C on the big cluster, one Cortex-X1 core busy at
  984 MHz, so that the zone levelled off at 45-46 °C, below switch-on
  and not polled: each of 3 cool-downs reported THRESHOLD_DOWN for the
  42.5 °C threshold. With the driver as of
  "thermal/drivers/samsung: acpm-tmu: fix IRQ storm", none of 3 did.

While the zone stays above low, a cooler probe that sits at the FALL[0]
code keeps crossing it. In the threshold test above, this gave 12-16
TMU interrupts per second while the zone was at 44-46 °C, nearly all
of them dropped FALL[0] (1079 of 1090 in a run with counters added),
each costing a temperature read. A polled zone reads its temperature
100 times per second.

Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver GS101")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 127 ++++++++++++++++++++++++++-----------
 1 file changed, 91 insertions(+), 36 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index ff7a07dbd58a..6331bec60b43 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -45,6 +45,7 @@
 /* Threshold 7 throttles the CPUs in hardware, regardless of the INTEN mask. */
 #define ACPM_TMU_HW_TRIP_THRESHOLD	7
 #define ACPM_TMU_INTPEND_RISE0		BIT(0)
+#define ACPM_TMU_INTPEND_FALL0		BIT(16)
 
 enum {
 	P0_INTPEND,
@@ -77,9 +78,11 @@ struct acpm_tmu_sensor {
 	struct acpm_tmu_priv *priv;
 	struct mutex lock; /* protects sensor state */
 	enum thermal_device_mode mode;
-	/* Last requested upper bound, protected by the thermal zone lock */
-	int high;
 	bool enabled;
+	int fall_low; /* -INT_MAX while FALL[0] is parked */
+	/* Last requested window, protected by the thermal zone lock */
+	int low;
+	int high;
 };
 
 struct acpm_tmu_priv {
@@ -239,7 +242,7 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
 static int acpm_tmu_update_thresholds(struct acpm_tmu_sensor *sensor,
 				      u8 thresholds[ACPM_TMU_NUM_THRESHOLDS],
 				      u8 hysteresis[ACPM_TMU_NUM_THRESHOLDS],
-				      u8 inten)
+				      u8 inten, int fall_low)
 {
 	struct acpm_tmu_priv *priv = sensor->priv;
 	struct acpm_handle *handle = priv->handle;
@@ -267,6 +270,8 @@ static int acpm_tmu_update_thresholds(struct acpm_tmu_sensor *sensor,
 	if (!ret)
 		ret = ops->set_interrupt_enable(handle, mbox_chan_id,
 						acpm_sensor_id, inten);
+	if (!ret)
+		sensor->fall_low = fall_low;
 
 	if (was_enabled) {
 		restore_ret = acpm_tmu_op_tz_control(sensor, true);
@@ -280,21 +285,27 @@ static int acpm_tmu_update_thresholds(struct acpm_tmu_sensor *sensor,
 	return ret;
 }
 
-struct acpm_tmu_hot_trip {
+struct acpm_tmu_trips {
 	const struct thermal_trip *updated;
-	int temperature;
-	int hysteresis;
+	int hot_temp;
+	int hot_hyst;
+	int passive_temp;
 };
 
-static int acpm_tmu_get_hot_trip(struct thermal_trip *trip, void *arg)
+static int acpm_tmu_collect_trips(struct thermal_trip *trip, void *arg)
 {
-	struct acpm_tmu_hot_trip *hot = arg;
+	struct acpm_tmu_trips *trips = arg;
 
-	if (trip->type == THERMAL_TRIP_HOT && trip != hot->updated &&
-	    trip->temperature != THERMAL_TEMP_INVALID &&
-	    trip->temperature < hot->temperature) {
-		hot->temperature = trip->temperature;
-		hot->hysteresis = trip->hysteresis;
+	if (trip == trips->updated || trip->temperature == THERMAL_TEMP_INVALID)
+		return 0;
+
+	if (trip->type == THERMAL_TRIP_HOT &&
+	    trip->temperature < trips->hot_temp) {
+		trips->hot_temp = trip->temperature;
+		trips->hot_hyst = trip->hysteresis;
+	} else if (trip->type == THERMAL_TRIP_PASSIVE &&
+		   trip->temperature < trips->passive_temp) {
+		trips->passive_temp = trip->temperature;
 	}
 
 	return 0;
@@ -305,27 +316,33 @@ static int acpm_tmu_program_thresholds(struct thermal_zone_device *tz,
 {
 	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
 	struct device *dev = sensor->priv->dev;
-	struct acpm_tmu_hot_trip hot = { trip, INT_MAX, 0 };
+	struct acpm_tmu_trips trips = { trip, INT_MAX, 0, INT_MAX };
 	u8 thresholds[ACPM_TMU_NUM_THRESHOLDS] = {};
 	u8 hysteresis[ACPM_TMU_NUM_THRESHOLDS] = {};
-	int high = sensor->high;
+	int low = sensor->low, high = sensor->high;
+	int fall_low = -INT_MAX;
 	u8 inten = 0;
 	int ret;
 
 	/* Exclude the trip being updated until the proposed value is considered. */
-	for_each_thermal_trip(tz, acpm_tmu_get_hot_trip, &hot);
-	if (trip && temp != THERMAL_TEMP_INVALID && temp < hot.temperature) {
-		hot.temperature = temp;
-		hot.hysteresis = trip->hysteresis;
+	for_each_thermal_trip(tz, acpm_tmu_collect_trips, &trips);
+	if (trip && temp != THERMAL_TEMP_INVALID) {
+		if (trip->type == THERMAL_TRIP_HOT && temp < trips.hot_temp) {
+			trips.hot_temp = temp;
+			trips.hot_hyst = trip->hysteresis;
+		} else if (trip->type == THERMAL_TRIP_PASSIVE &&
+			   temp < trips.passive_temp) {
+			trips.passive_temp = temp;
+		}
 	}
 
-	if (hot.temperature < INT_MAX) {
-		u8 hot_c = clamp_val(hot.temperature / MILLIDEGREE_PER_DEGREE,
+	if (trips.hot_temp < INT_MAX) {
+		u8 hot_c = clamp_val(trips.hot_temp / MILLIDEGREE_PER_DEGREE,
 				     0, U8_MAX);
 
 		thresholds[ACPM_TMU_HW_TRIP_THRESHOLD] = hot_c;
 		hysteresis[ACPM_TMU_HW_TRIP_THRESHOLD] =
-			clamp_val(hot.hysteresis / MILLIDEGREE_PER_DEGREE,
+			clamp_val(trips.hot_hyst / MILLIDEGREE_PER_DEGREE,
 				  0, hot_c);
 	} else {
 		thresholds[ACPM_TMU_HW_TRIP_THRESHOLD] = U8_MAX;
@@ -333,17 +350,27 @@ static int acpm_tmu_program_thresholds(struct thermal_zone_device *tz,
 
 	/*
 	 * ACPM enables both RISE[i] and FALL[i] per bit in inten, and probes
-	 * fire independently, so cooler probes would trigger FALL at low while
-	 * the zone is above it. Park FALL[0] at its minimum code with
-	 * hysteresis = high; cooling below low relies on polling.
+	 * fire independently, so cooler probes trigger FALL at low while the
+	 * zone is above it. Use FALL[0] while high is at or below the lowest
+	 * passive trip, which covers all times the zone may not be polled.
+	 * Otherwise park it at its minimum code with hysteresis = high.
 	 */
-	if (high < INT_MAX) {
+	if (low >= 0 && high <= trips.passive_temp)
+		fall_low = low;
+
+	if (high < INT_MAX || fall_low > -INT_MAX) {
 		u8 high_c = DIV_ROUND_UP(clamp(high, 0,
 					       U8_MAX * MILLIDEGREE_PER_DEGREE),
 					 MILLIDEGREE_PER_DEGREE);
+		u8 fall_c = 0;
+
+		/* FALL triggers below its threshold: floor(low / 1000) + 1 C */
+		if (fall_low > -INT_MAX)
+			fall_c = min(fall_low / MILLIDEGREE_PER_DEGREE + 1,
+				     high_c);
 
 		thresholds[0] = high_c;
-		hysteresis[0] = high_c;
+		hysteresis[0] = high_c - fall_c;
 		inten = BIT(0);
 	}
 
@@ -351,7 +378,8 @@ static int acpm_tmu_program_thresholds(struct thermal_zone_device *tz,
 	if (ret)
 		return ret;
 
-	ret = acpm_tmu_update_thresholds(sensor, thresholds, hysteresis, inten);
+	ret = acpm_tmu_update_thresholds(sensor, thresholds, hysteresis, inten,
+					 fall_low);
 
 	pm_runtime_put_autosuspend(dev);
 
@@ -362,7 +390,8 @@ static int acpm_tmu_set_trips(struct thermal_zone_device *tz, int low, int high)
 {
 	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
 
-	/* The core remembers high even if programming fails; low relies on polling. */
+	/* The core remembers this window even if programming fails. */
+	sensor->low = low;
 	sensor->high = high;
 
 	return acpm_tmu_program_thresholds(tz, NULL, INT_MAX);
@@ -371,12 +400,13 @@ static int acpm_tmu_set_trips(struct thermal_zone_device *tz, int low, int high)
 static int acpm_tmu_set_trip_temp(struct thermal_zone_device *tz,
 				  const struct thermal_trip *trip, int temp)
 {
-	if (trip->type != THERMAL_TRIP_HOT)
+	if (trip->type == THERMAL_TRIP_HOT) {
+		if (temp != THERMAL_TEMP_INVALID &&
+		    (temp < 0 || temp > U8_MAX * MILLIDEGREE_PER_DEGREE))
+			return -EINVAL;
+	} else if (trip->type != THERMAL_TRIP_PASSIVE) {
 		return 0;
-
-	if (temp != THERMAL_TEMP_INVALID &&
-	    (temp < 0 || temp > U8_MAX * MILLIDEGREE_PER_DEGREE))
-		return -EINVAL;
+	}
 
 	/*
 	 * The core can skip .set_trips() when the window is unchanged and has
@@ -452,6 +482,27 @@ static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 	return pending;
 }
 
+/*
+ * Every probe raises FALL[0] on its own, also while the zone, which reads
+ * as its hottest probe, is still above low.
+ */
+static bool acpm_tmu_below_low(struct acpm_tmu_sensor *sensor)
+{
+	struct acpm_tmu_priv *priv = sensor->priv;
+	const struct acpm_tmu_ops *ops = &priv->handle->ops->tmu;
+	int temp = 0, ret;
+
+	guard(mutex)(&sensor->lock);
+
+	if (sensor->fall_low == -INT_MAX || !sensor->enabled)
+		return false;
+
+	ret = ops->read_temp(priv->handle, priv->mbox_chan_id,
+			     sensor->group->id, &temp);
+
+	return ret || temp * MILLIDEGREE_PER_DEGREE <= sensor->fall_low;
+}
+
 static irqreturn_t acpm_tmu_thread_fn(int irq, void *id)
 {
 	struct acpm_tmu_priv *priv = id;
@@ -478,8 +529,10 @@ static irqreturn_t acpm_tmu_thread_fn(int irq, void *id)
 
 		handled = true;
 
-		/* Ignore BIT(8) (forced enabled by firmware for slot 7) and parked FALL[0]. */
-		if (pending & ACPM_TMU_INTPEND_RISE0)
+		/* Ignore BIT(8) (forced enabled by firmware for slot 7). */
+		if ((pending & ACPM_TMU_INTPEND_RISE0) ||
+		    ((pending & ACPM_TMU_INTPEND_FALL0) &&
+		     acpm_tmu_below_low(sensor)))
 			thermal_zone_device_update(sensor->tzd,
 						   THERMAL_EVENT_UNSPECIFIED);
 	}
@@ -568,6 +621,8 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		mutex_init(&sensor->lock);
 		sensor->group = &data->sensor_groups[i];
 		sensor->priv = priv;
+		sensor->fall_low = -INT_MAX;
+		sensor->low = -INT_MAX;
 		sensor->high = INT_MAX;
 
 		tzd = devm_thermal_of_zone_register(dev, i, sensor,

-- 
2.56.1.915.g69d5ec7298-goog

