Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097640;
	b=ADQA5PjJ84bj4DqrHs58bKDl5HmyxW4hE468RgQ+uoDB65oFdS+hxVWAC9pSyRyIKWRr
	 amNTuNTLsDvEo8w7JnEFm0KxLRObua1pV2NdQ1tAi8Vcgi0wToJaoy35Wsyt4/ND3+c84
	 +8ewTO0KdTbbV5HShQMP1O04UWkRxVeueofZGpMGrWTy2LZ2gqEhfq373hBc7XGgkhdRl
	 2npkr90QIq4dZd5E/EIc5NWA9vu26tIi3vmWETiQZhgndlUrOE7lF0eFEHUJfVvZhvrIJ
	 OasDLCeiEDz0aKQMg5nLrZCt5kAcDYbPw2y3thJ8LJdYgV6PLtQWuUqt0yW9fKzOrTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i587rbj+I1bgOAQapgX+N/H8bZJHSHwMkHXjrbTWbNk=;
	b=x3daKwh/dHWnhveANni/+sOBW9ckVZOFv9LcXXKaa1Np+fGK/DZgmdZyE39wA8zPvTXI
	 NaOlp36it/89GuaEfANKUVv9wljHIkL0/j58T4JLZlJl35jQafugi2AX03nF9pUQdmz4l
	 CZQWxyos1G7gpO+FvMhOFF6a/xNEiZNHBqLwS7gEGNph78omQSuUe+4YLyqgBxtcgnD+d
	 z604vk9qBItp0V6aQ54cjzIf93k0B8VGjgbr3cQgv94uUZGpkZ/zkBvj4JycY5mzuBH+g
	 XwePhxpCLA+SAmTjPxcm4dDe6Xlo0S7XHKYCfRk2vTZA9waWiqpwZKUXQ58z8cqbG4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=glAVKRUW;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE5D606A327
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 07:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE5D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=glAVKRUW
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so2041747eec.1
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 23:33:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097639; x=1798702439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i587rbj+I1bgOAQapgX+N/H8bZJHSHwMkHXjrbTWbNk=;
        b=glAVKRUW72BEAHvte/9fKjuRd3lTZ0JMHAmqk37pZJ1WhHLa6qMWPk7CiPf/zhz5ZC
         7tQjktxHuvkop4kKKtqSEinlMG9l093vhLTmoaijWNh1lCv9yHLVqDlLSAVH8LzSYI5L
         tNqSpot1gIyNDv9ta6iNgNDTHg01PJIKuezJJh+nIZ7t93DlcFqybplf+zepEaplccsi
         c8qSzvfCms+laUklBxGPpphY5T52QY2xeSWo3aIdPNovufirtkBf3fCDQoR7rgPhld30
         MYS/iFKoHYYIL52vC4LnBRb+ohZ0WocWTyvaTyTt6LnR6gVGOspu54A/oV8ug7wC5iQj
         3Kmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097639; x=1798702439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i587rbj+I1bgOAQapgX+N/H8bZJHSHwMkHXjrbTWbNk=;
        b=e4AsvtTPFtglV0WG9N9AwGLEq6loX4sXW44qghSd9UcwEvktEwJMr0RHo2Bx4BUHLC
         TLpq6Q6ZMt6PZKt4dPqERU8XbFCGGMB4tFfUNDL42PF5c9K8piR8UR3hD62JfH08ehjS
         A7Dle3nlVDkzFI7PufiS9cBq+F584wD57wx2jhRE0xhdUuByHESUJSxE5TdC7AFXhCyo
         pcQ0WY7zXhPxKbLYaAaa/KGrnFPb/lbsawN4bkhGOVcSEpCQ/7bJ/ANG7OzlHbXgEa67
         F3wkM9AoDtwDNstwCqi+6l9kMH1dSjmL5ss/cXmJX8YvnG6dXvQvSuz6qR7LWwq4FwCe
         rVBA==
