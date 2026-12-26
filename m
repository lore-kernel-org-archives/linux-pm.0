Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273747;
	b=Lxl+1H6TEShSy7lyTpU3YWshZMtA7OHa32ZPFabgjZr/3zSal0cErcnnsuggRoziEn+S
	 +PV4AUxdOzbWCrciuiO5VClf1KSqAXUKSiBagZytks3GWfNxiRRfD+1fv87gcYZqXye0P
	 0/xpJjsG6x4PXdi4NBMFSZLZg2y4uTc8ojD8xSYv2A+QMdJebtCT9bHn/ncw4sHmjn7fK
	 tPMvK2UiPZHGOqpuTyBDWJvVXb5LEdSp5yuuR0Z9uOrUKUD4Ecc4lFw/cOedzIp7IjS6L
	 UQ9/2XfdtUenNYR/xubdk+BRmrJ/3z0RHtxQRVNoWk6squSdzsb95a0EvSvy+tQsRGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mFTZsZQFT9uOLGO0IbaPFXA/ai5wWfGBghWISJYshh8=;
	b=sPVK698oqwm2LftAqEmj47cVX4kiyENSNMiCty4oQeMb1WNPK9B73CURR7m8GnwsQOTP
	 fEkN3RyKychUX+iRmUcaLNbVBLRGN07PDQteTe7paH6e/0Ym3J/zQFH4JOIWsNsY9pk0G
	 4uZPniDcdr4EpMs1vHmxd6GqedkqiSR0xdysS6lqax6FKari8kqET34X/5YjRYW8vJ/rg
	 66QmvBXxQ6jacQ05WSI3z18OACeG0agYJ4sn4BdW9ph4XiaTcBfYmkGzh3AdVei6yekQ1
	 933ZwMihtkqAl8os+1Izfk//XC10dB2oJsex1Bk1gdF2h/9FJe5ctFeh9Nzaiw7nDcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=viuRuP80;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820DE606A681
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 08:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 820DE606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=viuRuP80
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so5389678a12.2
        for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 00:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273746; x=1798878546; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mFTZsZQFT9uOLGO0IbaPFXA/ai5wWfGBghWISJYshh8=;
        b=viuRuP80j9DyNydlYaujR/2VjWzM61O1R2Djr2M2we+0jwr4NN8oTLWkotKWUjzeVP
         C/c2PcYyxrw8LiQUajTYSg/EOOiTeAxObataJqw9crtoItzJ1gq2QGym7aurUFIjjWx1
         BWDsEl+AnTKTT7/Fj/E/E3HkZcrQ63uwYScA0AEmRS9H67Rr2UIxNB9Y9S0YIPs4gU8l
         3EwrwdJJHRUe8jROGXQ2fuS8qQXwEPYSCq5hrX1xQTKifYP5JObIpzx/9J1ZluNYsEh/
         Ks1myOug4kmHmGGXmbl5AL1zwNfmaj8fi7aUP0Mv6sHkQqCqmey+uBMv6zMDGeclv6sz
         aexw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273746; x=1798878546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFTZsZQFT9uOLGO0IbaPFXA/ai5wWfGBghWISJYshh8=;
        b=hcy107SPJ/Qnsq4ylIlRsttOdeGPPqcNtD7UZ06f/xSqeQKu4JrID+GLksGRs4vmW7
         mhAQjB6Wsth/lwlY/NGDOGuQkkcR4H/N18wh65M61aq8COwN4ptACBU/3GgEkLYOonN+
         mgy6cUKmuV2Ban4NT4iDm5o9oR7dWSFj0551fMVeB9znJO7HKB9MsBEnNgpMgkAXlQHQ
         TVeVCfpbaRJCogIVEeRL63nHgafWXor7tEGnwBapGHx78ZZ+/h4QcFdttoQD6SxHp66F
         IVSwMeZ5yt+LeH7EBzzkmeYyoTvBqjFZvucOjfChfheb29mhtpwHVDOa1rkws7sn0f3O
         /hRw==
X-Forwarded-Encrypted: i=1; AL+hErFjQw/1InBdLp4/M7YJEIHxL2pwaL4Q2Jfu2kh24rGfky7wOcCtzlw5qI9fbFRhaeRFqtseDTVD3A==@vger.kernel.org
X-Gm-Message-State: AB4q+uH6ThLR0fkfGttB6oP5BTRbh3ysFdAevpVAWN3th5MupYWC1g8d
	vwilfMh/f0MvpgEdLqvyfHbHcHJ+Hv0SnqzGak3d/AP71NHWgqxTANjeZky27ANM0xCbCEFft7a
	GuU84D2M=
