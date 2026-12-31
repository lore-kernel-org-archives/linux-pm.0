Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683363;
	b=0NzwfDpRK6KL3/CnsKAtyMit32+4NLt5cBcICxC7IntYs6pufCrFbIYb6BS15Cwsryak
	 2MmmCXp+i5z3rg/mTxm6hq7tqfQmRjlPDA7q5LOBUlPoieBrQSgS8Oj2SfBoVFf11Ho/f
	 O3s6nsX0dlOTHmPHpl3Vb15jOFH22bC/b/JB4stkv4KzSuiKR1/iK0+pkjXdEXRYf1ABQ
	 +gu3v49H8hPKUUQb2PshSHw32052xN8qlMLdvLtCJR/jwZ8Wmcv4pKzEJiTJRuiWStfDW
	 sWphFP7MeuyhFJL2ZJIBHTQreVvWS0f9jIr7cRtr/8rnwQozq2z6AsxAh4Cx70BkaqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kfz/Nc752ClCacvM6C2QXmfsvJu4GeWpBGdnVHEkZ0U=;
	b=4VPbev5mTCQerTgKMEWmXDzeFLrPTiFOgOkxFqR55ioCQ1WqeqQtZE4tjuM/JIgiBKnx
	 eBOW5VEb2wcs1ogoJBaE0QV0m+59xN7V3z8w/uYfydEQMHlX/YrCF6Cz9WHBqEtU5ztJo
	 N6guI6sxxx6O+ynAI6gbBMkKswZfxcxxH3hDlyHPzXVflk60Q9BZUTBitlFC7EiwZ3gd3
	 hDaAjHsWLwUv+DDYaKj1F49AYwWruCpY5SLLtlbpmpc5kr8RHITF5S3Hlstn2wk93v8ea
	 wkvLRytg3BdEi13NttU8U2bQGy1oSpjAmSz+VmsgEpswaJfERj+S9ElL1xLOI+5LGuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QTeb5x2U;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DBB606A690
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 02:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24DBB606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QTeb5x2U
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-56226c4b58aso43568701cf.2
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 18:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683362; x=1799288162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kfz/Nc752ClCacvM6C2QXmfsvJu4GeWpBGdnVHEkZ0U=;
        b=QTeb5x2U+dK1ECN7t3So3JhyYX+9AR+BoMdP+GIa7tkXDzot4Ti0fKRhJlM+gixTBr
         5YG17/3ENJFf7NmmbzUoKsE7BVagH2/tNEPKC5SOlBupWIHHpb8iNQBO/CqzqD28pxRF
         CDHX4pbckj4ZmwEM1V75ZDOOqS1LoFXaYXx1sC1AKPvIomy5YzMU7UjkaLaPubHYpxG3
         Kh9bp6JZ+B6vRWbH6Cp0Q2ctLuHbsCEz24qMTlz1AutT8+CEUxwkk2w7pg6/2UnNMqXd
         PhPAjUTPtQCEfLeoAYGCyogvIEeoodnrmIlfaQIaSmn3zBDuGDvNU5Ep754xMWnxUpuE
         tGtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683362; x=1799288162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kfz/Nc752ClCacvM6C2QXmfsvJu4GeWpBGdnVHEkZ0U=;
        b=MH+BccYSpVzIRpnI8xZj7IKDyF3qibqm2ps5SIYKkm2fhjhw0sG9X9cWR5quN8BMwp
         MT1a43BP4G0hxAPduLd8afqtj3ARbl3pUzZiLPw5buW6YQJNJ7uYQrkqslXNDkJkZ+YN
         HtHuLKBeF/n4ugq1ZzLTvGeUiHvz+M3HPXSBCfBwIo6LTYsdnh9nFSM9zFosBqhxDE0M
         xXuW0/n9yCklbyP267PqNld2fMunEv0ywRM24c2RwdJ3arzSM6b7Xg24Lt3e4emWhiFV
         QGbhSrV/L0CRuK/yK416DFqJp/77CRBN6JVpG0qgbsuLJq4OxOq3Oj69xmBqNSzu4vCO
         HcTg==
