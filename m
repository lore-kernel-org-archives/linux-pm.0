Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273752;
	b=INQdpg6l92yNJvtnD72jBPIDMOZlwl6i4ZywyGK5J6mufNwkZZkn+FjPlZ2j6qLZyd6b
	 SwMKBMjR5wRnR+JxUeYNU4RQzjtnwo/6r6ucPRwe1fMpefu2H/JwotDt6BLm+DMm1zkcl
	 eUsJmvQmVXIXO6qieLhuqmlNJ/Z99DvUHrVHVA5aUNXj1iV4UaF1rbAZvFBjHS5MI2X71
	 t9mzraKCQNfHPP2IigDfUn2MEC86DGh8m6xmzoeaXlZS5Jso4uhDJmUQI8bZgS4ovu942
	 E/4jKcZ+ucFYXvJGe/2Q2qyJxTTsJ0xWPm6G1O9+IP8AK5no+bsSjYW3DUJF0pyiNAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=tqm6dfbWGILT8UPbOYW8Dl0mfrNimkpu19jk62rhi48=;
	b=wJe6TnaKVERMVQtaDd6xBcLSBtV5/4c/+lDsZwBM3jKs6Aq00z/zdy/TG5pyEi3a7IeZ
	 t6naRcSKcTRV25Tqz9ZNWAD68xxvib14AIATonM3A+smJxNklw64P77OSqoH0cJQm/AIw
	 F4BqGhj9Ud6y+/TMXooMjurllAj+fl58K/MeT+MhmuhBLp2tblAwocEACWw0Qf48/lyp9
	 Yu1jI3XrHi5a7caQoYwl6l3gGDbVmN8R2d0K/64yJY7qGlkdpRxgwjm7qJWZ2O1dwmTxd
	 Ek/oUzou2MkNJWa1f8QGQkswefRhhLn9LWidY/EI2U8k/R6xRfjir7dz01NKJTYdGag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uIByi+ge;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85AB2606A684
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 08:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85AB2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uIByi+ge
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so4925672a12.0
        for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 00:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273750; x=1798878550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tqm6dfbWGILT8UPbOYW8Dl0mfrNimkpu19jk62rhi48=;
        b=uIByi+geWIooapXbJwTK2hIk0ve+8LfLghbdLN3k4JGauLslD93bNSPwvj0bTgBoap
         QTyP1Qew8KTj3vsdnGJG8vq7i0KmZ3H/ZeVi1qct44VY9iiB62dcjt0oltnFlNeuGrBb
         zKmr3vPW0n+T/8P/SAq3fVP40VEufAHcmuMFIMVv8W5OfDwrb84s4cKseYHyHDOVrvwP
         cZ4LvhkfzaMOYK85vbrOV8nGrQ/msXiOwcYHOEaLzURuq8lS4Lm8Ec4NlI0MCjc6Jegy
         lRHftPHgkZ9Bk7XSjvaPOGiT+yWlSrXXXXriGlySZx62OyxYsVR0bwIgs96xa9eQRXEN
         Zamg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273750; x=1798878550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tqm6dfbWGILT8UPbOYW8Dl0mfrNimkpu19jk62rhi48=;
        b=d3exoazyLRhPYkP0jnoDzyyVwuu5RUKSQPcMieEZJpiUlvnphUIt7OyN/b/6hC8MV1
         B3wB6ZSojyeTkpx9WUodf1QwS+0BDs/IFDVMWsUaADasG6FXsKCUkfDJ9mf4APO9HwAN
         hy4lKKZE4Li/tuUeVYMxC23OC6kD53GR7vGdRnejmUoxe1HglV27j2mWfevDmP141vMW
         zid5JhddBAmRusKLYGAj2sRZKVOnIzzZ35xCO1hnA4RjopYJqu9nIl2QLYP2Xyc+OaHn
         rR6p7ReIOlYD9cmVmdhgzkzP4ciAx+NW/Hoz4vR4NA5giV998ORTzKrA1k/4xNKiXPls
         F3sA==
X-Forwarded-Encrypted: i=1; AL+hErFEmhFytjKtBs0i/eTL9WxeUQ29SMNciDunCZQ8Tre+2gUFbmPJjaZt9bnD8GQ6R9ZV1cWlsIy2sg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG8lzCCbec45OqwaPbWuxdbIPF+JJfQMrG1+k1z9UfPr4vG54pN
	d8YuINZs4w07G06n1kb0cRakTgYo5TWMccMawQzQ/E8OdFeQFS7QLga/Tju+4mKuDeoOHsP+G4F
	IH0jFt2A=
X-Gm-Gg: AZFdTZfZrVqp7nRXNrY8jma9FmjZFEl5KXtgkEdOqq3g3OlcJtlvuo31R1WeZogwSOW
	29VG7fGZhA/087FawxZ2DoR4V7SJOZvKxQcbefdSsEsslzpBZRsL/ZTeUK8LGqPa98YjJ8tMquN
	Us4408sCI+GIO/N9LSqb8DWnxUf6ivVIjoS4ybXiJcG3uEc1s95FW4Ut7db5jc5iNTTYy+Gcz0Q
	/WlCNviredswcg+FK6tUMv9SB0vvu+Ma03WDEybG59e903PJiLUs1RzGE0uLaj12fv0K4gAtYK5
	r6KYuMvlY+5zMmkpCRGHc0PDq4oQfLik+txK6uPjWM59y9xhS4G8aH2m4rfQB6bwXW/obqu4o6F
	WalcStPYs1NqtppTnMfIc3iUCoEXFyV5ODsj2YwOcc6gw/ai6tQYec5q8+nfI9HxAeo5z0q/wVw
	omWyttwazfDabm14E3MIPG8HMYRTWpIb2OtsrixwL9A0yEqqDv9VXGkkCTrvDKs7IIE/KIMbHWy
	7NJGBhggjIP6BJPKz/t59vS8649pOoW2fHACJiXm0IcDqM29XGeOSAg8C7Y9ejqY1Jd21VYb9MO
	2zDdh3zXb03lzjFZrhu/G3QQje3mDLS5bHF9G9C7JEfy+yWElDhD59Tl3dlobiN3U8bF5a8/7c6
	IB9uM5W20p/cbDwGhqfB97gC6Hltn6XKAK0O2Gus=
