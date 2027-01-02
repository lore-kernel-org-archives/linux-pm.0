Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898737;
	b=DRq53c5nd6sc0sObp5Mdd8CHiUR5b8t8uaCuky6mys8EdrWJVJQeF4vWwMQasFF0Ruph
	 MZ4gIGPnSdEVpZdumW503f0ZQYa7D//fI6plY66W1NA7cx3F49jOtWi4UUxO7sVp2vSsE
	 p5H7fkFiMJ9SpnqtAJfNYSD/1p+OW2NeR+88cUMEtL7OWwE3IvYkaQs3ffEjDt2n9S+z0
	 1zjB/sw/56VGpThDfHosNrLeAX5xBmXAFVaS4uR2m2Foh1XdXtfhss3HREVn04vuzYMyK
	 w2TsPkCDz5SwSAs3Qt/Bo0bqy2zzyhMniLGoZPRw9uCc1776Eu5XjRDft5Z+VuS4R5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=16QXUz6ff3h9Se1gAOTb6tMgIH8J8VbbkUJy1uLwwzg=;
	b=L1NUoJofL3Udi2lxpeTmpxcZCiJ7nwF7a2L8xklyQPrgdkDr4n8EqTELm9aYMQE3pEj5
	 xYcbtRK2vxugIu+HveJ5WK3SvvZC82t1SbUgIPpBiDuoA6dYsNtF+CdZ70xh3dWdM0LZI
	 eK7jsviU3io7YCHkNT7/o7SAwrzGJjtmsraD/8SuEvgWtzCF98vi8kjfvFERWl2Ck0Vh1
	 5q/EueuFspjdcsZacaofH+wBHA4R6OWw1UyfhUx1Om6SKQpQP8avVR54QL3hw+5qFJ8At
	 B18XVHxPS7r1fP3Q259F22/XVR0cyy/d+ahZcVvNTndoyMn+/XgXNQdoNePDi11P5OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OY7Osmea;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34783606A687
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 14:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34783606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OY7Osmea
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f7726a6457so42399875ad.2
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 06:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898736; x=1799503536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=16QXUz6ff3h9Se1gAOTb6tMgIH8J8VbbkUJy1uLwwzg=;
        b=OY7Osmeay2pk+wEclUOw6lnwd9C0TeYOnFaR/DBa0/lSpu5+4FHlIQA9mHRkJGVWpD
         mFIdvXk0HInDqrDKICouRUOm2+E6OM7SIBPdonFabxiWUPEgy70zl+Ndy+e4RnYqEIGj
         87w1JRZNqcc0gZ9Ml1RqWqKPhrVw60JJxubisnQPoB5hu3aBp8hkLQGFMinGImMZAFKJ
         eXGEKU9S1y2tH0ao5FqetwqFjIcG2mDjw8m5bih7FkN1Orqs4br3+WWrSoXMchPAXp7n
         QnVQv/CoNSHWFcGLnVX24rFN8HROEKalwva4Yby/rlIhvlHcAqFo5frMtHbpLzJug+lu
         SpeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898736; x=1799503536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=16QXUz6ff3h9Se1gAOTb6tMgIH8J8VbbkUJy1uLwwzg=;
        b=Tjnv+ymeRNCYktx5etLybzEU8/8E5FWa5ji0OLotxRU7MTwwikTqymGfF3wo6SwA3Z
         WmYgX9bTS09XEnDjMfHu69C3ghz52EuLtSeGLtG+cxNCc/8PX58hNWtQv9u7+kK0oh9M
         pjgbLOrHduTFPXMmsOgHpSiMnZ5k8STACNnD+eFTB6rCLpi87VHxh5PVa6P5TctNqT4H
         OXQS5GyNVuXMQgIn305MfNRrz4Jf5DMVVT4gm+603yt+X0Xnjy+v3WAWlp4A1zv9L21c
         jXE48rpEYgO6ZfNalgutGs/3WWOG3LpeRTDJ8DsvgWyCliVe96NOPnMxg7J6TILuatcR
         7zEg==
X-Forwarded-Encrypted: i=1; AL+hErHWgqq2WsWteAJSLYR+Stme9mZO/jsnmHiz2ZpUB7IDw1P6CXWl9Ff/G4Q82z9hm9gqomO2lIYvmA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHyfW+iYvwyWWJS9rSL20bupgTFMei0fknsfFcVQAS5APiOWFUA
	cI5PFJf257ryt2w5bUB7OVKNUkUmxBeHJjgWwDAHQBBsBsz9bD16myco