X-Forwarded-Encrypted: i=1; AL+hErF4TpJJCSLu/CcVGpRehF/BPI1gLHhOXkdx3OtG0b7JK2CEraoM2XRi2b/pWu7Fkid5QZwKm7lwPA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGK6AMfyLiQnlLRCowcOzHO/h7ttb2axY1QIJi4AYSLOzC9UYxf
	tBECxp0iGwwbUKSdKNNWyvXVcdQjPXpio+lTsOP50wU7UmZFohXju+vy
X-Gm-Gg: AZFdTZcE5wJ1X1d4UG1qbkq5Qy6Bq2Oqlf7jQH8f55jPmvo5OL5h8ZqiIdfzNIL0F4p
	J8n9B0fRDoR2MmYeDSim5wux4PIbAjYFJcSDfdZYVF89wkZbX2DoqtsoG70ovQGX838SC+F/tGQ
	5LYUXKGXB1RNPy/NLH+oVAv7tz3x2uus/9MYBesvgJS+iC1fvg79j5uTZnQzD1BiPjzNN+hglV4
	RkoOxHoacIJ6b3m++zFEcWKp3fy/ueD9ljMEK1J8pRmH9c2LtEJX2aWdQPkEoxR5PpnFdsKzmN0
	VIzKcX2tJBxEVAFCNFkOjB4YitLhR34Hg29ujEk3OnFH1jZ2KcHfkiWaZ8RQWFK4waGpQ5KRH9X
	zS4wOFFzxkJXPq6Fi6iijeNc+Iqvug1Sh0iNfYGpfijRwpd763PgXgNOCmmPgYlP9YCMD9GkqZ6
	Ge81hKgG1aNHp1DeXIKpr8WmyeMcxdT4Z/TpO+met0uN9EvT2nMoEh60pe9ESGTWivKlYaV99l7
	kS4kc74xbzWLRjaMQVUwHFze+QAzsFK1F7JEw0XxtepWIJp6x+6Czofs9hMvWH+PG8NT0nABikb
	amxlGvJakB7v4i/267UdE2ARf9keyMrswkUsqEnZJfzMPJ3ybGqdD8JiIKM1pp031Gc4OtdMG95
	PgfbF9sICG5o7WHI+fk+F5DoYrOvDn225palKkyYH9O+uIxrNv+wM4/40T1lpTbigvoYL1JEIAB
	QbiafQeA==
X-Received: by 2002:ac8:5a09:0:b0:560:7c85:1968 with SMTP id d75a77b69052e-5608f525cb0mr465141421cf.59.1798683361964;
        Wed, 30 Dec 2026 18:16:01 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5609110ba1esm208872751cf.26.2026.12.30.18.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:16:01 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: brgl@kernel.org
Cc: krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	luka.gejak@linux.dev,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] power: sequencing: Add support for the Exynos Modems 5300 and 5400
Date: Wed, 30 Dec 2026 21:15:49 -0500
Message-ID: <20261231021553.365721-4-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231021553.365721-1-trijalsaha2012@gmail.com>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com>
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

The host has to power up the modem and release it from reset before it
can train the PCIe link. Add a "pcie" target for the root port, and two
resets for the modem driver: a power cycle, and a warm reset that keeps
the memory of the modem for a crash report.

The modem uses the SPMI bus of its clock buffer once it runs, so turn it
off again if the last transfer of the power up fails, as the host may
still drive the bus. Put the clock buffer into low power mode at
shutdown, as it draws power even when the modem is off.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/power/sequencing/Kconfig              |  19 +
 drivers/power/sequencing/Makefile             |   1 +
 .../power/sequencing/pwrseq-samsung-s5300.c   | 523 ++++++++++++++++++
 3 files changed, 543 insertions(+)
 create mode 100644 drivers/power/sequencing/pwrseq-samsung-s5300.c

