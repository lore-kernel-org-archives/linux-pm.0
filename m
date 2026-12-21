Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889910;
	b=UW0I53rrkV3+HJDqRx80Lokhv06KYF8gmQF+Ka4tbbi0oheiJjBKVHPuvWY1irE46Dn5
	 Qvqmm4MkAeidyKuxmQdgBrbDG+5Hkveg/oDrGtKleD7EL657kGeV77uo2xssg+norGDxo
	 B12kH3UQgcgMP3mwBReKxXiprxEWtOVe8wvlp2cg4CA8Zw+7liwWtajK9YF+dDu9oBGjU
	 7TSgrgzDixJw2jsocncTW59f/hpW3/yN8cUL1wDlnAaa9MVrYdNnEB+MVKzpPEzQ6j8Bw
	 2u5yRh5yde0bwHu7Hl6js/HTUXJvPD94RqQQ/FyVhAYt+UkkVZ+styLPEgnH0XWbXjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=9shCpUP/9f3WXToVDDTxt2o/Zn8UTHtuNTFfu/Oe1XI=;
	b=fAwbwHWXv4JG6lHCx400jxhM1EpBQlgc1MEe2xFER4Of7mnALL2ERNI32ZMww1JWh2a0
	 Vn7S3sfShQ5Vt1YlE9UsCo4mSTOPgBw6h1OxDN4IXir4Jrrl5wkKe5EWiXsslfVdymGEh
	 2+s1usJ9EAxfxMtZRZciXXRk+ZD+8Df1BWtg7mnEtwe1B6DWFL4c8a1vZjkqsxoOV9fax
	 NLiTjmDSqo7W99/FKj0EguNlqPMIIwg89qFE0seBPEXK7Pf+9PGYhDy9654VPRnRFFkna
	 iEsnxB2d8C86Pphi3censFzr/6G5dpYsqeskG41G4aPl5Y+/wDuTayA7GUlqHVRbSXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kHBV4emO;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1743A606A334
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 21:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1743A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kHBV4emO
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1c00498b961so255684c88.0
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 13:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889909; x=1798494709; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9shCpUP/9f3WXToVDDTxt2o/Zn8UTHtuNTFfu/Oe1XI=;
        b=kHBV4emO53vurhXJgsOl25BGkCDjYPaqBg6TD5ZTBeiRXRxKsogaghdBiKXkrYjOCM
         ikIcarhOueGs8psvrIPaO/+ynIGHhFFOnyyjuZF6n5PxkKePsWhuI+6kmlWNl5WdzI8v
         yZg0y/BsUWv8dWAV66FGmOw/VZR3qJEKW3H7M0nG43WXcAI+EhwEvo3hvzzWgy0e+BDW
         o0Mz2LQINuVM6YV8/xrTHNTx3aSQRPgyWh/+J1s7QJIBDGBApY9a6oi6LImWXeM0ykI1
         iV1E4RoxeWX4rAIBNN4a9poQNTMOGQX1eEgAl6EVTpx9gh3RduWGIpansWqR1/nfsSKD
         pbZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889909; x=1798494709;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9shCpUP/9f3WXToVDDTxt2o/Zn8UTHtuNTFfu/Oe1XI=;
        b=U5nAr+B74ONNzdXUSc5NS89j3YMRh+s/6E+3bynIRvGchnWgqE9NepbBt+Ca5zroW2
         7rjbRSV7jLDBY4G/tDzAusA8csTdCji3SdegVG/po1eKLDum06WYRwcu9m7f8CLooO8D
         rTl8f3OezkWjaOBpDYdLPli7d7OCm1sJfUyrq4OlMB0/LQiKNNquH0De2AEFPzqzE1Ok
         K6uG65KIPXR/Dq/NRA2NUa22sj7QV1MLwJS/ySWBNbWsFYoXQ4Ob08kp+cpmpNvNXoAD
         tlgTJ/HXG6j4z1SXvex8qFDKu6HagBNF4A2P6835kUD6k5y8MyI9A6ML/v+NaO4xuRDN
         yoBA==
