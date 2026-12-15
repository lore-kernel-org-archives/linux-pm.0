Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339457;
	b=kW0mLGbbU+VTJr0SfC/iP6VRp2i75kVXdnM3H4e+hSPpNgEIK4hVJuvmK7XMzVCTbYp8
	 TyDL/5hMnb4lmrNaJ6RJsp3rwaJz6SJp7UBUpzQ+ls4klFcbrUBxP2vBHGn/65M4rcX4+
	 nZ12u8Rw5K3OP/DxWzWbWqaw69dzScJtLxIhlMofHSd/OqsTRIxziuciKphCNdnMgpKpO
	 IxwRngxenVaybiSO87E9yzuuyrU7KM1zV4NnZdsQaENgT1+5VYSWVvEeyeZJuGBu/MgW4
	 aHF5xVPuNkuJwQvWQkJd8/kO/Z8X81UrEsB7XWn/zypRYROlEL/hccls+L1drKg6oSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NFx9cnDh0rtBor+k64MUxX6l13LKwT0wjGHp3Wuq9Bo=;
	b=duLKZx53Si6MgdOZmPnJdKdtZFHiZN+wv4DusNOGc3uWQ2j5eNK7PKDGFSS0wxVAIcdb
	 w2k+40Nrw2FRnPvviObJ+Ei/IO99bfrDD1ZjU6OO/1fKjAAq05zRH6EURJzKwVTYnDo1L
	 SciPgxAziyJYxnB+ndfpLo6uRli+YcIxgOuIwgvl4Iw1hknskUjTkFlOT88XHRCuDZHza
	 EilRe3itKjkzBS87AfElV3bxhRNw1rp1hOUnCUDQnaxkOsCjS27HOKacwXeG+2buy2Xhe
	 8UeZ/6qCW73Tq4CRnbMwHDvNVNVIutHBEwdl0HSDL5XfdUuLNX0U0vRVQyuy3fSKXkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jjQb0OoN;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FDCD606A32F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FDCD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jjQb0OoN
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso757422a12.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 04:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339455; x=1797944255; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NFx9cnDh0rtBor+k64MUxX6l13LKwT0wjGHp3Wuq9Bo=;
        b=jjQb0OoNVRzxptawpnbpDTynN2sWNVljNdGK0DrsQTZqjp/ycyUew7yMUw9n76MNO5
         IoH7IynxMnsjQfr4tzqaAKEiIrYzXzf7E58LrRUtelejejVla7ebanfSU4BjQqLiW8bQ
         JneC63yYnbJke8W6urJIbuABM1DBgi1lgr8CzmdajNFzqwGXy6fG7y6RZQYPJSe6QAfL
         Vs+z7RFJy9jS1tuNGDds5EMgS8q2mbjQorPaw64CmRZfAjgfaHO4XQ+pMhBoeU5+S+hN
         dQGZkIgSBtYuMsvOnQnkI78P5AZoyoiUIyYRrz99kOA17PwLYEUV5/CQLGasqh77hFzr
         KwUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339455; x=1797944255;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NFx9cnDh0rtBor+k64MUxX6l13LKwT0wjGHp3Wuq9Bo=;
        b=lkQwRtDKM41tcZzL0YJUNgN3tYg6fsiYnYh0nGvBRP1PoI8eYU5fwqEckyysY0xwP6
         kDZp+A2Hn1DoWBlta7HvbFKieZBAv/kYLF6mp+tYxwyPFtNJQ/c7WWb3gqEc3taJ3kT3
         tG5e4BmIQlkwWGd9tFzCKunYzQJo64a75adAse6ktkk/ogcZrI7dSIILb8f9AC8sq1eO
         PLEZUyFMrUQHSStd6ukGioYK2tN/Q0gwsk0mGr00yrT3yUwqGqBVyR5K43jJl5Xudjp8
         k+X8hcfLaKscQ8xuCyKPqbZtjtldgyZroXYHQ1FDQ5mBEDPOytAdAWMDMTDb66daN4Hd
         38UA==
X-Forwarded-Encrypted: i=1; AL+hErGBtT0EjGrAdorGKqwtPqRO0KN/aedLnkVKtEHljpOs1ud68a+gFxPMVUVMiv4dFA1VGuw/6ss6Qw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGW/uWHPbaxtuYcQWfAjWoaunrS2r2ArjsmDVzaoKl2eGtG3RTE
	rDCXNvmcMR49jtG8MFLqyDwjccxa12ZExCXexD9ojefh4JLMxyZbxBdwcjGsuZJw7MQ=
