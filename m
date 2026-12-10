Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903836;
	b=QNJw9u6n3hiV9vC+wSlkFeSg+yHl7TPE0weB0LsVjkl/2Q16f7ydk0tXvtzZLBCxv1Q6
	 C+Wk0IyWVWm8+E02eenjm4vO/+E7hEEr0flmUTEEMCSiL1e2r3aTQJkkTPe6/5+Fhx1L/
	 4F1YG3+AkmSfz5qKk4zqH6reLPKj4DebTsdDecSqaaEhiekDpJh8L8EPJJNvriD+jbFD7
	 E3b8GcO2qcVomLWQ4kU6VZO66bmrTl4M5xFDuzr6QurNNgFC0G83wpTj1Cfg/M0rh2cVi
	 RMTKSkG21DEHRHl+/G0paIGm++UQNcw0rsoD5TLhOJUwKRcwx0C1zQW/Mrd/FiOZsLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903836;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=uWuvEwalCxu1lYZTdExlRfLMxy3/kFctNtgLaVJ29sE=;
	b=2T51rRaK0D/Kf0oypg4X4tjRhI7QOO7rTIVZBpBhd6DNaa3By5XVNwUohg0f+bVDfgfb
	 f85i8nnKX0vzxpfT0f4IF2t7jNgVcADh4N2dlhvROMfpta+ecBWkfxuF4HknN/BV7aE2x
	 UJUXBD+7J5Nz8dJz05zibF8rVRp9mc3lFBDia0I4yf9Fj4MQ8Skpk50EsT0aEkYTq77VY
	 hBrY1Qk1wTX6TGVL4g6XJYYV4VX1OzfC9C0V5DvYIB8cJDK7Oc7KE+gT80+JR88WX5Af4
	 J/uz+XuiOiSUzJJs4wTpb9tWmc6hnb+AklpPrdzo0d1vn671PhpikLhQGsW80CsQenQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=kHVjsYYY;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PUt7O1Hr;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B13E606A33E
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B13E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=kHVjsYYY;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PUt7O1Hr
Date: Thu, 10 Dec 2026 11:57:12 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903833;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uWuvEwalCxu1lYZTdExlRfLMxy3/kFctNtgLaVJ29sE=;
	b=kHVjsYYY8uuubi8be1FPHbKdRUr5F1o5fBtPJCKn9dl/4r0ZSWf3KbYCPAm3VU7z5d3CO+
	DN9HYKHWFL57kE8No1J6eMc658zWFrjRs4Ken8lqadrdyyYIIzsREUX0u08tDjLItGc1xU
	B4YT309J+PUckhq+ebLUvgIuiQz+4UmHICKcLa1FWIdl3qy8dxXTM69C7s//cLkgxHt/Q1
	qauHLGMkKno79qXKtaIAM3+FNxw0VN6TO2H9Xno7RwQ5RV/i3enWP9yw3YsVD2pEOlnsqd
	1TyMJ663wz7iuGFcDGAlgL3husrozt5osw3+7ME98u2YV9hCwU9h23kZ/xY9wg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903833;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uWuvEwalCxu1lYZTdExlRfLMxy3/kFctNtgLaVJ29sE=;
	b=PUt7O1Hr06koqSSurkYYfyCWRd7dg6onHAt/Wh8KviNIalLWA4q9DO0z+iguKfSKT5Nj2H
	Sn84sjk7GXjUvWCg==
From: "thermal-bot for Ilia Snezhkov" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/mediatek/lvts:
 Recompute shared trips and mask first
Cc: Ilia Snezhkov <iasnezhkov@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261203021956.43607-5-iasnezhkov@gmail.com>
References: <20261203021956.43607-5-iasnezhkov@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690383228.2286038.18430682869958342660.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     d3e21d881ff25a2a0a6d7f446a9e6d2c1613acda
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//d3e21d881ff25a2a0a6d7f446a9e6d2c1613acda
Author:        Ilia Snezhkov <iasnezhkov@gmail.com>
AuthorDate:    Thu, 03 Dec 2026 02:20:00=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 16:39:38 +01:00

thermal/drivers/mediatek/lvts: Recompute shared trips and mask first

Multi-sensor threshold management in lvts_set_trips() has four issues:

