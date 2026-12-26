Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285772;
	b=wBUU4UAPXpUHll8+564cEtAZOCCrqle4POidVNS/Oa1McYPX6q9Iu/stXnDyaVur2tRK
	 TwppXR/vzOLymgFKD+CX3AVyixYw2pClhp9C7aQdbL0KQ8XY6pZUPpzU/ff00QYQQ4Jy+
	 CoLuNKSPW2k3tsjz4PCvw5sdGS5JaHalbdFc8AR0NIh9/sS2ghczOP+y0OSd5L8zFxPx8
	 m19RXeV9rNATns4z0dD0aqY/8BF0sjMw7yhoOb3CyaMWBRbN1g9aLpamujNP7gZBFZPR4
	 2bAoz7b7jdSQbZ1Qt5eou4x1fe/Lg/T/md41MX2R7vOkBMSWTyXTgISfScCFMWhDHLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285772;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Fzac0YSy97bhpkiVODk9knt+8nVnxQVnwrvuquhviv0=;
	b=Ebui/vnz1MKTxc7xWnRdWshA1sXEgPZxSsDWjxVmqa+8qST4be5ZGMgRDZfOQiT9h52T
	 9OxXqWct8+ZiikUFJuGXlGyqT500yObfJk126B6vHTTUwBw8y4NHg93njp2v6ylWyVIyw
	 upfddgL4XLcnKnCT7xgr5YTmU99PudBiZlPp7+vbVgROBm7RKPK4BjBeKiNRIqZvhzFgo
	 iGkm2E4aeh8xU3VKlqWPnD/SRj2vlGTlDJUI3XJF/1LlBOH+g9BPF4GaLi080nvhQnmsa
	 xrnCYST/nHBx9JqQPXzaQ8s1i6LnDNofN2Lw7TgcsZvAmRlOxnz+YAq3MTt7k44rZNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAo9C3YW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39A2606A696;
	Sat, 26 Dec 2026 11:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAo9C3YW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285772;
	b=GBkwVvZCkVp/37Uj4BWUDFxwnWtf0Qo8TWfyJNl+tj/1WcKRflrUL/Xdch2xSwyea4Aa
	 KQTLtEjZmXK9OYn7PfrX4GSNSIJx6mIB96FFEb5+QhEqw6AsAqb84C9cu2Rv63ejjGgy1
	 zqhgywgP5mWu75bdEWKQbAuDVAcko5bY/Z/ZXuLjfOJY9PjoOjasVwBy287UFC0/nwT7a
	 wH9OUaVQeqPzhfKuiReX+PTEMwRniA/A8ArfvhXcXDbnap1SH/Uh8N0hoIoNqRHW8+ENg
	 XKht7RiCNzx1lM8K4EspJygp49m0Oz8KpbS+Dn+T9w919P4eZzQEyPGq7p7nX0HBkzg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285772;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Fzac0YSy97bhpkiVODk9knt+8nVnxQVnwrvuquhviv0=;
	b=YsN9pw1gyGW6C64U3uIREEb+QdCexlHnqtskDPEBU+SD4hTc5rySEYBMTRDSwIJaNOgT
	 WrYxWBWnaPHqzgrGbTEPE7blFgMLvxv38DvN+kUX13CMPvdQYYdefMdu5shcefTqumtiJ
	 Y2JG36IgkF6AouttyBSWmSfAJ3gXw8aLQpgxKOXTeNZcjC8+IC7BM9ISItsUl4v/iD44m
	 L9VzxQR4Xqf57c5j5V4yhQEdDH2lyoWVmRTLhqotwv1NyyU1fhTNMIu/s+nRfVZQbBlhf
	 7kmjpdkw6KeKMSRRx5ANeORhjS1M4pT0Puvd1+oEhid80qBkOvg8wGXYnr+fgnUyBTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CB01F1F000DC;
	Sat, 26 Dec 2026 11:49:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285772;
	bh=Fzac0YSy97bhpkiVODk9knt+8nVnxQVnwrvuquhviv0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SAo9C3YWb0RTEwEM8BBaolH97Xd0F6QcM4ftht/r9wvfGFMrmSttH9s2emW9AMYLG
	 tXR0brd7UOY4UbVaVmeMOBL8YtuJKaGbtM73Nm3QU1rcSakYGlITf5l6+daZdtUfxe
	 kP9qWnUOi0tvqNSSFo0xt1wHsES+zcDXSb0yL4QMc4oA39PVXdCGueeqXXzc/1MEBI
	 n4DgDN+BGh6cx5sFUry+g30oaYQKBbtHBb6knXh3Ly0x9Vnf4Psm+lBIr6ZFaUN85j
	 MplXBBeNWyMDWUiU9XkMRe7RB+wTzekhB++g9rgnojPQlrYSpZQ7S+AljTX/S1/9Sp
	 VNEE7R1cfuL5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 587EF57C6D;
	Sat, 26 Dec 2026 11:49:30 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:49:29 +0000