X-Gm-Gg: AZFdTZfyB+43bIdvjRKMnqxcPJMHTtYlOXLznrc8jSOAek2PSIR9gtsSPU9vYBWZnzp
	Kq/d9UWDi4pKwSLigh/GKhjBuZN+mQwkLRFtVBdR6Npn6u7+dz5DsoazgmGlAEoY7ENNHUsr4Bq
	ch7FqE76FRnrtndsWY8/DQv6Oo+XbsaYFsAbyo8tF+acTa3cGED7h6iVbDmxyGUxwxp+RYrRkI4
	0YNEDTfng/sdBPcM9REKDPKgEO63+RcTj3Rp7VWR47o8jQB3nudgassU/mJivBNAvmQdqXMsFIR
	J7AG/v6muOTn7pL4iK4CdrOEhNfIOAxAg/adbP0t3+9beNWkfN6cskbhUg+mtZs3IQCue7pncJV
	x0aYaA3B3VGYd6nrwcs/4IDzFG07tMV4Ff42KXVDFweynss/d2QoSbi3B+ryXvVh0P3Y2M+weNK
	KtZ74DLdIZYk10RiMMK6IsjpGsgCTfWthzxjs1THys5BcaAgYOeA8jTHuMauVSixUiYZMALKfA2
	39l5HTPCJVGteOMZhHxZ8i7GXprCbXxU4/DteTKwFvJatEcy/uuZmquLjW9VcVlCdO8mDEZz/Mf
	X66LU2dwNgtgkNKBeykH7xxAx6Cb7UonQ2ryW/A/2D6mf3tXP5SvVsphFjfLe9/FijEi05Y6X49
	qvt2vRRxrOso1TdtlJjo45cpsOuDqt0nfAku9MQQ=
X-Received: by 2002:a05:6402:234a:b0:6c5:fa3:fa09 with SMTP id 4fb4d7f45d1cf-6c50fa47958mr4900491a12.10.1797339455522;
        Tue, 15 Dec 2026 04:57:35 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:35 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:32 +0000
Subject: [PATCH v4 7/7] thermal/drivers/samsung: acpm-tmu: honour low if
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
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-7-46402d9fa4d8@linaro.org>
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

.set_trips() ignores low, so a zone that is not polled never tells the
thermal core that it left its trip window at the lower end. With
polling-delay = <0>, as in gs101-tmu.dtsi, a zone is only polled while
a passive trip is crossed. A hot trip that is moved below the lowest
passive trip via sysfs, or a user-space threshold below switch-on,
therefore stays crossed after the zone cools down.

FALL[0] cannot simply follow low all the time: every probe of a sensor
group raises it on its own, while the zone reads as the hottest probe,
so cooler probes interrupt while the zone is still above low.

Arm FALL[0] only if low >= 0 and the zone is not polled
(next.unpolled = !thermal_zone_is_polled(tz)). Store fall_low inside
struct acpm_tmu_hw_state (-INT_MAX while parked) so the rollback path in
acpm_tmu_update_thresholds() keeps it synchronized with the programmed
hysteresis. Keep FALL[0] parked otherwise, which leaves behaviour under
load unchanged.

In acpm_tmu_handle_irq(), extend the existing read_temp() check on
unpolled zones (under the same sensor->lock acquisition that clears the
pending bits) to also check temp <= sensor->hw.fall_low. This filters
out per-probe FALL[0] interrupts while the zone stays above low, and
catches any window exit cleared alongside another pending bit.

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

Pixel 6 checks (next-20261208):

- Debug kernel (KASAN, lockdep; debug_locks: 1, splats=0), big cluster
  with hot trip at 69 °C and passive raised to 88 °C, three load pulses:
  all 3 cycles crossed up at 69 °C and caught cooling at 63 °C (low:
  63999) via FALL[0], alternating window bounds between 63999..88000 and
  below 69000. Raising passive above [low, high] while both were crossed
  with [63999, 90000] unchanged also re-invoked .set_trips(), armed
  FALL[0], and caught cooling below 64 °C.
- Non-debug kernel (CONFIG_THERMAL_NETLINK=y), user-space thresholds at
  52.5 and 55 °C on the big cluster (idle 49 °C): all 3 of 3 cool-downs
  exited switch-on (unpolled below 68 °C) and reported THRESHOLD_DOWN
  for 52.5 °C (prev=55000 temp=52000).
- Non-debug 250 ms split run: 8 s dual-X1 (2-21 IRQs step_wise, 28
  power_allocator) and 60 s all-core (35-65 IRQs step_wise) match
  "thermal/drivers/samsung: acpm-tmu: fix IRQ storm" because FALL[0]
  stays parked above switch-on.
- Earlier next-20261202 draft with counters added: 5 of 5 cool-downs
  restored the window 1 K below FALL[0], and user-space thresholds gave
  12-16 TMU interrupts/s while the zone stayed at 44-46 °C (1079 of
  1090 were dropped FALL[0]), each costing one READ_TEMP.

Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver GS101")
Cc: stable+noautosel@kernel.org # depends on acpm-tmu IRQ storm fix and core API
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 46 ++++++++++++++++++++++++--------------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index 8930c09929ec..28a3b0f82805 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -77,6 +77,7 @@ struct acpm_tmu_hw_state {
 	u8 hysteresis[ACPM_TMU_NUM_THRESHOLDS];
 	u8 inten;
 	int rise_high;
+	int fall_low; /* -INT_MAX while FALL[0] is parked */
 	bool unpolled;
 };
 