1. lvts_should_update_thresh() compares `high > lvts_ctrl->high_thresh`
   without excluding INT_MAX (no upper trip). When any sensor on a
   controller has no active upper trip, INT_MAX wins the comparison,
   overwrites lvts_ctrl->high_thresh with INT_MAX, passes INT_MAX to
   lvts_temp_to_raw(), and leaves sibling sensors with finite trips
   masked while high_offset_inten stays enabled for the INT_MAX sensor.

2. When the sensor currently holding lvts_ctrl->high_thresh cools down
   to a lower high threshold, lvts_should_update_thresh() sees no
   sensor matching the old threshold and installs the cooling sensor's
   threshold instead of scanning siblings for the next highest finite
   threshold, leaving hotter siblings masked.

3. lvts_update_irq_mask() requires both low_thresh and high_thresh to
   match simultaneously, masking the high-offset interrupt of sibling
   sensors that share the same high_thresh with a different low_thresh.

4. lvts_set_trips() enables bits in LVTS_MONINT via
   lvts_update_irq_mask() before writing LVTS_OFFSETL and LVTS_OFFSETH,
   exposing a window where interrupts are enabled against stale
   threshold registers.

Replace lvts_should_update_thresh() with lvts_recompute_thresh(), which
selects the highest finite high threshold across valid sensors (breaking
ties by highest low threshold so upward trips remain armed on cooler
siblings, and falling back to the highest finite low threshold only when
no sensor has a finite upper trip). Match low and high interrupt masks
independently, skip converting new_high =3D=3D INT_MAX (leaving
LVTS_OFFSETH untouched with high_offset_inten masked), and mask all
offset interrupts before updating LVTS_OFFSETL and LVTS_OFFSETH.

Fixes: 2bba1acf7a4c ("thermal/drivers/mediatek/lvts_thermal: Manage threshold=
 between sensors")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261203021956.43607-5-iasnezhkov@gmail.com
---
 drivers/thermal/mediatek/lvts_thermal.c | 200 ++++++++++++++---------
 1 file changed, 128 insertions(+), 72 deletions(-)

diff --git a/drivers/thermal/mediatek/lvts_thermal.c b/drivers/thermal/mediat=
ek/lvts_thermal.c
index aaadc00..7b4ede8 100644
--- a/drivers/thermal/mediatek/lvts_thermal.c
+++ b/drivers/thermal/mediatek/lvts_thermal.c
@@ -385,61 +385,108 @@ static int lvts_get_temp(struct thermal_zone_device *t=
z, int *temp)
 	return 0;
 }
