Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903872;
	b=pzda2OB9VsNyUNb0t4OElLBnv83i9eFfVvpinOXK6qvgnb24UbXf8YSs3pJkVi5vtq5f
	 INfp88+KwS0LtN14AChdgwity8Vc9gaQnmsQECkP/+m+hJYf6Z4y4mo/5F96yts9ReiAb
	 XbuSxwIjCM1pk6UQ69QdNv9DOpra2HrFcMUmK+oCDPXapTKAeMaizzUDdRfwnPdBflRPl
	 FqnHSbBm9A6kAeeQaYZi0M8qedKGFy2YuIEQAfLlmbfqOrNhalw5aHxu8zMbCkNM5znff
	 AqaVSMJz33I74Z5TYkQEBdf0wV7YPlA6ST5/F0DVWwSdzQxSxq3gGVvtZ1N8yaespEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903872;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=bPQOogPSBmcZqeWNuqxfX338L60I6P8ppUWHT+jz+mo=;
	b=ps4e6rrfauNwqPrKqN/KQOH5nFTyHcXcjnhROQXCV+NWB/iIf8nNEAgm5wDt0FQF1Vnr
	 3wybP8jEURZhY71Zho548J8ZOH5XnTmzK+1YpYVlCTWWw88Zy7hAemfPwWbLoA27YLSUs
	 XFP6rPur6L35NhXc0LOtZsjWCsU+XHyYjSf/jRhBTakkfcFWyjAL96pI90ZfTesUJldL6
	 mSLEZgkRnudCGSFDQijuTMwnTeb0xaTFcI1QVdfwgPdtINUC4o4OFq0me42xmA4xV03CA
	 RsvMhpw316NvH8LKTfg62Cx1Id7BIWdSqwgXbgOJf/gw7H1Fn3ysDb4y1T3f6MAJ+gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="ci/CKBCJ";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=R6MVl94n;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8C9606A6A4
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE8C9606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ci/CKBCJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=R6MVl94n
Date: Thu, 10 Dec 2026 11:57:46 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903868;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bPQOogPSBmcZqeWNuqxfX338L60I6P8ppUWHT+jz+mo=;
	b=ci/CKBCJ9xSoxyDuqkkujp8/788lTkcRLrvrcOf7iI5PnADGTGjIb48xIHW8GQXVF0mYWd
	Uzi5L3xE87IoEWblFwt//akJ6lghkfI1DQ7G6vz7QotA/T0Oo+QfFpAbVBkhjz6A6DPP+N
	XV/0UXisr1iKI3mZAfNaPutEbumlen3V2urzeACBVe6urbjHuz1twX0m+INj/rECy9Mngj
	HSbL+ye4p08zWSD0eg+Q1Csc/lqiX7HJZI/q4oE8dB9LB6pjMAmwKXYWyBYWRdaFt02udR
	iMBOv3mnUb7ySKJzJB5CDD13nZKaKj/T8sgVtHSLwZcnOnAyoDWCCsgwCNnc4A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903868;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bPQOogPSBmcZqeWNuqxfX338L60I6P8ppUWHT+jz+mo=;
	b=R6MVl94nIC5FX6xI1Hvi25MwrpXHYXxTgzkglQwtPTF+E/CQVCgcPoEls/jlxac51Ctuia
	IoJ1spcxWyHBhLBw==
From: "thermal-bot for Tudor Ambarus" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/samsung: acpm-tmu:
 Implement .change_mode() callback
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261026-acpm-tmu-fixes-v1-5-0637431b7268@linaro.org>
References: <20261026-acpm-tmu-fixes-v1-5-0637431b7268@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690386658.2286038.5401539010594378963.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     9edd922d6f094a8c13643158d6dec52a91d67bec
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//9edd922d6f094a8c13643158d6dec52a91d67bec
Author:        Tudor Ambarus <tudor.ambarus@linaro.org>
AuthorDate:    Mon, 26 Oct 2026 16:01:22=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

thermal/drivers/samsung: acpm-tmu: Implement .change_mode() callback

Because acpm-tmu did not implement the .change_mode() callback and
instead enabled the hardware sensor manually after registration, the
hardware sensor state was out of sync with the thermal core:

1. Disabling a thermal zone (e.g. via /sys/class/thermal/thermal_zone*/mode
   or thermal_of_zone_unregister()) only set tz->mode to
   THERMAL_DEVICE_DISABLED and stopped software polling, while leaving
   sensor->enabled true and the ACPM TMU sensor active in hardware.
   Consequently, crossing a trip threshold still fired the hardware IRQ
   and ran acpm_tmu_thread_fn(), where thermal_zone_device_update()
   returned early without updating the trip window. Direct sysfs and
   hwmon temperature reads via thermal_zone_get_temp() also continued to
   resume the device and query ACPM over IPC on a disabled zone.
2. System suspend/resume paths in acpm_tmu_control() unconditionally
   toggled all registered sensors without checking the thermal zone mode
   or current hardware state. As a result, acpm_tmu_suspend() issued
   redundant disable IPC calls for already-disabled zones,
   acpm_tmu_resume() unconditionally re-enabled zones that had been
   disabled via sysfs prior to suspend, and suspend error recovery sent
   redundant enable IPC calls to sensors that had not yet been disabled.
