Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903823;
	b=IJ9pa8CzPxfOtD/cwo5okJEkPlzcuBQdKX3azPtiXlu1b8ZFgyTJ0JzFPzW/20MFoCwD
	 pDP0cqaKZF7n9p87M4YUSOmZI8hgeEyOGKb/Mt4s8kRKG5RI4nlNDtt6L7FBGENT02Tzm
	 iQPDD/fca7nM8SWUXHk2lon/GOxjqYrS1Vddatjjxa0XfGS5Qz4ei0LT9yxs0MViuXhuK
	 eTMEOFvA9N7Vm5h/JznKu/OyBrKUYTTjZ4wEWarEM4XX9MIZ40rAXeLBJB58eu6I0KpCs
	 c0/ypmimTHIzITSBR/65vXKu4kC1tv7UyCtjPniksj/zgxO8OeNxUGqTA2Ckogjmk9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903823;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=L9ncmBJX+69/gEhyPIsd6w6N7dAmNwKMdXvLOOF8ubw=;
	b=EjGJGwzDR8I6YDkOXY9BIDWCwctwj9allZVwkQgI/r3im+4Hb265qja551OO7h0lR9bl
	 MQwkGh+XlLVRzBrZouLt+g8rwyZSVscF6MrAXjYM3GfNvJoRoy2ReulGzGAWygAgyDkc4
	 3wli/aUH4V+khH54fR9FByhIRIofdbSkIy1PkRJfM3B7dE8cVA+25vLdY2C501FmrLUDk
	 hXkAuPQMhMj91rmP2l5I8n8Ug4kkPcw8DYKieMa0aTCQ8Bksg63DcoiuuSLJzAqpW5iip
	 AplIHmx8ND3pZVcQ4Z95JPEqjklNFqQXgz/z55R2FWuDyCSOCs3cd/yv+QE1C8V4uqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=mjdjHC7q;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kcsJdP6I;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9295F606A6AF;
	Thu, 10 Dec 2026 11:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9295F606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=mjdjHC7q;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kcsJdP6I
Date: Thu, 10 Dec 2026 11:56:59 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903821;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L9ncmBJX+69/gEhyPIsd6w6N7dAmNwKMdXvLOOF8ubw=;
	b=mjdjHC7qyrvbvdK3xORTMvsqe0z/I3jS5C25z7E6QO9kOs+MKnmbzYQoWZYgooH8HFCf5G
	lrNE9ho/Lxn009YoRvJq9JxfixhIFfhRkym7cOv9r2A7g1b2VqEaCeKx/+RvAdaZrAEfWP
	6yryPS2ZCLu7Qhv2c8IxRRJS3HrZlMeNq4ORRDcbRhnL8+PgUSxPzJZPR4JFWu8qjm4Qtb
	bKv+vCmoD1YTEWA4n7LKdIr1kVnmMw9XDQb4ia9rGRR0Z45selJ+lB5HJACSJvxj6gU64L
	IfkvBvI+FQJY+FkgINfyKo8Cgf0PlFV3GReLzGTQfPBXwWRS7qndig1fTEUPtA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903821;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L9ncmBJX+69/gEhyPIsd6w6N7dAmNwKMdXvLOOF8ubw=;
	b=kcsJdP6IhbdiKqqjZwPZgEJa9ajkBPE5w+tOh9/um7Rv8MhkLtERFysT6Yvk280UjFl31/
	QDxIaAmoDYxDw+DQ==
From: "thermal-bot for Patrick Fischer" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/tegra: Avoid SOC_THERM
 calculation overflow on Tegra114
Cc: Patrick Fischer <admin@tsv-stahl-riesa.de>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Svyatoslav Ryhel <clamor95@gmail.com>,
 Mikko Perttunen <mperttunen@nvidia.com>, stable@vger.kernel.org
In-Reply-To:
 <20261128-upstream-soctherm-t114-v2-2-abba0b143037@tsv-stahl-riesa.de>
References:
 <20261128-upstream-soctherm-t114-v2-2-abba0b143037@tsv-stahl-riesa.de>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690381950.2286038.2793089104166002526.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     3847c4c3f58bf4145596cd733e2845635257bd88
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//3847c4c3f58bf4145596cd733e2845635257bd88
Author:        Patrick Fischer <admin@tsv-stahl-riesa.de>
AuthorDate:    Sat, 28 Nov 2026 00:44:39 +01:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 17:46:01 +01:00

thermal/drivers/tegra: Avoid SOC_THERM calculation overflow on Tegra114

The SOC_THERM hardware calculates each sensor temperature in units of
0.5 C as 'THERMA * capture / 2^13 + THERMB'. On Tegra114 the
intermediate product 'THERMA * capture' has to fit into 24 bits; if
not, TEMP_VALID is not set for the sensor.

With the fuse values on the tested devices, this leaves very little
range given the current logic for calculating THERMA and THERMB,
topping out at values below room temperature and 53C depending on
sensor.

