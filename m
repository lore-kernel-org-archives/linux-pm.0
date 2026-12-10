Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903842;
	b=ajRDZ9uHHoN4aphJrR4P2L4axlascmMhXnZbiHUJC32t1vo/VqY42m3fo4+L5gga+/9t
	 +lRuxM8E0V/KITZcQ2rGFg/svDbcg/gOYP3NvrIGwlPhzGV1BysF8PZq0/6zX0Vd/naJn
	 IwZEeutEUkRwqcLrBj8tKZZnVKPko5az+a3ZYjRb9VeG5I8eO48JYHF2a4vbbfX4zkpSp
	 Grn6g73p75sY+8MyxWfEm/b1Xu6DXCrZp761ZUgJ2GZlsEZEy/PTtjmF43gPWzuDd1p4M
	 plfJtQp5O1PTtAa3NVr8QZ9fpjij2CxdLTPxncSTet9dADgdq5pwGntZdBElIxMbD7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903842;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=0BWuf8SIgNqdQwdZ7BCth7o9WvqEDNjgNIQGo3AdthI=;
	b=zRDSgiYAhvzsXEzg7FfCmKifn2RLWIWKCRN5I/XyX13N6QT9FjeTL3TNwBiG18UYD8Si
	 rsexlH8KpgZs4V3b0Y/sdS7AZZmaXFo8kEdWOT6fXIeO6C5X4FKeirB/rkNQdLz4s+fko
	 AwZdhuyCcw2NPr5q5I5h6hbqW7PZGU67Q4CQWRmB40Ex3Dnig4gXZiqRFmtxAieSgZQ0z
	 ERW+k0h73UG++jTHlAJw11vfkwfAAESV6Nh7/WwWFA4gQpAO+68cfqyIKrWsfd1tDkFNw
	 jLrtq11IfgXaVPAq1C5xxs9F8WxmH33z5KjLhmkNwBBVhq6F2JNoFQM8URk+ifEmYdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NBUFZ7bn;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="89yMqdR/";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AAD60A2621
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87AAD60A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NBUFZ7bn;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=89yMqdR/
Date: Thu, 10 Dec 2026 11:57:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903839;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0BWuf8SIgNqdQwdZ7BCth7o9WvqEDNjgNIQGo3AdthI=;
	b=NBUFZ7bnfd7+RmU93mhsg1psR3Y8jbc85TsFl87mHHn/aDMWUhjNVhRjHjsAMH1VcALIJQ
	FBaJCc9XUP8Qz/N5+LSngF2O1HaHzlks520q+/UFzDZDfbB4O9AtqfYPkbbL/60mfjcET4
	QiP3e/r1IYpYQBLg8ndKvtT932ugwqSZRNk1//39kBWcmsAC6AzTDDzO16dB4XyX/DL+I0
	61ow0erCU2ARuowTQtcJ/KC0I2+OwEUjIlGl9JT7tjY+n155pXZ+8oUZ70G8ppCnSIFJYC
	ursrK5pSnaHlqvHK7+wcGr5zUGLgRldL7Rtb8AZHHGi2U5ulUz4zWgISiY4I+Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903839;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0BWuf8SIgNqdQwdZ7BCth7o9WvqEDNjgNIQGo3AdthI=;
	b=89yMqdR/0xPlqQWdAdNzY+ABNEh6tFqXi6MQeit0lYIfmsFAVugsTkIe2Ui2vxsy0PKArE
	mhh0/b3ObqtACRCQ==
From: "thermal-bot for Christian Loehle" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/samsung/acpm-tmu: Fix
 spurious CPU throttling
Cc: Christian Loehle <christian.loehle@arm.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, andre.draszik@linaro.org,
 Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261125173959.2198116-1-christian.loehle@arm.com>
