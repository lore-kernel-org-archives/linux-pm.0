Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097665;
	b=yzvIf7eWuD3OF3EcUOApkp0ldXKgs0hUAFlykL3sOKguJTCiz5F7W1cQiIGKDj1cKi2K
	 nd6mKJvhXxhhATFFbXeF3caADgkVZkvUNvsMKt9M0WaRZ5ydm/kC+0gX2dpOa0esYPV/C
	 AunVquz9xgEDvNGm/2OM1wbOQmHE3iXuNImlHDU4a8v8vweBj7SiUYAc2skP2uo0QNzgS
	 23P/KRSTE2TtGBw0t3uBWEGRykeY8W/IUlfwxp1lYFl2ghvyjc99NyDswPtUqQDokXDg9
	 7bRcvWHMArHv1eEIcny9KA6MyPWH4V6whpWnAG1H4vjk8DN/rtQPJfnagaenvCAPeIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WdmGScKFuQWTAqCn8FlrDc3LyweWYhZ4R1uscvLEMlI=;
	b=NxLn9TAaK7ve4irMShgfvnLN7uDSm4J0B8A5Ws8DIBmcSN48gFfOBA1hmZ/aPoFd7qYR
	 JyhHjsAKifNf4b0vVSAui3Z998ZQYP8IWJX1YeH7cFQABhXLuCK9WUja96fUbRUD1QPY7
	 HkrOFB97vMJFpheCc9iP9ONiYZ4jZ42mNFXw5LUGVi9yuK17ptvBUEoen/7rRaqxGepEp
	 PAAMQo98Di1i549Qs/w0CkRDjx/qNdQfK8D9MaS1DCpeWpgwO2hcax0ucH2ruqwgTORpG
	 vAiVk2XSyWjuvatCAq77XOgN7Y8nauBOif3EIcsGlOa9zOE8jZwBfhlHeFb6NgW1PBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8+Vl93W;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBC9606A31A
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 07:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBBC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8+Vl93W
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a2a394335so3595070eec.1
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 23:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097664; x=1798702464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdmGScKFuQWTAqCn8FlrDc3LyweWYhZ4R1uscvLEMlI=;
        b=a8+Vl93Wi5kJzqVZDut0Xwdk6gbLasnY0YWhT3jwXmEA29TOn0WTMSo8+hj93AV+C9
         y7AnvDaXiGfRrmdURppSeJYo+wQ6e+HUhbfdfs/Lb3MOiO0LyDwLABQjr4wk226EkFNY
         ydaAGZuTTyOIjrkXOVE+D9sNIC9RrOdPYFbREjxO73B5WgEkdwrPSMPOI6n1Ws26iSBE
         HN199u/Ox9beHzF62ogHP8/Bc9/7cRlQLFWTIXrDJKU6b4Z9w0ooAmp5Vf8LibelyBTC
         u5YIcHr0U5kB0mvSuGxne6CgbmW1n1RDCo+MDpjBb15hOo/DYyJZEUNfpxxusFed3d/w
         EQmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097664; x=1798702464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WdmGScKFuQWTAqCn8FlrDc3LyweWYhZ4R1uscvLEMlI=;
        b=JIHpHwbJs+T44evgW5LG9xURrWDKCSqvabaok060OUrK73FgzqYDsqZnDMiSfIagCh
         tT2cMqi7MeTPvs6d3G5LR3rC3PzLfE9D//kw3qZK0mLzQHdbXMwRM+EpwFzNLFSniGRF
         R7KuvgqdU2IAXPcqYbN/Djj3xWQJ8ep5HpTsZrxQMx6n3LhAfzwVdkXD+uqr3fnOSGrh
         uU9jMmyjZmKqPiouY5b8dhpYZsoAYMRs4SDsKw/wSt1Q1gMJJnAss7AwALvQpc0Msy5B
         eu7/3OFWvqqD4auuwN/AIxamRxoLkob+hv2Za/4XnuEyHkqjmWVnGnfb2nudkQSbR296
         r8KA==
X-Forwarded-Encrypted: i=1; AL+hErG0B9b0Ghssx8h8xngHPQ7zBN8WWGxD2SL9UjnEZqEv/Dp5pQWA1wRh4tCj7OoQzkEWjMYXFJOLwQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGMeT1x7xJmlXCR1owUIO/ASkCBKWuxMcOYb7tUGH60lTpkPcQj
	dkA5qSGsaNRuTO5qIe7itOIb2fzhWK+uyZYDyx/mgB25/k94fBT2LiQS
X-Gm-Gg: AZFdTZeC7N+tkcyXHovC0Fmd9wqJq1OFUGF/aPIUw5yLSMN6wkZxkzCzdZ3Xry2mJ+m
	3Slq35dwmyT3FijdBcMS4lozTm1gg0+svNU9mKdN04EPH2nlVdm6ePA+gMpsKjdi5/Mf4/BDCPk
	WQtE8qxT7/dpBLL3ZB9aZZJHhG05b12mnEhWfFddZNZUSA/v7FrSQtC1P0Bs0gdfZOmRx09YpDN
	5Kk2cAiWGIfy/TyI6StBGA28I5tJdwR9SGSixYAyqPWis9WYhoO2OK9RNL54iYfTpDSqRFFUYYa
	WC8GDSgvd3Y5EHRLPDngimkFZMXl5/nQnoscUM5xIc55ULMQcWIAs+fIwnAgVFy2FaJUFo0Jgrk
	fkoYelw8nlUzmo2ViyzI1cusDO88xeV0RvMXvqpjBPAtmr7M3oeqyv9VvB2Xe1Z98HnIFCjNVy/
	n6yEj7EXhZK9dY4zyTweIwz4tRhpRQns4JwC026gBYzcy6v1+B7PMNzwmDu7r2BCt7o0fnvQM9j
	4HPJTvijfSBURgmOF7aaIsFN0QcNUenE5fPdjLMX6GgCYevyvjz5CUUnZoe0+EcujWb9K9xfLO+
	NWRIF9q/xE5fK1crgmWPzYpDFNtrPaeyXn39GDUgrr5n24r68CUmdw4tNqBL8crAwUeEZqts2DU
	IWBYMHizpTBpxbTqMjrcXiYrGbJ/Be6ArX+qYlURtRgIJa6zj3HHK9Kl4HuGJ41o41Q==
X-Received: by 2002:a05:7300:372c:b0:38d:74:dbb6 with SMTP id 5a478bee46e88-38d0074de74mr10437085eec.20.1798097664126;
        Wed, 23 Dec 2026 23:34:24 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:23 -0800 (PST)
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
Subject: [PATCH 5/7] clk: bcm: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:57 +0800
Message-ID: <20261224073316.285601-6-hjf3108@gmail.com>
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

Move the clock table to match data and add BCM47622 specific data.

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
2.53.0

