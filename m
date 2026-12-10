Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903870;
	b=nWSyvJInV1ZoQcc2mROfrVZEFnm4lvAjGDGRWBuN7q8Z8YVj/9hm3sCJXxVTQcH229rl
	 8J2KiG5SIYRKPCY8t8IRwEL6yJzzkOaLTGsHnjIHMlHuRfTbuhoNKb2gYACJ8EV8wxeAn
	 w2+HExb4l01iBdTKbFmxPq60KaYetWvUqE/Y87do1G6MXOgo8EY++zh96klueLQ0wae+F
	 +iujrSli5YNVwFF5iO8g3XpbdC1jfFJ562NXr4p8zHAFmq8R5XjX7TjEfYaKLsVm633p4
	 tcCKlDAzowutnybPlqZSYgfjeoy+QRdhN+rwtdaySYaG2lcokdux5689vDWjVVD6v2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903870;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=ZZhpGeMSASljftsnskdlizOnTvRW+9lMdcOl3CrZzkA=;
	b=hPYM8rOSyxoIbdanJpcNkz0xc8JymCQeuz6hqmifE1aZQ2n1GwdQVGnSHTwth3V/aqBc
	 cbWfcXa+Hq7jDlisVoKkcpWPgO2sKWZBQb1ZihfRGeDxZjvGJFs6cKOBIFACqluV+g7Gg
	 H5TUQIHUke70BIbwvtYcF8GGos6ZHRVH8on5qhoMsVHZF932nnd/HfQRyLzCO/r2SIzOq
	 JP9Mm5mvJhgqftm9V+W68Z+S+MFt1xwbGeaeYtlgTIkkPVStLYyKa/bOYKEtoSS5CcTmz
	 9CLixJlmMQR1y1WLA+U/bCRdh3I4b+nlUFg/HwjGGRx7dlOPT/qLfUpvb/xwowuGqwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0JJZgqqV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Pgw7usFz;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92345606A33E
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92345606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0JJZgqqV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Pgw7usFz
Date: Thu, 10 Dec 2026 11:57:44 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903866;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZZhpGeMSASljftsnskdlizOnTvRW+9lMdcOl3CrZzkA=;
	b=0JJZgqqVF2YuLLq5s7MedFama6aO+mGHK8IpKSZs4PdlpRa9d9lOpMXiaS4KWo0Ji2d6Rk
	bfA2EjoVN4GY5e551oiiwuOhnjr0L/eErtrqSJ+NKNKf4javk4bALqpmnAjGazTRiIU9Zf
	QuVVvH6IouP7AkG5dUYuVd9ACkM5D4UOMzA9GGwGrPATv7cn83Yhvq9M9GuD8BiaVRyaue
	8AZ/gJ6tzzuP1Xw6WmLx1LyqZMnsReWLkBaNZJ1S0wEt8ypZ5rzOW+q8gJ+0PcnqmkLox2
	+xwAOF7jHFQbh48BshnjQ3AwBgs3Q2EJh+mxkxVwmVvoNPq25fUxpEuYN7hSZQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903866;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZZhpGeMSASljftsnskdlizOnTvRW+9lMdcOl3CrZzkA=;
	b=Pgw7usFzMCFI7GfzDBvMojPgmumWYNa3S7vpyFM2EjDIzetDQPtPplhWmzQOMrbOoRfTn3
	Q1al44M8Q6ZWppBg==
From: "thermal-bot for Tudor Ambarus" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/samsung: acpm-tmu: Rely
 on devres for probe error and remove teardown
Cc: Sashiko <sashiko-bot@kernel.org>, Tudor Ambarus <tudor.ambarus@linaro.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261026-acpm-tmu-fixes-v1-6-0637431b7268@linaro.org>
References: <20261026-acpm-tmu-fixes-v1-6-0637431b7268@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690386494.2286038.2080848624140137356.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     b8b6034e2ebc4969f6d8aabe7026ec4001ea7d70
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//b8b6034e2ebc4969f6d8aabe7026ec4001ea7d70
Author:        Tudor Ambarus <tudor.ambarus@linaro.org>
AuthorDate:    Mon, 26 Oct 2026 16:01:23=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

thermal/drivers/samsung: acpm-tmu: Rely on devres for probe error and remove =
teardown

Disabling sensors manually on acpm_tmu_probe() failure or in
acpm_tmu_remove() happens before devres unregisters the thermal zones,
leaving live zones backed by disabled hardware.

With .change_mode() implemented, devres tears down the IRQ, thermal
zones, and runtime PM in reverse registration order:
devm_thermal_of_zone_release() disables each sensor via
thermal_zone_device_disable(), and devm_pm_runtime_enable() disables
autosuspend and runtime PM.

