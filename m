Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156273;
	b=V9lFQ8duXWwZm728OLy/nwnIdOgY7cIaMYp/kT5EP3j3hfiLdvA89wm2zlFOFPtUF2ly
	 FUeAEDtVJJCzqIyC1ed9CbzcUasOD6j8d7ngIovLcwGh4h/zZ7n19dQKtWog9ypKvim66
	 Dq5/56HWtqxuC8f/I66/JQHCrPLDZgjOYH3GRD70CzAISS7y4cT9HlkElIlgGV+sf8elg
	 MfHidKubGlcb4SET8HgbT7lDI7HyUNNCOT7bPVfwyV2+UDQvzjAHiMyoX2OWGm3qBGJCu
	 AM01plgV0jQg79giFsxBnwaF6r3RcxLweTCah2WGalskMQcIRvGwU+rScckFvmJjLEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156273;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ySr+XkMUw9Rc4RC1DrO+6nXQAtEXJ3HjeUgD0tsjOfE=;
	b=bHJ4J2pg4uP+kRAQENLdrYcY/SuIC9Sw0RYKYngy5+wCU0v4tfTICQrDQ44T3uqpZr3g
	 CkEV5c2J0I9texqmROZvyYrSVC644TNpSUAsFGg5eGMNc7YfYtrK9nEl8MnDFOhx0sPZA
	 TUpxr68Tn2+NPbwmWFxlSCtPSRuJmuN4p4nPId9+AgecscXT2o42eWe4eY+GMEjnY4kvV
	 vM/dHF+qD0ibt6tfrej9KxuDFM9d4Pz5njDJPfS5X31X4KezQm5Nki2KW6Z9Lo65FgJLJ
	 UPs6s3/YkXVJt2b8MIlkBPp6s5btL/TBGjGNvHFvhSFXQLa8N4DH/uvEx1KkLV6j2qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 862C660A262A
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 10:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 862C660A262A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1598353f8f.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 02:04:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156272; x=1797761072;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ySr+XkMUw9Rc4RC1DrO+6nXQAtEXJ3HjeUgD0tsjOfE=;
        b=OgI0TnhL9fnn/Tj2YSG3ZKui07dQcKc3CJaiqrEHK+GcbHyTSrdmDqBFn8vRH6vop2
         LxFLgkCfCHQK56nhWXuuyWGcXp7wZQQ4TiNSdpm5W4Bjrw9NKj0Tfqe3WkFy3k/BcZl9
         ZfzJx7ut2H/RuyQmZKorbA9/tYebMCdRqjlxS1lRuNARWC/riMzgnvlM2XjkP9lwnWtH
         k3BJLVJg7XkMDvnn+I8ZRDnoyPp4OhZS5qzK49ehmYqUSq7BiDEZSDwd4TyH/DsRnkfu
         IugNRyVuWUB72EKSY1D5hmIwa6iivCINc8o5Dl78/VXxJW5Rtt2KtRZaZT9n969uUdlz
         XATA==
X-Forwarded-Encrypted: i=1; AL+hErGXdQDkcAceDNcZkAqqyA91i1LFdv+SS1j8BiKZa9cnbqNiTjbnXFhe39iyclu0ERgjNn+Cbgw4xg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+HMy4ZvPNOM5CLUPuU4CqS7opeMkzfR23KkiQDb4QGtI7NBcOk
	py+5nM+PrA0aNuS0ah+7znq8p7/CSB5lOd96c4+kb9xVo7buQh7R1Kg7
X-Gm-Gg: AZFdTZdKC0S1uckF4RS3LUXYZcCdFdVHABEF7wbMF3Rg6Bca1QAidhpdUhyNQtsdLE9
	RjilFXgzXgNHXWqRs4cQrgIFEEN2JA5tEFf87PXJeSCKNd7MCWo6At6SoTgheOOStMCy2XWQfmQ
	uWF6BA++pzU7fxEUWOL4pKQ333VP+r1onCve4N+GKQWSTbVeuEc3Q5oYtKlWkzy49TCHizxic3Y
	nyykyH/nWl4lPX4gedNRoeR0CfFT5x92D3FbZaWhtLGxLR9MwNvxA/xdRFlumFfsHKhLwdeaZCA
	ParrYB2WhNjWDr0tUScTlRE3CfScw3Ots1X20XhCQ7zm+122NUPZFTf+Pvqu56YKz4JbzMMaXmN
	KzbzALOVVANqXXaczPQnsfT6eGCtw/L4lskUbvzGViYbI9MZn9NWJx/d+iZjXfGjsOOWJZAQGze
	oNTHGtFBcaqcbhvayBCyrEYhp3olRkkjUYcPYQGzPsTkOOknLvUkz3GrfDEiyrucIJwk4XEMb2F
	aFZWJg6UxWUc71/bddBZRBByBrrUbLwZ6Lkvn1wN2RfvQaq8ySlg35zXZuOJ8YTvYaYQ3oQiLYG
	lYglj0CkxmpEeuFoYl9XUTQOUAM7T/AwCnDTURRH0h92B1p7vWoZGCp3uveqTHDrafTsOdQFwbb
	vvB98jiRbgf/vDsOVINaAe4e7q2hkPk5JbWzqDeiluPY2ew==
