Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097675;
	b=WGHiEw8al6B8C9uNs3Z14ODKuJLNygpUF1mNGXLc8w6gHgox6RoY7kmUfgmPfKqLn9er
	 wFV9XsFnV1EK1DiVSTDn2Cv7vKGuu7RLO7gPpERnybs8rYTKSh4W7dgHzyeDk02+lgujN
	 ViRGU+khLGe7ZwpLXdMD+42enbDPxXZDGlekUp5G58bC+pR/JBFNqLqdufBe9tj7zoB4F
	 iRot2d8rm2krM/HXOefT8hbjFX+N1WhQzhhoieh/l2OCOp98xAjBcICPj3JHdjSaIo96X
	 ktTFecuR9SfDL0WKBGO0c+EMRsu5h+gTWcXpoTBt5cAAS08M/R5/Kk6fEUr25GWbfgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+UZF+WmBOfEtkBAaU1zGJecDzJhlcsATv8XmGzX3x1k=;
	b=5rSt9L3L8tGch+wuMF/NIKBANzN0JcEra+Qhzdyg/EvN94InHkRxulUAUiZpUOkAmhl3
	 QNb4aF92ntnLzvvaaEjOLYVH9zsgyu2//9rjtfSP8C0IAvihz2/Mbp94w0ylpgvxY8lhg
	 JE1z0L83ppqUPTB2PR587km6BYh5QLIDRItyQ0yDUTinjquZUmL3zFdKuYen15kn29ZfE
	 aZx22a2mUiKFMFfWsHi8mVWsnMKEDLF18Zpev5qiIYajM7cOyXtMJTQg55vqsOruuHsX0
	 Y/ZvDZk8N/mfi8xBLiHpmPuvoh1t5VIlijPxdBDFdPaJ/ZZz16NWWbInB9UO9RYW/3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjU2zoeU;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9305D606A33D
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 07:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9305D606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjU2zoeU
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-387486ad5abso4680653eec.0
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 23:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097674; x=1798702474; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+UZF+WmBOfEtkBAaU1zGJecDzJhlcsATv8XmGzX3x1k=;
        b=gjU2zoeU+/v1hghCNEyH+IYlnfxDv0fnZ0QrTPDz/zMJcgsiytriaxRbMwIOrh2NiJ
         9cNju8h8zGSIn8r0VTWm1BQcl/EYp2Z5hKS212Ii6oyC0/oB7XMYj/6o8Adnodrn8KF6
         pRU46EzYNFgcuiTNIr+nTGnGhdUYG3SI04vY6owdwMs8fXVuCfzT8yjXVUvFLHnqX6dk
         yZYYOCwTY+h3FF7zxVCzu8kt7OWF7UZSxnSYciUMi4w72Xaq+LdQ6oErNyV4fV52FI4Z
         MJA+8TGXGLFZ91hdyQPdfQ6MlV430hdCAO8hKZs+lsx3YH6oyKAfMeH6veK+z/+KVf+h
         vymQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097674; x=1798702474;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+UZF+WmBOfEtkBAaU1zGJecDzJhlcsATv8XmGzX3x1k=;
        b=0lwghDLGiLScDcvJTYAiJi28qZKVlwzGWXrnYA9rYCPzHwFyh7nsB2TJwysbcCdbD7
         mhbY8VS6T3oCsOsilCEklWRqT1R1oM91k6nsmEufJNidUsR6CW1+gXBTPQqIzYf7I4E3
         EaVvDBw4Wa2g/21MHSMLnpuFUUEDskH1CR8/Bxr6KpaYqepus3zot/4268yUZds2OuGJ
         C+8FKy+skJML8NR8XSR3VU6zxzAfH+mB95lqxSqlh5x1Un1dFbEgYyweCETTHwjMuxHD
         iU7OIfmUwgbtyqIGtEy4vr9j3tFggVJcN5aeIvPPAZDYeixZZJ+4KoOyd1GTpSu/KCuA
         SEMw==
X-Forwarded-Encrypted: i=1; AL+hErHq5b0Fn82iIgNbjRjl3rNjjlC25wY8IKk0HeClPA1/8BtsoF8ZOFaunqyJ/ekZp9h0k4lTJ9hD7A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkX6pQFTtJHikARZ2c+bL9q9z5mHenqhiD22Ucoow7Y57wfsL3
	x681Hjp58HduXxMwmFvLzmkS267346E5uYLx8Zi5hVtgp7ZLrpJQxx8l
