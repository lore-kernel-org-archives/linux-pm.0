Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821487;
	b=uVOCi+3v11HTgujI7IplEYnKLUK2IbUdpnCQ6kmQNoVpmRL27f0ywa0YSizUgNKnZ2un
	 uw264W7hVZSisX19BL41IinbS9VR8tbz7eun7FStOMAYX/n9z+nZIL+TWup+FwU1Jrr9I
	 2plSWuLqq/BQv6lRsYJK0CZhFbSlVuvWkQ8U4PWhmiX+A4koq/zjx/5NwsFmpn1CbDrtp
	 tMH1zIEQakqfk+MsxeNNdSqd2zXA6/XD8yxaC5LoGcUR+9Nmtlqe3C/wUR7BPgkjqxJux
	 MlQ0jIWtBwVO9tD7yq+dzXSJnJKqVWVGGKA872OVC9vEdHnn7zjaYtT8pMmiE9UrjQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821487;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=/vB3HbdR2mU7U6v9JQxea9UgCfKiq4ycoAW7JscabGE=;
	b=BKqTaTA0OFEdFMtkB8aP2XJKizsKjoMTxf/MsMI+BKuMRjQOc+qF+2PzRQzthT3TkxJy
	 kcMdeMjy5Gz+q5YCaGimxpJ0qgqeHUJd+UAaRgE0a8ZahT/FvIa6EZfBp5kIpL4YVY61C
	 OKd67of3Jq27DR5fjfKbbDP1fAeqKF7OryknaslGqLU0XuvI1uY+eB5KHR5lVG8kKi9Ur
	 CL9ShQpbL9McDSnZlzhbM4xVnzeCP71HaoJM4RzQ77ifpglAHCi94xVPh3twUOhHDpX0E
	 SMCNzRyvQpDGfRJ9svoHd1H9x0enR0Map6hjqgjwLqlIT6iKvu4TAHDn9S6r2ixCMYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=LDwDRB+4;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0B2606A334
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 13:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD0B2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=LDwDRB+4
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7051213d6;
	Wed, 9 Dec 2026 21:04:41 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lee@kernel.org
Cc: mfd@lists.linux.dev,
	sre@kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 1/3] mfd: max8925: Release the IRQ domain on probe failure and removal
Date: Wed,  9 Dec 2026 21:04:37 +0800
Message-ID: <20261209130439.4178606-2-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209130439.4178606-1-liguangshuo@mail.sdu.edu.cn>
References: <20261209130439.4178606-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa25ae7f89b03a1kunme981c2a548ca3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQkkYVk5NGUpITUNOHU1KTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=LDwDRB+4vBhAao1Bmf/kpTeh5a+1qSKZwrCXbyUz/MPA1GR92oGKhU8gHwAg35jeaNq8tmXib6rZ2wouQ1XC++2RIXCHb+GUjcAKgIqpAIl87MB+a9mEEdWdV3znrFeQz4hZVTlJwOx3VaWJSNGKrjnYHXmZuKFxfIsRJts+8P4=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=/vB3HbdR2mU7U6v9JQxea9UgCfKiq4ycoAW7JscabGE=;
	h=date:mime-version:subject:message-id:from;

The legacy IRQ domain and its mappings outlive the MAX8925 chip
when the driver is unbound. Probe also ignores IRQ setup errors and
can leave the domain registered after child registration fails.

Propagate setup errors and use the same cleanup on failure and
removal. Dispose of the mappings after removing the children and
before removing the domain. Allocate IRQs starting at one since
irq_dispose_mapping() ignores IRQ zero.

This issue was found by our static analysis tool under development.

Fixes: 4e405ae256b7 ("mfd: max8925: Add irqdomain for dt")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/mfd/max8925-core.c  | 33 +++++++++++++++++++++++----------
 drivers/mfd/max8925-i2c.c   | 18 +++++++++++++-----
 include/linux/mfd/max8925.h |  1 +
 3 files changed, 37 insertions(+), 15 deletions(-)

