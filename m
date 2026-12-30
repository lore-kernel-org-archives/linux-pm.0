Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627571;
	b=KBJ1ZQ8/4izrRSNRYV95RzTbsn1xNhAmqoaGDXm9BwGP94geKxiEZ3fGSvjFdqa0dEwJ
	 TwLrzIIZLpwZAcZutVeRrbIh7ufQO+Jx5yHdWN/jtgVGTSqSwp/oLQuAGWQrx4BvuKx50
	 tzpDQPQrP4G/WHglhKoiNoV0DFxWRvJgwWc+nWGhL9ybIlYoB3BhwWeDr4FZBBLSXM79z
	 XSgegks0oY7DcrJ9qD/VWlA5017VoQJNdg/Nh0n2j+Aw7pdoV86kBkHayKSl06lfdRA3v
	 kornasP45/+H2Od94DDay+WAGwfGHH/v4PZUs41KRC02TUXefIENzd/J5XOCTXQbdbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=08SugUvCRrOe23YFHhgn416rJQ394Xc+B8b//cPTBf8=;
	b=OJtijc8Vmm1satqWYjqgUwtDKN6Kc7K8EXIrAndQwytcax0e57cg9Gh/o12zB3z97L/b
	 olylZa6StXArtPEHN1QCbV40v/EUv5zzWN3NDpFxq98Ylc7TUln2XPf+u1Xuw4dDXFtVd
	 OURmujwpkCYvOyRODkJHkwHK2kG2Czpu/01ihqadYdH0FDfeEXYKvQhnaGGz3iHhsD99b
	 lgDoIl3wrhOhvKohV+ZEGMTN1TePZlzzt3Z1LUI+cSK69KGaidOnTEJtZ/g5TREQcO/xN
	 oc7lyPgXvP5N4PRnvINv3K58b8CMZG3zSTGLxZK+XzMHj2mgAGOBaOgDF0l1kgdrQbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VO3QqWyf;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45532606A685
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 10:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45532606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VO3QqWyf
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6d6133ee1c4so6110671a12.3
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 02:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627570; x=1799232370; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=08SugUvCRrOe23YFHhgn416rJQ394Xc+B8b//cPTBf8=;
        b=VO3QqWyfkeuYrhwE/JPx/tLpw0bexF9HEacsKxqM7Mwn8J8nnzKfxXcFds8EKmJ4HP
         YoghHAU9V0DFRVqi0eXpohk6btTJvYTRFz3DW/+yTw81T02rzF4YwcQZWEdFRd4dOlhK
         9LuSO9raGiyJ+HyLQjpzBdN0XJQKWsQqINwxAtc7HtNfBMC7xXTHkfiNnx9y0eMAcS/d
         GBG99anTLPSQVCJYJb3zMdo3U2ZRRDcN1EAhKS9nPiHnQGBITLHN+giTA0nTcmxnkXoQ
         eykmann5Bg5FybPsOUitEhtoUjtsrl5HFit61RpNioVy2CfwG8zOZGmcUWSJ9lRo44kL
         r/3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627570; x=1799232370;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=08SugUvCRrOe23YFHhgn416rJQ394Xc+B8b//cPTBf8=;
        b=nGAGo9W+aMfHTxExO3j7ys1clCamyDtXGx9oc0ZbxsYm0KKvx6lOAChzl+jUiB+PJk
         iwnrSrd/TKomyIlJEL1Aa9ADcUo3wfMepNaDdrTuyJ6WutgM6lKESdmeMbvgTQdlDISM
         8NUQoLspScB86axuPeJz2FY69kYDaOiWIf7v4FjFlkSXbuSAkxbCQSY4Djiq2RcFWN5y
         TZCKL4izH+tBWqv/0/aEqmq+eiHp+nbN9G5q0lGntkOTIJTs8mUUAtCn7fovAFONpH3J
         zHNZ1wXHwI4+3ROTje5xUlcut0GptL33KqkN8VHRXLvN5KWvB5eCt4YKjQtT3iXMxsYV
         +P8Q==
X-Forwarded-Encrypted: i=1; AL+hErHuQ3MRUKTwUKfS/Y8I2jEXK7y3rFH2oOpNM079GKdkZNgyJcV871wFircfyrgjPnKEOZc2FFtpOw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEhKr3o09nMkJoKoEmnKfvf16Gnc8oqoP/S/po4ZKkGXU3GTioZ
	jeLVZAkbHqWCexWlzz0ae9zGmk2nbT/WoJQbzFFvX/90/5Vm4tnTBfGsbKTHuMuxxk8=
