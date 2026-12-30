Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627572;
	b=TWcqwl0gFGed3j4J/ngE8aFloZmHiHUbq8u8hdc/GwWuobhJHsSHWRgWMxN95OxbZmeE
	 5NQFHlon3P+5Z4toKtG6WrFU0dR/2Hfc4ksOitDroCqpr679E5kuEkD2AePnVGFWQyHDN
	 okGt4Fq/LEg38ElfPsNN8tq+e+R6Ffvdkgod/g+0K48nlO0cAVdFhb9zeBLAsxjWPQ9py
	 9/khuGpNK4/b48JQJA5D9DLR+jgOJpoIESM27ucc/AyWWFKV70og/bMkH8OQFpcE/5xxu
	 Er92TLYWU3L4udVFd8YjpjKsXZHLmj7UXBX5aXKnxHJK+iuGzpy39VQti6IT8EUYzuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=iBlv0viIYEznP4dtSAnHUY2XFXSeU+NXKJ4+QRLzCnw=;
	b=o29oDrIw5830OTvSrGrJ5Y5RfWafu0l8IaUhePiA6EHzf6cdjtxINq8EIZwwr8t5JWad
	 vxWsSwf9gS4HYLVffundYmKve7bPGHpn3/LIwqlZCqk/hatuZtqZNR2G5JHgbhCI0hGiz
	 Ot0FndDTBXtBUufaVrqVkbJz/lUYI/SmHv3I6E8aVRnTfyJIsXPcnX3OHz7LtXuuUjt/g
	 +WKLoBdFCkScfa/uMNXkJ1rypWyrhndK3QMxTGMWRZSUHsao7vFqpfLFWUaTI7zKP+tpa
	 wDuEbPCTmgOVYPwM/JKtKlD4Vo430s3GAJk3HB0v1L4zOVlUrWlGPx4LYmx0k0Li75Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T30zhVKQ;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3B1606A685
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 10:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C3B1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T30zhVKQ
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6de557d8b86so2744712a12.1
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 02:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627571; x=1799232371; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBlv0viIYEznP4dtSAnHUY2XFXSeU+NXKJ4+QRLzCnw=;
        b=T30zhVKQU5z3QdQKwLk1QFjnRwI33+piWGcx/9zuznNYSTPKhnTZPDNFrXkhZ90yj+
         vT8FeAJ8X8oDsa0KMUbKCy6FMYo7RCIIsVgmdZWIuSyVQVpeLjPSZu5/HU+QwQTkhoTP
         hcbXzMOGM7OKio3Gw3uKMqBTJqtJqXf5rat9Ma715+szUIwBGTg5XHSnP91iUtrIYwmG
         6f6W0fZwcyLxvLK/atzjr8P+yM3V/LUdrBGi0y+GdwinEhdymz8JAvwL0909ocCDHsL6
         tHqPl7drMIAYFsqC/XGJBkHWvYPDL6+CFyEk5szBcto8qjH0N8NntiDkYFJzQyNErkW5
         ioRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627571; x=1799232371;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iBlv0viIYEznP4dtSAnHUY2XFXSeU+NXKJ4+QRLzCnw=;
        b=eXtg0tvMNtDeSP2YzCE+2pCYM9mcLr/4taVpHlmjDMTZ1m/Zx3qjtjX/cnYrTsNAFx
         BQUZK2JPq3xfPMPwZ+dzED8BvbIwpAjR3rz59qdaFBsx2Q/Fy4Cpu6DixCIo1nE8MCJm
         lXVHhFrWovaVMQu0NM7hU9Xpuwg8/rrcyPaiwDUH0uPQyef4q5elRIMXVlV4a9JIXLqZ
         Detvt+6wQeTOsgHn+8l2mU1ytyYssggkUG3KOkp332PQDZdlvXZzB4BYKOVbK+XU9kqg
         IpspfLkAWMUl8h5XABFRhhXuPZ90TH/gALX+TlCKnLApj2mrjawkXk8E+JfUaTRUcyZl
         tSFw==
X-Forwarded-Encrypted: i=1; AL+hErGqsGjcy6vrl0jYza64GFhTRs2op4fBBHqTtvE+VladytugKsxYt5XlMmE/AfUMyJlicnTB38Jkvw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEqH98aveMvCHnnrBnOZVBp2SMWNVd+CFFIroGVQIEhxpN/vk8f
	cXkUNCqzO26tKsNWsitZuW2oSljtSu8bAvGxVgJKCwmXWq7qVKgodlCK8B2VRvdPBQ0=
X-Gm-Gg: AZFdTZfclTsRVy9hTpmCE0/Xvmpo/UWHp6pSeu0uHpKQFNhKgNbxvZzMryJV6tjVezF
	7U0g6NJpaQcwfSo9LMhuGTponKjkNA1jVVn5caCy8aqax/AQ7g2RJ3/JBqCxYSDlcyE4SVbKKmQ
	mYVIC9g8BhvmrKEa1OmZmoIMXNo9geuF02si3ia5U1QbnCCSBmpkAstDShnNFWJqtj1eUEC1bh6
	xB4TZRFrCrnG1GudjrXcJ6Zj3ceCc6NtkpOPwJ53XD46HSpsgH9eNkP7TetnjAZd6mgoxLWyS+q
	J1HpS2jAzxbHEU+Q014GLSxhCN7uwsqAa1fih4mnktg4OEDik7eefgS5aGd8uiqV4SQ5g1p9qFu
	fMKpQdj1THvSqqLhtspijTBNGDfqf2fwQgmun0SctrIOk852ZZT0F9nce7Wm0Rp1lfC7/+X8Q/N
	alSMtuULhnk0rOWm7fsywFgv6Hu4ihHU0L+ChbrbUhr8H/Hv4CkUu6iCgnUNLmS/l7z/XuQ+v1K
	nMpC/knXGEhiL8xaxVdf2MB91IAsQ4XAikRS84/AL9Nd7DJHP2wzT+UyGv9TvXbD5XCEXTIhV//
	3Agfj+5Tg1lf6FxLxbMRnaQvmpJn+mzz4wfJwwaX531nEgw33TXVkO6tAS2XC9oyW9s7nfqdol2
	zmpJhTP/oFT2Dpsh6KlP4iDzfXHvpwcKKygPien1enCf4B6vPitjnpEWw2i/C
X-Received: by 2002:a05:6402:5003:b0:6b8:854:da16 with SMTP id 4fb4d7f45d1cf-6d2ffabcff3mr12834688a12.18.1798627570723;
        Wed, 30 Dec 2026 02:46:10 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d124ad6e32sm8043189a12.7.2026.12.30.02.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:46:10 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:46:07 +0000
Subject: [PATCH v10 6/9] pmdomain: samsung: allow obtaining regmap from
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
Message-Id: <20261230-gs101-pd-v10-6-634993bf6c3e@linaro.org>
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
PMU registers does not necessarily work (writes require Arm SMCCC
calls) and access must happen via a regmap created by the PMU driver
instead.

Add a use_parent_regmap flag to the device match data and obtain the
regmap from the parent PMU node when set, computing the power domain's
register offset relative to the parent's IO resource, while keeping the
direct MMIO regmap path for existing SoCs. Select MFD_SYSCON so
syscon_node_to_regmap() is always available.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

