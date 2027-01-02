Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898754;
	b=WxsXqv7R4VaP5WZZ8QUoC8OjZn/18BSVXRPCWI4eB50DFHiT5F7lcnCG3oJTbTXKROoR
	 cKqybLKNgrizBHm/DLk/sTgBo+8agEkA3yvbqbs7gk/pMI9QQmPE9HPWNRPMoy5BoAiCP
	 iCnpWO2q7By9IdePnFH+ZyjQ+St281eYm3LKQfc0/v2hXwtlHLGSmQawx1vDGSETwOuG6
	 kCCXA4JUUTw45AE2MTN0izXAkuJ8I4uWtttgjDtxRwiI9gSigtOIkGm6bt3X1DOdWsT7u
	 kEdEaO/duUfS0qrcDhNRhvNRReVu79H6yn64jS7oUydjYjV/KfRH8UggTz2WmSGY1dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fz69IMt/n//1QBjWMVaVV0BoX6thDc49C43AQbj9TOA=;
	b=BRXcJAHgQo9P/K52SA74D2Okf0vYabVqXpanGaLOSnjTducUhXsSX9luTAhN6W3PG386
	 Wc1qf3FGHM5aSvovnxbm/QRbDD3yrLn9s8BzGUSJl3XSAEY2IPDGSQmQs1sbQ1vFKi5eA
	 9W4XHpSLuzpMCg1KvTE5c79F2buG204Et6pArVkR9LHoY65jk8Yz1LVORgxa1vMBnU1Bf
	 u6WDct50L73aiNCj12tD/JXvqo4XtVprbmg/1b7pJ8xs3eQW+ueuIryk79f7I6+U/NfRC
	 wY+AAZ4nzpS/W8W3QPemKLtybqSzbDli885TTDdJUCZF9b2u5KNRowDh/Wu4mcL+uXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rm3QIPKx;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AFA606A684
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 14:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2AFA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rm3QIPKx
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f717c964faso74883175ad.2
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 06:05:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898753; x=1799503553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fz69IMt/n//1QBjWMVaVV0BoX6thDc49C43AQbj9TOA=;
        b=rm3QIPKx68G/sa7Pi1Nd//Ffv7MRaa1bbae5MFneIUMU4QT0LY3HRgRJ3Aq3XZbhR9
         fdmI2MxmwgQWDcx9ake4L4ogPBIvqGs6HCZvX4gVvkFG4YiN9APg3uq44ZIlRAo1YjKH
         nFPRctmJ3/Vn6DnEz4H/eEhCNV1o0cwe339caAx3hmATvrBvsD3V5SA87XrhHKqx0nUM
         JBk8u31bMDyx5NaTIleFaWc6MntRgjI3iMH6uBhpyPzqSaspS5vo294S2xKzRhoRZOPE
         1KnT7S3B1vqVECGBCAyB8Nm+tQWlmIG4YNVnYgYpPy8R9+Yz94EelKf8/SrYCA0PTTeG
         6jAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898753; x=1799503553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fz69IMt/n//1QBjWMVaVV0BoX6thDc49C43AQbj9TOA=;
        b=KM9Er6KQfK3liJaaeYgYV0ryE1F4hJA6UjndLuiPeRiQeFtG04gUt0L58cHEypWasy
         0kHI2zQt49BlIG8vj+6ZLdDPGxC1wRMdtFPYxlW9k3fuKd/UXM/1N6ogsHac1qN5c4oQ
         cwt5k3C4Kv7/lt1sY6eqALQ6KHudv2yQXqK6393PD6sVqDxU/GNlI1XFObhYuwYndY/X
         E3TYXS+E94KTJijCDmUftfDxgMYj3/A08VcduCHd0LpN2L9eFW3U+AiMnccMYT6Ysug9
         m51uK8Dr2gwe4BY6UzACNBPUlhI4h4fqh01aPc0eR9MB9m5pqa7W67EHfzHcqfOlWT3x
         uRKw==