X-Forwarded-Encrypted: i=1; AL+hErGPE5zIhsU9MFslmIejIm63q0FAhX87hZZMMqVRkcd5QuC+fvK/ij0pJ+3fbS0GTVPkYjGuaQicSQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH29cWsp6Rnr7sbUdLlVad+XYQRoAbCIS534aOr7lcGCF+tM7eg
	LYzhn3nMU/O1sZvVfPtP99pgxTz8MRwqBFvpsIxSP9h5nc7W5xKkZB+8
X-Gm-Gg: AZFdTZfNyymKCaUDo2WrO0DeTsfvMtmlP7wNiS9n3T5kN8zeUzNGHbtdIAinC4OGWfo
	7B+Ab1ugyENqtFr6jNWdutM9ZTT1wdW8sZKGegD9AjzOjOfDdcsZHz1Oh1y2RJYqBGMq5XKlPmm
	/qFHhzxjAdyuGnO08z/aWwY+uiMTSF6izAqU0j4Tjfz6j0nbzVVoeUsPTp8gtmdJTTwwfw92Wfq
	9nbNE3uI+jQTBr2RUMOTiREmgb9fQ1JPNDeal34hOpzcDcHSShE+LUWU7Piotxc83fGitEbDzFK
	A0isqgywoQrDtaGofwzUWIMDVS7+w1DZZhlcCCO7VsSOzyZS2LxxmiY6bJN4wAdVPZxAxlBcsPT
	W+0jo8UF1zPwIuYv6eatFXVd3/lnnMSDYNLHuXh9UizWCtPCQzlPTg/qdnm7z1kG/4ynFsw4e81
	6U+MY9N+khxWvCkJe0g5Ta6iMKCmd6+6s04kXCMWJWVJhLlVZZEKFs90rP4L6zhofnJOGC0raXD
	tqJNNk+ENC4D72S9i5RShtUPO5sI21QmshWf6+Q1tTkKG/8dheRXbFc3t5pVHFXRjKJeLeJMX/2
	Oh04PaQU3t4sHV72tk3h+Bd5LgNLIWAdh086zsbIc1Q2uCeAz3XCwqw9Zfo=
X-Received: by 2002:a05:701a:cc16:10b0:1c3:4d6e:9718 with SMTP id a92af1059eb24-1c34d6e9aa4mr6013454c88.0.1797889908968;
        Mon, 21 Dec 2026 13:51:48 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:51:48 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:03 +0300
Subject: [PATCH v2 3/6] pmdomain: zte: Add a zx297520v3 power domain driver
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
Message-Id: <20261222-zx29usb-v2-3-24b72874c3e5@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12123;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=iACfFrz6TpP2+/e7AsGc/iCAbJletLvxqahryq3M/gk=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8dBmI+qstFQkbfcncEuWDecN7TWW8pW/oS/
 kkgXyHSy5WJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiKyNg//VyhYShCR9E1gmmRtx/ytqyLcbIfcbIX
 Fb25mvdO0nrqGe1TvnecNr1z6gdhk9JknFBCz4STIpagJtzPd8AXNnNSsboB2oXuIKFJBDtRX0V
 Z9KzawcNK/7MoM4pI6ZWdEN5AM1WKVteEKqPfs918aywBFtHuosRMy85Lo4sZKuOOKC/t7NKhen
 +d/V1ARYFcx2QyG4NNbT9Zg+8B6yRya2r2Sw8EcG3bHsv0ZJxRFxrNO2jf6gx4oEcxhz6dO5RR+
 MCS8e0bUxZ3bVOBJOmjHoLgy8rJKnjVmDEcu8iSQPnHBKp3J/SVTWOXzFDeSDZLv6FKZ1PHafFD
 8Rji2d2+9PegYGo+/df7kU4mGJctcv/QR7Alotnglf4TgpT5QLqyUdIjH7iFHgYBYuhlAkIlXs1
 yjLwQI4Letine14dO05/Q+jTSdNJczHiBNt6F1/+BopqMRxt3Uu9ROs5m38qoBSfUJHzdfdasoF
 lrUzzd2ZKIjih09P5BPZ1PyyzpCtH57zjCH30SK9Xpxdt71CDLIK400NOfi+sBHFASe/oYL72h+
 rLRXlbcMyBmq935mCaR9euKPAGGVrYuogK0oCv0UuVv2rQGIzdsXhhPMqvEt8FJ/Y+Khh/Eur+t
 A7QHDUgCtQ8c+TijOpLWB7Nmy4D/fZIj7yu+Lz35KIrAkT2qgR3c=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