@@ -285,6 +286,7 @@ static void acpm_tmu_reset_hw_state(struct acpm_tmu_sensor *sensor)
 	sensor->has_hw_state = false;
 	sensor->hw = (struct acpm_tmu_hw_state){
 		.rise_high = INT_MAX,
+		.fall_low = -INT_MAX,
 	};
 }
 
@@ -494,9 +496,10 @@ static int acpm_tmu_program_thresholds(struct thermal_zone_device *tz,
 	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
 	struct device *dev = sensor->priv->dev;
 	struct acpm_tmu_trips trips = { trip, INT_MAX, 0 };
-	int high = sensor->high;
+	int low = sensor->low, high = sensor->high;
 	struct acpm_tmu_hw_state next = {
 		.rise_high = high,
+		.fall_low = -INT_MAX,
 	};
 	int ret;
 
@@ -522,23 +525,28 @@ static int acpm_tmu_program_thresholds(struct thermal_zone_device *tz,
 
 	/*
 	 * ACPM enables both RISE[i] and FALL[i] per bit in inten, and probes
-	 * fire independently. Track whether the core is polling so IRQ
-	 * handling knows when BIT(8) may have masked a cleared RISE[0].
+	 * fire independently, so cooler probes trigger FALL at low while the
+	 * zone is above it. Use FALL[0] while the zone is not polled;
+	 * otherwise park it at its minimum code with hysteresis = high.
 	 */
 	next.unpolled = !thermal_zone_is_polled(tz);
 
-	/*
-	 * Park FALL[0] at its minimum code (threshold - hysteresis = 0) so
-	 * cooler probes do not raise falling interrupts inside the window; the
-	 * core detects cooling via passive polling.
-	 */
-	if (high < INT_MAX) {
+	if (low >= 0 && next.unpolled)
+		next.fall_low = low;
+
+	if (high < INT_MAX || next.fall_low > -INT_MAX) {
 		u8 high_c = DIV_ROUND_UP(clamp(high, 0,
 					       U8_MAX * MILLIDEGREE_PER_DEGREE),
 					 MILLIDEGREE_PER_DEGREE);
+		u8 fall_c = 0;
+
+		/* FALL triggers below its threshold: floor(low / 1000) + 1 C */
+		if (next.fall_low > -INT_MAX)
+			fall_c = min(next.fall_low / MILLIDEGREE_PER_DEGREE + 1,
+				     high_c);
 
 		next.thresholds[0] = high_c;
-		next.hysteresis[0] = high_c;
+		next.hysteresis[0] = high_c - fall_c;
 		next.inten = BIT(0);
 	}
 
@@ -673,18 +681,21 @@ static bool acpm_tmu_handle_irq(struct acpm_tmu_sensor *sensor, bool *notify)
 	}
 
 	/*
-	 * Ignore BIT(8) (forced enabled by firmware for slot 7) and parked
-	 * FALL[0]. clear_tz_irq() clears every pending bit of the group,
-	 * including any crossing latched after the regmap_field_read() loop,
-	 * so on an unpolled zone check the temperature to catch a cleared
-	 * RISE[0].
+	 * BIT(8) (forced enabled by firmware for slot 7) and FALL[0] land
+	 * here. Every probe raises FALL[0] on its own, also while the zone is
+	 * still above low; and clear_tz_irq() clears every pending bit of the
+	 * group, including crossings latched after the regmap_field_read()
+	 * loop. On an unpolled zone, read the temperature to filter FALL[0]
+	 * and catch any cleared crossing.
 	 */
 	if (sensor->enabled && sensor->hw.unpolled &&
-	    sensor->hw.rise_high < INT_MAX) {
+	    (sensor->hw.rise_high < INT_MAX ||
+	     sensor->hw.fall_low > -INT_MAX)) {
 		ret = ops->read_temp(priv->handle, priv->mbox_chan_id,
 				     sensor->group->id, &temp);
 		*notify = ret ||
-			  temp * MILLIDEGREE_PER_DEGREE >= sensor->hw.rise_high;
+			  temp * MILLIDEGREE_PER_DEGREE >= sensor->hw.rise_high ||
+			  temp * MILLIDEGREE_PER_DEGREE <= sensor->hw.fall_low;
 	}
 
 	return true;
@@ -802,6 +813,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		sensor->group = &data->sensor_groups[i];
 		sensor->priv = priv;
 		sensor->hw.rise_high = INT_MAX;
+		sensor->hw.fall_low = -INT_MAX;
 		sensor->low = -INT_MAX;
 		sensor->high = INT_MAX;
 		sensor->temp = THERMAL_TEMP_INVALID;

-- 
2.56.1.987.g2ec0ab4260-goog