X-Gm-Gg: AZFdTZexOAPhL7Gf4jfwQheRLG8fxA2aKFe8Gj5uqGaNe9D/VhfE+TTalmJ7jZiudKf
	XuBJU7XHmjV0o9wduCbDNGi6AG7bS+BuTrRDV/OFvNwunxpRRpQQrG+AUH0mKIdZic0tgHB8sPA
	ZWHn0tqUT5wZZvA2IqCmADruwhpiZc5bYzLzdX7/rXJhw1Nx0IFjkEBfifgMYvWSch/17tQyHwy
	I1JSomAkOrlhdp9SsLt1pewbQ+Jx6eZ+nLf3xBX0PznbKZ0hr05xeLIXlqBdlJ0xi2PiuO6TVQz
	K5gHvh6ILTSn/Ody8Hf2esbDiaWEVdSgoPrsXN0ahw3dHe9TH6aQIKrmsGxpVijU7XOiUAYr4SJ
	sI91z+geH9eK/GADoeJbQ4mW7mt8Gg3tLQSf11xj70BoTi4PLWdNe2/7pZ5rFmt9ExZiMGglepq
	oPWT72xQ/I8Z0SS8l2kSRtd8vEIOp7J5wjyevoxpJuIhdwOlB+6fkhQi7oY60SieUTxW02nLf/j
	UUlqauYw1Vyl1IAU+7YrYMi7p2c+MnWqzUjW32zS0xImy6+oeeMT2vV5NFHOLluXJp8JBzUjmbQ
	VjlXBDflXJqChyjP0ZQw0e9zuuOjJH0qrrzuX5T9OQgjdQJD9Fol0h30IQD/lZwUGo+WYs9300r
	rIb7/fgHi/TSahoAYx4R4sqM4Vukkz6WqYyolM9WRrfIMK6AvDMQoeMMOnMHQ
X-Received: by 2002:a05:6402:42d1:b0:6d1:9179:d51d with SMTP id 4fb4d7f45d1cf-6d2ffda36e6mr7012781a12.35.1798273745913;
        Sat, 26 Dec 2026 00:29:05 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:05 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:56 +0000
Subject: [PATCH v9 3/9] pmdomain: samsung: don't hard-code offset for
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
Message-Id: <20261226-gs101-pd-v9-3-82aed26e3e52@linaro.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
In-Reply-To: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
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
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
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
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 6b2d6bee30a9..dabab5c9d461 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -34,6 +34,8 @@ struct exynos_pm_domain {
 	struct regmap *regmap;
 	struct generic_pm_domain pd;
 	u32 local_pwr_cfg;
+	u32 configuration_reg;
+	u32 status_reg;
 };
 
 static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
@@ -45,7 +47,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	pd = container_of(domain, struct exynos_pm_domain, pd);
 
 	pwr = power_on ? pd->local_pwr_cfg : 0;
-	err = regmap_write(pd->regmap, 0, pwr);
+	err = regmap_write(pd->regmap, pd->configuration_reg, pwr);
 	if (err) {
 		pr_err("Regmap write for power domain %s %sable failed: %d\n",
 		       domain->name, power_on ? "en" : "dis", err);
@@ -64,7 +66,7 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	while (true) {
 		unsigned int val;
 
-		err = regmap_read(pd->regmap, 0x4, &val);
+		err = regmap_read(pd->regmap, pd->status_reg, &val);
 		if (err || (val & pd->local_pwr_cfg) == pwr)
 			break;
 
@@ -188,6 +190,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;
 	pd->local_pwr_cfg = pm_domain_cfg->local_pwr_cfg;
+	pd->configuration_reg += 0;
+	pd->status_reg += 4;
 
 	/*
 	 * Some Samsung platforms with bootloaders turning on the splash-screen
@@ -198,7 +202,7 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	    of_device_is_compatible(np, "samsung,exynos4210-pd"))
 		exynos_pd_power_off(&pd->pd);
 
-	ret = regmap_read(pd->regmap, 0x4, &val);
+	ret = regmap_read(pd->regmap, pd->status_reg, &val);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to read status\n");
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

