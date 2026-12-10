Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903878;
	b=lWR4f3ctTjgBZOJIq4H5a40AD8h6XKuaqtcToGcgT2Nh92pbaCoUNjFCst27d0fEzRUB
	 7Ozd+fIGYCdzIJ+mdJxajGZXdYsS+cFrf3jrJ+NcFHiBM9MNij5r9c42RPLaBQPoMrCrq
	 tbESAu1ngNU150i+knOFCguYFECbzXuo+VTpm3emTbDlQz3NOxHXVl+NbEt3TotBh2SyR
	 AwxUJWYH+oE9pEb9aoMkDdpt3QbOZ/wcHTC1uhoNacOzAMWaLvyM/vrs19nlkhzmRplsg
	 zaN9TEJjmV4RfVNeYzqCIMT+YkCdoeR8FckkvWO2z/98gUwfUwYWX4mhUSSG0EGMd3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903878;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=tjdknWOUyM6IP1TFx7vsWkVciXPpPN5ItS1QIaKUCa8=;
	b=3qm8l0fQ9MQmz9GkFSO/DiGOXcvbxpEB5/P7thPgbEVO8K16atpaaI2pE/u89Z60Qlg/
	 P9ao8SVBDsoD2sXINT4U9H0lEsCxZCrnjCon6XGmvEtqQ4TMmBZbPbSH45UJxaAll7ENB
	 UomdQ5OfoypU7Xk/p7zc3/z4IVsEj0B3XQbkKAraI5ppm98z+7njZZBO2Uo6NDa/j70pO
	 xe3bdxQ+gKo5577X8ked68zd4ob2gy+GlnBZW7Z6kJ7S/1VKy3eFG0YS4sMZcWz4icEol
	 ivSE2pu7+50FX+JJlXV80QlZMF0iCJ5k1zpt0lrxDyHkMUyLNs2i3tneM6K7ZVqMnfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EqWXxONb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="5NDB/pbu";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F41606A32D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22F41606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EqWXxONb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=5NDB/pbu
Date: Thu, 10 Dec 2026 11:57:54 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903875;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tjdknWOUyM6IP1TFx7vsWkVciXPpPN5ItS1QIaKUCa8=;
	b=EqWXxONb77o9Z553a7Ozv/9LxrVIwPW3EyR2RiSL8IOo33ulyEYBsy+qOTM4YHbprBrPFl
	70l3b/WUXYF9QPkP/ikCYPUdbgS/Nov7hBiNkZi/UJ+vxnSwN3zFTDkplTrxXj8tBo/mr1
	XhIMUZDZgKsebvIanM+Sp56VR7F1U1ilgy1VEZ5vyEVXjVd5A//PRuaQtcrfovPbcqxmjG
	c5+f/ZBE/cfVC6sWzKd9gtC+8O9xOON6ObTidNOu6sK6sL6/V9kBVKbb1ZqO78NKzZUU+P
	N4nuQ4Dg1d/lrS8NDyRlPHFdVybfuaHbz7YTWk/rJIzay88ChM0xlCegaRbdrw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903875;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tjdknWOUyM6IP1TFx7vsWkVciXPpPN5ItS1QIaKUCa8=;
	b=5NDB/pbuFlcqOKXmm7K7IUhE7ugiWOBl6p51zIT86FJYQJZzpS7uUVfCURnVrPXXyh9kqm
	rCYRdmm3KRpgEgAA==
From: "thermal-bot for Daniel Lezcano" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/qcom/tsens: Disable
 hardware on probe failure
Cc: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Amit Kucheria <amitk@kernel.org>
In-Reply-To: <20261021085749.3786101-3-daniel.lezcano@oss.qualcomm.com>
References: <20261021085749.3786101-3-daniel.lezcano@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690387417.2286038.14285577480074481740.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     ebd431a43a2651efc1b3c29975f821761e9004d9
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//ebd431a43a2651efc1b3c29975f821761e9004d9
Author:        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
AuthorDate:    Wed, 21 Oct 2026 10:57:48 +02:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

thermal/drivers/qcom/tsens: Disable hardware on probe failure

Hardware initialization enables TSENS interrupts before calibration and
thermal zone and IRQ registration have completed. If calibration or
registration fails, probe returns without disabling the hardware. Devres
then releases any registered IRQ handlers, leaving the interrupt source
enabled without a handler.

Factor the hardware shutdown sequence out of the remove callback and
invoke it when calibration or registration fails after successful
initialization. Disable hardware interrupts and call the optional sensor
disable callback before devres releases IRQ handlers and register maps.

Fixes: 634e11d5b450 ("drivers: thermal: tsens: Add interrupt support")
Closes: https://sashiko.dev/#/bug/linux-4b873699-7a0d-46e9-b768-169916c70d1d
Signed-off-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Amit Kucheria <amitk@kernel.org>
Link: https://patch.msgid.link/20261021085749.3786101-3-daniel.lezcano@oss.qu=
alcomm.com
---
 drivers/thermal/qcom/tsens.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/drivers/thermal/qcom/tsens.c b/drivers/thermal/qcom/tsens.c
index a6a7558..bca3fb1 100644
--- a/drivers/thermal/qcom/tsens.c
+++ b/drivers/thermal/qcom/tsens.c
@@ -1377,6 +1377,13 @@ static int tsens_register(struct tsens_priv *priv)
 	return ret;
 }
=20
+static void tsens_disable(struct tsens_priv *priv)
+{
+	tsens_disable_irq(priv);
+	if (priv->ops->disable)
+		priv->ops->disable(priv);
+}
+
 static int tsens_probe_common(struct platform_device *pdev)
 {
 	int ret, i;
@@ -1451,15 +1458,22 @@ static int tsens_probe_common(struct platform_device =
*pdev)
=20
 	if (priv->ops->calibrate) {
 		ret =3D priv->ops->calibrate(priv);
-		if (ret < 0)
-			return dev_err_probe(dev, ret, "%s: calibration failed\n",
-					     __func__);
+		if (ret < 0) {
+			dev_err_probe(dev, ret, "%s: calibration failed\n", __func__);
+			goto err_disable;
+		}
 	}
=20
 	ret =3D tsens_register(priv);
-	if (!ret)
-		tsens_debug_init(pdev);
+	if (ret)
+		goto err_disable;
+
+	tsens_debug_init(pdev);
+	return 0;
=20
+err_disable:
+	/* Stop hardware events before devres releases IRQs and register maps. */
+	tsens_disable(priv);
 	return ret;
 }
=20
@@ -1503,9 +1517,7 @@ static void tsens_remove(struct platform_device *pdev)
 	struct tsens_priv *priv =3D platform_get_drvdata(pdev);
=20
 	debugfs_remove_recursive(priv->debug_root);
-	tsens_disable_irq(priv);
-	if (priv->ops->disable)
-		priv->ops->disable(priv);
+	tsens_disable(priv);
 }
=20
 static struct platform_driver tsens_driver =3D {