X-Gm-Gg: AZFdTZe1z6mQ7ee4B+eBdHVQTDAOvrUob2lThc69hOROOVobPEWap9oeqshh+M36Z9Z
	rWHSTptpmit29Hcu14dDvGmjkW2N0QBE77Hq6yfvkNoOv7P7h6vI//u5/qKkNU9y3hfIWcKKrRf
	YLkDrsgeKRftkyOrYkZrtOATs45iwG0+TWUGD3p+nnqfjhRe7GJDbgr1yD8oatHMyep54UWLA5R
	st4+wL3Vd3Qt1voxLHUiGVG22Y/pO50Jwm4BJaZbmt+AiyH8yyC09mRzshZCNE5u7O6fG8kG1Qd
	BrOoGWBWDfDPGgtw2JjXVVkJxIzJvO2JDdCQrEvKfGdZ5vYSU+N134Vn0fjN6exSsXFVUkhHCQR
	syJ9c/RBkYS2we/2HvpHEtJgXO8azocLtWNM0c67fUyDqaT7OXLDQFxHh7gfW6gDrAN9GW/v6ho
	uTVDKjG1CvUzqMaTgrBeYz6bONJLutJMd+IE6LNnP02SSDlrNfnG2L8712Lf70FHgOqoSZjYBOF
	lDkF5JPQoJIQn9WzjNDv7+6np7DPA0tuU4DDpmpVD+KAyZjRQ2SnZtSbrowGoISOTus3H01ynQL
	2z00zF2Psnh7Nl3gPF1Htp4+yuR6OJlim8BbaHHFIKn0XWkQlPrB6W3REwy4HsDP6qtzsfPLMgl
	GjEgz0jXlzOPLDZz7VNgr6a+Z2+hQBsyJvZxTr0n0p1Y6cF9YstyhhTnZSIgdJB6NpA==
X-Received: by 2002:a05:7300:6902:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38b278334a5mr11652477eec.20.1798097673576;
        Wed, 23 Dec 2026 23:34:33 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:33 -0800 (PST)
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
Subject: [PATCH 6/7] hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:58 +0800
Message-ID: <20261224073316.285601-7-hjf3108@gmail.com>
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

Move the bus and device numbers to match data and
add BCM47622 specific data.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 Documentation/hwmon/bcm_pmb_pvtmon.rst |  8 ++-
 drivers/hwmon/Kconfig                  |  6 +--
 drivers/hwmon/bcm_pmb_pvtmon.c         | 73 +++++++++++++++++++-------
 3 files changed, 63 insertions(+), 24 deletions(-)

diff --git a/Documentation/hwmon/bcm_pmb_pvtmon.rst b/Documentation/hwmon/bcm_pmb_pvtmon.rst
index 8d2412daeed1..1d4bd9175f78 100644
--- a/Documentation/hwmon/bcm_pmb_pvtmon.rst
+++ b/Documentation/hwmon/bcm_pmb_pvtmon.rst
@@ -9,6 +9,10 @@ Supported chips:
 
     Access: Power Management Bus (PMB), bus 1, device 6
 
+  * Broadcom BCM47622 (BCM6755) PVTMON
+
+    Access: Power Management Bus (PMB), bus 0, device 2
+
 Author: Linus Walleij <linusw@kernel.org>
 
 Description
@@ -26,8 +30,8 @@ Sysfs attributes
 ----------------
 
 All attributes are read-only. Temperature is reported in millidegrees
-Celsius and voltages in millivolts, using the BCM6846 vendor conversion
-formulas and input-divider ratios.
+Celsius and voltages in millivolts, using the vendor conversion formulas
+and input-divider ratios, which BCM6846 and BCM47622 share.
 
 ================ ================================
 Attribute        Description
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 5e42c3dc70f1..94465a8ad47f 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -346,9 +346,9 @@ config SENSORS_BCM_PMB_PVTMON
 	default MFD_BCMBCA_PMB
 	help
 	  Enable temperature and voltage monitoring through the
