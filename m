Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889920;
	b=cuZ92Ll60sYG27M5QnKzqLTk67TO5y7ns3Mwu+InP9GNKv7r4Majl73a86k0riQNsAX2
	 S24ZreEnKoB/D/J+UgTCSzinKMliB14V77qN7ADpY0pW3V9DFnADxLTQb9/sSZhpCSu7r
	 ZoUzEJRAsBUS59ntesKA5DvaaTQuPC3prw4KpKZiaOOiVbwVwV9KxCMfL18hLJ7Q537XL
	 vA+2GmYK0P97RtZ4DzNCw45FvjLFEFuynT4Ub8rAwuRwjBrToiBxag4MDVHTGFE07HzI3
	 wACLArtCT1pY3UCT06v+IhG0pGvM5H5AO59joTFtTcYpt6KIUi4M3Nfo1w7qRdGBWsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hiYN1o0oNGOQhcmt1X5x/ab5V/ZmTpYVz74N7xU8pOg=;
	b=VkgBLlwV8ea9mDRWS8pyWH3bxPKil1d067g7EPJQEiKh8yeKV2H3QlUeizvtuXCGMekc
	 hyfqqG2e7xrpfIcDgGdV62SfnV7hbXUdbqZWmfS2heTwhEgFkKTbp3vQ8Jwc3JRcbRT9L
	 +RbftsyVkUBg2IApRh4ZThjge684Grs4Y+OxewaHY6JZZsCqlOA/H2uVOj6N2Q58g6hzG
	 8e8uHW2sd+OLTIp6FJROCqWYAOXscSaFoSaLqhLVkSzs90vYDmNcnaZxVadWK746cvH28
	 UJJmZ06acit27jxMRyb6IzYDIovYAZjjf6kWs6dNEDI9jzmLuvv8osU7G0gCwNh52Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aH2VkAfg;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44CC2606A336
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 21:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44CC2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aH2VkAfg
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1c00498b961so255898c88.0
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 13:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889919; x=1798494719; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hiYN1o0oNGOQhcmt1X5x/ab5V/ZmTpYVz74N7xU8pOg=;
        b=aH2VkAfgYH6uFQjAFIXyK9+0NEID8vdfgqh8YHar8PpxVd5wHTKVL4Bt4RgBRkoMrz
         pkiro86mUcOCLVJlFEZ60/RIR0GrF1pyDoWhAkqq2YUdCE1idG9yt3YBQ7JryVQDbOah
         LcCaBPZm8QJHXcrzVAuRjux9WtZImGPJBu6fuwZgQ4zhEEFBM86bCzbpg6g31tRclmOA
         KcVRQXwVxNGcpLPrPVOFVsHnyqZTXRNf83TrE5SUJLMMPhfuU5gNvdmcQRhImG/WqPj+
         usjfSrmqnuKiuAykaD6ZjiYkW//ppvRrYkPyhdDDN+fM/AmN6ae9DXHhEsSeZS4USoJx
         kQAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889919; x=1798494719;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hiYN1o0oNGOQhcmt1X5x/ab5V/ZmTpYVz74N7xU8pOg=;
        b=OcpvDWz5+DVlEh2j6YxUlGjrfl+KBHgYo1YM0h+TabUQ2wrTvh6+V2BSCdyUr62Z1F
         z3uT1GmxAAzAtWzul40HZSQiDjBeIULEbMZ4KmNoRNwp6qwRDBra8SakKV3sAE9ruNTS
         O5IenAP0rVGUurenWEJscUFQ32eVYyN3XIVSRsgJYwbM+3ijhhFwqvotBrEJjleJIuuH
         VU5w9k6FSlW93i06oVUCxkwAJeU59NC/VEKIgV1yxLqamCIeYp2ZWpdb2gLYKPu35HTM
         E1tr+TUs3WTsdBAy7AlWBodnCBeXB7KhgeL5AbaDV94SxuhKvnNCp8OL/OaQV2EZclim
         mi+g==