This controller has bits for USB, HSIC, EDCP (a cryptographic engine)
and GSM. Not all of them work the way one might expect (see comments in
the code), but they are there and can be set.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>

---

Changes v1->v2:
- Remove an incorrect device_link_add that was a leftover from earlier
experiments (Sashiko).
- Remove the genpd attach link. Ulf Hansson considers this an issue
that should be fixed in the pmdomain core rather than worked around in
the driver.

For now this driver can only enable and disable the USB controller. I
expect more LTE related power switches will be added later, but I don't
want to commit to how I expose GSM and EDCP in the bindings just yet.
---
 MAINTAINERS                                 |   1 +
 drivers/pmdomain/Kconfig                    |   1 +
 drivers/pmdomain/Makefile                   |   1 +
 drivers/pmdomain/zte/Kconfig                |  15 ++
 drivers/pmdomain/zte/Makefile               |   2 +
 drivers/pmdomain/zte/zx297520v3-pm-domain.c | 273 ++++++++++++++++++++++++++++
 6 files changed, 293 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 59fa7f469530..ee18efbfd876 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -4067,6 +4067,7 @@ F:	arch/arm/boot/dts/zte/
 F:	arch/arm/mach-zte/
 F:	drivers/clk/zte/
 F:	drivers/mfd/zte-zx297520v3-crm.c
+F:	drivers/pmdomain/zte/
 F:	include/dt-bindings/clock/zte,zx297520v3-clk.h
 F:	include/dt-bindings/phy/zte,zx297520v3-topcrm.h
 F:	include/dt-bindings/power/zte,zx297520v3-socsys.h
diff --git a/drivers/pmdomain/Kconfig b/drivers/pmdomain/Kconfig
index 20aea5fe94b2..ffdc653d016d 100644
--- a/drivers/pmdomain/Kconfig
+++ b/drivers/pmdomain/Kconfig
@@ -22,5 +22,6 @@ source "drivers/pmdomain/tegra/Kconfig"
 source "drivers/pmdomain/thead/Kconfig"
 source "drivers/pmdomain/ti/Kconfig"
 source "drivers/pmdomain/xilinx/Kconfig"
+source "drivers/pmdomain/zte/Kconfig"
 
 endmenu
diff --git a/drivers/pmdomain/Makefile b/drivers/pmdomain/Makefile
index 25238576f8a3..2966f589757d 100644
--- a/drivers/pmdomain/Makefile
+++ b/drivers/pmdomain/Makefile
@@ -20,4 +20,5 @@ obj-y					+= tegra/
 obj-y					+= thead/
 obj-y					+= ti/
 obj-y					+= xilinx/
+obj-y					+= zte/
 obj-y					+= core.o governor.o