3. devm_thermal_of_zone_register() enables the zone and triggers an
   initial thermal_zone_device_update() before returning. Because
   sensor->enabled was still false during registration, the initial
   acpm_tmu_get_temp() call failed with -EAGAIN and scheduled a retry,
   requiring a manual sensor enable and a second
   thermal_zone_device_update() call in acpm_tmu_probe().

Implement the .change_mode() callback to manage sensor hardware state
transitions directly through the thermal core and record the requested
zone mode in sensor->mode. Update acpm_tmu_control() to only toggle
sensors whose zone mode is THERMAL_DEVICE_ENABLED and whose
sensor->enabled state differs from the target state. Drop the redundant
manual sensor enablement and thermal_zone_device_update() call from
acpm_tmu_probe().

Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver GS1=
01")
Signed-off-by: Tudor Ambarus <tudor.ambarus@linaro.org>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261026-acpm-tmu-fixes-v1-5-0637431b7268@lina=
ro.org
---
 drivers/thermal/samsung/acpm-tmu.c | 59 +++++++++++++++++++----------
 1 file changed, 40 insertions(+), 19 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acp=
m-tmu.c
index 11e3518..922fd9a 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -68,6 +68,7 @@ struct acpm_tmu_sensor {
 	struct thermal_zone_device *tzd;
 	struct acpm_tmu_priv *priv;
 	struct mutex lock; /* protects sensor state */
+	enum thermal_device_mode mode;
 	bool enabled;
 };
=20
@@ -188,9 +189,12 @@ static int acpm_tmu_control(struct acpm_tmu_priv *priv, =
bool on)
 		if (!sensor->tzd)
 			continue;
=20
-		mutex_lock(&sensor->lock);
-		ret =3D acpm_tmu_op_tz_control(sensor, on);
-		mutex_unlock(&sensor->lock);
+		scoped_guard(mutex, &sensor->lock) {
+			ret =3D 0;
+			if (sensor->mode =3D=3D THERMAL_DEVICE_ENABLED &&
+			    sensor->enabled !=3D on)
+				ret =3D acpm_tmu_op_tz_control(sensor, on);
+		}
 		if (ret && !err)
 			err =3D ret;
 	}
@@ -313,7 +317,34 @@ static int acpm_tmu_set_trips(struct thermal_zone_device=
 *tz, int low, int high)
 	return ret;
 }
=20
+static int acpm_tmu_change_mode(struct thermal_zone_device *tz,
+				enum thermal_device_mode mode)
+{
+	struct acpm_tmu_sensor *sensor =3D thermal_zone_device_priv(tz);
+	struct acpm_tmu_priv *priv =3D sensor->priv;
+	struct device *dev =3D priv->dev;
+	bool enable =3D (mode =3D=3D THERMAL_DEVICE_ENABLED);
+	int ret;
+
+	ret =3D pm_runtime_resume_and_get(dev);
+	if (ret)
+		return ret;
+
+	scoped_guard(mutex, &sensor->lock) {
+		ret =3D 0;
+		if (sensor->enabled !=3D enable)
+			ret =3D acpm_tmu_op_tz_control(sensor, enable);
+		if (!ret)
+			sensor->mode =3D mode;
+	}
+
+	pm_runtime_put_autosuspend(dev);
+
+	return ret;
+}
+
 static const struct thermal_zone_device_ops acpm_tmu_sensor_ops =3D {
+	.change_mode =3D acpm_tmu_change_mode,
 	.get_temp =3D acpm_tmu_get_temp,
 	.set_trips =3D acpm_tmu_set_trips,
 };
@@ -461,17 +492,17 @@ static int acpm_tmu_probe(struct platform_device *pdev)
=20
 	for (i =3D 0; i < priv->num_sensors; i++) {
 		struct acpm_tmu_sensor *sensor =3D &priv->sensors[i];
+		struct thermal_zone_device *tzd;
=20
 		mutex_init(&sensor->lock);
 		sensor->group =3D &data->sensor_groups[i];
 		sensor->priv =3D priv;
=20
-		sensor->tzd =3D devm_thermal_of_zone_register(dev, i, sensor,
-							    &acpm_tmu_sensor_ops);
-		if (IS_ERR(sensor->tzd)) {
-			ret =3D PTR_ERR(sensor->tzd);
+		tzd =3D devm_thermal_of_zone_register(dev, i, sensor,
+						    &acpm_tmu_sensor_ops);
+		if (IS_ERR(tzd)) {
+			ret =3D PTR_ERR(tzd);
 			if (ret =3D=3D -ENODEV) {
-				sensor->tzd =3D NULL;
 				dev_dbg(dev, "Sensor %d not used in DT, skipping\n", i);
 				continue;
 			}
@@ -479,17 +510,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 			ret =3D dev_err_probe(dev, ret, "Failed to register sensor %d\n", i);
 			goto err_rollback;
 		}
-
-		mutex_lock(&sensor->lock);
-		ret =3D acpm_tmu_op_tz_control(sensor, true);
-		mutex_unlock(&sensor->lock);
-		if (ret) {
-			ret =3D dev_err_probe(dev, ret, "Failed to enable sensor %d\n", i);
-			goto err_rollback;
-		}
-
-		thermal_zone_device_update(sensor->tzd,
-					   THERMAL_EVENT_UNSPECIFIED);
+		sensor->tzd =3D tzd;
=20
 		ret =3D devm_thermal_add_hwmon_sysfs(dev, sensor->tzd);
 		if (ret)