X-Received: by 2002:a05:6402:4287:b0:6cc:db97:4d9b with SMTP id 4fb4d7f45d1cf-6d30055976fmr7747928a12.43.1798273750005;
        Sat, 26 Dec 2026 00:29:10 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:59 +0000
Subject: [PATCH v9 6/9] pmdomain: samsung: allow obtaining regmap from
 parent PMU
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
Message-Id: <20261226-gs101-pd-v9-6-82aed26e3e52@linaro.org>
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
PMU registers does not necessarily work (writes require Arm SMCCC
calls) and access must happen via a regmap created by the PMU driver
instead.

Add a use_parent_regmap flag to the device match data and obtain the
regmap from the parent PMU node when set, computing the power domain's
register offset relative to the parent's IO resource, while keeping the
direct MMIO regmap path for existing SoCs. Select MFD_SYSCON so
syscon_node_to_regmap() is always available.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/Kconfig             |  1 +
 drivers/pmdomain/samsung/exynos-pm-domains.c | 45 ++++++++++++++++++++++++----
 2 files changed, 41 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/samsung/Kconfig b/drivers/pmdomain/samsung/Kconfig
index f7f21953ccae..fa22b1d8d5e0 100644
--- a/drivers/pmdomain/samsung/Kconfig
+++ b/drivers/pmdomain/samsung/Kconfig
@@ -4,6 +4,7 @@ if SOC_SAMSUNG
 config EXYNOS_PM_DOMAINS
 	bool "Exynos PM domains" if COMPILE_TEST
 	depends on (ARCH_EXYNOS && PM_GENERIC_DOMAINS) || COMPILE_TEST
+	select MFD_SYSCON
 	select REGMAP_MMIO
 
 endif
diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 7c0237aae31c..a0e42943624c 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -14,6 +14,7 @@
 #include <linux/io.h>
 #include <linux/ioport.h>
 #include <linux/limits.h>
+#include <linux/mfd/syscon.h>
 #include <linux/minmax.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -25,6 +26,7 @@
 struct exynos_pm_domain_config {
 	/* Value for LOCAL_PWR_CFG and STATUS fields for each domain */
 	u32 local_pwr_cfg;
+	bool use_parent_regmap;
 };
 
 /*
@@ -177,9 +179,13 @@ static int exynos_pd_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	/*
-	 * The resource typically points into the address space of the PMU.
+	 * The resource typically points into the address space of the PMU and
+	 * we have to consider two cases:
+	 *   1) some implementations require a custom regmap (from PMU parent)
+	 *   2) this driver might map the same addresses as the PMU driver
 	 * Therefore, avoid using devm_platform_get_and_ioremap_resource() and
-	 * instead use platform_get_resource() and devm_ioremap() to avoid
+	 * instead use platform_get_resource() here, and below for case 1) use
+	 * syscon_node_to_regmap() while for case 2) use devm_ioremap() to avoid
 	 * conflicts due to address space overlap.
 	 */
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -188,9 +194,38 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (resource_size(res) < 8)
 		return dev_err_probe(dev, -EINVAL, "IO resource too small\n");
 
-	pd->regmap = exynos_pd_init_regmap(dev, res);
-	if (IS_ERR(pd->regmap))
-		return PTR_ERR(pd->regmap);
+	if (pm_domain_cfg->use_parent_regmap) {
+		const struct resource *pres;
+
+		if (!dev->parent || !dev_is_platform(dev->parent) ||
+		    !dev->parent->of_node)
+			return dev_err_probe(dev, -ENODEV,
+					     "missing parent device\n");
+
+		pres = platform_get_resource(to_platform_device(dev->parent),
+					     IORESOURCE_MEM, 0);
+		if (!pres)
+			return dev_err_probe(dev, -ENXIO,
+					     "missing parent IO resources\n");
+		if (!resource_contains(pres, res))
+			return dev_err_probe(dev, -EINVAL,
+					     "resource not within parent\n");
+		if (res->start - pres->start > U32_MAX - 4)
+			return dev_err_probe(dev, -EINVAL,
+					     "resource offset out of range\n");
+
+		pd->regmap = syscon_node_to_regmap(dev->parent->of_node);
+		if (IS_ERR(pd->regmap))
+			return dev_err_probe(dev, PTR_ERR(pd->regmap),
+					     "failed to acquire PMU regmap\n");
+
+		pd->configuration_reg = res->start - pres->start;
+		pd->status_reg = res->start - pres->start;
+	} else {
+		pd->regmap = exynos_pd_init_regmap(dev, res);
+		if (IS_ERR(pd->regmap))
+			return PTR_ERR(pd->regmap);
+	}
 
 	pd->pd.power_off = exynos_pd_power_off;
 	pd->pd.power_on = exynos_pd_power_on;

-- 
2.98.0.rc2.307.g244b56dba8-goog