X-Forwarded-Encrypted: i=1; AL+hErHez2YaIadZCAipNipRI7/KtpEpXqbENodZYzajoV2gekFIPySDRP4FZN//gMWqALLJP8myx12/kQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEhFq9e13Qmqhhb908O2QB1x/hBk0R2n0GO7F4PBDl+qRpNz7bQ
	PJDbi9lawDBOaNpR/n+95gujDziaKVMl5pJPQag9CdZoMFgCvofTg3gF
X-Gm-Gg: AZFdTZf4Hxfoi19bQdLkJZT3u77RzlpzGxveJKn/KVoGr5VQp7rPJ7p5E1TQz5k98Y4
	HjKNu51lp0/rZRaA722yGTdnbc8m53vMRupW5GejGF4xQ49vyPHbn/UuIA/ItqofGZv+c0xYIvZ
	IJdZurVznv5iVyrdfbUbR+xf8nftAhPPGq64kAp+XOCWRTwcAWFhmx6L5EaYzgsSFFzx7hA+wjK
	lvnasuQrrUrKrMCFjojgZ0LPuOnjH9HUGiiLlrwm0BPB1k68TKgHXbo1ceVjLulpQKtlXbpx8Zv
	t4wIduuTy6Rybd1EJtyuWCX5dMBYSv5EC5v3A717NegaQVFNREF6ZNGMsbl3cM0s5Kem8y+77js
	H7ZhMEEPA/PHFKP9BV29EkXt321PE0aQw7fdYoq6QW8k6Xuq0aXBElOqvJkvW9il2gK2F1qOMhj
	tu2Sixr7EFt67hZx6MZlpBYxScCopad8JR8SwiG3pJ0JMoVZytQmzLSe7RbtaioS2Ce+EdQA8dY
	QcTItJQ530xYdborH8Rr3Lf1ihFFvXAQbuQpPxMshd3oCRHNlov2HTKihgbWtHv91Vz6d7V/gxy
	K+bWLnXRO9rJ3jiXI7kjuGx/3udkmoPCwrAf69jBhDTaR5QKcb3HzivP0kCB70uewyYURd3JBwd
	rjaJfJPWY763okO+mcv+bjwNuTjcSHPTTkyA22d8Utk5LHLq3
X-Received: by 2002:a17:903:3c4d:b0:2f5:34d5:54ee with SMTP id d9443c01a7336-2f7abdb1511mr234810795ad.36.1798898753017;
        Sat, 02 Jan 2027 06:05:53 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:52 -0800 (PST)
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
Subject: [PATCH v2 5/7] clk: bcm: bcmbca-pmb: Add BCM47622 support
Date: Sat,  2 Jan 2027 22:04:00 +0800
Message-ID: <20270102140417.1204477-6-hjf3108@gmail.com>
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

Move the clock table to match data and add BCM47622 specific data.

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/clk/bcm/Kconfig          |  3 ++-
 drivers/clk/bcm/clk-bcmbca-pmb.c | 37 +++++++++++++++++++++++++++-----
 2 files changed, 34 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/bcm/Kconfig b/drivers/clk/bcm/Kconfig
index 58f815383886..5c432701a303 100644
--- a/drivers/clk/bcm/Kconfig
+++ b/drivers/clk/bcm/Kconfig
@@ -7,7 +7,8 @@ config CLK_BCMBCA_PMB
 	default MFD_BCMBCA_PMB
 	help
 	  Provide BCM6846 PLL output, Runner, crystal, PVTMON and block-zone
-	  clocks through the Power Management Bus.
+	  clocks, and the BCM47622 PVTMON clock, through the Power Management
+	  Bus.
 
 	  The module will be called clk-bcmbca-pmb.
 
diff --git a/drivers/clk/bcm/clk-bcmbca-pmb.c b/drivers/clk/bcm/clk-bcmbca-pmb.c
index fcee63e2ffc6..f82f0b2519e0 100644
--- a/drivers/clk/bcm/clk-bcmbca-pmb.c
+++ b/drivers/clk/bcm/clk-bcmbca-pmb.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * Broadcom BCM6846 Power Management Bus (PMB) clocks.
+ * Broadcom BCMBCA Power Management Bus (PMB) clocks.
  *
  * PMB transactions sleep, so gating uses the prepare callbacks. Firmware
  * also uses these clocks: leave prepared clocks running and retain PLL