References: <20261125173959.2198116-1-christian.loehle@arm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690383826.2286038.14709960015313327268.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     6c94db58a8deb1a999b2166ac1b64d4546518c81
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//6c94db58a8deb1a999b2166ac1b64d4546518c81
Author:        Christian Loehle <christian.loehle@arm.com>
AuthorDate:    Wed, 25 Nov 2026 17:39:59=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 16:10:06 +01:00

thermal/drivers/samsung/acpm-tmu: Fix spurious CPU throttling

acpm_tmu_set_trips() supplies two thresholds, but the ACPM command writes
all eight slots, zero-filling the rest. On GS101, slot 7 limits CPU clocks
independently of its interrupt mask. Setting it to 0 C limits all three
clusters to about 200 MHz while cpufreq reports the requested frequencies.
This was found through trial and error while tracking EAS regressions.

Program slot 7 from the lowest active hot trip so hardware throttling can
precede the critical trip's system shutdown. Cache the low/high window and
update the hot limit from set_trip_temp(), because the thermal core skips
set_trips() when that window is unchanged.

Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver GS1=
01")
Signed-off-by: Christian Loehle <christian.loehle@arm.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Tested-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
Tested-by: Tudor Ambarus <tudor.ambarus@linaro.org>
Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
Link: https://patch.msgid.link/20261125173959.2198116-1-christian.loehle@arm.=
com
---
 drivers/thermal/samsung/acpm-tmu.c | 76 ++++++++++++++++++++++++++---
 1 file changed, 70 insertions(+), 6 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acp=
m-tmu.c
index 4799ef5..08856d7 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -39,6 +39,10 @@
=20
 #define GS101_REG_INTPEND(i)		((i) * 0x50 + 0xf8)
=20
+#define ACPM_TMU_NUM_THRESHOLDS		8
+/* Threshold 7 throttles the CPUs in hardware, regardless of the INTEN mask.=
 */
+#define ACPM_TMU_HW_TRIP_THRESHOLD	7
+
 enum {
 	P0_INTPEND,
 	P1_INTPEND,
@@ -70,6 +74,9 @@ struct acpm_tmu_sensor {
 	struct acpm_tmu_priv *priv;
 	struct mutex lock; /* protects sensor state */
 	enum thermal_device_mode mode;
+	/* Last requested window, protected by the thermal zone lock */
+	int low;
+	int high;
 	bool enabled;
 };
=20
@@ -228,7 +235,8 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *=
tz, int *temp)
 }