=20
+static const u32 lvts_high_offset_inten_masks[] =3D {
+	LVTS_MONINT_OFFSET_HIGH_INTEN_SENSOR0,
+	LVTS_MONINT_OFFSET_HIGH_INTEN_SENSOR1,
+	LVTS_MONINT_OFFSET_HIGH_INTEN_SENSOR2,
+	LVTS_MONINT_OFFSET_HIGH_INTEN_SENSOR3,
+};
+
+static const u32 lvts_low_offset_inten_masks[] =3D {
+	LVTS_MONINT_OFFSET_LOW_INTEN_SENSOR0,
+	LVTS_MONINT_OFFSET_LOW_INTEN_SENSOR1,
+	LVTS_MONINT_OFFSET_LOW_INTEN_SENSOR2,
+	LVTS_MONINT_OFFSET_LOW_INTEN_SENSOR3,
+};
+
+static void lvts_mask_offset_irqs(struct lvts_ctrl *lvts_ctrl)
+{
+	u32 value;
+	int i;
+
+	value =3D readl(LVTS_MONINT(lvts_ctrl->base));
+	lvts_for_each_valid_sensor(i, lvts_ctrl)
+		value &=3D ~(lvts_low_offset_inten_masks[i] |
+			   lvts_high_offset_inten_masks[i]);
+	writel(value, LVTS_MONINT(lvts_ctrl->base));
+}
+
 static void lvts_update_irq_mask(struct lvts_ctrl *lvts_ctrl)
 {
-	static const u32 high_offset_inten_masks[] =3D {
-		LVTS_MONINT_OFFSET_HIGH_INTEN_SENSOR0,
-		LVTS_MONINT_OFFSET_HIGH_INTEN_SENSOR1,
-		LVTS_MONINT_OFFSET_HIGH_INTEN_SENSOR2,
-		LVTS_MONINT_OFFSET_HIGH_INTEN_SENSOR3,
-	};
-	static const u32 low_offset_inten_masks[] =3D {
-		LVTS_MONINT_OFFSET_LOW_INTEN_SENSOR0,
-		LVTS_MONINT_OFFSET_LOW_INTEN_SENSOR1,
-		LVTS_MONINT_OFFSET_LOW_INTEN_SENSOR2,
-		LVTS_MONINT_OFFSET_LOW_INTEN_SENSOR3,
-	};
-	u32 value =3D 0;
+	bool low_valid =3D lvts_ctrl->low_thresh !=3D -INT_MAX &&
+			 lvts_ctrl->low_thresh !=3D INT_MIN;
+	bool high_valid =3D lvts_ctrl->high_thresh !=3D INT_MAX &&
+			  lvts_ctrl->high_thresh !=3D INT_MIN;
+	u32 value;
 	int i;
=20
 	value =3D readl(LVTS_MONINT(lvts_ctrl->base));
=20
 	lvts_for_each_valid_sensor(i, lvts_ctrl) {
-		if (lvts_ctrl->sensors[i].high_thresh =3D=3D lvts_ctrl->high_thresh
-		    && lvts_ctrl->sensors[i].low_thresh =3D=3D lvts_ctrl->low_thresh) {
-			/*
-			 * The minimum threshold needs to be configured in the
-			 * OFFSETL register to get working interrupts, but we
-			 * don't actually want to generate interrupts when
-			 * crossing it.
-			 */
-			if (lvts_ctrl->low_thresh =3D=3D -INT_MAX) {
-				value &=3D ~low_offset_inten_masks[i];
-				value |=3D high_offset_inten_masks[i];
-			} else {
-				value |=3D low_offset_inten_masks[i] | high_offset_inten_masks[i];
-			}
-		} else {
-			value &=3D ~(low_offset_inten_masks[i] | high_offset_inten_masks[i]);
-		}
+		/*
+		 * The minimum threshold needs to be configured in the
+		 * OFFSETL register to get working interrupts, but we
+		 * don't actually want to generate interrupts when
+		 * crossing it.
+		 */
+		if (low_valid &&
+		    lvts_ctrl->sensors[i].low_thresh =3D=3D lvts_ctrl->low_thresh)
+			value |=3D lvts_low_offset_inten_masks[i];
+		else
+			value &=3D ~lvts_low_offset_inten_masks[i];
+
+		if (high_valid &&
+		    lvts_ctrl->sensors[i].high_thresh =3D=3D lvts_ctrl->high_thresh)
+			value |=3D lvts_high_offset_inten_masks[i];
+		else
+			value &=3D ~lvts_high_offset_inten_masks[i];
 	}
=20
 	writel(value, LVTS_MONINT(lvts_ctrl->base));
 }
=20
-static bool lvts_should_update_thresh(struct lvts_ctrl *lvts_ctrl, int high)
+static void lvts_recompute_thresh(struct lvts_ctrl *lvts_ctrl,
+				  int *low, int *high)
 {
+	bool has_high =3D false;
+	bool has_low =3D false;
+	int best_high =3D INT_MIN;
+	int best_high_low =3D -INT_MAX;
+	int best_low =3D -INT_MAX;
 	int i;
=20
-	if (high > lvts_ctrl->high_thresh)
-		return true;
+	lvts_for_each_valid_sensor(i, lvts_ctrl) {
+		int s_low =3D lvts_ctrl->sensors[i].low_thresh;
+		int s_high =3D lvts_ctrl->sensors[i].high_thresh;
=20
-	lvts_for_each_valid_sensor(i, lvts_ctrl)
-		if (lvts_ctrl->sensors[i].high_thresh =3D=3D lvts_ctrl->high_thresh
-		    && lvts_ctrl->sensors[i].low_thresh =3D=3D lvts_ctrl->low_thresh)
-			return false;
+		if (s_high =3D=3D INT_MIN && s_low =3D=3D INT_MIN)
+			continue;
+
+		if (s_high !=3D INT_MAX && s_high !=3D INT_MIN) {
+			if (!has_high || s_high > best_high ||
+			    (s_high =3D=3D best_high && s_low > best_high_low)) {
+				has_high =3D true;
+				best_high =3D s_high;
+				best_high_low =3D s_low;
+			}
+		} else if (s_low !=3D -INT_MAX && s_low !=3D INT_MIN) {
+			if (!has_low || s_low > best_low) {
+				has_low =3D true;
+				best_low =3D s_low;
+			}
+		}
+	}
=20
-	return true;
+	if (has_high) {
+		*low =3D best_high_low;
+		*high =3D best_high;
+	} else if (has_low) {
+		*low =3D best_low;
+		*high =3D INT_MAX;
+	} else {
+		*low =3D -INT_MAX;
+		*high =3D INT_MAX;
+	}
 }