Subject: [PATCH v4 1/5] extcon: max77843: Drain MUIC work before releasing
 the IRQ domain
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
Message-Id: <20261226-power-supply-max77843-charger-v4-1-3ed918e7fe64@gmail.com>
References: <20261226-power-supply-max77843-charger-v4-0-3ed918e7fe64@gmail.com>
In-Reply-To: <20261226-power-supply-max77843-charger-v4-0-3ed918e7fe64@gmail.com>
To: lee@kernel.org, sre@kernel.org, krzk@kernel.org, cw00.choi@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285768; l=12887;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=rRBZPzcwzYjcDhOoWNb7tkEYDaop4eVPLm7CmUL8TWY=;
 b=V+MB6U5Ls3WOj+PoP7lwY1ZrE1Cd4UzttJFrbEn6mT/lPWWymui1k9mmFjV0mQjti13Ai5U2w
 TrQK+wL51qsDAC0MN00NTrDtJjItGiTThCuXxf3YiIbgR05XZiV1UK9
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

The initial cable detection can run 15 seconds after probe. Removal
does not cancel it and a nested interrupt can queue IRQ work again
after cancel_work_sync(). A partial failure requesting the nested
IRQs can also release their domain before the IRQs are freed.

Tie the dummy client, IRQ domain and both work items to the MUIC
device. Register the work before requesting the nested interrupts
so they are freed first on both teardown paths. Get the IRQ index
from its domain instead of retaining virtual IRQ numbers across
devices, checking for a missing irq_data pointer. Use a dedicated
irq_lock spinlock to serialize pending IRQ flag updates with the
worker without stalling the shared threaded IRQ behind worker I2C
and extcon notifier transactions. Check setup errors before arming
the interrupts.

Fixes: 27a28d32b4f2 ("extcon: max77843: Add max77843 MUIC driver")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/extcon/extcon-max77843.c | 170 ++++++++++++++++++++-------------------
 1 file changed, 89 insertions(+), 81 deletions(-)

diff --git a/drivers/extcon/extcon-max77843.c b/drivers/extcon/extcon-max77843.c
index c16606b..301538e 100644
--- a/drivers/extcon/extcon-max77843.c
+++ b/drivers/extcon/extcon-max77843.c
@@ -6,14 +6,18 @@
 // Copyright (C) 2015 Samsung Electronics
 // Author: Jaewon Kim <jaewon02.kim@samsung.com>
 
+#include <linux/cleanup.h>
+#include <linux/devm-helpers.h>
 #include <linux/extcon-provider.h>
 #include <linux/i2c.h>
 #include <linux/interrupt.h>
+#include <linux/irq.h>
 #include <linux/kernel.h>
 #include <linux/mfd/max77693-common.h>
 #include <linux/mfd/max77843-private.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/spinlock.h>
 #include <linux/workqueue.h>
 
 #define DELAY_MS_DEFAULT		15000	/* unit: millisecond */
