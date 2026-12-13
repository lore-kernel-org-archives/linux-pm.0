Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797180665;
	b=gvFqc2oTy43dnm2bA8iDF21ZNqCk4QaXU4fCfyKPnzpaJKE0BqBTLf/Y3l9uTi5xGDtN
	 gfDhn+KV3kgtwC0Ie7w6IJdL26szy/0viUMZ6POSJyHHpd0GZHS+1fbX3H1WPLJ1OtBuM
	 zDoMdq7hgcfDQ2nucX5WQOaaASfOANyuYo7hgZAgrpDlZnHMy4J/z/5PyxObVnpqmGsNk
	 JMIiZYxMIaFa8O6e3alA1dkoAn++jLO4LNCJKFv319LNgHxu294CyDn6RqMEBGgeQYiPI
	 vs1hXv2e24JUDBjsVNT2rpvhNzL9sPNDpWqYo8vBEA93IKH9w55Fz5IZXUUZhsCJP8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180665;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/Ljdt2s+lwnICI8BurfK0VlS2okxXr5nexR0K9AtQM4=;
	b=olOV2eWxWdbhYdyGB9Cr40CN5zgcOO+AXHf58aBCXrHkncNtmo2En1vv8elh6QnVMQt+
	 6lMgnu8qhOpe6Ud28hTo2v/59t69+AcqYHAEpAe9Iqk5PGNITkNntdNe1Z36cwuCLFjo5
	 jqZxsefXDeWDrHIs6v8vEzP+yjz4scOwewH0h/W830Bc4aIM1H4fd1kJuuXbA+tr0EqzX
	 +xCzbYiTXuuGHfqveZXzJ+wh1MnLEvYxEWOTWYNOOZMjMAVtjeAvFqfTeOOdPOyvZTs+O
	 z4DxOj6ZF0nJHk5ZnUVUcDdEwUzkZOjHTMwe9dg6+y/IRkVpm+OPfebkOrY8eq/U8+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFDSrhhb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 711CF606AC53;
	Sun, 13 Dec 2026 16:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFDSrhhb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180664;
	b=O3PhTD9oG8D/wy92wXH9TK+8zMRk+3UyGpbVeQu2wRfD4HFNUtQ3UkgZOoOyItBpBjOw
	 kv68iXaz7vFz/RT2MPsRS2XtOJ5ksdpvn1WLdWYaJFTTz9DFsur0GcKSoTliVNJJQH9lm
	 qvIX7yz2S7Fw8/UFIrPa6gum//ptwyQPe83tY/KetS5CQsuHHLD5VArOuNUk3057Ha+4W
	 LCVdn5kcumHp5ZdgcHiKEvD2E/MYVusgC02FAxrDDEJ8Gqk63g+TsQswGQ1sd8InL896b
	 oFCKogXCNgWkelRTJYI6UcMDRRM/zqbUO0btRGBnIMpEZKgBLrWNgxK4IEex81JgCSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180664;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/Ljdt2s+lwnICI8BurfK0VlS2okxXr5nexR0K9AtQM4=;
	b=FSjVvRESzZ5vBpq/Y2dkKu9BMVPsxRiPLa5EYPUCl7O1vWpLTp974d60Rq3WKZIMjWJy
	 JQ+SaXuyBZU0b5HBZFuA3VgSJ0TT1m6EzhsUHGE+uUNV+HC63hP60IJFGlejQHl5ochg1
	 f48h6zMO+yOvO5dP1JiLwXEwi4pqIPAzBwProlTqRNOIifAcKsbLl7iKqptuxozjsslhu
	 iASgn8EnLajynU8GUVeDlcMT64KItabPPqeTdK1VQPcs1rszRBJ2rdkJCCS+8hgr3cJdU
	 Ub4QknZgUEQ2pfTzUS22SLnwJDN5JkAY6xv5Sm0G66jRNHkPHx2ZMPv8/C3yPpozfIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5CC2E1F0156A;
	Sun, 13 Dec 2026 16:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180664;
	bh=/Ljdt2s+lwnICI8BurfK0VlS2okxXr5nexR0K9AtQM4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hFDSrhhbiJcnQG1PPD/jTncNOt3VhwNGv4ENoz5FHCl6+MF0L2D0NqwaeYj15zE5L
	 9FnQCpSrGTWeMP2hRQ8AHqmpgDdzYoJqxNmf4Fe0G//TvKw3EgmLDygWUC67gxBgdI
	 mvnJ3eHOs4jR0V9DlBCqOB5itxbgmrtQ+IW0dS0evL9hWawX5KLSSrWUHuVGNIC/88
	 cUI9lpau8THyX0Cdf79qyGlzsuZM8xUJ9VnK26lDuVp4CYW/IAppC6lUDxIewYqb5d
	 aoluA+Zog1Nf5qqWfyLGawLjfWq5H/JPLK/LyMPc9u11NTvxwSnesYkAycxsOcJXp4
	 Tq6zgoNQprVbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6EB33535F3;
	Sun, 13 Dec 2026 16:50:57 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:21:03 +0530