Drop acpm_tmu_remove(), acpm_tmu_control_rollback(), and the manual
teardown in acpm_tmu_probe(), and switch acpm_tmu_control() to
pm_runtime_put_autosuspend() since pm_runtime_put_sync() was only needed
by acpm_tmu_remove().

Fixes: 50a2c5d4062a ("thermal/drivers/samsung: Add Exynos ACPM TMU driver GS1=
01")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260603-acpm-tmu-v8-0-0f1810a356e6@li=
naro.org?part=3D2
Signed-off-by: Tudor Ambarus <tudor.ambarus@linaro.org>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261026-acpm-tmu-fixes-v1-6-0637431b7268@lina=
ro.org
---
 drivers/thermal/samsung/acpm-tmu.c | 56 ++---------------------------
 1 file changed, 5 insertions(+), 51 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acp=
m-tmu.c
index 922fd9a..1c0b61c 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -153,26 +153,6 @@ static int acpm_tmu_op_tz_control(struct acpm_tmu_sensor=
 *sensor, bool on)
 	return 0;
 }
=20
-static void acpm_tmu_control_rollback(struct acpm_tmu_priv *priv, int start_=
idx)
-{
-	int i;
-
-	for (i =3D start_idx; i >=3D 0; i--) {
-		struct acpm_tmu_sensor *sensor =3D &priv->sensors[i];
-		int ret;
-
-		if (!sensor->tzd)
-			continue;
-
-		mutex_lock(&sensor->lock);
-		ret =3D acpm_tmu_op_tz_control(sensor, false);
-		mutex_unlock(&sensor->lock);
-		if (ret)
-			dev_err(priv->dev, "Rollback: Failed to disable sensor %d: %d\n",
-				i, ret);
-	}
-}
-
 static int acpm_tmu_control(struct acpm_tmu_priv *priv, bool on)
 {
 	struct device *dev =3D priv->dev;
@@ -199,7 +179,7 @@ static int acpm_tmu_control(struct acpm_tmu_priv *priv, b=
ool on)
 			err =3D ret;
 	}
=20
-	pm_runtime_put_sync(dev);
+	pm_runtime_put_autosuspend(dev);
=20
 	return err;
 }
@@ -487,7 +467,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 	ret =3D acpm_handle->ops->tmu.init(acpm_handle, priv->mbox_chan_id);
 	if (ret) {
 		ret =3D dev_err_probe(dev, ret, "Failed to init TMU\n");
-		goto err_pm_put;
+		goto out_pm_put;
 	}
=20
 	for (i =3D 0; i < priv->num_sensors; i++) {
@@ -508,7 +488,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 			}
=20
 			ret =3D dev_err_probe(dev, ret, "Failed to register sensor %d\n", i);
-			goto err_rollback;
+			goto out_pm_put;
 		}
 		sensor->tzd =3D tzd;
=20
@@ -520,39 +500,14 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 	ret =3D devm_request_threaded_irq(dev, priv->irq, NULL,
 					acpm_tmu_thread_fn, IRQF_ONESHOT,
 					dev_name(dev), priv);
-	if (ret) {
+	if (ret)
 		ret =3D dev_err_probe(dev, ret, "Failed to request irq\n");
-		goto err_rollback;
-	}
=20
+out_pm_put:
 	pm_runtime_put_autosuspend(dev);
-
-	return 0;
-
-err_rollback:
-	acpm_tmu_control_rollback(priv, i - 1);
-err_pm_put:
-	pm_runtime_dont_use_autosuspend(dev);
-	pm_runtime_put_sync(dev);
 	return ret;
 }
=20
-static void acpm_tmu_remove(struct platform_device *pdev)
-{
-	struct acpm_tmu_priv *priv =3D platform_get_drvdata(pdev);
-
-	/* Stop IRQ first to prevent race with thread_fn */
-	disable_irq(priv->irq);
-
-	/*
-	 * Disable autosuspend to force the subsequent pm_runtime_put_sync()
-	 * inside acpm_tmu_control() to synchronously suspend the device
-	 * immediately, preventing clock leaks when the driver is removed.
-	 */
-	pm_runtime_dont_use_autosuspend(&pdev->dev);
-	acpm_tmu_control(priv, false);
-}
-
 static int acpm_tmu_suspend(struct device *dev)
 {
 	struct acpm_tmu_priv *priv =3D dev_get_drvdata(dev);
@@ -646,7 +601,6 @@ static struct platform_driver acpm_tmu_driver =3D {
 		.of_match_table =3D acpm_tmu_match,
 	},
 	.probe =3D acpm_tmu_probe,
-	.remove =3D acpm_tmu_remove,
 };
 module_platform_driver(acpm_tmu_driver);
=20
