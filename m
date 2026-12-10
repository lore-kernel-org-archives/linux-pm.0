Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903855;
	b=JPjokIAJD9+RIedYjlAnWfni2odwd+qtUs18sLHgEvfnzV4IJ/zu3RVCGyS5IYIs+L/c
	 vzLF9GrC3oluYqQX+y1MfCoBrgbq6eXhfAXlpzZGRpTDiZWjY79EcT6aF0BMSRx8ROxCF
	 FyBnrs/xg248EfxNxRZvaxBZwPejXT1w0Gho7jp2FZ+r6JycJ0sFdnAsxDJZWCMWukJ+Z
	 jhFuwxIPMRCDTdfggM8M9gQxPOk85tiM3DUosaJ1Y7FOYQMtXQkPyUpWeYk2u6Tbcg93W
	 CBPrR2DEM6VBqafs1nr2OC2lOAg8HUJ6ubZuHnT2gKTyqN4tYEDuQGMfJKC0FnOdN8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903855;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=m884bW1IPlKxeK+WJEUOw1Tn6NQ6UoHO/U6C3RcB0cg=;
	b=1E2iXQDaGWL0jjZvZ7XT53R8LDrxQswlUen/Vu2Gc3OPhz3RxwU9j12+gfrwZM1/dc4/
	 fKsBKQZ798P1mYSWLm5l2qA/sHEsebKzLsDDndAzKaa6ouluw4wbxUMVA0g1ZSJXQ1Gcc
	 BBMGMRpthazo+rmbtwkGVeaStVF5BpvGU4UPni7SF/XoXKtuaANs2RHQnovVbX0JzmLwt
	 LamL8ci4UZSGR+cfcxVueo4s01bjJkLuVIN2hUgy92LjM+nROfwrVWEpwqGMoufJ7vjfY
	 bWA5admnX2uyC7kY/gKCuh8e/iS3+XAJ6yI34Fces43uPSdjWhGknLPYOlAQ5Uvzxkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iGwG12G3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uYnzDs4e;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A745606A695
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A745606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iGwG12G3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uYnzDs4e
Date: Thu, 10 Dec 2026 11:57:32 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903853;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m884bW1IPlKxeK+WJEUOw1Tn6NQ6UoHO/U6C3RcB0cg=;
	b=iGwG12G3xLLj1a+2EMrUsme7/AXsJAQM7pCvx9b15S0VFE31F6AwPml0AOE+aqx8osrZaW
	jhVWTXFVDmX4tRG1njgwpPhW0wGTvUqMpz8xZlbTKty2S0+lVKfIkIpoQs9DfROPXDBzv8
	1QGIVamx053uxSSYZeQZ35t3YzK+mjmMsSoPxhTKQyMPuSFVPjFke1TsBlw9PxeZzqM7HR
	OTtCwotkjH4dXx9kmsm/NdgKtFtkdCWwMkPi8VE2W6lqS/ug+4phXYctT39Xhik+0mY6kG
	b/k71m+jVaDiub0/8C/s86Fhn4FdhHZs5jexU9iH7ngT74SkKfwDTLY9DbsmAQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903853;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m884bW1IPlKxeK+WJEUOw1Tn6NQ6UoHO/U6C3RcB0cg=;
	b=uYnzDs4eqs727kD/uq08SxcKHsVcE6cvNbGhvDMAgo0nyC/yEjYLxqV30Dk6+smqLsYdZf
	3TDhy7ykKPTCCsBQ==
From: "thermal-bot for Tudor Ambarus" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/samsung: acpm-tmu:
 Clean up probe error logging
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261026-acpm-tmu-fixes-v1-14-0637431b7268@linaro.org>
References: <20261026-acpm-tmu-fixes-v1-14-0637431b7268@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690385212.2286038.16729433647263480838.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     2c87334ccee36f534f32d082f1e7ba9cd8355787
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//2c87334ccee36f534f32d082f1e7ba9cd8355787
Author:        Tudor Ambarus <tudor.ambarus@linaro.org>
AuthorDate:    Mon, 26 Oct 2026 16:01:31=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

thermal/drivers/samsung: acpm-tmu: Clean up probe error logging

platform_get_irq(), devm_thermal_add_hwmon_sysfs(), and
devm_request_threaded_irq() already log an error or warning message
internally on failure, so drop the duplicate call-site messages in
acpm_tmu_probe(). Also update the copy-pasted "Unable to map syscon
registers" message on devm_regmap_field_bulk_alloc() failure to "Failed
to allocate regmap fields".

Signed-off-by: Tudor Ambarus <tudor.ambarus@linaro.org>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261026-acpm-tmu-fixes-v1-14-0637431b7268@lin=
aro.org
---
 drivers/thermal/samsung/acpm-tmu.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acp=
m-tmu.c
index 0a3a5b3..df3af00 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -442,7 +442,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 					   data->reg_fields, REG_INTPEND_COUNT);
 	if (ret)
 		return dev_err_probe(dev, ret,
-				     "Unable to map syscon registers\n");
+				     "Failed to allocate regmap fields\n");
=20
 	priv->clk =3D devm_clk_get(dev, NULL);
 	if (IS_ERR(priv->clk))
@@ -451,7 +451,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
=20
 	priv->irq =3D platform_get_irq(pdev, 0);
 	if (priv->irq < 0)
-		return dev_err_probe(dev, priv->irq, "Failed to get irq\n");
+		return priv->irq;
=20
 	pm_runtime_set_autosuspend_delay(dev, 100);
 	pm_runtime_use_autosuspend(dev);
@@ -492,16 +492,12 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		}
 		sensor->tzd =3D tzd;
=20
-		ret =3D devm_thermal_add_hwmon_sysfs(dev, sensor->tzd);
-		if (ret)
-			dev_warn(dev, "Failed to add hwmon sysfs!\n");
+		devm_thermal_add_hwmon_sysfs(dev, sensor->tzd);
 	}
=20
 	ret =3D devm_request_threaded_irq(dev, priv->irq, NULL,
 					acpm_tmu_thread_fn, IRQF_ONESHOT,
 					dev_name(dev), priv);
-	if (ret)
-		ret =3D dev_err_probe(dev, ret, "Failed to request irq\n");
=20
 out_pm_put:
 	pm_runtime_put_autosuspend(dev);