Subject: [PATCH v2 12/12] usb: typec: tcpci: Add MediaTek MT6375 driver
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
Message-Id: <20261213-aries-mt6375-v2-12-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
In-Reply-To: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Badhri Jagan Sridharan <badhri@google.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, 
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180652; l=14454;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=YPtzzQaBMBCterAlrvpLwIX7xSMByq0rwydTwNPmIS8=;
 b=mTVTr03jImFQCAw4FrSDVVy39F92Xh/H/XY24P1ZX7tLUPIw7LEnMXG/cJyvFQnu0tlLGH+GT
 BjDJL860QfQARKcui7g1UtnGrDHeSM2Fu49PpjWwmyRf9Qf3NBxZ1NH
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add a driver for the TCPCI compliant USB Type-C port controller of the
MediaTek MT6375 SubPMIC, based on the MT6370 one, with the vendor
register setup of the MediaTek downstream driver.

It also implements the BC1.2 detection of TCPM with the detector of the
MT6375, during which the USB2 PHY hands it the data lines.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 MAINTAINERS                           |   1 +
 drivers/usb/typec/tcpm/Kconfig        |   9 +
 drivers/usb/typec/tcpm/Makefile       |   1 +
 drivers/usb/typec/tcpm/tcpci_mt6375.c | 394 ++++++++++++++++++++++++++++++++++
 4 files changed, 405 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 8427679fdf20..9c5d4dfe398e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17371,6 +17371,7 @@ F:	drivers/iio/adc/mt6375-adc.c
 F:	drivers/mfd/mt6375.c
 F:	drivers/power/supply/mt6375-charger.*
 F:	drivers/power/supply/mt6375-gauge.c
+F:	drivers/usb/typec/tcpm/tcpci_mt6375.c
 F:	include/dt-bindings/iio/adc/mediatek,mt6375-adc.h
 
 MEDIATEK MT6397 PMIC AUXADC DRIVER
diff --git a/drivers/usb/typec/tcpm/Kconfig b/drivers/usb/typec/tcpm/Kconfig
index 00baa7503d45..5f3a3c4a590e 100644
--- a/drivers/usb/typec/tcpm/Kconfig
+++ b/drivers/usb/typec/tcpm/Kconfig
@@ -35,6 +35,15 @@ config TYPEC_MT6360
 	  USB Type-C. It works with Type-C Port Controller Manager
 	  to provide USB PD and USB Type-C functionalities.
 
+config TYPEC_TCPCI_MT6375
+	tristate "MediaTek MT6375 Type-C driver"
+	depends on MFD_MT6375
+	help
+	  Say Y or M here to support the USB Type-C and Power Delivery port
+	  controller of the MediaTek MT6375 SubPMIC, including its BC1.2
+	  charger detection. It is a TCPCI compliant controller which works
+	  with the TCPM framework.
+
 config TYPEC_TCPCI_MT6370
 	tristate "MediaTek MT6370 Type-C driver"
 	depends on MFD_MT6370
diff --git a/drivers/usb/typec/tcpm/Makefile b/drivers/usb/typec/tcpm/Makefile
index 7a8cad0c0bdb..860dd95d74be 100644
--- a/drivers/usb/typec/tcpm/Makefile
+++ b/drivers/usb/typec/tcpm/Makefile
@@ -7,6 +7,7 @@ obj-$(CONFIG_TYPEC_TCPCI)		+= tcpci.o
 obj-$(CONFIG_TYPEC_RT1711H)		+= tcpci_rt1711h.o
 obj-$(CONFIG_TYPEC_MT6360)		+= tcpci_mt6360.o
 obj-$(CONFIG_TYPEC_TCPCI_MT6370)	+= tcpci_mt6370.o