=20
 static int acpm_tmu_update_thresholds(struct acpm_tmu_sensor *sensor,
-				      u8 thresholds[2], u8 inten)
+				      u8 thresholds[ACPM_TMU_NUM_THRESHOLDS],
+				      u8 inten)
 {
 	struct acpm_tmu_priv *priv =3D sensor->priv;
 	struct acpm_handle *handle =3D priv->handle;
@@ -249,7 +257,7 @@ static int acpm_tmu_update_thresholds(struct acpm_tmu_sen=
sor *sensor,
 	}
=20
 	ret =3D ops->set_threshold(handle, mbox_chan_id, acpm_sensor_id,
-				 thresholds, 2);
+				 thresholds, ACPM_TMU_NUM_THRESHOLDS);
 	if (!ret) {
 		ret =3D ops->set_interrupt_enable(handle, mbox_chan_id,
 						acpm_sensor_id, inten);
@@ -267,15 +275,40 @@ static int acpm_tmu_update_thresholds(struct acpm_tmu_s=
ensor *sensor,
 	return ret;
 }
=20
-static int acpm_tmu_set_trips(struct thermal_zone_device *tz, int low, int h=
igh)
+struct acpm_tmu_hot_trip {
+	const struct thermal_trip *updated;
+	int temperature;
+};
+
+static int acpm_tmu_get_hot_temp(struct thermal_trip *trip, void *arg)
+{
+	struct acpm_tmu_hot_trip *hot =3D arg;
+
+	if (trip->type =3D=3D THERMAL_TRIP_HOT && trip !=3D hot->updated &&
+	    trip->temperature !=3D THERMAL_TEMP_INVALID)
+		hot->temperature =3D min(hot->temperature, trip->temperature);
+
+	return 0;
+}
+
+static int acpm_tmu_program_thresholds(struct thermal_zone_device *tz,
+				       const struct thermal_trip *trip, int temp)
 {
 	struct acpm_tmu_sensor *sensor =3D thermal_zone_device_priv(tz);
-	struct acpm_tmu_priv *priv =3D sensor->priv;
-	struct device *dev =3D priv->dev;
-	u8 thresholds[2] =3D {};
+	struct device *dev =3D sensor->priv->dev;
+	struct acpm_tmu_hot_trip hot =3D { trip, INT_MAX };
+	u8 thresholds[ACPM_TMU_NUM_THRESHOLDS] =3D {};
+	int low =3D sensor->low, high =3D sensor->high;
 	u8 inten =3D 0;
 	int ret;
=20
+	/* Exclude the trip being updated until the proposed value is considered. */
+	for_each_thermal_trip(tz, acpm_tmu_get_hot_temp, &hot);
+	if (temp !=3D THERMAL_TEMP_INVALID)
+		hot.temperature =3D min(hot.temperature, temp);
+	thresholds[ACPM_TMU_HW_TRIP_THRESHOLD] =3D
+		clamp_val(hot.temperature / MILLIDEGREE_PER_DEGREE, 0, 255);
+
 	/* If a valid lower bound exists, set the threshold and enable its interrup=
t */
 	if (low > -INT_MAX) {
 		thresholds[0] =3D clamp_val(low / MILLIDEGREE_PER_DEGREE, 0, 255);
@@ -299,6 +332,34 @@ static int acpm_tmu_set_trips(struct thermal_zone_device=
 *tz, int low, int high)
 	return ret;
 }
=20
+static int acpm_tmu_set_trips(struct thermal_zone_device *tz, int low, int h=
igh)
+{
+	struct acpm_tmu_sensor *sensor =3D thermal_zone_device_priv(tz);
+
+	/* The core remembers this window even if programming fails. */
+	sensor->low =3D low;
+	sensor->high =3D high;
+
+	return acpm_tmu_program_thresholds(tz, NULL, INT_MAX);
+}
+
+static int acpm_tmu_set_trip_temp(struct thermal_zone_device *tz,
+				  const struct thermal_trip *trip, int temp)
+{
+	if (trip->type !=3D THERMAL_TRIP_HOT)
+		return 0;
+
+	if (temp !=3D THERMAL_TEMP_INVALID &&
+	    (temp < 0 || temp > 255 * MILLIDEGREE_PER_DEGREE))
+		return -EINVAL;
+
+	/*
+	 * The core can skip .set_trips() when the window is unchanged and has
+	 * not committed trip->temperature yet. Substitute the proposed value.
+	 */
+	return acpm_tmu_program_thresholds(tz, trip, temp);
+}
+
 static int acpm_tmu_change_mode(struct thermal_zone_device *tz,
 				enum thermal_device_mode mode)
 {
@@ -329,6 +390,7 @@ static const struct thermal_zone_device_ops acpm_tmu_sens=
or_ops =3D {
 	.change_mode =3D acpm_tmu_change_mode,
 	.get_temp =3D acpm_tmu_get_temp,
 	.set_trips =3D acpm_tmu_set_trips,
+	.set_trip_temp =3D acpm_tmu_set_trip_temp,
 };
=20
 static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
@@ -477,6 +539,8 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		mutex_init(&sensor->lock);
 		sensor->group =3D &data->sensor_groups[i];
 		sensor->priv =3D priv;
+		sensor->low =3D -INT_MAX;
+		sensor->high =3D INT_MAX;
=20
 		tzd =3D devm_thermal_of_zone_register(dev, i, sensor,
 						    &acpm_tmu_sensor_ops);