diff --git a/drivers/power/sequencing/Kconfig b/drivers/power/sequencing/Kconfig
index b6a9f25fe3e3..62e0f6ddaeb2 100644
--- a/drivers/power/sequencing/Kconfig
+++ b/drivers/power/sequencing/Kconfig
@@ -36,6 +36,25 @@ config POWER_SEQUENCING_RENESAS_PWRRDY
 	  Power Ready signals. This driver handles the power ready signals
 	  required to power on the various IP's on RZ/G3L platform.
 
+config POWER_SEQUENCING_SAMSUNG_S5300
+	tristate "Samsung Exynos Modem 5300 and 5400 power sequencing driver"
+	depends on ARCH_EXYNOS || COMPILE_TEST
+	depends on OF
+	depends on SPMI
+	select REGMAP_SPMI
+	select RESET_CONTROLLER
+	help
+	  Say Y here to enable the power sequencing driver for the Samsung
+	  Exynos Modems 5300 and 5400, as found in the Google Pixel 8 and
+	  Pixel 9 phones.
+
+	  The modem is a PCIe endpoint that has its own PMIC and clock buffer.
+	  This driver turns it on before its PCIe link is brought up, and lets
+	  the driver of the modem power cycle it.
+
+	  To compile this driver as a module, choose M here: the module will
+	  be called pwrseq-samsung-s5300.
+
 config POWER_SEQUENCING_TH1520_GPU
 	tristate "T-HEAD TH1520 GPU power sequencing driver"
 	depends on ARCH_THEAD || COMPILE_TEST
diff --git a/drivers/power/sequencing/Makefile b/drivers/power/sequencing/Makefile
index 76a2775fab33..fc59c5197b8b 100644
--- a/drivers/power/sequencing/Makefile
+++ b/drivers/power/sequencing/Makefile
@@ -5,6 +5,7 @@ pwrseq-core-y				:= core.o
 
 obj-$(CONFIG_POWER_SEQUENCING_QCOM_WCN)	+= pwrseq-qcom-wcn.o
 obj-$(CONFIG_POWER_SEQUENCING_RENESAS_PWRRDY) += pwrseq-renesas-pwrrdy.o
+obj-$(CONFIG_POWER_SEQUENCING_SAMSUNG_S5300) += pwrseq-samsung-s5300.o
 obj-$(CONFIG_POWER_SEQUENCING_TH1520_GPU) += pwrseq-thead-gpu.o
 obj-$(CONFIG_POWER_SEQUENCING_PCIE_M2)	+= pwrseq-pcie-m2.o
 obj-$(CONFIG_POWER_SEQUENCING_KUNIT)	+= pwrseq-kunit.o