=20
 static int lvts_set_trips(struct thermal_zone_device *tz, int low, int high)
@@ -449,51 +496,60 @@ static int lvts_set_trips(struct thermal_zone_device *t=
z, int low, int high)
 						   sensors[lvts_sensor->id]);
 	const struct lvts_data *lvts_data =3D lvts_ctrl->lvts_data;
 	void __iomem *base =3D lvts_sensor->base;
-	u32 raw_low =3D lvts_temp_to_raw(low !=3D -INT_MAX ? low : LVTS_MINIMUM_THR=
ESHOLD,
-				       lvts_data);
-	u32 raw_high =3D lvts_temp_to_raw(high, lvts_data);
 	bool should_update_thresh;
+	int new_low, new_high;
=20
 	guard(spinlock)(&lvts_ctrl->lock);
=20
 	lvts_sensor->low_thresh =3D low;
 	lvts_sensor->high_thresh =3D high;
=20
-	should_update_thresh =3D lvts_should_update_thresh(lvts_ctrl, high);
+	lvts_recompute_thresh(lvts_ctrl, &new_low, &new_high);
+	should_update_thresh =3D new_low !=3D lvts_ctrl->low_thresh ||
+			       new_high !=3D lvts_ctrl->high_thresh;
+
 	if (should_update_thresh) {
-		lvts_ctrl->high_thresh =3D high;
-		lvts_ctrl->low_thresh =3D low;
-	}
-	lvts_update_irq_mask(lvts_ctrl);
+		u32 raw_low =3D lvts_temp_to_raw(new_low !=3D -INT_MAX ? new_low :
+					       LVTS_MINIMUM_THRESHOLD,
+					       lvts_data);
=20
-	if (!should_update_thresh)
-		return 0;
+		lvts_mask_offset_irqs(lvts_ctrl);
=20
-	/*
-	 * Low offset temperature threshold
-	 *
-	 * LVTS_OFFSETL
-	 *
-	 * Bits:
-	 *
-	 * 14-0 : Raw temperature for threshold
-	 */
-	pr_debug("%s: Setting low limit temperature interrupt: %d\n",
-		 thermal_zone_device_type(tz), low);
-	writel(raw_low, LVTS_OFFSETL(base));
+		lvts_ctrl->low_thresh =3D new_low;
+		lvts_ctrl->high_thresh =3D new_high;
=20
-	/*
-	 * High offset temperature threshold
-	 *
-	 * LVTS_OFFSETH
-	 *
-	 * Bits:
-	 *
-	 * 14-0 : Raw temperature for threshold
-	 */
-	pr_debug("%s: Setting high limit temperature interrupt: %d\n",
-		 thermal_zone_device_type(tz), high);
-	writel(raw_high, LVTS_OFFSETH(base));
+		/*
+		 * Low offset temperature threshold
+		 *
+		 * LVTS_OFFSETL
+		 *
+		 * Bits:
+		 *
+		 * 14-0 : Raw temperature for threshold
+		 */
+		pr_debug("%s: Setting low limit temperature interrupt: %d\n",
+			 thermal_zone_device_type(tz), new_low);
+		writel(raw_low, LVTS_OFFSETL(base));
+
+		if (new_high !=3D INT_MAX) {
+			u32 raw_high =3D lvts_temp_to_raw(new_high, lvts_data);
+
+			/*
+			 * High offset temperature threshold
+			 *
+			 * LVTS_OFFSETH
+			 *
+			 * Bits:
+			 *
+			 * 14-0 : Raw temperature for threshold
+			 */
+			pr_debug("%s: Setting high limit temperature interrupt: %d\n",
+				 thermal_zone_device_type(tz), new_high);
+			writel(raw_high, LVTS_OFFSETH(base));
+		}
+	}
+
+	lvts_update_irq_mask(lvts_ctrl);
=20
 	return 0;
 }
