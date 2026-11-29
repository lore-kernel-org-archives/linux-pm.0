Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981096;
	b=TvkdstMqHt/u+GPaHeNO5Vgp9deRBEVT91GVnNfbCysrfCDBNx2NN0xwuhCyVb14hWDO
	 KzUkKTEEtHRDqjvzj9KVvfNaGnGk3++akozNPB6vNQxYajCODNT0l0qhlTDBZruaOUNEy
	 GZOVGUP8ztM3I5JwWcUrX0XvYYml35YdoY+QfTSVPzS1cYoYmIdEbdDISLVwojNiMD4AW
	 uuKTrsjNsHSX+m0Pa7BoaiSkoZyPOmWd0clbBNzjjUiFMcu6M4llK5ogsq2lJUinlb+gj
	 pwQrp19zaj+Yv56Zvxt8fU6KyXYFc2AnJziSC/DAgBc4kNIrHcBfysSRpjSGKzDN9HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HO5YFMWvn/yBF2dLUIv2PwuKmDvLW5aFhtT111wxskU=;
	b=CQlaO8kh1LAYp0rMWbbdaK0vkji9nccnwy7ckmbwTtOXbaDDqk1T5TQ7lvki/m+zJ3Qo
	 +mhfqDGsAsD35bCWhTme4zTnwSKreueqTMoSRN47MIQkHoChe3TwTvCOLF4MLbqgAjW6m
	 hIqq6TOKQnyYRRIftgGdXCy0XGD9xPnvfjd5oXrL/7ooVc9rh6xcIYoHwbKc5Jlf54QBH
	 TSuupVgPC2COQUAMJ7n7N74Srdv2NzHo33zRo3LEXGgagMZxSxWgf6+h8FnyqdbI7AjQ8
	 tMOX3MVSq5ZEgKGX3A2M2rYUj31z/sSjYKERt38WYD1tG8B90qAT8SECuEj33NWlsVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlCe44zI;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F8B606A323
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 19:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F8B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlCe44zI
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3ae2fb3fe2fso90627491fa.2
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 11:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981094; x=1796585894; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HO5YFMWvn/yBF2dLUIv2PwuKmDvLW5aFhtT111wxskU=;
        b=TlCe44zILSz/X7qZxUeQAaAkbNGnSzJQ0BnLHWDClz45Pl+/F8jOyl6FX0fXHPYn0S
         zCe0qzi1ObtgaHWIIKt5gZ2iWZ/el2LDL9mC8V9FRUa57lk2xcQqLjthe/Lgco+xKgkB
         VzyYBXxhWEf+OYspDOKCs70BPUR/IeCaTQIMJ0dUIl27lhjkTyR56dIJ/NfeYb46Wvmb
         q9UUgeBl6S6yijdfFPKTgEqQyums75gKe8ka///LiiggO6bXXOTU4OZSstYOXhkIqbIb
         WJWb6wplO9mCw4mLXnYI1kb+FfgpXbbmnEB0J4vi5xsGrlcRm0IJfoivhyC5folgGrhq
         BcVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981094; x=1796585894;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HO5YFMWvn/yBF2dLUIv2PwuKmDvLW5aFhtT111wxskU=;
        b=Er8A9QS2t3ccylvppfZ+9a9dvGOmWZB379WK7+vtREEpTmhYfm2fZcMRMVGnnlAeLc
         wAhxhvfM7Rzx1YspTZD7k4nMuTPQmoxpK0Y5VCBwVgPhcH9R9V8B4MfrkQT02k0YA7g/
         Q3DCTiwqovTkMOCXHtfnp+OI5X+B6LPvH00R3PXIF+XGeSLGsEe7jWkOxvczH02GzOwO
         7KrScV7EYyfrYViC2g+BvQMKSMKO2pblunjxsQpavzJdPTAq6JRkwz8AtQYDKsWzLWHY
         ooAXNCWky3o471cvDw4RlOTaGz8VSCDs9fJfGE38lDw1+mO14FTf6+qpHVHlgGF5zlje
         Jvrg==
X-Forwarded-Encrypted: i=1; AL+hErHIwTCoHxEIM9EmI3Ha1AqvTZEG1TqfYX4bjs/Gu1oz2Tm6mZHoQ1kE3gIBJ6jBn644Zi0p35db/w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9rQAL8nB5Z+UUrxGwZTtW5gCmeCz31G7Brf3PcSXBSiclzvzVk
	wmX4N8mQ/eCGbrICEDaAexKJNfPjvYWRMhMdpUj1qCNCedxa4IhLOEm4