-	  Power Management Bus on Broadcom BCM6846. With THERMAL_OF enabled, the
-	  temperature channel also supplies the thermal zones described in
-	  the device tree.
+	  Power Management Bus on Broadcom BCM6846 and BCM47622. With
+	  THERMAL_OF enabled, the temperature channel also supplies the thermal
+	  zones described in the device tree.
 
 	  This driver can also be built as a module called bcm_pmb_pvtmon.
 
diff --git a/drivers/hwmon/bcm_pmb_pvtmon.c b/drivers/hwmon/bcm_pmb_pvtmon.c
index 3c58e0be3251..0b7b9ed74162 100644
--- a/drivers/hwmon/bcm_pmb_pvtmon.c
+++ b/drivers/hwmon/bcm_pmb_pvtmon.c
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * Broadcom BCM6846 process, voltage and temperature monitor (PVTMON).
+ * Broadcom BCMBCA process, voltage and temperature monitor (PVTMON).
  */
 
 #include <linux/bitfield.h>
@@ -9,12 +9,10 @@
 #include <linux/mfd/bcmbca-pmb.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/reset.h>
 
-#define PVTMON_BUS		1
-#define PVTMON_DEVICE		6
-
 /* PMB register offsets are in 32-bit words. */
 #define PVTMON_CONFIG		17
 #define PVTMON_RESET_N		BIT(0)
@@ -31,7 +29,7 @@
 #define PVTMON_SAMPLES		GENMASK(26, 24)
 #define PVTMON_CHANNEL_ENABLE	BIT(31)
 