X-Forwarded-Encrypted: i=1; AL+hErGXLm/1Tf8xYEk8P1kDXyYX5br83sctEwj0+cMxi0pDNyLqPs80xyCPYxwf9L/y3+Hf75+NXU+e+A==@vger.kernel.org
X-Gm-Message-State: AB4q+uH1Bq/nWC0GhAK9dlDW7nlteFuFXj9ZLW4/ZnBQETTDc5EmjzZD
	YbBaHTyM0hYGIbZ6j78cXJJNbC70zHZ08sJhYVSgwvbYID9O+R5FTzSe
X-Gm-Gg: AZFdTZdvh4TFTtu5KlqYTpxBaTlxWgV1F9eya6qug6Dtr8fjSsFrZxGm0EvmQnGCxzQ
	c4pfq2mhP3f2ceIIY7IrffSYQCVKtzF5PGVLa4h7acH82CLLAbHkKW0m1/2KiyVJjREU4tNHK2W
	L/YO3CWnw8dtuXd7Jk2A2f24HWVvRE4wkAR1OX9KMBebp15wNYgy8k7u4CYI6yX5fT9X8pV+dOi
	ArvwviXDbxTz27C1MEq0SfCgZcx6vhKk5I/VKH0PHLLlTWFIQmeK2OVhUCxoCEduEqYkidQAdm4
	YY0QcpuTe20/4myMhvI22I5TdJDth0LcIofdc7SX8hq4e6DOi/LoEdHDHqBa3v1xpMeEuoW/Y9d
	4Su+Z49e6ptvAmZd/uy1WG3lLT1luUEiGUxeacyMrUH4gNDP9jvQjJZ3xjTg/sgor7Jc34eZHcg
	ETE+VfF7n6MOcLDTC0OM63tWX9UE5R/iwaSBX4Fzia74FBJGHMyX+1sY5qWRiMbDOrZ9zwglOp/
	ReqR/hfzTfPQVDEs20oXnz5ph3BpEJbpAmuuLdi1+K51bpkbqYwD506KLjKKlkQc52umDCc+/XV
	zMKQYK2POOCgDRZcijWX4qwkRNKWIDnCcYhvLMQCLoPzfuobs4RcGxeST4lpRZuMC1gTXRn3D8j
	K1spZ
X-Received: by 2002:a05:701a:cc49:10b0:1c2:a14d:7ebc with SMTP id a92af1059eb24-1c2a14d81ddmr6729977c88.21.1797889919264;
        Mon, 21 Dec 2026 13:51:59 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:51:58 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:04 +0300
Subject: [PATCH v2 4/6] phy: zte: Add a zx29 USB PHY driver.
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
Message-Id: <20261222-zx29usb-v2-4-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
In-Reply-To: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9310;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=xLCs9a9D5uwdcg1ugn/hhDjEcFFEt9/KU0o8ruJFRtc=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8d6Ux/obINnqndymweHNd3nHnUPnbfyodwk
 PRfoZE3m/6JAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiLkJxAAknwHgjRuJVe7LLTbqXvAvKuPdBrAlsw
 nKtozpd8S3rhFaPVjYtEPg+8YiQCTK0mW+DCvIJQvVgu9UdDOP6eyOIG0SgoN6gScGTO4LzYgGL
 InqhqwDcvqNi+OHbiMB3Vb9IlhjrCEbrVpKBA/GblO0a9MkE9X1ggeKuFUYw8FeInQbHuZmQkzI
 S0w3d0Jb3kz9LcwECHmP4dykBsSVGIglOv8HXrcR87tMvAjicwWnqQMM5N8wu9aC4f9BsbdV7yU
 UNPQGTVO2IjBIbWC53F3TL2VAWf2QP/vKTXhletQdppkHJeo1WwXASdE6KCCFSlGhX8aXwmlMqK
 3ZcRhxM4oNw5/PQ6Dt6k69w6ibjNwst67o8lyDcydrWyM8Ti5PUG8kvl/eBi8ZOEMzoe1X2m9Hx
 Zmqr6MkWsi0xSm1AW/4b4H2KJJAplUgGK7a7DraMRB34qA8CnRkQZSPgRIoEW6iliG6jJTOYWe6
 Jes0KaXalmCLPKcGPW3wZ6gN0EAmRyK6AsiZ1EzjzHyq6QD0sZnUkRg5rImuO8tY38P8GAzBE5P
 dpjq+wQ65Od3UmohjrmnGjTsGQtkcIN9cDi8tRY7XAe5vjpVsqhHjsSN/3mRuG/KQTNke44sdJ4
 NUmn2D/aNw/3NqGyFBoou4o8fxoEq1H2HSqTbaELTZTyUNII7NAg=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