+obj-$(CONFIG_TYPEC_TCPCI_MT6375)	+= tcpci_mt6375.o
 obj-$(CONFIG_TYPEC_TCPCI_MAXIM)		+= tcpci_maxim.o
 tcpci_maxim-y				+= tcpci_maxim_core.o maxim_contaminant.o
 obj-$(CONFIG_TYPEC_QCOM_PMIC)		+= qcom/
diff --git a/drivers/usb/typec/tcpm/tcpci_mt6375.c b/drivers/usb/typec/tcpm/tcpci_mt6375.c
new file mode 100644
index 000000000000..298557b1031e
--- /dev/null
+++ b/drivers/usb/typec/tcpm/tcpci_mt6375.c
@@ -0,0 +1,394 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * MediaTek MT6375 Type-C port controller (TCPCI compliant)
+ *
+ * Based on the MT6370 driver; vendor register setup from the MediaTek
+ * downstream MT6375 TCPC driver.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/delay.h>
+#include <linux/interrupt.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/phy/phy.h>
+#include <linux/platform_device.h>
+#include <linux/pm_wakeirq.h>
+#include <linux/power_supply.h>
+#include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
+#include <linux/usb/tcpci.h>
+#include <linux/usb/tcpm.h>
+
+#define MT6375_REG_PHYCTRL1	0x80
+#define MT6375_REG_PHYCTRL2	0x81
+#define MT6375_REG_PHYCTRL3	0x82
+#define MT6375_REG_PHYCTRL7	0x86
+#define MT6375_REG_VCONCTRL3	0x8c
+#define MT6375_REG_SYSCTRL1	0x8f
+#define MT6375_AUTOIDLE_MASK	BIT(3)
+#define MT6375_REG_PHYCTRL9	0xac
+#define MT6375_REG_TCPCCTRL1	0xb1
+#define MT6375_REG_TCPCCTRL2	0xb2
+#define MT6375_REG_TCPCCTRL3	0xb3
+#define MT6375_REG_LPWRCTRL5	0xbd
+#define MT6375_REG_WATCHDOGCTRL	0xbe
+#define MT6375_REG_HILOCTRL9	0xc8
+#define MT6375_REG_SHIELDCTRL1	0xca
+
+/* The alerts tcpci_irq() handles for this controller */
+#define MT6375_ALERT_MASK	(TCPC_ALERT_TX_SUCCESS | TCPC_ALERT_TX_FAILED | \
+				 TCPC_ALERT_TX_DISCARDED | TCPC_ALERT_RX_STATUS | \
+				 TCPC_ALERT_RX_HARD_RST | TCPC_ALERT_CC_STATUS | \
+				 TCPC_ALERT_FAULT | TCPC_ALERT_POWER_STATUS)
+
+#define MT6375_VENDOR_ID	0x29cf
+#define MT6375_PRODUCT_ID	0x6375
+
+#define MT6375_REG_BC12_CTRL	0x150
+#define MT6375_BC12_ENABLE	BIT(7)
+#define MT6375_BC12_DCD_MASK	GENMASK(5, 4)
+#define MT6375_BC12_DCD_600MS	2
+#define MT6375_REG_BC12_STATUS	0x151
+#define MT6375_BC12_PORT_MASK	GENMASK(3, 0)
+#define MT6375_BC12_SDP		0xd
+#define MT6375_BC12_CDP		0xe
+#define MT6375_BC12_DCP		0xf
+#define MT6375_REG_BC12_IRQ	0x1d3
+#define MT6375_BC12_IRQ_DONE	BIT(7)
+#define MT6375_BC12_TIMEOUT_MS	850
+
+struct mt6375_tcpc {
+	struct device *dev;
+	struct regulator *vbus;
+	struct phy *usb2_phy;
+	int bc12_irq;
+	bool bc12_done;
+	struct tcpci *tcpci;
+	struct tcpci_data tcpci_data;
+	bool sourcing_vbus;
+};
+
+static const struct reg_sequence mt6375_tcpc_init_seq[] = {
+	REG_SEQ0(MT6375_REG_TCPCCTRL1, 0x14),	/* tTCPCFilter 500 us */
+	REG_SEQ0(MT6375_REG_TCPCCTRL2, 0x00),	/* DRP toggle cycle 51.2 ms */
+	REG_SEQ0(MT6375_REG_TCPCCTRL3, 0x34),	/* DRP duty 308/1024 (LSB) */
+	REG_SEQ0(MT6375_REG_TCPCCTRL3 + 1, 0x01),	/* (MSB) */
+	REG_SEQ0(MT6375_REG_PHYCTRL1, 0x74),
+	REG_SEQ0(MT6375_REG_PHYCTRL2, 0x3a),
+	REG_SEQ0(MT6375_REG_PHYCTRL3, 0x82),
+	REG_SEQ0(MT6375_REG_PHYCTRL7, 0x36),
+	REG_SEQ0(MT6375_REG_PHYCTRL9, 0x3c),
+	REG_SEQ0(MT6375_REG_VCONCTRL3, 0x11),	/* VCONN current limit, OVP */
+	REG_SEQ0(MT6375_REG_LPWRCTRL5, 0x2f),	/* VBUS valid debounce 375 us */
+	REG_SEQ0(MT6375_REG_HILOCTRL9, 0xaa),	/* CC filter 250 us */
+	REG_SEQ(MT6375_REG_SYSCTRL1, 0xb8, 1000),	/* shipping off, autoidle */
+};
+
+static int mt6375_tcpc_init(struct tcpci *tcpci, struct tcpci_data *data)
+{
+	int ret;
+
+	ret = regmap_multi_reg_write(data->regmap, mt6375_tcpc_init_seq,
+				     ARRAY_SIZE(mt6375_tcpc_init_seq));
+	if (ret)
+		return ret;
+
+	/* CC open for 40 ms on PMIC system undervoltage */
+	ret = regmap_set_bits(data->regmap, MT6375_REG_SHIELDCTRL1, BIT(4));
+	if (ret)
+		return ret;
+
+	/* Auto discharge timer */
+	return regmap_set_bits(data->regmap, MT6375_REG_WATCHDOGCTRL, BIT(6));
+}
+
+static int mt6375_tcpc_set_vconn(struct tcpci *tcpci, struct tcpci_data *data,
+				 bool enable)
+{
+	return regmap_update_bits(data->regmap, MT6375_REG_SYSCTRL1,
+				  MT6375_AUTOIDLE_MASK,
+				  enable ? 0 : MT6375_AUTOIDLE_MASK);
+}
+
+static int mt6375_tcpc_set_vbus(struct tcpci *tcpci, struct tcpci_data *data,
+				bool source, bool sink)
+{
+	struct mt6375_tcpc *priv = container_of(data, struct mt6375_tcpc,
+						tcpci_data);
+	int ret;
+
+	if (source == priv->sourcing_vbus)
+		return 0;
+
+	if (source)
+		ret = regulator_enable(priv->vbus);
+	else
+		ret = regulator_disable(priv->vbus);
+	if (ret)
+		return ret;
+
+	priv->sourcing_vbus = source;
+	return 0;
+}
+
+static irqreturn_t mt6375_tcpc_bc12_irq(int irq, void *dev_id)
+{
+	struct mt6375_tcpc *priv = dev_id;
+
+	WRITE_ONCE(priv->bc12_done, true);
+
+	return IRQ_HANDLED;
+}
+
+static int mt6375_tcpc_start_bc12(struct tcpci *tcpci, struct tcpci_data *data)
+{
+	struct mt6375_tcpc *priv = container_of(data, struct mt6375_tcpc,
+						tcpci_data);
+	struct regmap *regmap = data->regmap;
+	int ret;
+
+	ret = regmap_clear_bits(regmap, MT6375_REG_BC12_CTRL,
+				MT6375_BC12_ENABLE);
+	if (ret)
+		return ret;
+
+	/* Ignore a result left by the previous attachment or bootloader. */
+	ret = regmap_write(regmap, MT6375_REG_BC12_IRQ, MT6375_BC12_IRQ_DONE);
+	if (ret)
+		return ret;
+
+	/* The PHY may not be in use by the USB controller yet */
+	ret = phy_init(priv->usb2_phy);
+	if (ret)
+		return ret;
+
+	ret = phy_set_mode_ext(priv->usb2_phy, PHY_MODE_USB_DEVICE,
+			       PHY_USB_DEVICE_BC12);
+	if (ret) {
+		phy_exit(priv->usb2_phy);
+		return ret;
+	}
+
+	WRITE_ONCE(priv->bc12_done, false);
+	enable_irq(priv->bc12_irq);
+	ret = regmap_update_bits(regmap, MT6375_REG_BC12_CTRL,
+				 MT6375_BC12_ENABLE | MT6375_BC12_DCD_MASK,
+				 MT6375_BC12_ENABLE |
+				 FIELD_PREP(MT6375_BC12_DCD_MASK, MT6375_BC12_DCD_600MS));
+	if (ret) {
+		disable_irq(priv->bc12_irq);
+		regmap_clear_bits(regmap, MT6375_REG_BC12_CTRL, MT6375_BC12_ENABLE);
+		phy_exit(priv->usb2_phy);
+		return ret;
+	}
+
+	/* Allow for data contact detection and primary/secondary detection. */
+	return MT6375_BC12_TIMEOUT_MS;
+}
+
+static int mt6375_tcpc_stop_bc12(struct tcpci *tcpci, struct tcpci_data *data)
+{
+	struct mt6375_tcpc *priv = container_of(data, struct mt6375_tcpc,
+						tcpci_data);
+	struct regmap *regmap = data->regmap;
+	unsigned int status = 0;
+	int ret;
+
+	disable_irq(priv->bc12_irq);
+	if (READ_ONCE(priv->bc12_done) &&
+	    !regmap_read(regmap, MT6375_REG_BC12_STATUS, &status))
+		status = FIELD_GET(MT6375_BC12_PORT_MASK, status);
+
+	ret = regmap_clear_bits(regmap, MT6375_REG_BC12_CTRL,
+				MT6375_BC12_ENABLE);
+	/* The PHY gives D+/D- back to USB once the controller gets a role */
+	phy_exit(priv->usb2_phy);
+	if (ret) {
+		dev_warn(priv->dev, "Failed to stop BC1.2: %d\n", ret);
+		return ret;
+	}
+
+	switch (status) {
+	case MT6375_BC12_DCP:
+		return POWER_SUPPLY_USB_TYPE_DCP;
+	case MT6375_BC12_CDP:
+		return POWER_SUPPLY_USB_TYPE_CDP;
+	case MT6375_BC12_SDP:
+		return POWER_SUPPLY_USB_TYPE_SDP;
+	default:
+		return POWER_SUPPLY_USB_TYPE_UNKNOWN;
+	}
+}
+
+static irqreturn_t mt6375_tcpc_irq(int irq, void *dev_id)
+{
+	struct mt6375_tcpc *priv = dev_id;
+
+	return tcpci_irq(priv->tcpci);
+}
+
+static int mt6375_tcpc_write_alert_mask(struct mt6375_tcpc *priv, u16 mask)
+{
+	__le16 val = cpu_to_le16(mask);
+
+	return regmap_raw_write(priv->tcpci_data.regmap, TCPC_ALERT_MASK,
+				&val, sizeof(val));
+}
+
+static int mt6375_tcpc_check_ids(struct mt6375_tcpc *priv)
+{
+	struct regmap *regmap = priv->tcpci_data.regmap;
+	__le16 vid, pid;
+	int ret;
+
+	ret = regmap_raw_read(regmap, TCPC_VENDOR_ID, &vid, sizeof(vid));
+	if (ret)
+		return ret;
+
+	ret = regmap_raw_read(regmap, TCPC_PRODUCT_ID, &pid, sizeof(pid));
+	if (ret)
+		return ret;
+
+	if (le16_to_cpu(vid) != MT6375_VENDOR_ID ||
+	    le16_to_cpu(pid) != MT6375_PRODUCT_ID)
+		return dev_err_probe(priv->dev, -ENODEV,
+				     "Unexpected TCPC ID %04x:%04x\n",
+				     le16_to_cpu(vid), le16_to_cpu(pid));
+
+	return 0;
+}
+
+static void mt6375_tcpc_unregister(void *data)
+{
+	tcpci_unregister_port(data);
+}
+
+static int mt6375_tcpc_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct mt6375_tcpc *priv;
+	int irq, ret;
+
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+
+	priv->dev = dev;
+	platform_set_drvdata(pdev, priv);
+	priv->tcpci_data.regmap = dev_get_regmap(dev->parent, NULL);
+	if (!priv->tcpci_data.regmap)
+		return dev_err_probe(dev, -ENODEV, "No parent regmap\n");
+
+	ret = mt6375_tcpc_check_ids(priv);
+	if (ret)
+		return ret;
+
+	irq = platform_get_irq(pdev, 0);
+	if (irq < 0)
+		return irq;
+
+	/* Write the PD byte count, header and payload as one transaction. */
+	priv->tcpci_data.TX_BUF_BYTE_x_hidden = 1;
+	priv->tcpci_data.auto_discharge_disconnect = 1;
+	priv->tcpci_data.init = mt6375_tcpc_init;
+	priv->tcpci_data.set_vconn = mt6375_tcpc_set_vconn;
+
+	priv->usb2_phy = devm_phy_optional_get(dev, "usb2");
+	if (IS_ERR(priv->usb2_phy))
+		return dev_err_probe(dev, PTR_ERR(priv->usb2_phy), "Failed to get USB2 PHY\n");
+
+	if (priv->usb2_phy) {
+		priv->bc12_irq = platform_get_irq_byname(pdev, "bc12-done");
+		if (priv->bc12_irq < 0)
+			return priv->bc12_irq;
+
+		ret = devm_request_threaded_irq(dev, priv->bc12_irq, NULL,
+						mt6375_tcpc_bc12_irq,
+						IRQF_ONESHOT | IRQF_NO_AUTOEN,
+						"mt6375-bc12-done", priv);
+		if (ret)
+			return ret;
+
+		ret = regmap_clear_bits(priv->tcpci_data.regmap, MT6375_REG_BC12_CTRL,
+					MT6375_BC12_ENABLE);
+		if (ret)
+			return ret;
+
+		priv->tcpci_data.start_bc12 = mt6375_tcpc_start_bc12;
+		priv->tcpci_data.stop_bc12 = mt6375_tcpc_stop_bc12;
+	}
+
+	struct device_node *connector __free(device_node) =
+		of_get_child_by_name(dev->of_node, "connector");
+
+	if (!connector)
+		return dev_err_probe(dev, -EINVAL, "No connector node\n");
+
+	priv->vbus = devm_of_regulator_get_optional(dev, connector, "vbus");
+	if (IS_ERR(priv->vbus)) {
+		if (PTR_ERR(priv->vbus) != -ENODEV)
+			return dev_err_probe(dev, PTR_ERR(priv->vbus),
+					     "Failed to get the OTG regulator\n");
+	} else {
+		priv->tcpci_data.set_vbus = mt6375_tcpc_set_vbus;
+	}
+
+	/* Keep the alerts masked until the handler is in place */
+	ret = mt6375_tcpc_write_alert_mask(priv, 0);
+	if (ret)
+		return ret;
+
+	priv->tcpci = tcpci_register_port(dev, &priv->tcpci_data);
+	if (IS_ERR(priv->tcpci))
+		return dev_err_probe(dev, PTR_ERR(priv->tcpci),
+				     "Failed to register the TCPCI port\n");
+
+	ret = devm_add_action_or_reset(dev, mt6375_tcpc_unregister, priv->tcpci);
+	if (ret)
+		return ret;
+
+	ret = devm_request_threaded_irq(dev, irq, NULL, mt6375_tcpc_irq,
+					IRQF_ONESHOT, dev_name(dev), priv);
+	if (ret)
+		return ret;
+
+	ret = mt6375_tcpc_write_alert_mask(priv, MT6375_ALERT_MASK);
+	if (ret)
+		return ret;
+
+	device_init_wakeup(dev, true);
+	dev_pm_set_wake_irq(dev, irq);
+
+	return 0;
+}
+
+static void mt6375_tcpc_remove(struct platform_device *pdev)
+{
+	struct mt6375_tcpc *priv = platform_get_drvdata(pdev);
+
+	/* Stop the alerts before the handler and port go away */
+	mt6375_tcpc_write_alert_mask(priv, 0);
+	dev_pm_clear_wake_irq(&pdev->dev);
+	device_init_wakeup(&pdev->dev, false);
+}
+
+static const struct of_device_id mt6375_tcpc_of_match[] = {
+	{ .compatible = "mediatek,mt6375-tcpc" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, mt6375_tcpc_of_match);
+
+static struct platform_driver mt6375_tcpc_driver = {
+	.driver = {
+		.name = "mt6375-tcpc",
+		.of_match_table = mt6375_tcpc_of_match,
+	},
+	.probe = mt6375_tcpc_probe,
+	.remove = mt6375_tcpc_remove,
+};
+module_platform_driver(mt6375_tcpc_driver);
+
+MODULE_DESCRIPTION("MediaTek MT6375 Type-C port controller driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


