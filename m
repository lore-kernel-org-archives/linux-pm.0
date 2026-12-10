Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903820;
	b=Wj1QtN3Wmj97hXelmfEG+NeZ3LTiidpiHyqxARsed1jsaAjwvsLkwcx0j5bjlFn3JDf5
	 puBeEIM8F8fSihqpUg6PZsuT34tLtQRu37FLwTKuAPduNOBTzLNucrkHEWGFCUEWbk/KS
	 GsjoGiuJD16E638pSl2bjnu+8NEWG7Oq1RZ4M0KkRB8GUtERD4T2ihA1YJsB+kw3Odv2A
	 J6ORJiafsgEmPWFZbMVCppzYVsP/mT+4TuY5qt2sfffcQEqs16qlafJ1Sz65tGYCbqo6E
	 svkIxHGyE5YD6MjhpZ/ANlRVWopemCPg57pv89Bs8xrb9EHhDdBllq6Yqx30Znb0+jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903820;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=VM4M9YS34qfpOwRQqxhFTywmsq1aeY4CH8ZlBpxJn3c=;
	b=n33Ej2EXLSMgNmZJ9JNRDn/op4YnYo6MkM0k2f0fiNYrZosmcMCBryLxDJ6mOfAesCvG
	 0oQWl7f37e6mTcFULRW6X/8MJpLC26fR/b4T04Ovm3UKmzmZnsXc8zpMaZKIDVz9vZ0XW
	 J8h6ugKaXE6/dZJ/1tZIAAPbuU76eEcGWhYuVYxaxmczU1Ou50GyRLhFqaXvvKW89jog+
	 0uVqIjBR3GBp+8hzpB9+T1r40L60+RFWGx7KWfPn/EtxbHnagAZYgLQoVPJI7/MQfxZ9J
	 30WayZQ+M/NJipbiXvNM0w1UBn4LGupmAUHnN4Sxk07WzJfn+UAJDm6qckcELra0iGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TptfHZt5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="DIlJDCx/";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0415606A686
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0415606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TptfHZt5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DIlJDCx/
Date: Thu, 10 Dec 2026 11:56:56 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903817;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VM4M9YS34qfpOwRQqxhFTywmsq1aeY4CH8ZlBpxJn3c=;
	b=TptfHZt51HjVl2Bj9aFUzt2mQa8D2jW9JMp8cGT1koHG50w7lkyA80Hvj5qSsTgxGB7Xxh
	27N1Y2AMB2fYSOlNikAM26uaEUTWhjUXppRmf2eJABrAD4oF3JUAy+n45b6VxSURG1ZXAU
	JV+CViuPzXkoYA9AQBkMLgZKwXm0gai6Lt2gLckZ2nDSTctZX+PeAq6X2UUKrGLwGoJ7zF
	jfz7FyQvd2h5QORJQ5etctr92HUgWnvlDoIukc+92uC4RYFLJlQSTA3uCpCSLSFREFM7du
	IXvXlF+UCVMaqMGGzutxPzElCZuH5VvHtH/fVTolvfRjmgYLRyGrY8Bxtc70Pw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903817;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VM4M9YS34qfpOwRQqxhFTywmsq1aeY4CH8ZlBpxJn3c=;
	b=DIlJDCx/htpPT0Turw68jREe2O1ZJPDsmgu8at82Iqtqy6Tl4pZPdwoSBIz8RjuXj14G8T
	vuDtmI9vfdIBfnAQ==
From: "thermal-bot for Arina Kharlamova" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/imx8mm: Keep the clock
 on until the zones are unregistered
Cc: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Peng Fan <peng.fan@nxp.com>
In-Reply-To: <20261129-s2p-d97-v1-1-c47a189e6e64@mbzuai.ac.ae>
References: <20261129-s2p-d97-v1-1-c47a189e6e64@mbzuai.ac.ae>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690381622.2286038.3434767753772680195.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     25ead0388259666d7e0c2f79c43f96eeb9609c72
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//25ead0388259666d7e0c2f79c43f96eeb9609c72
Author:        Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
AuthorDate:    Sun, 29 Nov 2026 11:31:13 +04:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 19:20:07 +01:00

thermal/drivers/imx8mm: Keep the clock on until the zones are unregistered

The thermal zones are registered with devm_thermal_of_zone_register(),
but the TMU clock is enabled by hand and disabled in remove(). devres
unregisters the zones only after remove() has returned, so in that
window the polling work or a sysfs read of the temperature can still
call tmu_get_temp() and read TRITSR with the clock gated. The same
happens on the probe error path after the zones are registered.

Get the clock with devm_clk_get_enabled(). It is acquired before the
zones, so devres disables it after they are gone, and the manual
disables in remove() and on the error path can go.

Fixes: 5eed800a6811 ("thermal: imx8mm: Add support for i.MX8MM thermal monito=
ring unit")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Link: https://patch.msgid.link/20261129-s2p-d97-v1-1-c47a189e6e64@mbzuai.ac.ae
---
 drivers/thermal/imx8mm_thermal.c | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/drivers/thermal/imx8mm_thermal.c b/drivers/thermal/imx8mm_therma=
l.c
index 8cf9d55..a2fed70 100644
--- a/drivers/thermal/imx8mm_thermal.c
+++ b/drivers/thermal/imx8mm_thermal.c
@@ -310,17 +310,11 @@ static int imx8mm_tmu_probe(struct platform_device *pde=
v)
 	if (IS_ERR(tmu->base))
 		return PTR_ERR(tmu->base);
=20
-	tmu->clk =3D devm_clk_get(&pdev->dev, NULL);
+	tmu->clk =3D devm_clk_get_enabled(&pdev->dev, NULL);
 	if (IS_ERR(tmu->clk))
 		return dev_err_probe(&pdev->dev, PTR_ERR(tmu->clk),
 				     "failed to get tmu clock\n");
=20
-	ret =3D clk_prepare_enable(tmu->clk);
-	if (ret) {
-		dev_err(&pdev->dev, "failed to enable tmu clock: %d\n", ret);
-		return ret;
-	}
-
 	/* disable the monitor during initialization */
 	imx8mm_tmu_enable(tmu, false);
=20
@@ -335,7 +329,7 @@ static int imx8mm_tmu_probe(struct platform_device *pdev)
 			dev_err(&pdev->dev,
 				"failed to register thermal zone sensor[%d]: %d\n",
 				i, ret);
-			goto disable_clk;
+			return ret;
 		}
 		tmu->sensors[i].hw_id =3D i;
=20
@@ -346,7 +340,7 @@ static int imx8mm_tmu_probe(struct platform_device *pdev)
=20
 	ret =3D imx8mm_tmu_probe_set_calib(pdev, tmu);
 	if (ret)
-		goto disable_clk;
+		return ret;
=20
 	/* enable all the probes for V2 TMU */
 	if (tmu->socdata->version =3D=3D TMU_VER2)
@@ -356,10 +350,6 @@ static int imx8mm_tmu_probe(struct platform_device *pdev)
 	imx8mm_tmu_enable(tmu, true);
=20
 	return 0;
-
-disable_clk:
-	clk_disable_unprepare(tmu->clk);
-	return ret;
 }
=20
 static void imx8mm_tmu_remove(struct platform_device *pdev)
@@ -369,7 +359,6 @@ static void imx8mm_tmu_remove(struct platform_device *pde=
v)
 	/* disable TMU */
 	imx8mm_tmu_enable(tmu, false);
=20
-	clk_disable_unprepare(tmu->clk);
 	platform_set_drvdata(pdev, NULL);
 }
=20