diff --git a/drivers/mfd/max8925-core.c b/drivers/mfd/max8925-core.c
index 25377dcce60e..0b657d21977b 100644
--- a/drivers/mfd/max8925-core.c
+++ b/drivers/mfd/max8925-core.c
@@ -674,16 +674,20 @@ static int max8925_irq_init(struct max8925_chip *chip, int irq,
 	max8925_reg_write(chip->rtc, MAX8925_RTC_IRQ_MASK, 0xff);
 
 	mutex_init(&chip->irq_lock);
-	chip->irq_base = irq_alloc_descs(-1, 0, MAX8925_NR_IRQS, 0);
+	chip->irq_base = irq_alloc_descs(-1, 1, MAX8925_NR_IRQS, 0);
 	if (chip->irq_base < 0) {
 		dev_err(chip->dev, "Failed to allocate interrupts, ret:%d\n",
 			chip->irq_base);
-		return -EBUSY;
+		return chip->irq_base;
 	}
 
-	irq_domain_create_legacy(dev_fwnode(chip->dev), MAX8925_NR_IRQS,
-				 chip->irq_base, 0, &max8925_irq_domain_ops,
-				 chip);
+	chip->irq_domain = irq_domain_create_legacy(dev_fwnode(chip->dev),
+						    MAX8925_NR_IRQS, chip->irq_base,
+						    0, &max8925_irq_domain_ops, chip);
+	if (!chip->irq_domain) {
+		irq_free_descs(chip->irq_base, MAX8925_NR_IRQS);
+		return -ENOMEM;
+	}
 
 	/* request irq handler for pmic main irq*/
 	chip->core_irq = irq;
@@ -694,7 +698,7 @@ static int max8925_irq_init(struct max8925_chip *chip, int irq,
 	if (ret) {
 		dev_err(chip->dev, "Failed to request core IRQ: %d\n", ret);
 		chip->core_irq = 0;
-		return -EBUSY;
+		return ret;
 	}
 
 	/* request irq handler for pmic tsc irq*/
@@ -828,7 +832,9 @@ int max8925_device_init(struct max8925_chip *chip,
 {
 	int ret;
 
-	max8925_irq_init(chip, chip->i2c->irq, pdata);
+	ret = max8925_irq_init(chip, chip->i2c->irq, pdata);
+	if (ret)
+		goto out_dev;
 
 	if (pdata && (pdata->power || pdata->touch)) {
 		/* enable ADC to control internal reference */
@@ -851,7 +857,7 @@ int max8925_device_init(struct max8925_chip *chip,
 			      NULL, chip->irq_base, NULL);
 	if (ret < 0) {
 		dev_err(chip->dev, "Failed to add rtc subdev\n");
-		goto out;
+		goto out_dev;
 	}
 
 	ret = mfd_add_devices(chip->dev, 0, &onkey_devs[0],
@@ -896,16 +902,23 @@ int max8925_device_init(struct max8925_chip *chip,
 
 	return 0;
 out_dev:
-	mfd_remove_devices(chip->dev);
-out:
+	max8925_device_exit(chip);
 	return ret;
 }
 
 void max8925_device_exit(struct max8925_chip *chip)
 {
+	int i;
+
 	if (chip->core_irq)
 		free_irq(chip->core_irq, chip);
 	if (chip->tsc_irq)
 		free_irq(chip->tsc_irq, chip);
 	mfd_remove_devices(chip->dev);
+
+	if (chip->irq_domain) {
+		for (i = 0; i < MAX8925_NR_IRQS; i++)
+			irq_dispose_mapping(irq_find_mapping(chip->irq_domain, i));
+		irq_domain_remove(chip->irq_domain);
+	}
 }
diff --git a/drivers/mfd/max8925-i2c.c b/drivers/mfd/max8925-i2c.c
index 00aff8949cad..bbf6dc26697e 100644
--- a/drivers/mfd/max8925-i2c.c
+++ b/drivers/mfd/max8925-i2c.c
@@ -149,6 +149,7 @@ static int max8925_probe(struct i2c_client *client)
 	struct max8925_platform_data *pdata = dev_get_platdata(&client->dev);
 	struct max8925_chip *chip;
 	struct device_node *node = client->dev.of_node;
+	int ret;
 
 	if (node && !pdata) {
 		/* parse DT to get platform data */
@@ -182,16 +183,23 @@ static int max8925_probe(struct i2c_client *client)
 	chip->adc = i2c_new_dummy_device(chip->i2c->adapter, ADC_I2C_ADDR);
 	if (IS_ERR(chip->adc)) {
 		dev_err(chip->dev, "Failed to allocate I2C device for ADC\n");
-		i2c_unregister_device(chip->rtc);
-		return PTR_ERR(chip->adc);
+		ret = PTR_ERR(chip->adc);
+		goto err_rtc;
 	}
 	i2c_set_clientdata(chip->adc, chip);
 
-	device_init_wakeup(&client->dev, 1);
-
-	max8925_device_init(chip, pdata);
+	ret = max8925_device_init(chip, pdata);
+	if (ret)
+		goto err_adc;
 
+	device_init_wakeup(&client->dev, 1);
 	return 0;
+
+err_adc:
+	i2c_unregister_device(chip->adc);
+err_rtc:
+	i2c_unregister_device(chip->rtc);
+	return ret;
 }
 
 static void max8925_remove(struct i2c_client *client)
diff --git a/include/linux/mfd/max8925.h b/include/linux/mfd/max8925.h
index 07f9af579fb9..e57695d5415e 100644
--- a/include/linux/mfd/max8925.h
+++ b/include/linux/mfd/max8925.h
@@ -197,6 +197,7 @@ struct max8925_chip {
 	struct mutex		io_lock;
 	struct mutex		irq_lock;
 
+	struct irq_domain	*irq_domain;
 	int			irq_base;
 	int			core_irq;
 	int			tsc_irq;