This driver's responsibility is the correct reset sequencing of the USB
and HSIC PHYs. Before the ready flag is set in topcrm+0x84, the dwc2
controller mmio space reads zeroes. Waiting for them is therefore
necessary to avoid race conditions on boot.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>

---

Changes v1->v2:
- Use platform_device_set_of_node_from_dev (Sashiko)

Possible future features are host mode support and adjusting the USB PHY
to mpll over/underclocking. But both are unlikely to have productive use
on this platform. None of the zx29 boards I have seen so far can provide
power on VBUS.

The PHY driver reuses the topcrm node for the MFD child device because
the PHY subsystem enforces that the device either matches the of_node or
is a parent of the of_node (__of_phy_provider_register). Krzysztof
rejected a PHY child node [0] for the purpose of satisfying the check.

One issue - and that's possibly the reason for the PHY subsystem's
behavior - is that nothing prevents the PHY driver from being unbound
because the DT producer-consumer relationship targets the MFD parent. I
have set suppress_bind_attrs = true, but that feels ugly. Because the
PHY subsystem holds a reference to the module while the PHY is in use,
unloading the driver while USB is in use is prevented and doesn't cause
dangling pointers.

0:
https://lore.kernel.org/linux-arm-kernel/20260717-uncovered-feathered-groundhog-eab16e@quoll/
---
 MAINTAINERS                |   1 +
 drivers/phy/Kconfig        |  11 +++
 drivers/phy/Makefile       |   1 +
 drivers/phy/phy-zx29-usb.c | 183 +++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 196 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index ee18efbfd876..5f9bd0a16f4e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4067,6 +4067,7 @@ F:	arch/arm/boot/dts/zte/
 F:	arch/arm/mach-zte/
 F:	drivers/clk/zte/
 F:	drivers/mfd/zte-zx297520v3-crm.c
+F:	drivers/phy/phy-zx29-usb.c
 F:	drivers/pmdomain/zte/
 F:	include/dt-bindings/clock/zte,zx297520v3-clk.h
 F:	include/dt-bindings/phy/zte,zx297520v3-topcrm.h
diff --git a/drivers/phy/Kconfig b/drivers/phy/Kconfig
index d3c879ceb82d..7294ef89bf3b 100644
--- a/drivers/phy/Kconfig
+++ b/drivers/phy/Kconfig
@@ -159,6 +159,17 @@ config PHY_XGENE
 	help
 	  This option enables support for APM X-Gene SoC multi-purpose PHY.
 
+config PHY_ZTE_ZX29_USB
+	tristate "ZTE zx29 USB phy"
+	depends on MFD_SYSCON && OF && (ARCH_ZTE || COMPILE_TEST)
+	select GENERIC_PHY
+	help
+	  This option enables support for ZTE zx29 USB PHYs. You will need this
+	  if you have a ZTE zx29 board and want to use its external USB
+	  connector for data transfer. This driver is not required purely for
+	  providing power to the board. If M is selected, the module will be
+	  called phy-zx29-usb.
+
 source "drivers/phy/airoha/Kconfig"
 source "drivers/phy/allwinner/Kconfig"
 source "drivers/phy/amlogic/Kconfig"