@@ -13,8 +13,10 @@
 #include <linux/mfd/bcmbca-pmb.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 
+#include <dt-bindings/clock/brcm,bcm47622-pmb.h>
 #include <dt-bindings/clock/brcm,bcm6846-pmb.h>
 
 /* PMB register offsets are in 32-bit words. */
@@ -64,6 +66,11 @@ struct bcmbca_pmb_clock_desc {
 	const struct bcmbca_pmb_pll_layout *pll;
 };
 
+struct bcmbca_pmb_clock_data {
+	const struct bcmbca_pmb_clock_desc *descs;
+	unsigned int num_descs;
+};
+
 struct bcmbca_pmb_clock {
 	struct clk_hw hw;
 	struct device *dev;
@@ -299,10 +306,25 @@ static const struct bcmbca_pmb_clock_desc bcm6846_clocks[] = {
 	PMB_GATE(BCM6846_CLK_BIU, "biu", PMB_ZONE, 1, 39, 16),
 };
 
+static const struct bcmbca_pmb_clock_data bcm6846_clock_data = {
+	.descs = bcm6846_clocks,
+	.num_descs = ARRAY_SIZE(bcm6846_clocks),
+};
+
+static const struct bcmbca_pmb_clock_desc bcm47622_clocks[] = {
+	PMB_GATE(BCM47622_CLK_PVTMON, "pvtmon", PMB_PVTMON, 0, 2, PVTMON_CONFIG),
+};
+
+static const struct bcmbca_pmb_clock_data bcm47622_clock_data = {
+	.descs = bcm47622_clocks,
+	.num_descs = ARRAY_SIZE(bcm47622_clocks),
+};
+
 static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct regmap *regmap = dev_get_regmap(dev->parent, NULL);
+	const struct bcmbca_pmb_clock_data *variant;
 	struct clk_hw_onecell_data *data;
 	struct bcmbca_pmb_clock *clocks;
 	unsigned int i;
@@ -310,18 +332,21 @@ static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 
 	if (!regmap)
 		return -ENODEV;
+	variant = device_get_match_data(dev);
+	if (!variant)
+		return -ENODEV;
 
-	data = devm_kzalloc(dev, struct_size(data, hws, ARRAY_SIZE(bcm6846_clocks)),
+	data = devm_kzalloc(dev, struct_size(data, hws, variant->num_descs),
 			    GFP_KERNEL);
 	if (!data)
 		return -ENOMEM;
-	data->num = ARRAY_SIZE(bcm6846_clocks);
+	data->num = variant->num_descs;
 	clocks = devm_kcalloc(dev, data->num, sizeof(*clocks), GFP_KERNEL);
 	if (!clocks)
 		return -ENOMEM;
 
 	for (i = 0; i < data->num; i++) {
-		const struct bcmbca_pmb_clock_desc *desc = &bcm6846_clocks[i];
+		const struct bcmbca_pmb_clock_desc *desc = &variant->descs[i];
 		struct clk_parent_data parent = {};
 		struct clk_init_data init = {
 			.ops = &bcmbca_pmb_clock_ops,
@@ -330,6 +355,7 @@ static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 		init.name = devm_kasprintf(dev, GFP_KERNEL, "%s-%s", dev_name(dev), desc->name);
 		if (!init.name)
 			return -ENOMEM;
+		/* Only BCM6846 has a Runner clock. */
 		if (desc->type == PMB_RUNNER) {
 			struct clk_hw *parent_hw = data->hws[BCM6846_CLK_RDPPLL_CH1];
 
@@ -362,7 +388,8 @@ static int bcmbca_pmb_clock_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_clock_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb-clock" },
+	{ .compatible = "brcm,bcm47622-pmb-clock", .data = &bcm47622_clock_data },
+	{ .compatible = "brcm,bcm6846-pmb-clock", .data = &bcm6846_clock_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcmbca_pmb_clock_match);
-- 
2.98.0