X-Forwarded-Encrypted: i=1; AL+hErEon989xslqtyUmJsnYASSbx80HtmQ6N69aYTjW5mY5OoSDQMQvSjh6nb2nKl2kee04y0+tYKNQaQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFCjHjfajVje/65P3eJ6f8sL+TeVNNKJxIP1vaQ6KAqv6Xh94Qf
	18UXBXlQofKnP//ihoH/aars9A0yucEUXIgWh3oaCr5d6F/fXb2osCEZ
X-Gm-Gg: AZFdTZcmnymHr3OaQ1pCnbUs0lmM6Xt6uT208wteXOyx+du4U7dhNbTgljrbG4wMZE5
	ic159lI9HZv2/XMRaZ9rMm+k/+Yz6liw0+BB8D4/Mk5qigjU4jVYBVwFepkoi27zhwJMMPRJD9q
	cQjE6nBDAvaVowjzb2RjE3tr/4q6sp7zTd5JWQ/zah2+fGDKk8ggfRICWkEjMeeCoEX9b0Fhd7w
	Ztt61LAqJat7aQG7CSb9kNpX/u3cw8eQvGdpjhKXJSTN0jG8wKv+W30+RlzlpTIOYMAy3DT0T6x
	pQkzDsnT9j9AO/yvvBHTP9qeBPJY2RW7Rp0rtqY1DFQcfP2HoIszRdcZ2Q3Zl2/Hnc56FbT7ccQ
	wNPhyBiD/kQREC/eGiiqUgmLMhlHO4e0gCTJYEt913JROg+gyKLKbFlg99Im+aU1s3G+vMZG+4c
	KXPqaG1t3gBzXvI6m1Dgw22K1Q+Xr2dIDM4qU9/3ceg8nalCEHSCVJ4Ovo2OxaVyzxap6Cuo+F+
	wttGgNFepzQ0/PX9S2vVUcG86odaZ0zYMXjdKtMh7iCDX04mBDHZzgqJ6ERVfznkijYDYD2OP7n
	tFh98y35sQwX1JZMy4kqqf1W/DWritLhWYpZC0iHS/eNAHH+Df5wUsEBbug8BujNul10pX/eJGQ
	DhU+DTXtPR5Wx3CPMCy247Bc/Xyqz3kZMBdyCDzwTGdOiMsbO7kwaXnfXul3jUOjOqA==
X-Received: by 2002:a05:7300:d505:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38b27967c3dmr11661489eec.20.1798097639059;
        Wed, 23 Dec 2026 23:33:59 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:58 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 3/7] pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:55 +0800
Message-ID: <20261224073316.285601-4-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The BCM47622 uses the same zone control layout as the BCM6846.

Move the domain table to match data and add BCM47622 specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/pmdomain/bcm/Kconfig      |  5 ++--
 drivers/pmdomain/bcm/bcmbca-pmb.c | 42 +++++++++++++++++++++++++++----
 2 files changed, 40 insertions(+), 7 deletions(-)

diff --git a/drivers/pmdomain/bcm/Kconfig b/drivers/pmdomain/bcm/Kconfig
index fb0c2baea156..66b92e875490 100644
--- a/drivers/pmdomain/bcm/Kconfig
+++ b/drivers/pmdomain/bcm/Kconfig
@@ -38,8 +38,9 @@ config BCMBCA_PMB_POWER
 	default MFD_BCMBCA_PMB
 	select PM_GENERIC_DOMAINS
 	help
-	  Provide power domains for BCM6846 blocks through the shared PMC3
-	  Power Management Bus regmap, including the XRDP packet processor.
+	  Provide power domains for BCM6846 and BCM47622 blocks through the
+	  shared PMC3 Power Management Bus regmap, including the XRDP packet
+	  processor of BCM6846 and the SPU crypto engine of BCM47622.
 
 config BCM63XX_POWER
 	bool "BCM63xx power domain driver"
diff --git a/drivers/pmdomain/bcm/bcmbca-pmb.c b/drivers/pmdomain/bcm/bcmbca-pmb.c
index 9a631b7b0360..d95a4a52b265 100644
--- a/drivers/pmdomain/bcm/bcmbca-pmb.c
+++ b/drivers/pmdomain/bcm/bcmbca-pmb.c
@@ -1,16 +1,18 @@
 // SPDX-License-Identifier: GPL-2.0-only