X-Gm-Gg: AZFdTZdvJy1pcf2msaR/brPBCbT08PZo3v47mSA9vpJKpBHQO6hRQz2SnGLSMMXCQV8
	srLlNXgArDwNlLYVVG6KcmvhiHisG9lxFrvE1Rf0YmPOaUVPmT47am7ASMHJWKRgT/ZJUqXV+5W
	lJbSHN93d4tPMtPKVRM8fchIsPQB9LKztlsC9Acu3f5M9MiSkAPlAm6DsAzsxSgYbtcqlvooTR2
	fP2D+UNL5bedyylEjb0gLFl/aO8wSSm2k+mjKN5wgr+NMjZgPi6IaSeDuujSurViKofg6dMdagG
	0wZ9tES+pmAf9sk6fFCPWqzdsxb2OyyiA+HkGeR/AkOeAbuq4XhnNK9CoiqYYBGMcAzOdvVlBF3
	f1cfyAEACDIkhF+WCfvmkzDAFH9RLvSk3IeRoBMdQDXBWpOWIxFvn/j/3c+RmRyutKt/AlDupaP
	wvTiJEN7GeKd8egruyyD1rhROaB4GFMk8Yg9pQf1atLfZ5Lw/mXZnHU4NbvTIjVU56wPi/7uXyY
	NEtuMs8Mntdb9exKWOMU+DRJ/2x1enMNFlgzzQjWvPaIYVrvr8y/GkdvQxPy1JfZLWTJRPslADw
	Zcb74AQAYpeFVXockCf+iHom8SAS8w==
X-Received: by 2002:a05:6512:224d:b0:5bf:d0d5:3b12 with SMTP id 2adb3069b0e04-5c1bc805a72mr11263152e87.42.1795981094205;
        Sun, 29 Nov 2026 11:38:14 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:38:13 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] pmdomain: imx: gpc: Abort power-on on reset clock failure
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034233.2.15063208684049946861.pattern-ext-127.22@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

The i.MX6 GPC needs the domain's reset clocks running during power-up
so reset can propagate to its peripherals. On i.MX6SX, the PU domain's
GPU clock can fail to prepare when it uses a PLL3-derived parent and
PLL3 times out waiting for lock on first prepare. The driver still
requests power-up, disables and unprepares the failed clock, and reports
success. The unmatched cleanup can trigger clock framework warnings.

Abort before issuing the GPC request if clk_prepare_enable() fails.
Unwind the previously enabled clocks in reverse order, call
regulator_disable() if the domain supply was enabled, and return the
original error. Have both DT initialization paths release their clock
handles and return the error before initializing or registering the
domain.

The tool traced the error paths,
ran git diff --check and checkpatch, and built the ARM i.MX6 GPC object
with generic PM domains enabled and with PM disabled. Runtime and
hardware reproduction were not performed.

Fixes: 00eb60a8b4f7 ("ARM: imx6: gpc: Add PU power domain for GPU/VPU")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/pmdomain/imx/gpc.c | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/imx/gpc.c b/drivers/pmdomain/imx/gpc.c
index abca5f449a226..d881e4d61a40f 100644
--- a/drivers/pmdomain/imx/gpc.c
+++ b/drivers/pmdomain/imx/gpc.c
@@ -101,8 +101,11 @@ static int imx6_pm_domain_power_on(struct generic_pm_domain *genpd)
 	}
 
 	/* Enable reset clocks for all devices in the domain */
-	for (i = 0; i < pd->num_clks; i++)
-		clk_prepare_enable(pd->clk[i]);
+	for (i = 0; i < pd->num_clks; i++) {
+		ret = clk_prepare_enable(pd->clk[i]);
+		if (ret)
+			goto disable_clks;
+	}
 
 	/* Gate off domain when powered down */
 	regmap_update_bits(pd->regmap, pd->reg_offs + GPC_PGC_CTRL_OFFS,
@@ -126,6 +129,14 @@ static int imx6_pm_domain_power_on(struct generic_pm_domain *genpd)
 		clk_disable_unprepare(pd->clk[i]);
 
 	return 0;
+
+disable_clks:
+	while (i--)
+		clk_disable_unprepare(pd->clk[i]);
+	if (pd->supply)
+		regulator_disable(pd->supply);
+
+	return ret;
 }
 
 static int imx_pgc_get_clocks(struct device *dev, struct imx_pm_domain *domain)
@@ -191,8 +202,11 @@ static int imx_pgc_power_domain_probe(struct platform_device *pdev)
 	}
 
 	/* initially power on the domain */
-	if (domain->base.power_on)
-		domain->base.power_on(&domain->base);
+	if (domain->base.power_on) {
+		ret = domain->base.power_on(&domain->base);
+		if (ret)
+			goto put_clocks;
+	}
 
 	if (IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)) {
 		pm_genpd_init(&domain->base, NULL, false);
@@ -207,6 +221,7 @@ static int imx_pgc_power_domain_probe(struct platform_device *pdev)
 
 genpd_err:
 	pm_genpd_remove(&domain->base);
+put_clocks:
 	imx_pgc_put_clocks(domain);
 
 	return ret;
@@ -375,7 +390,9 @@ static int imx_gpc_old_dt_init(struct device *dev, struct regmap *regmap,
 			if (ret)
 				goto clk_err;
 
-			domain->base.power_on(&domain->base);
+			ret = domain->base.power_on(&domain->base);
+			if (ret)
+				goto put_clocks;
 		}
 	}
 
@@ -394,6 +411,7 @@ static int imx_gpc_old_dt_init(struct device *dev, struct regmap *regmap,
 genpd_err:
 	for (i = 0; i < num_domains; i++)
 		pm_genpd_remove(&imx_gpc_domains[i].base);
+put_clocks:
 	imx_pgc_put_clocks(&imx_gpc_domains[GPC_PGC_DOMAIN_PU]);
 clk_err:
 	return ret;
-- 
2.34.1