-/* BCM6846 voltage channel labels and input-divider ratios. */
+/* BCM6846/BCM47622 voltage channel labels and input-divider ratios. */
 static const struct {
 	const char *label;
 	unsigned int divisor;
@@ -45,10 +43,28 @@ static const struct {
 	{ "Vtest", 10 },
 };
 
-static int bcm_pmb_pvtmon_init(struct regmap *regmap,
+struct bcm_pmb_pvtmon_data {
+	const char *name;
+	u8 bus;
+	u8 device;
+};
+
+struct bcm_pmb_pvtmon {
+	struct regmap *regmap;
+	const struct bcm_pmb_pvtmon_data *data;
+};
+
+static unsigned int bcm_pmb_pvtmon_reg(const struct bcm_pmb_pvtmon *pvt,
+				       unsigned int offset)
+{
+	return BCMBCA_PMB_REG(pvt->data->bus, pvt->data->device, offset);
+}
+
+static int bcm_pmb_pvtmon_init(struct bcm_pmb_pvtmon *pvt,
 			       struct reset_control *reset)
 {
-	unsigned int reg = BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE, PVTMON_CONFIG);
+	struct regmap *regmap = pvt->regmap;
+	unsigned int reg = bcm_pmb_pvtmon_reg(pvt, PVTMON_CONFIG);
 	u32 config, acq, channel;
 	unsigned int i;
 	int ret;
@@ -67,13 +83,12 @@ static int bcm_pmb_pvtmon_init(struct regmap *regmap,
 			return ret;
 	}
 
-	ret = regmap_read(regmap, BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE,
-						 PVTMON_ACQ_CONFIG), &acq);
+	ret = regmap_read(regmap, bcm_pmb_pvtmon_reg(pvt, PVTMON_ACQ_CONFIG), &acq);
 	if (ret)
 		return ret;
 
 	for (i = 0; i < PVTMON_NUM_CHANNELS; i++) {
-		reg = BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE, PVTMON_CHANNEL_BASE + i);
+		reg = bcm_pmb_pvtmon_reg(pvt, PVTMON_CHANNEL_BASE + i);
 		ret = regmap_read(regmap, reg, &channel);
 		if (ret)
 			return ret;
@@ -90,8 +105,7 @@ static int bcm_pmb_pvtmon_init(struct regmap *regmap,
 
 	if (!(acq & PVTMON_ACCUM_ENABLE))
 		return regmap_update_bits(regmap,
-					  BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE,
-							 PVTMON_ACQ_CONFIG),
+					  bcm_pmb_pvtmon_reg(pvt, PVTMON_ACQ_CONFIG),
 					  PVTMON_SKIP_LENGTH | PVTMON_ACCUM_ENABLE,
 					  PVTMON_ACCUM_ENABLE | FIELD_PREP(PVTMON_SKIP_LENGTH, 8));
 
@@ -101,7 +115,7 @@ static int bcm_pmb_pvtmon_init(struct regmap *regmap,
 static int bcm_pmb_pvtmon_read(struct device *dev, enum hwmon_sensor_types type,
 			       u32 attr, int channel, long *val)
 {
-	struct regmap *map = dev_get_drvdata(dev);
+	struct bcm_pmb_pvtmon *pvt = dev_get_drvdata(dev);
 	unsigned int index;
 	u32 value;
 	int ret;
@@ -122,9 +136,8 @@ static int bcm_pmb_pvtmon_read(struct device *dev, enum hwmon_sensor_types type,
 	}
 
 	/* Release the PMB between samples so other clients can make progress. */
-	ret = regmap_read_poll_timeout(map,
-				       BCMBCA_PMB_REG(PVTMON_BUS, PVTMON_DEVICE,
-						      PVTMON_CHANNEL_BASE + index),
+	ret = regmap_read_poll_timeout(pvt->regmap,
+				       bcm_pmb_pvtmon_reg(pvt, PVTMON_CHANNEL_BASE + index),
 				       value, value & PVTMON_VALID, 1000, 100000);
 	if (ret)
 		return ret;
@@ -182,6 +195,7 @@ static int bcm_pmb_pvtmon_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct regmap *regmap = dev_get_regmap(dev->parent, NULL);
+	struct bcm_pmb_pvtmon *pvt;
 	struct device *hwmon;
 	struct reset_control *reset;
 	struct clk *clk;
@@ -190,6 +204,14 @@ static int bcm_pmb_pvtmon_probe(struct platform_device *pdev)
 	if (!regmap)
 		return -ENODEV;
 
+	pvt = devm_kzalloc(dev, sizeof(*pvt), GFP_KERNEL);
+	if (!pvt)
+		return -ENOMEM;
+	pvt->regmap = regmap;
+	pvt->data = device_get_match_data(dev);
+	if (!pvt->data)
+		return -ENODEV;
+
 	reset = devm_reset_control_get_exclusive(dev, NULL);
 	if (IS_ERR(reset))
 		return dev_err_probe(dev, PTR_ERR(reset), "failed to get PVTMON reset\n");
@@ -198,11 +220,11 @@ static int bcm_pmb_pvtmon_probe(struct platform_device *pdev)
 	if (IS_ERR(clk))
 		return dev_err_probe(dev, PTR_ERR(clk), "failed to enable PVTMON clock\n");
 
-	ret = bcm_pmb_pvtmon_init(regmap, reset);
+	ret = bcm_pmb_pvtmon_init(pvt, reset);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to initialize PVTMON\n");
 
-	hwmon = devm_hwmon_device_register_with_info(dev, "bcm6846_pvtmon", regmap,
+	hwmon = devm_hwmon_device_register_with_info(dev, pvt->data->name, pvt,
 						     &bcm_pmb_pvtmon_chip_info, NULL);
 	if (IS_ERR(hwmon))
 		return dev_err_probe(dev, PTR_ERR(hwmon), "failed to register hwmon device\n");
@@ -211,8 +233,21 @@ static int bcm_pmb_pvtmon_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct bcm_pmb_pvtmon_data bcm47622_pvtmon_data = {
+	.name = "bcm47622_pvtmon",
+	.bus = 0,
+	.device = 2,
+};
+
+static const struct bcm_pmb_pvtmon_data bcm6846_pvtmon_data = {
+	.name = "bcm6846_pvtmon",
+	.bus = 1,
+	.device = 6,
+};
+
 static const struct of_device_id bcm_pmb_pvtmon_of_match[] = {
-	{ .compatible = "brcm,bcm6846-pmb-pvtmon" },
+	{ .compatible = "brcm,bcm47622-pmb-pvtmon", .data = &bcm47622_pvtmon_data },
+	{ .compatible = "brcm,bcm6846-pmb-pvtmon", .data = &bcm6846_pvtmon_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, bcm_pmb_pvtmon_of_match);
-- 
2.53.0