@@ -32,6 +36,8 @@ struct max77843_muic_info {
 	struct extcon_dev *edev;
 
 	struct mutex mutex;
+	/* Protects irq_adc and irq_chg between IRQ handler and worker. */
+	spinlock_t irq_lock;
 	struct work_struct irq_work;
 	struct delayed_work wq_detcable;
 
@@ -134,10 +140,9 @@ static const unsigned int max77843_extcon_cable[] = {
 struct max77843_muic_irq {
 	unsigned int irq;
 	const char *name;
-	unsigned int virq;
 };
 
-static struct max77843_muic_irq max77843_muic_irqs[] = {
+static const struct max77843_muic_irq max77843_muic_irqs[] = {
 	{ MAX77843_MUIC_IRQ_INT1_ADC,		"MUIC-ADC" },
 	{ MAX77843_MUIC_IRQ_INT1_ADCERROR,	"MUIC-ADC_ERROR" },
 	{ MAX77843_MUIC_IRQ_INT1_ADC1K,		"MUIC-ADC1K" },
@@ -628,31 +633,45 @@ static void max77843_muic_irq_work(struct work_struct *work)
 	struct max77843_muic_info *info = container_of(work,
 			struct max77843_muic_info, irq_work);
 	struct max77693_dev *max77843 = info->max77843;
+	bool irq_adc, irq_chg;
 	int ret = 0;
 
 	mutex_lock(&info->mutex);
 
+	scoped_guard(spinlock_irqsave, &info->irq_lock) {
+		irq_adc = info->irq_adc;
+		irq_chg = info->irq_chg;
+		info->irq_adc = false;
+		info->irq_chg = false;
+	}
+
 	ret = regmap_bulk_read(max77843->regmap_muic,
 			MAX77843_MUIC_REG_STATUS1, info->status,
 			MAX77843_MUIC_STATUS_NUM);
 	if (ret) {
+		/*
+		 * Restore pending flags without requeueing to avoid a spin
+		 * loop on persistent I2C errors; they run on the next IRQ.
+		 */
+		scoped_guard(spinlock_irqsave, &info->irq_lock) {
+			info->irq_adc |= irq_adc;
+			info->irq_chg |= irq_chg;
+		}
 		dev_err(info->dev, "Cannot read STATUS registers\n");
 		mutex_unlock(&info->mutex);
 		return;
 	}
 
-	if (info->irq_adc) {
+	if (irq_adc) {
 		ret = max77843_muic_adc_handler(info);
 		if (ret)
 			dev_err(info->dev, "Unknown cable type\n");
-		info->irq_adc = false;
 	}
 
-	if (info->irq_chg) {
+	if (irq_chg) {
 		ret = max77843_muic_chg_handler(info);
 		if (ret)
 			dev_err(info->dev, "Unknown charger type\n");
-		info->irq_chg = false;
 	}
 
 	mutex_unlock(&info->mutex);
@@ -661,24 +680,27 @@ static void max77843_muic_irq_work(struct work_struct *work)
 static irqreturn_t max77843_muic_irq_handler(int irq, void *data)
 {
 	struct max77843_muic_info *info = data;
-	int i, irq_type = -1;
+	struct irq_data *irq_data = irq_get_irq_data(irq);
+	irq_hw_number_t irq_type;
 
-	for (i = 0; i < ARRAY_SIZE(max77843_muic_irqs); i++)
-		if (irq == max77843_muic_irqs[i].virq)
-			irq_type = max77843_muic_irqs[i].irq;
+	if (!irq_data)
+		return IRQ_NONE;
 
+	irq_type = irqd_to_hwirq(irq_data);
 	switch (irq_type) {
 	case MAX77843_MUIC_IRQ_INT1_ADC:
 	case MAX77843_MUIC_IRQ_INT1_ADCERROR:
 	case MAX77843_MUIC_IRQ_INT1_ADC1K:
-		info->irq_adc = true;
+		scoped_guard(spinlock_irqsave, &info->irq_lock)
+			info->irq_adc = true;
 		break;
 	case MAX77843_MUIC_IRQ_INT2_CHGTYP:
 	case MAX77843_MUIC_IRQ_INT2_CHGDETRUN:
 	case MAX77843_MUIC_IRQ_INT2_DCDTMR:
 	case MAX77843_MUIC_IRQ_INT2_DXOVP:
 	case MAX77843_MUIC_IRQ_INT2_VBVOLT:
-		info->irq_chg = true;
+		scoped_guard(spinlock_irqsave, &info->irq_lock)
+			info->irq_chg = true;
 		break;
 	case MAX77843_MUIC_IRQ_INT3_VBADC:
 	case MAX77843_MUIC_IRQ_INT3_VDNMON:
@@ -690,7 +712,7 @@ static irqreturn_t max77843_muic_irq_handler(int irq, void *data)
 	case MAX77843_MUIC_IRQ_INT3_MRXRDY:
 		break;
 	default:
-		dev_err(info->dev, "Cannot recognize IRQ(%d)\n", irq_type);
+		dev_err(info->dev, "Cannot recognize IRQ(%lu)\n", irq_type);
 		break;
 	}
 
@@ -769,41 +791,35 @@ static int max77843_muic_set_debounce_time(struct max77843_muic_info *info,
 	return 0;
 }
 
-static int max77843_init_muic_regmap(struct max77693_dev *max77843)
+static int max77843_init_muic_regmap(struct max77843_muic_info *info)
 {
+	struct max77693_dev *max77843 = info->max77843;
+	struct device *dev = info->dev;
 	int ret;
 
-	max77843->i2c_muic = i2c_new_dummy_device(max77843->i2c->adapter,
-			I2C_ADDR_MUIC);
-	if (IS_ERR(max77843->i2c_muic)) {
-		dev_err(&max77843->i2c->dev,
-				"Cannot allocate I2C device for MUIC\n");
-		return PTR_ERR(max77843->i2c_muic);
-	}
+	max77843->i2c_muic = devm_i2c_new_dummy_device(dev, max77843->i2c->adapter,
+						       I2C_ADDR_MUIC);
+	if (IS_ERR(max77843->i2c_muic))
+		return dev_err_probe(dev, PTR_ERR(max77843->i2c_muic),
+				     "Cannot allocate I2C device for MUIC\n");
 
 	i2c_set_clientdata(max77843->i2c_muic, max77843);
-
 	max77843->regmap_muic = devm_regmap_init_i2c(max77843->i2c_muic,
-			&max77843_muic_regmap_config);
-	if (IS_ERR(max77843->regmap_muic)) {
-		ret = PTR_ERR(max77843->regmap_muic);
-		goto err_muic_i2c;
-	}
-
-	ret = regmap_add_irq_chip(max77843->regmap_muic, max77843->irq,
-			IRQF_TRIGGER_LOW | IRQF_ONESHOT | IRQF_SHARED,
-			0, &max77843_muic_irq_chip, &max77843->irq_data_muic);
-	if (ret < 0) {
-		dev_err(&max77843->i2c->dev, "Cannot add MUIC IRQ chip\n");
-		goto err_muic_i2c;
-	}
+						     &max77843_muic_regmap_config);
+	if (IS_ERR(max77843->regmap_muic))
+		return dev_err_probe(dev, PTR_ERR(max77843->regmap_muic),
+				     "Failed to init MUIC regmap\n");
+
+	ret = devm_regmap_add_irq_chip(dev, max77843->regmap_muic,
+				       max77843->irq,
+				       IRQF_TRIGGER_LOW | IRQF_ONESHOT |
+				       IRQF_SHARED, 0,
+				       &max77843_muic_irq_chip,
+				       &max77843->irq_data_muic);
+	if (ret)
+		return dev_err_probe(dev, ret, "Cannot add MUIC IRQ chip\n");
 
 	return 0;
-
-err_muic_i2c:
-	i2c_unregister_device(max77843->i2c_muic);
-
-	return ret;
 }
 
 static int max77843_muic_probe(struct platform_device *pdev)
@@ -824,13 +840,12 @@ static int max77843_muic_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, info);
 	mutex_init(&info->mutex);
+	spin_lock_init(&info->irq_lock);
 
 	/* Initialize i2c and regmap */
-	ret = max77843_init_muic_regmap(max77843);
-	if (ret) {
-		dev_err(&pdev->dev, "Failed to init MUIC regmap\n");
+	ret = max77843_init_muic_regmap(info);
+	if (ret)
 		return ret;
-	}
 
 	/* Turn off auto detection configuration */
 	ret = regmap_update_bits(max77843->regmap_muic,
@@ -838,6 +853,8 @@ static int max77843_muic_probe(struct platform_device *pdev)
 			MAX77843_MUIC_CONTROL4_USBAUTO_MASK |
 			MAX77843_MUIC_CONTROL4_FCTAUTO_MASK,
 			CONTROL4_AUTO_DISABLE);
+	if (ret)
+		return ret;
 
 	/* Initialize extcon device */
 	info->edev = devm_extcon_dev_allocate(&pdev->dev,
@@ -845,17 +862,19 @@ static int max77843_muic_probe(struct platform_device *pdev)
 	if (IS_ERR(info->edev)) {
 		dev_err(&pdev->dev, "Failed to allocate memory for extcon\n");
 		ret = PTR_ERR(info->edev);
-		goto err_muic_irq;
+		return ret;
 	}
 
 	ret = devm_extcon_dev_register(&pdev->dev, info->edev);
 	if (ret) {
 		dev_err(&pdev->dev, "Failed to register extcon device\n");
-		goto err_muic_irq;
+		return ret;
 	}
 
 	/* Set ADC debounce time */
-	max77843_muic_set_debounce_time(info, MAX77843_DEBOUNCE_TIME_25MS);
+	ret = max77843_muic_set_debounce_time(info, MAX77843_DEBOUNCE_TIME_25MS);
+	if (ret)
+		return ret;
 
 	/* Set initial path for UART when JIG is connected to get serial logs */
 	ret = regmap_bulk_read(max77843->regmap_muic,
@@ -863,24 +882,34 @@ static int max77843_muic_probe(struct platform_device *pdev)
 			MAX77843_MUIC_STATUS_NUM);
 	if (ret) {
 		dev_err(info->dev, "Cannot read STATUS registers\n");
-		goto err_muic_irq;
+		return ret;
 	}
 	cable_type = max77843_muic_get_cable_type(info, MAX77843_CABLE_GROUP_ADC,
 					 &attached);
-	if (attached && cable_type == MAX77843_MUIC_ADC_FACTORY_MODE_UART_OFF)
-		max77843_muic_set_path(info, MAX77843_MUIC_CONTROL1_SW_UART,
-				       true, false);
+	if (attached && cable_type == MAX77843_MUIC_ADC_FACTORY_MODE_UART_OFF) {
+		ret = max77843_muic_set_path(info, MAX77843_MUIC_CONTROL1_SW_UART,
+					     true, false);
+		if (ret)
+			return ret;
+	}
 
 	/* Check revision number of MUIC device */
 	ret = regmap_read(max77843->regmap_muic, MAX77843_MUIC_REG_ID, &id);
 	if (ret < 0) {
 		dev_err(&pdev->dev, "Failed to read revision number\n");
-		goto err_muic_irq;
+		return ret;
 	}
 	dev_info(info->dev, "MUIC device ID : 0x%x\n", id);
 
-	/* Support virtual irq domain for max77843 MUIC device */
-	INIT_WORK(&info->irq_work, max77843_muic_irq_work);
+	/* Free the nested IRQs before draining work and releasing the domain. */
+	ret = devm_work_autocancel(info->dev, &info->irq_work, max77843_muic_irq_work);
+	if (ret)
+		return ret;
+
+	ret = devm_delayed_work_autocancel(info->dev, &info->wq_detcable,
+					   max77843_muic_detect_cable_wq);
+	if (ret)
+		return ret;
 
 	/* Clear IRQ bits before request IRQs */
 	ret = regmap_bulk_read(max77843->regmap_muic,
@@ -888,20 +917,17 @@ static int max77843_muic_probe(struct platform_device *pdev)
 			MAX77843_MUIC_STATUS_NUM);
 	if (ret) {
 		dev_err(&pdev->dev, "Failed to Clear IRQ bits\n");
-		goto err_muic_irq;
+		return ret;
 	}
 
 	for (i = 0; i < ARRAY_SIZE(max77843_muic_irqs); i++) {
-		struct max77843_muic_irq *muic_irq = &max77843_muic_irqs[i];
-		int virq = 0;
+		const struct max77843_muic_irq *muic_irq = &max77843_muic_irqs[i];
+		int virq;
 
 		virq = regmap_irq_get_virq(max77843->irq_data_muic,
 				muic_irq->irq);
-		if (virq <= 0) {
-			ret = -EINVAL;
-			goto err_muic_irq;
-		}
-		muic_irq->virq = virq;
+		if (virq <= 0)
+			return virq ?: -EINVAL;
 
 		ret = devm_request_threaded_irq(&pdev->dev, virq, NULL,
 				max77843_muic_irq_handler, IRQF_NO_SUSPEND,
@@ -910,32 +936,15 @@ static int max77843_muic_probe(struct platform_device *pdev)
 			dev_err(&pdev->dev,
 				"Failed to request irq (IRQ: %d, error: %d)\n",
 				muic_irq->irq, ret);
-			goto err_muic_irq;
+			return ret;
 		}
 	}
 
 	/* Detect accessory after completing the initialization of platform */
-	INIT_DELAYED_WORK(&info->wq_detcable, max77843_muic_detect_cable_wq);
 	queue_delayed_work(system_power_efficient_wq,
 			&info->wq_detcable, msecs_to_jiffies(DELAY_MS_DEFAULT));
 
 	return 0;
-
-err_muic_irq:
-	regmap_del_irq_chip(max77843->irq, max77843->irq_data_muic);
-	i2c_unregister_device(max77843->i2c_muic);
-
-	return ret;
-}
-
-static void max77843_muic_remove(struct platform_device *pdev)
-{
-	struct max77843_muic_info *info = platform_get_drvdata(pdev);
-	struct max77693_dev *max77843 = info->max77843;
-
-	cancel_work_sync(&info->irq_work);
-	regmap_del_irq_chip(max77843->irq, max77843->irq_data_muic);
-	i2c_unregister_device(max77843->i2c_muic);
 }
 
 static const struct platform_device_id max77843_muic_id[] = {
@@ -956,7 +965,6 @@ static struct platform_driver max77843_muic_driver = {
 		.of_match_table = of_max77843_muic_dt_match,
 	},
 	.probe		= max77843_muic_probe,
-	.remove		= max77843_muic_remove,
 	.id_table	= max77843_muic_id,
 };
 

-- 
2.98.0