X-Gm-Gg: AZFdTZco1//qJa81MMEnpdER/xOQc9kinKPcc66ctC18XCJlp8dAZk5bMUG1leTZAre
	Vun69ZhvsfqQYSIocktjUiwqAn/xGadFrOUfZJSy1adJQDc74b2CgA+q1r9MZMOOq8ahTft9aEG
	FRhcSuGh9U7fGaYsWS/oeGulmrx8aG0CJDMiIkAeUgeyANw0YFt30ZPhNDb18pxSOI4vX/KOh5g
	CqOvsZykzGIRPph6uNgGLg5vMtH3ck/a7zhfTR5SWqnBWGrl4LY080PT3/oc0g7H6GFalSWucZO
	kiRI7+S+Up/BrgJ9qw8PeIxqtwR37J7Hke74rPLxosMbpj+6bpL7XudwjfF9NXfGXZjbZhqU1zW
	aTTaMZbfuBMMQwrJLFmC5/v+bVAQdj9fXSQM3GvPWVVm5wOP9ae0U/fwEGScqXgWYkKIAXJEbs7
	goA2q6vX8mjORNRwtK/LPys+nYeXySKDjtuAX1LuGU+SyiRF+rjVhr2UjXdZ7A23xVE/fDpVT7m
	qVO5ybwm4XQw4XL0Y+bs3D75AxS1z95QTAkoj5rci3fPT2R1q7jShfzFOX79G1wFV33LFfl3lEE
	EeQP5HCPRJqmEAnEZlp9OWwHPI4S9wVErzkarYf5iZCRS1wJIHOgBnVyaB/y6fxnlXTEXskVhC2
	2Hk5KCTc4F7lzZVZwexTHnZqtU0ow6ldO4/kjLug=
X-Received: by 2002:a05:6402:3512:b0:6d4:41b0:f6f2 with SMTP id 4fb4d7f45d1cf-6d441b0ff64mr11170161a12.43.1798627569745;
        Wed, 30 Dec 2026 02:46:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:05 +0000
Subject: [PATCH v10 4/9] pmdomain: samsung: don't hard-code offset for
 registers to 0 and 4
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
Message-Id: <20261230-gs101-pd-v10-4-634993bf6c3e@linaro.org>
References: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
In-Reply-To: <20261230-gs101-pd-v10-0-634993bf6c3e@linaro.org>
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2

On platforms such as Google GS101, direct MMIO register access to the
PMU registers does not necessarily work (writes require Arm SMCCC calls)
and access must happen via a regmap created by the PMU driver instead.

When such a regmap is used, it covers the complete PMU memory region
rather than an individual power domain, so the configuration and status
register offsets must include the power domain's base offset instead of
hard-coding 0 and 4.

Store the configuration and status register offsets in struct
exynos_pm_domain.

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 8aedbf0d300b..1487f3021b86 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -35,6 +35,8 @@ struct exynos_pm_domain {
 	struct device *dev;
 	struct generic_pm_domain pd;
 	u32 local_pwr_cfg;
+	u32 configuration_reg;
+	u32 status_reg;
 };
 
 static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
@@ -46,7 +48,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	pd = container_of(domain, struct exynos_pm_domain, pd);
 
 	pwr = power_on ? pd->local_pwr_cfg : 0;
-	err = regmap_write(pd->regmap, 0, pwr);
+	err = regmap_write(pd->regmap, pd->configuration_reg, pwr);
 	if (err) {
 		dev_err(pd->dev,
 			"Regmap write for power domain %s %sable failed: %d\n",
@@ -66,7 +68,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	while (true) {
 		unsigned int val;
 
-		err = regmap_read(pd->regmap, 0x4, &val);
+		err = regmap_read(pd->regmap, pd->status_reg, &val);
 		if (err || (val & pd->local_pwr_cfg) == pwr)
 			break;
 
@@ -192,6 +194,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;
 	pd->local_pwr_cfg = pm_domain_cfg->local_pwr_cfg;
+	pd->configuration_reg += 0;
+	pd->status_reg += 4;
 
 	/*
 	 * Some Samsung platforms with bootloaders turning on the splash-screen
@@ -202,7 +206,7 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	    of_device_is_compatible(np, "samsung,exynos4210-pd"))
 		exynos_pd_power_off(&pd->pd);
 
-	ret = regmap_read(pd->regmap, 0x4, &val);
+	ret = regmap_read(pd->regmap, pd->status_reg, &val);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to read status\n");
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