diff --git a/drivers/phy/Makefile b/drivers/phy/Makefile
index 57f26b1a43f8..1cf5737bbdea 100644
--- a/drivers/phy/Makefile
+++ b/drivers/phy/Makefile
@@ -18,6 +18,7 @@ obj-$(CONFIG_PHY_NXP_TJA1145)		+= phy-nxp-tja1145.o
 obj-$(CONFIG_PHY_PISTACHIO_USB)		+= phy-pistachio-usb.o
 obj-$(CONFIG_PHY_SNPS_EUSB2)		+= phy-snps-eusb2.o
 obj-$(CONFIG_PHY_XGENE)			+= phy-xgene.o
+obj-$(CONFIG_PHY_ZTE_ZX29_USB)		+= phy-zx29-usb.o
 
 obj-$(CONFIG_GENERIC_PHY)		+= airoha/	\
 					   allwinner/	\
diff --git a/drivers/phy/phy-zx29-usb.c b/drivers/phy/phy-zx29-usb.c
new file mode 100644
index 000000000000..788e4796ec7a
--- /dev/null
+++ b/drivers/phy/phy-zx29-usb.c
@@ -0,0 +1,183 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * ZTE zx29 USB2 PHY driver
+ *
+ * Copyright (C) 2026 Stefan Dösinger <stefandoesinger@gmail.com>
+ */
+
+#include <dt-bindings/phy/zte,zx297520v3-topcrm.h>
+#include <linux/err.h>
+#include <linux/iopoll.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/phy/phy.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+/* This driver controls the PHY reset bits found in zx297520v3-topcrm register 0x80 and waits for
+ * the ready bits in 0x84.
+ *
+ * More USB related controls can be found in zx297520v3-socsys+0x20 and 0x24:
+ *
+ * Bit 0: Limits the PHY to USB 1
+ * Bit 1: Unknown
+ * Bit 2: DWC2 controller endianness
+ * Bit 3: DWC2 DMA endianness
+ * Bits 7:4: PHY clock adjustments. Adjusting these is necessary if mpll is changed from its default
+ *           624 MHz.
+ * Bits 9:8: PHY electrical configuration. Setting them both to 1 allows operating in host mode.
+ *
+ * They are a fairly useless curiosity though. So far no zx297520v3 based device has a working 5v
+ * VBUS supply, so host mode only works when injecting power externally. The clock bits are too
+ * coarse to be of much use. The default value is 2 (0b0010). Setting it to 1 allows lowering mpll
+ * from 624 to about 530 MHz. The next higher setting might be around mpll=718 MHz, but the SoC is
+ * not able to operate stably at that frequency anyway.
+ */
+
+struct phy_zx29_drv_priv;
+
+struct phy_zx29_phy_priv {
+	struct phy_zx29_drv_priv	*drv;
+	struct phy			*phy;
+	u32				resetflag;
+	u32				waitflag;
+};
+
+struct phy_zx29_drv_priv {
+	struct regmap			*regmap;
+	struct phy_zx29_phy_priv	phy[2];
+};
+
+static const struct {
+	const char			*name;
+	u32				resetflag;
+	u32				waitflag;
+} phy_data[] = {
+	{"usb",		0x8, 0x2},
+	{"hsic",	0x1, 0x1},
+};
+
+#define PHY_ADDR_ZX297520V3		0x80
+
+static int phy_zx29_init(struct phy *phy)
+{
+	struct phy_zx29_phy_priv *phypriv = phy_get_drvdata(phy);
+	struct phy_zx29_drv_priv *priv = phypriv->drv;
+	int res;
+	u32 val;
+
+	dev_dbg(&phy->dev, "Initializing, reset 0x%x, wait 0x%x\n",
+		phypriv->resetflag, phypriv->waitflag);
+
+	/* If the bootloader used the USB device it sometimes fails to re-initialize without a
+	 * reset.
+	 */
+	res = regmap_clear_bits(priv->regmap, PHY_ADDR_ZX297520V3, phypriv->resetflag);
+	if (res)
+		return res;
+
+	fsleep(10);
+
+	res = regmap_set_bits(priv->regmap, PHY_ADDR_ZX297520V3, phypriv->resetflag);
+	if (res)
+		return res;
+
+	/* The wait time is usually in the single digit microsecond range, but it can be
+	 * considerably longer in some situations. The upper ceiling isn't clear though - 50 us is
+	 * not reliably enough, but every time I add timing, the usb wakeup time goes back below 10
+	 * us.
+	 */
+	res = regmap_read_poll_timeout(priv->regmap, PHY_ADDR_ZX297520V3 + 0x4, val,
+				       val & phypriv->waitflag, 10, 500);
+	if (res) {
+		dev_err(&phy->dev, "PHY reset failed: %d\n", res);
+		regmap_clear_bits(priv->regmap, PHY_ADDR_ZX297520V3, phypriv->resetflag);
+	}
+
+	return res;
+}
+
+static int phy_zx29_exit(struct phy *phy)
+{
+	struct phy_zx29_phy_priv *phypriv = phy_get_drvdata(phy);
+	struct phy_zx29_drv_priv *priv = phypriv->drv;
+
+	return regmap_clear_bits(priv->regmap, PHY_ADDR_ZX297520V3, phypriv->resetflag);
+}
+
+static const struct phy_ops phy_zx29_ops = {
+	.init		= phy_zx29_init,
+	.exit		= phy_zx29_exit,
+	.owner		= THIS_MODULE,
+};
+
+static struct phy *phy_zx29_xlate(struct device *dev,
+				const struct of_phandle_args *args)
+{
+	struct phy_zx29_drv_priv *priv = dev_get_drvdata(dev);
+
+	if (args->args_count != 1)
+		return ERR_PTR(-EINVAL);
+	if (args->args[0] >= ARRAY_SIZE(priv->phy))
+		return ERR_PTR(-EINVAL);
+
+	return priv->phy[args->args[0]].phy;
+}
+
+static int phy_zx29_probe(struct platform_device *pdev)
+{
+	struct phy_provider *phy_provider;
+	struct device *dev = &pdev->dev;
+	struct phy_zx29_drv_priv *priv;
+	unsigned int i;
+
+	platform_device_set_of_node_from_dev(pdev, dev->parent);
+	priv = devm_kzalloc(dev, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return -ENOMEM;
+	platform_set_drvdata(pdev, priv);
+
+	priv->regmap = syscon_node_to_regmap(dev->of_node);
+	if (IS_ERR(priv->regmap)) {
+		return dev_err_probe(dev, PTR_ERR(priv->regmap),
+				     "Failed to get regmap\n");
+	}
+
+	for (i = 0; i < ARRAY_SIZE(phy_data); ++i) {
+		priv->phy[i].drv = priv;
+		priv->phy[i].waitflag = phy_data[i].waitflag;
+		priv->phy[i].resetflag = phy_data[i].resetflag;
+
+		priv->phy[i].phy = devm_phy_create(dev, NULL, &phy_zx29_ops);
+		if (IS_ERR(priv->phy[i].phy))
+			return dev_err_probe(dev, PTR_ERR(priv->phy[i].phy),
+					"failed to create %s PHY\n", phy_data[i].name);
+
+		phy_set_drvdata(priv->phy[i].phy, &priv->phy[i]);
+	}
+
+	phy_provider = devm_of_phy_provider_register(dev, phy_zx29_xlate);
+	return PTR_ERR_OR_ZERO(phy_provider);
+}
+
+static const struct platform_device_id phy_zx29_ids[] = {
+	{
+		.name = "zx297520v3-usb-phy",
+	},
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, phy_zx29_ids);
+
+static struct platform_driver phy_zx29_driver = {
+	.probe	= phy_zx29_probe,
+	.driver	= {
+		.name		= "zx297520v3-usb-phy",
+		.suppress_bind_attrs = true,
+	},
+	.id_table = phy_zx29_ids,
+};
+module_platform_driver(phy_zx29_driver);
+
+MODULE_AUTHOR("Stefan Dösinger <stefandoesinger@gmail.com>");
+MODULE_DESCRIPTION("ZTE zx29 USB2 PHY driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