X-Gm-Gg: AZFdTZct3eNV5Q19d7UlqhsMcooOjpT5eg0oNf45urqlqMXLu1u4Ef8D2389G4lA6NN
	Is1J1TNywjjz4njJuZjvy9sa6tTExAzEDEi5cXsGhUuI7wQxlmNi9od0yu2E+b0sn5diZ35IO16
	jxppFxfHayVz+/x5i1+Or3A84Fs/jrqYIIdaaF8RxD0gnjKjgygciLML7Ut6oN3Bn+gfVMZ+4EM
	X8V7iB+VkmxDjfHdMVWZxVcRdpD/drUy/gWjZWMB7m3Ii54GaYY9+VKVb78uJmOdmocpqPjJoEF
	LSPpx97MgxpU8jG0OVU4Ze6R6RhHboiXRn339JpKKHALRRWukyBtiRAO8Li3KTeRbgfROtE440G
	6KPJ0mOBvWND9EcQ4MefELofTkCmWgzF+esfDkfvbthjLzAZEF0iNUfaZ1lRA71g7BqHZ9C5ZcG
	dM/QmVv5yyWtBq3GRBftRLI6MmJo6K5bFWz4XiAbwM5WI138VVeRaPyyHDYLMUj3xZpy5wkbKew
	ES3RmJS2V06JeGEkYXvVU5sl8RFlxPQzVGgkm2jmtNWbBoQDC/PY1WrM3E/qB4m/+5cK/YqFKgb
	vyLchu42mwrZkQLXiratoxuJTzt25nEd4TjXrxrH8T+rTXXG2Nqs3CztgJnEKey2IK5nfdxxmjn
	0ThRDob5F4aw7XT920B56T0QFXFnSqXlAo6F2jgWrJDBW+nA62g==
X-Received: by 2002:a17:902:fc85:b0:2f7:7005:bafd with SMTP id d9443c01a7336-2f7722eb4e8mr306831895ad.40.1798898736384;
        Sat, 02 Jan 2027 06:05:36 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:36 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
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
Subject: [PATCH v2 3/7] pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
Date: Sat,  2 Jan 2027 22:03:58 +0800
Message-ID: <20270102140417.1204477-4-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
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

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/pmdomain/bcm/Kconfig      |  5 ++--
 drivers/pmdomain/bcm/bcmbca-pmb.c | 44 +++++++++++++++++++++++++++----
 2 files changed, 42 insertions(+), 7 deletions(-)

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
index 9a631b7b0360..990bde20304f 100644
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
@@ -86,6 +93,28 @@ static const struct bcmbca_pmb_power_data bcm6846_domains[] = {
 	},
 };
 
+static const struct bcmbca_pmb_power_variant bcm6846_power_variant = {
+	.domains = bcm6846_domains,
+	.num_domains = ARRAY_SIZE(bcm6846_domains),
+};
+
+static const struct bcmbca_pmb_power_block bcm47622_crypto[] = {
+	{ .bus = 0, .device = 1, .zones = 1 },
+};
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
@@ -205,6 +234,7 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct regmap *regmap = dev_get_regmap(dev->parent, NULL);
+	const struct bcmbca_pmb_power_variant *variant;
 	struct bcmbca_pmb_power_domain *domains;
 	struct genpd_onecell_data *onecell;
 	unsigned int i;
@@ -213,11 +243,14 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 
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
@@ -229,7 +262,7 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 
 		pd->dev = dev;
 		pd->regmap = regmap;
-		pd->data = &bcm6846_domains[i];
+		pd->data = &variant->domains[i];
 		pd->genpd.name = pd->data->name;
 		pd->genpd.flags = pd->data->flags;
 		pd->genpd.power_on = bcmbca_pmb_power_on;
@@ -260,7 +293,8 @@ static int bcmbca_pmb_power_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_power_of_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb-power" },
+	{ .compatible = "brcm,bcm47622-pmb-power", .data = &bcm47622_power_variant },
+	{ .compatible = "brcm,bcm6846-pmb-power", .data = &bcm6846_power_variant },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_power_of_match);
-- 
2.98.0