X-Received: by 2002:a05:600c:1f8c:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bc368b7d77mr58768865e9.26.1797156271821;
        Sun, 13 Dec 2026 02:04:31 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:31 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 06/22] phy: amlogic: add the T7 HDMI TX PHY driver
Date: Sun, 13 Dec 2026 10:04:05 +0000
Message-ID: <20261213100421.907799-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

The T7 HDMI transmitter needs its PHY switched on before it sends TMDS
data, and there is no driver for it. The PHY registers sit in the
analog control block, next to the HDMI PLL registers.

Add a PHY driver that switches the transmitter on and off. The register
values are the ones the Amlogic vendor U-Boot uses for TMDS output up
to 165 MHz.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/phy/amlogic/Kconfig                |  14 +++
 drivers/phy/amlogic/Makefile               |   1 +
 drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c | 132 +++++++++++++++++++++
 3 files changed, 147 insertions(+)
 create mode 100644 drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c

diff --git a/drivers/phy/amlogic/Kconfig b/drivers/phy/amlogic/Kconfig
index ce7ba3eb2a8e..a5bb4485d69c 100644
--- a/drivers/phy/amlogic/Kconfig
+++ b/drivers/phy/amlogic/Kconfig
@@ -12,6 +12,20 @@ config PHY_MESON8_HDMI_TX
 	  Meson8b and Meson8m2 SoCs.
 	  If unsure, say N.
 
+config PHY_MESON_T7_HDMI_TX
+	tristate "Amlogic T7 HDMI TX PHY driver"
+	depends on ARCH_MESON || COMPILE_TEST
+	depends on OF
+	select GENERIC_PHY
+	select REGMAP_MMIO
+	help
+	  Enable this to support the HDMI TX PHY found in the Amlogic T7
+	  SoC. The PHY drives the TMDS lines of the HDMI output, and the
+	  T7 display driver needs it to send a picture.
+	  To compile this driver as a module, choose M here: the module
+	  will be called phy-meson-t7-hdmi-tx.
+	  If unsure, say N.
+
 config PHY_MESON8B_USB2
 	tristate "Meson8, Meson8b, Meson8m2 and GXBB USB2 PHY driver"
 	default ARCH_MESON
diff --git a/drivers/phy/amlogic/Makefile b/drivers/phy/amlogic/Makefile
index 91e3b9790c03..cade5cb44005 100644
--- a/drivers/phy/amlogic/Makefile
+++ b/drivers/phy/amlogic/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 obj-$(CONFIG_PHY_MESON8_HDMI_TX)		+= phy-meson8-hdmi-tx.o
+obj-$(CONFIG_PHY_MESON_T7_HDMI_TX)		+= phy-meson-t7-hdmi-tx.o
 obj-$(CONFIG_PHY_MESON8B_USB2)			+= phy-meson8b-usb2.o
 obj-$(CONFIG_PHY_MESON_GXL_USB2)		+= phy-meson-gxl-usb2.o
 obj-$(CONFIG_PHY_MESON_G12A_USB2)		+= phy-meson-g12a-usb2.o