diff --git a/drivers/power/sequencing/pwrseq-samsung-s5300.c b/drivers/power/sequencing/pwrseq-samsung-s5300.c
new file mode 100644
index 000000000000..68526c7819c8
--- /dev/null
+++ b/drivers/power/sequencing/pwrseq-samsung-s5300.c
@@ -0,0 +1,523 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Samsung Exynos Modem 5300 and 5400 power sequencing driver
+ *
+ * Copyright (C) 2026 Trijal Saha <trijalsaha2012@gmail.com>
+ * Copyright (C) 2026 Luka Gejak <luka.gejak@linux.dev>
+ */
+
+#include <linux/delay.h>
+#include <linux/device.h>
+#include <linux/gpio/consumer.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_graph.h>
+#include <linux/platform_device.h>
+#include <linux/pwrseq/provider.h>
+#include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
+#include <linux/reset-controller.h>
+#include <linux/spmi.h>
+#include <linux/time.h>
+
+#define CLKBUF_WRITE_TRIES	3
+#define CLKBUF_SETTLE_US	200
+#define CLKBUF_RESET_MS		50
+
+#define MODEM_OFF_MS		30
+#define PMIC_OFF_MS		50
+#define POWER_ON_STEP_US	(10 * USEC_PER_MSEC)
+#define BOOT_ROM_MS		200
+#define WARM_RESET_STEP_US	(5 * USEC_PER_MSEC)
+#define WARM_RESET_MS		20
+
+/* Resets of the controller, see the binding */
+#define PWRSEQ_S5300_RESET_POWER	0
+#define PWRSEQ_S5300_RESET_DUMP		1
+#define PWRSEQ_S5300_NUM_RESETS		2
+
+struct pwrseq_s5300_pdata {
+	const struct reg_sequence *clkbuf_on_seq;
+	size_t clkbuf_on_num_regs;
+};
+
+struct pwrseq_s5300_ctx {
+	const struct pwrseq_s5300_pdata *pdata;
+	struct reset_controller_dev rcdev;
+	struct device_node *of_node;
+	struct regulator *vsys;
+	struct gpio_desc *power_gpio;
+	struct gpio_desc *reset_gpio;
+	struct gpio_desc *warm_reset_gpio;
+	struct gpio_desc *pmic_reset_gpio;
+	struct gpio_desc *dump_gpio;
+	struct regmap *clkbuf;
+	bool powered;
+};
+
+static bool pwrseq_s5300_precious(struct device *dev, unsigned int reg)
+{
+	/* The modem owns the bus once it leaves reset. */
+	return true;
+}
+
+static const struct regmap_config pwrseq_s5300_regmap_config = {
+	.reg_bits = 16,
+	.val_bits = 8,
+	.precious_reg = pwrseq_s5300_precious,
+	.max_register = 0x29a,
+};
+
+/*
+ * Leaves the low power mode of the clock buffer. The names of the registers are
+ * not known. The vendor only does this for the modem 5400.
+ */
+static const struct reg_sequence pwrseq_s5400_clkbuf_on_seq[] = {
+	REG_SEQ0(0x211, 0x47),
+	REG_SEQ0(0x236, 0x0e),
+	REG_SEQ0(0x215, 0x7f),
+	REG_SEQ0(0x20e, 0x00),
+};
+
+/* The low power mode, as the clock buffer always runs from the battery */
+static const struct reg_sequence pwrseq_s5300_clkbuf_off_seq[] = {
+	REG_SEQ(0x215, 0x0f, USEC_PER_SEC),
+	REG_SEQ0(0x20e, 0x04),
+	REG_SEQ0(0x240, 0x10),
+};
+
+static const struct pwrseq_s5300_pdata pwrseq_s5300_of_data = { };
+
+static const struct pwrseq_s5300_pdata pwrseq_s5400_of_data = {
+	.clkbuf_on_seq = pwrseq_s5400_clkbuf_on_seq,
+	.clkbuf_on_num_regs = ARRAY_SIZE(pwrseq_s5400_clkbuf_on_seq),
+};
+
+static int pwrseq_s5300_clkbuf_write(struct regmap *clkbuf,
+				     const struct reg_sequence *reg)
+{
+	unsigned int tries = CLKBUF_WRITE_TRIES;
+	unsigned int val;
+	int ret;
+
+	do {
+		ret = regmap_write(clkbuf, reg->reg, reg->def);
+		if (!ret)
+			ret = regmap_read(clkbuf, reg->reg, &val);
+		if (!ret && val != reg->def)
+			ret = -EIO;
+	} while (ret && --tries);
+
+	return ret;
+}
+
+/*
+ * The running modem uses the bus itself, so only call this while it is in
+ * reset. The modem may work without some of the settings, so go on after an
+ * error. The one for the last register is returned, as the host may still
+ * drive the bus after it.
+ */
+static int pwrseq_s5300_clkbuf_write_seq(struct pwrseq_s5300_ctx *ctx,
+					 const char *phase,
+					 const struct reg_sequence *seq,
+					 size_t num_regs)
+{
+	int ret = 0;
+	size_t i;
+
+	if (!ctx->clkbuf)
+		return 0;
+
+	for (i = 0; i < num_regs; i++) {
+		ret = pwrseq_s5300_clkbuf_write(ctx->clkbuf, &seq[i]);
+		if (ret)
+			dev_warn(regmap_get_device(ctx->clkbuf),
+				 "Failed to set register %#x during %s: %d\n",
+				 seq[i].reg, phase, ret);
+
+		fsleep(seq[i].delay_us);
+	}
+
+	return ret;
+}
+
+static int pwrseq_s5300_power_off(struct pwrseq_s5300_ctx *ctx)
+{
+	int ret, err;
+
+	ret = gpiod_set_value_cansleep(ctx->reset_gpio, 1);
+	err = gpiod_set_value_cansleep(ctx->warm_reset_gpio, 1);
+	ret = ret ?: err;
+	err = gpiod_set_value_cansleep(ctx->power_gpio, 0);
+	ret = ret ?: err;
+	msleep(MODEM_OFF_MS);
+	err = gpiod_set_value_cansleep(ctx->pmic_reset_gpio, 0);
+	msleep(PMIC_OFF_MS);
+	ctx->powered = false;
+
+	return ret ?: err;
+}
+
+static int pwrseq_s5300_power_cycle(struct pwrseq_s5300_ctx *ctx)
+{
+	const struct pwrseq_s5300_pdata *pdata = ctx->pdata;
+	int ret, err;
+
+	ret = pwrseq_s5300_power_off(ctx);
+	if (ret)
+		return ret;
+	ret = gpiod_set_value_cansleep(ctx->dump_gpio, 0);
+	if (ret)
+		return ret;
+
+	ret = gpiod_set_value_cansleep(ctx->pmic_reset_gpio, 1);
+	if (ret)
+		goto power_off;
+	fsleep(POWER_ON_STEP_US);
+	ret = gpiod_set_value_cansleep(ctx->power_gpio, 1);
+	if (ret)
+		goto power_off;
+	fsleep(POWER_ON_STEP_US);
+	ret = pwrseq_s5300_clkbuf_write_seq(ctx, "power up",
+					    pdata->clkbuf_on_seq,
+					    pdata->clkbuf_on_num_regs);
+	if (ret)
+		goto power_off;
+	fsleep(CLKBUF_SETTLE_US);
+	ret = gpiod_set_value_cansleep(ctx->reset_gpio, 0);
+	if (ret)
+		goto power_off;
+	fsleep(POWER_ON_STEP_US);
+	ret = gpiod_set_value_cansleep(ctx->warm_reset_gpio, 0);
+	if (ret)
+		goto power_off;
+	ctx->powered = true;
+	msleep(BOOT_ROM_MS);
+
+	return 0;
+
+power_off:
+	err = pwrseq_s5300_power_off(ctx);
+	if (err)
+		dev_warn(ctx->rcdev.dev, "Failed to power off: %d\n", err);
+
+	return ret;
+}
+
+/*
+ * The memory survives this, so the bootloader can tell why the modem crashed.
+ * PM_WRST_N goes low before CP_WRST_N is released and stays low until the next
+ * power cycle, as in the vendor's sequence.
+ */
+static int pwrseq_s5300_dump_reset(struct pwrseq_s5300_ctx *ctx)
+{
+	int ret;
+
+	ret = gpiod_set_value_cansleep(ctx->dump_gpio, 1);
+	if (ret)
+		return ret;
+	ret = gpiod_set_value_cansleep(ctx->pmic_reset_gpio, 1);
+	if (ret)
+		return ret;
+	fsleep(WARM_RESET_STEP_US);
+
+	ret = gpiod_set_value_cansleep(ctx->warm_reset_gpio, 1);
+	if (ret)
+		return ret;
+	msleep(WARM_RESET_MS);
+
+	ret = gpiod_set_value_cansleep(ctx->pmic_reset_gpio, 0);
+	if (ret)
+		return ret;
+	fsleep(WARM_RESET_STEP_US);
+
+	ret = gpiod_set_value_cansleep(ctx->warm_reset_gpio, 0);
+	if (ret)
+		return ret;
+	msleep(BOOT_ROM_MS);
+
+	return 0;
+}
+
+static int pwrseq_s5300_vsys_enable(struct pwrseq_device *pwrseq)
+{
+	struct pwrseq_s5300_ctx *ctx = pwrseq_device_get_drvdata(pwrseq);
+
+	return regulator_enable(ctx->vsys);
+}
+
+static int pwrseq_s5300_vsys_disable(struct pwrseq_device *pwrseq)
+{
+	struct pwrseq_s5300_ctx *ctx = pwrseq_device_get_drvdata(pwrseq);
+
+	return regulator_disable(ctx->vsys);
+}
+
+static const struct pwrseq_unit_data pwrseq_s5300_vsys_unit_data = {
+	.name = "regulator-enable",
+	.enable = pwrseq_s5300_vsys_enable,
+	.disable = pwrseq_s5300_vsys_disable,
+};
+
+static const struct pwrseq_unit_data *pwrseq_s5300_unit_deps[] = {
+	&pwrseq_s5300_vsys_unit_data,
+	NULL
+};
+
+static int pwrseq_s5300_pcie_enable(struct pwrseq_device *pwrseq)
+{
+	return pwrseq_s5300_power_cycle(pwrseq_device_get_drvdata(pwrseq));
+}
+
+static int pwrseq_s5300_pcie_disable(struct pwrseq_device *pwrseq)
+{
+	struct pwrseq_s5300_ctx *ctx = pwrseq_device_get_drvdata(pwrseq);
+	int ret;
+
+	/*
+	 * With an error the core would take the modem for powered on and skip
+	 * the next power cycle, which is what gets it back to a known state.
+	 */
+	ret = pwrseq_s5300_power_off(ctx);
+	if (ret)
+		dev_warn(ctx->rcdev.dev, "Failed to power off: %d\n", ret);
+
+	return 0;
+}
+
+static const struct pwrseq_unit_data pwrseq_s5300_pcie_unit_data = {
+	.name = "pcie-enable",
+	.deps = pwrseq_s5300_unit_deps,
+	.enable = pwrseq_s5300_pcie_enable,
+	.disable = pwrseq_s5300_pcie_disable,
+};
+
+static const struct pwrseq_target_data pwrseq_s5300_pcie_target_data = {
+	.name = "pcie",
+	.unit = &pwrseq_s5300_pcie_unit_data,
+};
+
+static const struct pwrseq_target_data *pwrseq_s5300_targets[] = {
+	&pwrseq_s5300_pcie_target_data,
+	NULL
+};
+
+static int pwrseq_s5300_match(struct pwrseq_device *pwrseq, struct device *dev)
+{
+	struct pwrseq_s5300_ctx *ctx = pwrseq_device_get_drvdata(pwrseq);
+	struct device_node *remote __free(device_node) =
+		of_graph_get_remote_node(ctx->of_node, -1, -1);
+
+	if (!remote || remote != dev_of_node(dev))
+		return PWRSEQ_NO_MATCH;
+
+	return PWRSEQ_MATCH_OK;
+}
+
+static int pwrseq_s5300_reset(struct reset_controller_dev *rcdev,
+			      unsigned long id)
+{
+	struct pwrseq_s5300_ctx *ctx =
+		container_of(rcdev, struct pwrseq_s5300_ctx, rcdev);
+
+	switch (id) {
+	case PWRSEQ_S5300_RESET_POWER:
+		return pwrseq_s5300_power_cycle(ctx);
+	case PWRSEQ_S5300_RESET_DUMP:
+		return pwrseq_s5300_dump_reset(ctx);
+	default:
+		return -EINVAL;
+	}
+}
+
+static const struct reset_control_ops pwrseq_s5300_reset_ops = {
+	.reset = pwrseq_s5300_reset,
+};
+
+static void pwrseq_s5300_put_regmap(void *data)
+{
+	struct device *dev = regmap_get_device(data);
+
+	regmap_exit(data);
+	put_device(dev);
+}
+
+/* Returns NULL if the board has no access to the clock buffer */
+static struct regmap *pwrseq_s5300_get_regmap(struct device *dev,
+					      const char *name)
+{
+	struct device_node *np __free(device_node) =
+		of_parse_phandle(dev->of_node, name, 0);
+	struct spmi_device *sdev;
+	struct device_link *link;
+	struct regmap *regmap;
+	int ret;
+
+	if (!of_property_present(dev->of_node, name))
+		return NULL;
+	if (!np)
+		return ERR_PTR(-EINVAL);
+
+	sdev = spmi_find_device_by_of_node(np);
+	if (!sdev)
+		return ERR_PTR(-EPROBE_DEFER);
+
+	regmap = regmap_init_spmi_ext(sdev, &pwrseq_s5300_regmap_config);
+	if (IS_ERR(regmap)) {
+		put_device(&sdev->dev);
+		return regmap;
+	}
+
+	ret = devm_add_action_or_reset(dev, pwrseq_s5300_put_regmap, regmap);
+	if (ret)
+		return ERR_PTR(ret);
+
+	/* The device has no driver of its own, so depend on that of the bus */
+	link = device_link_add(dev, sdev->ctrl->dev.parent,
+			       DL_FLAG_AUTOREMOVE_CONSUMER);
+	if (!link)
+		return ERR_PTR(-EINVAL);
+
+	return regmap;
+}
+
+static int pwrseq_s5300_get_gpio(struct device *dev, const char *name,
+				 enum gpiod_flags flags,
+				 struct gpio_desc **gpio)
+{
+	*gpio = devm_gpiod_get(dev, name, flags);
+	if (IS_ERR(*gpio))
+		return dev_err_probe(dev, PTR_ERR(*gpio),
+				     "Failed to get the %s GPIO\n", name);
+
+	return 0;
+}
+
+static int pwrseq_s5300_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct pwrseq_s5300_ctx *ctx;
+	struct pwrseq_config config = { };
+	struct pwrseq_device *pwrseq;
+	int ret;
+
+	ctx = devm_kzalloc_obj(dev, *ctx);
+	if (!ctx)
+		return -ENOMEM;
+
+	ctx->of_node = dev->of_node;
+
+	ctx->pdata = of_device_get_match_data(dev);
+	if (!ctx->pdata)
+		return -ENODEV;
+
+	ctx->clkbuf = pwrseq_s5300_get_regmap(dev, "samsung,clock-buffer");
+	if (IS_ERR(ctx->clkbuf))
+		return dev_err_probe(dev, PTR_ERR(ctx->clkbuf),
+				     "Failed to get clock buffer\n");
+	if (!ctx->clkbuf && ctx->pdata->clkbuf_on_num_regs)
+		return dev_err_probe(dev, -EINVAL, "Missing clock buffer\n");
+
+	ctx->vsys = devm_regulator_get(dev, "vsys");
+	if (IS_ERR(ctx->vsys))
+		return dev_err_probe(dev, PTR_ERR(ctx->vsys),
+				     "Failed to get VSYS\n");
+
+	ret = pwrseq_s5300_get_gpio(dev, "reset", GPIOD_OUT_HIGH,
+				    &ctx->reset_gpio);
+	if (ret)
+		return ret;
+
+	ret = pwrseq_s5300_get_gpio(dev, "warm-reset", GPIOD_OUT_HIGH,
+				    &ctx->warm_reset_gpio);
+	if (ret)
+		return ret;
+
+	ret = pwrseq_s5300_get_gpio(dev, "enable", GPIOD_OUT_LOW,
+				    &ctx->power_gpio);
+	if (ret)
+		return ret;
+
+	ret = pwrseq_s5300_get_gpio(dev, "pmic-reset", GPIOD_OUT_LOW,
+				    &ctx->pmic_reset_gpio);
+	if (ret)
+		return ret;
+
+	/* The modem crashes while it boots if this floats */
+	ret = pwrseq_s5300_get_gpio(dev, "dump", GPIOD_OUT_LOW,
+				    &ctx->dump_gpio);
+	if (ret)
+		return ret;
+
+	ctx->rcdev.ops = &pwrseq_s5300_reset_ops;
+	ctx->rcdev.owner = THIS_MODULE;
+	ctx->rcdev.dev = dev;
+	ctx->rcdev.of_node = dev->of_node;
+	ctx->rcdev.nr_resets = PWRSEQ_S5300_NUM_RESETS;
+	ctx->rcdev.can_sleep = true;
+
+	ret = devm_reset_controller_register(dev, &ctx->rcdev);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "Failed to register the reset\n");
+
+	config.parent = dev;
+	config.owner = THIS_MODULE;
+	config.drvdata = ctx;
+	config.match = pwrseq_s5300_match;
+	config.targets = pwrseq_s5300_targets;
+
+	pwrseq = devm_pwrseq_device_register(dev, &config);
+	if (IS_ERR(pwrseq))
+		return dev_err_probe(dev, PTR_ERR(pwrseq),
+				     "Failed to register power sequencer\n");
+
+	platform_set_drvdata(pdev, ctx);
+
+	return 0;
+}
+
+static void pwrseq_s5300_shutdown(struct platform_device *pdev)
+{
+	struct pwrseq_s5300_ctx *ctx = platform_get_drvdata(pdev);
+	const struct reg_sequence *seq = pwrseq_s5300_clkbuf_off_seq;
+	size_t num_regs = ARRAY_SIZE(pwrseq_s5300_clkbuf_off_seq);
+	int ret;
+
+	if (!ctx->powered)
+		return;
+
+	ret = gpiod_set_value_cansleep(ctx->reset_gpio, 1);
+	if (ret) {
+		dev_warn(&pdev->dev, "Failed to assert reset: %d\n", ret);
+	} else {
+		msleep(CLKBUF_RESET_MS);
+		pwrseq_s5300_clkbuf_write_seq(ctx, "shutdown", seq, num_regs);
+	}
+
+	ret = pwrseq_s5300_power_off(ctx);
+	if (ret)
+		dev_warn(&pdev->dev, "Failed to power off: %d\n", ret);
+}
+
+static const struct of_device_id pwrseq_s5300_of_match[] = {
+	{ .compatible = "samsung,s5300-pmu", .data = &pwrseq_s5300_of_data },
+	{ .compatible = "samsung,s5400-pmu", .data = &pwrseq_s5400_of_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, pwrseq_s5300_of_match);
+
+static struct platform_driver pwrseq_s5300_driver = {
+	.driver = {
+		.name = "pwrseq-samsung-s5300",
+		.of_match_table = pwrseq_s5300_of_match,
+	},
+	.probe = pwrseq_s5300_probe,
+	.shutdown = pwrseq_s5300_shutdown,
+};
+module_platform_driver(pwrseq_s5300_driver);
+
+MODULE_AUTHOR("Trijal Saha <trijalsaha2012@gmail.com>");
+MODULE_AUTHOR("Luka Gejak <luka.gejak@linux.dev>");
+MODULE_DESCRIPTION("Samsung Exynos Modem power sequencing driver");
+MODULE_LICENSE("GPL");
-- 
2.98.0