diff --git a/drivers/pmdomain/zte/Kconfig b/drivers/pmdomain/zte/Kconfig
new file mode 100644
index 000000000000..cc329d085e5a
--- /dev/null
+++ b/drivers/pmdomain/zte/Kconfig
@@ -0,0 +1,15 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config ZTE_ZX297520V3_PM_DOMAIN
+	tristate "ZTE zx297520v3 pm domain"
+	depends on HAS_IOMEM
+	depends on PM
+	depends on MFD_ZTE_ZX297520V3_CRM || COMPILE_TEST
+	default SOC_ZX297520V3
+	select PM_GENERIC_DOMAINS
+	select MFD_SYSCON
+	help
+	  Say y to enable the power domain driver for ZTE zx297520v3 boards.
+	  This driver is necessary to enable the USB hardware found on this
+	  board. Say y or m if you are building a kernel for a zx297520v3 based
+	  device and plan to use its USB capabilities.
diff --git a/drivers/pmdomain/zte/Makefile b/drivers/pmdomain/zte/Makefile
new file mode 100644
index 000000000000..8a4185f48ff3
--- /dev/null
+++ b/drivers/pmdomain/zte/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_ZTE_ZX297520V3_PM_DOMAIN)	+= zx297520v3-pm-domain.o
diff --git a/drivers/pmdomain/zte/zx297520v3-pm-domain.c b/drivers/pmdomain/zte/zx297520v3-pm-domain.c
new file mode 100644
index 000000000000..f1958a76b07a
--- /dev/null
+++ b/drivers/pmdomain/zte/zx297520v3-pm-domain.c
@@ -0,0 +1,273 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (C) 2026 Stefan Dösinger
+ *
+ * This driver controls power domain registers found on the ZTE zx297520v3 board. The USB and GSM
+ * controllers are controlled from here.
+ */
+
+#include <linux/delay.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/pm_domain.h>
+#include <linux/regmap.h>
+
+static const struct {
+	const char *name;
+	u32 reg;
+	u32 mask;
+} power_domains[] = {
+	/* ZTE's kernel defines the following power controls in 0x10c-0x114:
+	 *
+	 * Name			Bit
+	 * GSM_RAM		0
+	 * GSM_DSP		1
+	 * EDCP			4
+	 * USB_CTRL		8
+	 * USB_HSIC		9
+	 *
+	 * But the names are wrong/misleading.
+	 *
+	 * For USB, bit 9 appears to control both HSIC and USB, except for the isolation register,
+	 * where setting either bit 8 or bit 9 zeroes both of their address space. So we expose
+	 * one power domain that controls both bits.
+	 *
+	 * Bit 1 isolates and resets the mmio area from 0xf4000000-0xf7000000. The device behind it
+	 * is an Infineon PMB887x GSM controller derivate. The power bit doesn't appear to turn it
+	 * off, and it remains unset by the stock firmware. The reset works and the driver for this
+	 * hardware needs to assert and deassert it to wake it up on boot. The isolation bit 1
+	 * works, but only once the GSM hardware is properly booted - if the GSM chip doesn't
+	 * respond, and isolation is enabled, attempts to access this area nevertheless stall the
+	 * bus.
+	 *
+	 * Bit 0 controls the TeakLite DSP on the PMB887x.
+	 *
+	 * The functionality of bit 4 is not understood yet. The "EDCP" hardware seems to be a
+	 * cryptographic engine implementing PDCP and some hash functions.
+	 */
+
+	{"usb",		0x10c,		BIT(8) | BIT(9)},
+
+	/* There is a separate set of registers in 0x180 - 0x188 that accepts 4 bits (0, 1, 6, 7)
+	 * and is controlled by the cpko.ko blob in the same way as 0x10c-0x114 is controlled by
+	 * the USB driver: LTE on: Set *0x188=0xc3 and the others to 0. LTE off: Set 0x188 to 0 and
+	 * the others to 0xc3. It is therefore likely that up to 4 more devices can be powered on
+	 * and off in these registers.
+	 */
+};
+
+struct zx29_pm_domain {
+	struct generic_pm_domain	gpd;
+	struct device			*dev;
+	struct regmap			*map;
+	unsigned int			domain;
+};
+
+#define REG_RST		0x0
+#define REG_ISO		0x4
+#define REG_PWR		0x8
+
+static inline struct zx29_pm_domain *to_zte_pm_domain(struct generic_pm_domain *domain)
+{
+	return container_of(domain, struct zx29_pm_domain, gpd);
+}
+
+static int zx29_pd_on(struct generic_pm_domain *domain)
+{
+	const struct zx29_pm_domain *zx29_pd = to_zte_pm_domain(domain);
+	u32 mask = power_domains[zx29_pd->domain].mask;
+	u32 reg = power_domains[zx29_pd->domain].reg;
+	int res;
+
+	dev_dbg(&domain->dev, "Power on\n");
+
+	res = regmap_set_bits(zx29_pd->map, reg + REG_PWR, mask);
+	if (res)
+		goto error;
+
+	/* The 10 microsecond delay is from ZTE's dwc2 USB driver integration */
+	udelay(10);
+
+	res = regmap_clear_bits(zx29_pd->map, reg + REG_RST, mask);
+	if (res)
+		goto error;
+
+	udelay(10);
+
+	res = regmap_clear_bits(zx29_pd->map, reg + REG_ISO, mask);
+	if (res)
+		goto error;
+
+	return 0;
+
+error:
+	/* Power the device off and isolate it from the bus (reads from an unpowered, unisolated
+	 * device can stall the CPU), but don't forcefully reset it.
+	 */
+	dev_err(&domain->dev, "%s: Power on failed: %d\n", domain->name, res);
+	regmap_set_bits(zx29_pd->map, reg + REG_ISO, mask);
+	regmap_clear_bits(zx29_pd->map, reg + REG_PWR, mask);
+	return res;
+}
+
+static int zx29_pd_off(struct generic_pm_domain *domain)
+{
+	const struct zx29_pm_domain *zx29_pd = to_zte_pm_domain(domain);
+	u32 mask = power_domains[zx29_pd->domain].mask;
+	u32 reg = power_domains[zx29_pd->domain].reg;
+	int res;
+
+	dev_dbg(&domain->dev, "Power off\n");
+
+	/* If isolation fails, abort. The device should still be operational as far as the pmdomain
+	 * settings are concerned. If isolation failed, asserting reset or powering it down leaves
+	 * the mmio space in a dangerous state: Attempting to access it will stall the CPU forever.
+	 *
+	 * If later steps fail, consider the device off. It won't work without removing isolation.
+	 */
+	res = regmap_set_bits(zx29_pd->map, reg + REG_ISO, mask);
+	if (res) {
+		dev_err(&domain->dev, "Bus isolation failed: %d\n", res);
+		return res;
+	}
+
+	res = regmap_set_bits(zx29_pd->map, reg + REG_RST, mask);
+	if (res)
+		dev_err(&domain->dev, "Device reset failed: %d\n", res);
+
+	res = regmap_clear_bits(zx29_pd->map, reg + REG_PWR, mask);
+	if (res)
+		dev_err(&domain->dev, "Power off failed: %d\n", res);
+
+	return 0;
+}
+
+static int zx29_pd_is_on(const struct zx29_pm_domain *zx29_pd)
+{
+	u32 mask = power_domains[zx29_pd->domain].mask;
+	u32 reg = power_domains[zx29_pd->domain].reg;
+	int res;
+	unsigned int val;
+
+	/* To consider a domain on, PWR must be set and RST and ISO cleared */
+	res = regmap_test_bits(zx29_pd->map, reg + REG_PWR, mask);
+	if (res < 0)
+		return res;
+	if (!res)
+		return 0;
+
+	res = regmap_read(zx29_pd->map, reg + REG_ISO, &val);
+	if (res < 0)
+		return res;
+	if (val & mask)
+		return 0;
+
+	res = regmap_read(zx29_pd->map, reg + REG_RST, &val);
+	if (res < 0)
+		return res;
+	if (val & mask)
+		return 0;
+
+	return 1;
+}
+
+static void zx29_pd_release_provider(void *data)
+{
+	struct device_node *of_node = data;
+
+	of_genpd_del_provider(of_node);
+}
+
+static void zx29_pd_remove_domain(void *data)
+{
+	struct generic_pm_domain *genpd = data;
+
+	pm_genpd_remove(genpd);
+}
+
+static int zx29_pd_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct device_node *of_node = dev->parent->of_node;
+	struct genpd_onecell_data *zx29_pd_data;
+	struct generic_pm_domain **domains;
+	struct zx29_pm_domain *zx29_pd;
+	struct regmap *map;
+	unsigned int i;
+	int res;
+
+	map = device_node_to_regmap(of_node);
+	if (IS_ERR(map))
+		return dev_err_probe(dev, PTR_ERR(map), "Cannot get parent syscon regmap\n");
+
+	zx29_pd = devm_kcalloc(dev, ARRAY_SIZE(power_domains), sizeof(*zx29_pd), GFP_KERNEL);
+	if (!zx29_pd)
+		return -ENOMEM;
+
+	domains = devm_kcalloc(dev, ARRAY_SIZE(power_domains), sizeof(*domains), GFP_KERNEL);
+	if (!domains)
+		return -ENOMEM;
+
+	zx29_pd_data = devm_kzalloc(dev, sizeof(*zx29_pd_data), GFP_KERNEL);
+	if (!zx29_pd_data)
+		return -ENOMEM;
+
+	for (i = 0; i < ARRAY_SIZE(power_domains); i++) {
+		zx29_pd[i].gpd.name = power_domains[i].name;
+		zx29_pd[i].gpd.power_off = zx29_pd_off;
+		zx29_pd[i].gpd.power_on = zx29_pd_on;
+
+		zx29_pd[i].dev = dev;
+		zx29_pd[i].map = map;
+		zx29_pd[i].domain = i;
+
+		domains[i] = &zx29_pd[i].gpd;
+
+		res = zx29_pd_is_on(&zx29_pd[i]);
+		if (res < 0)
+			return dev_err_probe(dev, res, "failed to read initial pmdomain state\n");
+
+		dev_dbg(dev, "%s: %s\n", power_domains[i].name, res ? "on" : "off");
+
+		res = pm_genpd_init(&zx29_pd[i].gpd, NULL, !res);
+		if (res)
+			return dev_err_probe(dev, res, "failed to init power domain\n");
+		res = devm_add_action_or_reset(dev, zx29_pd_remove_domain, &zx29_pd[i].gpd);
+		if (res)
+			return dev_err_probe(dev, res, "failed to add pm_genpd release callback\n");
+	}
+
+	zx29_pd_data->domains = domains;
+	zx29_pd_data->num_domains = ARRAY_SIZE(power_domains);
+
+	res = of_genpd_add_provider_onecell(of_node, zx29_pd_data);
+	if (res)
+		return dev_err_probe(dev, res, "Cannot register power domains\n");
+
+	dev_dbg(dev, "zx297520v3 power domain initialized.\n");
+
+	return devm_add_action_or_reset(dev, zx29_pd_release_provider, of_node);
+}
+
+static const struct platform_device_id pmdomain_zx297520v3_ids[] = {
+	{
+		.name = "zx297520v3-socsys-power",
+	},
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, pmdomain_zx297520v3_ids);
+
+static struct platform_driver zx297520_pd = {
+	.probe = zx29_pd_probe,
+	.driver = {
+		.name = "zx297520v3-power-domain",
+	},
+	.id_table = pmdomain_zx297520v3_ids,
+};
+module_platform_driver(zx297520_pd);
+
+MODULE_AUTHOR("Stefan Dösinger <stefandoesinger@gmail.com>");
+MODULE_DESCRIPTION("ZTE zx297520v3 power domain driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