Fix the issue by introducing a lower precision mode where THERMA and
THERMB are halved before programming them into the hardware, and
correspondingly doubling the temperature values read from hardware.
TEGRA114_THRESH_GRAIN is also doubled so conversion of temperatures
into hardware threshold values divides by two. This is the same
approach as used by the downstream kernel.

Tested on an NVIDIA Tegra Note 7 (P1640).

Claude Code evaluated the register dumps from the device and wrote this
change from my measurements.

Fixes: 9d522a877b6f ("thermal/drivers/tegra: Add Tegra114 specific SOCTHERM d=
river")
Signed-off-by: Patrick Fischer <admin@tsv-stahl-riesa.de>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Tested-by: Svyatoslav Ryhel <clamor95@gmail.com> # Tegratab (P1988)
Reviewed-by: Mikko Perttunen <mperttunen@nvidia.com>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/22816196.EfDdHjke4D@senjougahara/
Link: https://patch.msgid.link/20261128-upstream-soctherm-t114-v2-2-abba0b143=
037@tsv-stahl-riesa.de
---
 drivers/thermal/tegra/soctherm-fuse.c     | 15 ++++++++++++---
 drivers/thermal/tegra/soctherm.c          | 21 +++++++++++++--------
 drivers/thermal/tegra/soctherm.h          |  6 ++++++
 drivers/thermal/tegra/tegra114-soctherm.c |  4 +++-
 4 files changed, 34 insertions(+), 12 deletions(-)

diff --git a/drivers/thermal/tegra/soctherm-fuse.c b/drivers/thermal/tegra/so=
ctherm-fuse.c
index 2de1d0c..bba5639 100644
--- a/drivers/thermal/tegra/soctherm-fuse.c
+++ b/drivers/thermal/tegra/soctherm-fuse.c
@@ -118,7 +118,7 @@ int tegra_calc_tsensor_calib(const struct tegra_tsensor *=
sensor,
 	u32 val, calib;
 	s32 actual_tsensor_ft, actual_tsensor_cp;
 	s32 delta_sens, delta_temp;
-	s32 mult, div;
+	s32 mult, div, coeff;
 	s16 therma, thermb;
 	s64 temp;
 	int err;
@@ -147,11 +147,20 @@ int tegra_calc_tsensor_calib(const struct tegra_tsensor=
 *sensor,
 		((s64)actual_tsensor_cp * shared->actual_temp_ft);
 	thermb =3D div64_s64_precise(temp, delta_sens);
=20
+	/*
+	 * With lower precision the sensors count in 1 C units, which keeps
+	 * THERMA * capture within the 24 bits the hardware calculates with.
+	 * Halve both coefficients in the final rounding step.
+	 */
+	coeff =3D CALIB_COEFFICIENT;
+	if (shared->lower_precision)
+		coeff *=3D 2;
+
 	temp =3D (s64)therma * sensor->fuse_corr_alpha;
-	therma =3D div64_s64_precise(temp, CALIB_COEFFICIENT);
+	therma =3D div64_s64_precise(temp, coeff);
=20
 	temp =3D (s64)thermb * sensor->fuse_corr_alpha + sensor->fuse_corr_beta;
-	thermb =3D div64_s64_precise(temp, CALIB_COEFFICIENT);
+	thermb =3D div64_s64_precise(temp, coeff);
=20
 	calib =3D ((u16)therma << SENSOR_CONFIG2_THERMA_SHIFT) |
 		((u16)thermb << SENSOR_CONFIG2_THERMB_SHIFT);
diff --git a/drivers/thermal/tegra/soctherm.c b/drivers/thermal/tegra/socther=
m.c
index fa179df..851fd28 100644
--- a/drivers/thermal/tegra/soctherm.c
+++ b/drivers/thermal/tegra/soctherm.c
@@ -413,9 +413,10 @@ static void enable_tsensor(struct tegra_soctherm *tegra,=
 unsigned int i)
  *   TTTTTTTT H______N
  * where T's contain the temperature in Celsius,
  * H denotes an addition of 0.5 Celsius and N denotes negation
- * of the final value.
+ * of the final value. With lower precision all of this is in
+ * units of 2 Celsius.
  */
-static int translate_temp(u16 val)
+static int translate_temp(const struct tegra_soctherm *ts, u16 val)
 {
 	int t;
=20
@@ -424,6 +425,8 @@ static int translate_temp(u16 val)
 		t +=3D 500;
 	if (val & READBACK_NEGATE)
 		t *=3D -1;
+	if (ts->soc->lower_precision)
+		t *=3D 2;
=20
 	return t;
 }
@@ -435,7 +438,7 @@ static int tegra_thermctl_get_temp(struct thermal_zone_de=
vice *tz, int *out_temp
=20
 	val =3D readl(zone->reg);
 	val =3D REG_GET_MASK(val, zone->sg->sensor_temp_mask);
-	*out_temp =3D translate_temp(val);
+	*out_temp =3D translate_temp(zone->ts, val);
=20
 	return 0;
 }
@@ -1287,7 +1290,7 @@ static int regs_show(struct seq_file *s, void *data)
 		state =3D REG_GET_MASK(r, SENSOR_STATUS1_TEMP_VALID_MASK);
 		seq_printf(s, "Temp(%d/", state);
 		state =3D REG_GET_MASK(r, SENSOR_STATUS1_TEMP_MASK);
-		seq_printf(s, "%d) ", translate_temp(state));
+		seq_printf(s, "%d) ", translate_temp(ts, state));
=20
 		r =3D readl(ts->regs + tsensors[i].base + SENSOR_STATUS0);
 		state =3D REG_GET_MASK(r, SENSOR_STATUS0_VALID_MASK);
@@ -1325,14 +1328,14 @@ static int regs_show(struct seq_file *s, void *data)
=20
 	r =3D readl(ts->regs + SENSOR_TEMP1);
 	state =3D REG_GET_MASK(r, SENSOR_TEMP1_CPU_TEMP_MASK);
-	seq_printf(s, "Temperatures: CPU(%d) ", translate_temp(state));
+	seq_printf(s, "Temperatures: CPU(%d) ", translate_temp(ts, state));
 	state =3D REG_GET_MASK(r, SENSOR_TEMP1_GPU_TEMP_MASK);
-	seq_printf(s, " GPU(%d) ", translate_temp(state));
+	seq_printf(s, " GPU(%d) ", translate_temp(ts, state));
 	r =3D readl(ts->regs + SENSOR_TEMP2);
 	state =3D REG_GET_MASK(r, SENSOR_TEMP2_PLLX_TEMP_MASK);
-	seq_printf(s, " PLLX(%d) ", translate_temp(state));
+	seq_printf(s, " PLLX(%d) ", translate_temp(ts, state));
 	state =3D REG_GET_MASK(r, SENSOR_TEMP2_MEM_TEMP_MASK);
-	seq_printf(s, " MEM(%d)\n", translate_temp(state));
+	seq_printf(s, " MEM(%d)\n", translate_temp(ts, state));
=20
 	for (i =3D 0; i < ts->soc->num_ttgs; i++) {
 		seq_printf(s, "%s:\n", ttgs[i]->name);
@@ -2157,6 +2160,8 @@ static int tegra_soctherm_probe(struct platform_device =
*pdev)
 	if (err)
 		return err;
=20
+	shared_calib.lower_precision =3D soc->lower_precision;
+
 	/* calculate tsensor calibration data */
 	for (i =3D 0; i < soc->num_tsensors; ++i) {
 		err =3D tegra_calc_tsensor_calib(&soc->tsensors[i],
diff --git a/drivers/thermal/tegra/soctherm.h b/drivers/thermal/tegra/socther=
m.h
index aa4af92..67d4ca1 100644
--- a/drivers/thermal/tegra/soctherm.h
+++ b/drivers/thermal/tegra/soctherm.h
@@ -122,6 +122,7 @@ struct tegra_soctherm_fuse {
 struct tsensor_shared_calib {
 	u32 base_cp, base_ft;
 	u32 actual_temp_cp, actual_temp_ft;
+	bool lower_precision;
 };
=20
 struct tegra_soctherm_soc {
@@ -133,6 +134,11 @@ struct tegra_soctherm_soc {
 	const int thresh_grain;
 	const unsigned int bptt;
 	const bool use_ccroc;
+	/*
+	 * Sensors count in 1 C instead of 0.5 C units: the readback and
+	 * the thresholds are in 2 C steps then.
+	 */
+	const bool lower_precision;
 	struct tsensor_group_thermtrips *thermtrips;
 };
=20
diff --git a/drivers/thermal/tegra/tegra114-soctherm.c b/drivers/thermal/tegr=
a/tegra114-soctherm.c
index 688104f..0a30103 100644
--- a/drivers/thermal/tegra/tegra114-soctherm.c
+++ b/drivers/thermal/tegra/tegra114-soctherm.c
@@ -23,7 +23,8 @@
 #define TEGRA114_THERMCTL_LVL0_UP_THRESH_MASK	(0xff << 17)
 #define TEGRA114_THERMCTL_LVL0_DN_THRESH_MASK	(0xff << 9)
=20
-#define TEGRA114_THRESH_GRAIN			1000
+/* thresholds are in 2 C steps because of the lower precision */
+#define TEGRA114_THRESH_GRAIN			2000
 #define TEGRA114_BPTT				8
=20
 static const struct tegra_tsensor_configuration tegra114_tsensor_config =3D {
@@ -206,4 +207,5 @@ const struct tegra_soctherm_soc tegra114_soctherm =3D {
 	.thresh_grain =3D TEGRA114_THRESH_GRAIN,
 	.bptt =3D TEGRA114_BPTT,
 	.use_ccroc =3D false,
+	.lower_precision =3D true,
 };