diff --git a/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c b/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
new file mode 100644
index 000000000000..687823adb97e
--- /dev/null
+++ b/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
@@ -0,0 +1,132 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+
+#include <linux/bits.h>
+#include <linux/delay.h>
+#include <linux/mod_devicetable.h>
+#include <linux/module.h>
+#include <linux/phy/phy.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+#define T7_HDMI_PHY_CTRL0		0x00
+#define T7_HDMI_PHY_CTRL0_ON		0x33eb4252
+
+#define T7_HDMI_PHY_CTRL1		0x04
+#define T7_HDMI_PHY_CTRL1_CFG		GENMASK(31, 16)
+#define T7_HDMI_PHY_CTRL1_CFG_ON	(0x0390 << 16)
+#define T7_HDMI_PHY_CTRL1_ENABLE	GENMASK(3, 1)
+#define T7_HDMI_PHY_CTRL1_SOFT_RESET	BIT(0)
+
+#define T7_HDMI_PHY_CTRL3		0x0c
+#define T7_HDMI_PHY_CTRL3_ON		0x2ab0ff3b
+
+#define T7_HDMI_PHY_CTRL5		0x14
+#define T7_HDMI_PHY_CTRL5_ON		0x3
+
+#define T7_HDMI_PHY_RESET_CYCLES	2
+
+struct phy_meson_t7_hdmi_tx {
+	struct regmap *regmap;
+};
+
+static int phy_meson_t7_hdmi_tx_power_on(struct phy *phy)
+{
+	struct phy_meson_t7_hdmi_tx *priv = phy_get_drvdata(phy);
+	unsigned int i;
+
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL0, 0);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL1, T7_HDMI_PHY_CTRL1_CFG_ON);
+
+	for (i = 0; i < T7_HDMI_PHY_RESET_CYCLES; i++) {
+		regmap_write(priv->regmap, T7_HDMI_PHY_CTRL1,
+			     T7_HDMI_PHY_CTRL1_CFG_ON |
+			     T7_HDMI_PHY_CTRL1_ENABLE |
+			     T7_HDMI_PHY_CTRL1_SOFT_RESET);
+		usleep_range(2000, 2500);
+		regmap_write(priv->regmap, T7_HDMI_PHY_CTRL1,
+			     T7_HDMI_PHY_CTRL1_CFG_ON |
+			     T7_HDMI_PHY_CTRL1_ENABLE);
+		usleep_range(2000, 2500);
+	}
+
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL5, T7_HDMI_PHY_CTRL5_ON);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL0, T7_HDMI_PHY_CTRL0_ON);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL3, T7_HDMI_PHY_CTRL3_ON);
+
+	return 0;
+}
+
+static int phy_meson_t7_hdmi_tx_power_off(struct phy *phy)
+{
+	struct phy_meson_t7_hdmi_tx *priv = phy_get_drvdata(phy);
+
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL0, 0);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL3, 0);
+	regmap_write(priv->regmap, T7_HDMI_PHY_CTRL5, 0);
+
+	return 0;
+}
+
+static const struct phy_ops phy_meson_t7_hdmi_tx_ops = {
+	.power_on	= phy_meson_t7_hdmi_tx_power_on,
+	.power_off	= phy_meson_t7_hdmi_tx_power_off,
+	.owner		= THIS_MODULE,
+};
+
+static const struct regmap_config phy_meson_t7_hdmi_tx_regmap_config = {
+	.reg_bits = 32,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.max_register = T7_HDMI_PHY_CTRL5,
+};
+
+static int phy_meson_t7_hdmi_tx_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct phy_meson_t7_hdmi_tx *priv;
+	struct phy_provider *provider;
+	void __iomem *base;
+	struct phy *phy;
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
+
+	priv->regmap = devm_regmap_init_mmio(dev, base,
+					     &phy_meson_t7_hdmi_tx_regmap_config);
+	if (IS_ERR(priv->regmap))
+		return PTR_ERR(priv->regmap);
+
+	phy = devm_phy_create(dev, dev->of_node, &phy_meson_t7_hdmi_tx_ops);
+	if (IS_ERR(phy))
+		return dev_err_probe(dev, PTR_ERR(phy), "failed to create PHY\n");
+
+	phy_set_drvdata(phy, priv);
+
+	provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);
+
+	return PTR_ERR_OR_ZERO(provider);
+}
+
+static const struct of_device_id phy_meson_t7_hdmi_tx_of_match[] = {
+	{ .compatible = "amlogic,t7-hdmi-tx-phy" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, phy_meson_t7_hdmi_tx_of_match);
+
+static struct platform_driver phy_meson_t7_hdmi_tx_driver = {
+	.probe	= phy_meson_t7_hdmi_tx_probe,
+	.driver	= {
+		.name		= "phy-meson-t7-hdmi-tx",
+		.of_match_table	= phy_meson_t7_hdmi_tx_of_match,
+	},
+};
+module_platform_driver(phy_meson_t7_hdmi_tx_driver);
+
+MODULE_AUTHOR("Lucas Tanure <tanure@linux.com>");
+MODULE_DESCRIPTION("Amlogic T7 HDMI TX PHY driver");
+MODULE_LICENSE("GPL");
-- 
2.56.1