-/* Broadcom BCM6846 BPCM power zones, accessed through the PMC3 PMB regmap. */
+/* Broadcom BCMBCA BPCM power zones, accessed through the PMC3 PMB regmap. */
 
 #include <linux/bits.h>
 #include <linux/mfd/bcmbca-pmb.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 
+#include <dt-bindings/power/brcm,bcm47622-pmb.h>
 #include <dt-bindings/power/brcm,bcm6846-pmb.h>
 
-/* BCM6846 BPCM zone control, in PMB words, with eight words per zone. */
+/* BCM6846/BCM47622 BPCM zone control, in PMB words, with eight words per zone. */
 #define BCM6846_ZONE_CONTROL(zone)	(32 + (zone) * 8)
 #define BCM6846_ZONE_DPG_EN		BIT(8)
 #define BCM6846_ZONE_POWER_DOWN		BIT(9)
@@ -33,6 +35,11 @@ struct bcmbca_pmb_power_data {
 	unsigned int flags;
 };
 
+struct bcmbca_pmb_power_variant {
+	const struct bcmbca_pmb_power_data *domains;
+	unsigned int num_domains;
+};
+
 struct bcmbca_pmb_power_domain {
 	struct generic_pm_domain genpd;
 	struct device *dev;
@@ -86,6 +93,26 @@ static const struct bcmbca_pmb_power_data bcm6846_domains[] = {
 	},
 };
 
+static const struct bcmbca_pmb_power_variant bcm6846_power_variant = {
+	.domains = bcm6846_domains,
+	.num_domains = ARRAY_SIZE(bcm6846_domains),
+};
+
+static const struct bcmbca_pmb_power_block bcm47622_crypto[] = { { 0, 1, 1 } };
+
+static const struct bcmbca_pmb_power_data bcm47622_domains[] = {
+	[BCM47622_PD_CRYPTO] = {
+		.name = "crypto",
+		.blocks = bcm47622_crypto,
+		.num_blocks = ARRAY_SIZE(bcm47622_crypto),
+	},
+};
+
+static const struct bcmbca_pmb_power_variant bcm47622_power_variant = {
+	.domains = bcm47622_domains,
+	.num_domains = ARRAY_SIZE(bcm47622_domains),
+};
+
 static unsigned int bcmbca_pmb_zone_reg(const struct bcmbca_pmb_power_block *block,
 					unsigned int zone)
 {
@@ -205,6 +232,7 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct regmap *regmap = dev_get_regmap(dev->parent, NULL);
+	const struct bcmbca_pmb_power_variant *variant;
 	struct bcmbca_pmb_power_domain *domains;
 	struct genpd_onecell_data *onecell;
 	unsigned int i;
@@ -213,11 +241,14 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 
 	if (!regmap)
 		return -ENODEV;
+	variant = device_get_match_data(dev);
+	if (!variant)
+		return -ENODEV;
 
 	onecell = devm_kzalloc(dev, sizeof(*onecell), GFP_KERNEL);
 	if (!onecell)
 		return -ENOMEM;
-	onecell->num_domains = ARRAY_SIZE(bcm6846_domains);
+	onecell->num_domains = variant->num_domains;
 	onecell->domains = devm_kcalloc(dev, onecell->num_domains,
 					sizeof(*onecell->domains), GFP_KERNEL);
 	domains = devm_kcalloc(dev, onecell->num_domains, sizeof(*domains), GFP_KERNEL);
@@ -229,7 +260,7 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 
 		pd->dev = dev;
 		pd->regmap = regmap;
-		pd->data = &bcm6846_domains[i];
+		pd->data = &variant->domains[i];
 		pd->genpd.name = pd->data->name;
 		pd->genpd.flags = pd->data->flags;
 		pd->genpd.power_on = bcmbca_pmb_power_on;
@@ -260,7 +291,8 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_power_of_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb-power" },
+	{ .compatible = "brcm,bcm47622-pmb-power", .data = &bcm47622_power_variant },
+	{ .compatible = "brcm,bcm6846-pmb-power", .data = &bcm6846_power_variant },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_power_of_match);
-- 
2.53.0

