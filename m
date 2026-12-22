Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942328;
	b=d6Hour3nBKHPc7sp+a5zwTB3lnPU8tz5EmAdzCq939z4BgRfmT8jk0FwytnpzdBkLfeS
	 KsPeY3AptvlYossyt1LSzww411ggkQpbhUmt6P2PfOHSfZOPOcaLw0iNvEBpwP5BV8aWw
	 kz/XWE1R+E4NFEpR+pWuKmfBsvBYXV1+YfpCCfBbttplQCKNMkQSm8Zyao1rAdN3KAuul
	 /2/25QjQfGvXyjNv+Wmd8R7C6GaCPjaeBPgc/eCYH3k4a7CbjjdfOdxkLcee0cpwCCrG7
	 q4Un7i+zJlRMfRh+CyY1fhQ0Vl96kdThl0fgaTLQkT89iuTM9qGYhEUX/2iXqx2OK2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942328;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=2nwEJcDwENZbUNVei6XciDoExNjlPQ2Do9NDF3a7ll8=;
	b=yz2jb3/kSVeFK+FzfQZt+gZAyHou6iR1pRjq3JCBwVv8jpCFtrvWbZJc9EiDW5628ser
	 V1WPyudm5ljBXd3AOOMfg8S+Dgaa0lkNfStW8N9ZQqhfUROViUZ/Oy4G9d1md15C9TqJW
	 IDm8bhkF9A96NXTMF+jI9JdsUSOlHCesSNvqBg9xTmf5p3m/H5I94R5pb/9HEpIPPqYAP
	 u7tO8b6hoxiOokzUxtVI4n/PMu20DaGDyDt5/XQDbSn2aqSy5lwswH3qOWXPQpVSx9DzA
	 f60fJElyfglRCXCOneWdGTnSk4gDo4P6Yoe8rwl7ZugT7WFumGk1QDj/tfRW495+oPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="hX/Xr5BW";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6DA606A336;
	Tue, 22 Dec 2026 12:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF6DA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=hX/Xr5BW
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71d93210b;
	Tue, 22 Dec 2026 20:25:21 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lee@kernel.org,
	sre@kernel.org
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2 1/4] mfd: max8925: Release the IRQ domain on probe failure and removal
Date: Tue, 22 Dec 2026 20:25:16 +0800
Message-ID: <20261222122519.1097131-2-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222122519.1097131-1-liguangshuo@mail.sdu.edu.cn>
References: <20261222122519.1097131-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa29db6a1a403a1kunme6171a6e14108e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSh0YVk1OTUwdQkIdHR9NSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTE
	1NVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=hX/Xr5BWSFUes1ZLISEb6ep0jY7lRDcU2Q8UKT5nEDVXQEOHklCKDIfetEabYL2HrQga8H6LOoOBl0gY5zkn7y2cya7PUAckSKdRp8blO8GJCfMKawX1+/OZ2eEhfNy5Pzpo2DFYtl6WqOeYPngA2it1y7Ic4WRq2cthtBM35gM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=2nwEJcDwENZbUNVei6XciDoExNjlPQ2Do9NDF3a7ll8=;
	h=date:mime-version:subject:message-id:from;

max8925_irq_init() creates a legacy IRQ domain backed by chip data, but
max8925_probe() ignores IRQ initialization and MFD registration errors,
and max8925_device_exit() never tears the domain down on unbind.

Check that a parent IRQ is present before allocating descriptors, return
IRQ setup errors to max8925_probe(), and unwind through
max8925_device_exit() on failure. In max8925_device_exit(), dispose of
the mapped interrupts after removing the MFD children and then remove
the domain. Start descriptor allocation at IRQ 1 because
irq_dispose_mapping() ignores IRQ 0.

Fixes: 4e405ae256b7 ("mfd: max8925: Add irqdomain for dt")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
- Declare the loop counter in for (int i = 0; ...).
- Check !irq before allocating descriptors and creating the domain.
- Keep the blank line before return 0 in max8925_probe() outside the
  conditional block to avoid a mail-mangled checkpatch indent warning.

 drivers/mfd/max8925-core.c  | 38 +++++++++++++++++++++++++------------
 drivers/mfd/max8925-i2c.c   | 17 +++++++++++++----
 include/linux/mfd/max8925.h |  1 +
 3 files changed, 40 insertions(+), 16 deletions(-)

diff --git a/drivers/mfd/max8925-core.c b/drivers/mfd/max8925-core.c
index 25377dcce60e..dfc4793cc4c3 100644
--- a/drivers/mfd/max8925-core.c
+++ b/drivers/mfd/max8925-core.c
@@ -673,28 +673,35 @@ static int max8925_irq_init(struct max8925_chip *chip, int irq,
 	max8925_reg_write(chip->i2c, MAX8925_ON_OFF_IRQ2_MASK, 0xff);
 	max8925_reg_write(chip->rtc, MAX8925_RTC_IRQ_MASK, 0xff);
 
+	if (!irq)
+		return -EBUSY;
+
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
+						    MAX8925_NR_IRQS,
+						    chip->irq_base, 0,
+						    &max8925_irq_domain_ops,
+						    chip);
+	if (!chip->irq_domain) {
+		irq_free_descs(chip->irq_base, MAX8925_NR_IRQS);
+		return -ENOMEM;
+	}
 
 	/* request irq handler for pmic main irq*/
 	chip->core_irq = irq;
-	if (!chip->core_irq)
-		return -EBUSY;
 	ret = request_threaded_irq(irq, NULL, max8925_irq, flags | IRQF_ONESHOT,
 				   "max8925", chip);
 	if (ret) {
 		dev_err(chip->dev, "Failed to request core IRQ: %d\n", ret);
 		chip->core_irq = 0;
-		return -EBUSY;
+		return ret;
 	}
 
 	/* request irq handler for pmic tsc irq*/
@@ -828,7 +835,9 @@ int max8925_device_init(struct max8925_chip *chip,
 {
 	int ret;
 
-	max8925_irq_init(chip, chip->i2c->irq, pdata);
+	ret = max8925_irq_init(chip, chip->i2c->irq, pdata);
+	if (ret)
+		goto out_dev;
 
 	if (pdata && (pdata->power || pdata->touch)) {
 		/* enable ADC to control internal reference */
@@ -851,7 +860,7 @@ int max8925_device_init(struct max8925_chip *chip,
 			      NULL, chip->irq_base, NULL);
 	if (ret < 0) {
 		dev_err(chip->dev, "Failed to add rtc subdev\n");
-		goto out;
+		goto out_dev;
 	}
 
 	ret = mfd_add_devices(chip->dev, 0, &onkey_devs[0],
@@ -896,8 +905,7 @@ int max8925_device_init(struct max8925_chip *chip,
 
 	return 0;
 out_dev:
-	mfd_remove_devices(chip->dev);
-out:
+	max8925_device_exit(chip);
 	return ret;
 }
 
@@ -908,4 +916,10 @@ void max8925_device_exit(struct max8925_chip *chip)
 	if (chip->tsc_irq)
 		free_irq(chip->tsc_irq, chip);
 	mfd_remove_devices(chip->dev);
+
+	if (chip->irq_domain) {
+		for (int i = 0; i < MAX8925_NR_IRQS; i++)
+			irq_dispose_mapping(irq_find_mapping(chip->irq_domain, i));
+		irq_domain_remove(chip->irq_domain);
+	}
 }
diff --git a/drivers/mfd/max8925-i2c.c b/drivers/mfd/max8925-i2c.c
index 00aff8949cad..ed05679e0d96 100644
--- a/drivers/mfd/max8925-i2c.c
+++ b/drivers/mfd/max8925-i2c.c
@@ -149,6 +149,7 @@ static int max8925_probe(struct i2c_client *client)
 	struct max8925_platform_data *pdata = dev_get_platdata(&client->dev);
 	struct max8925_chip *chip;
 	struct device_node *node = client->dev.of_node;
+	int ret;
 
 	if (node && !pdata) {
 		/* parse DT to get platform data */
@@ -182,16 +183,24 @@ static int max8925_probe(struct i2c_client *client)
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
+	ret = max8925_device_init(chip, pdata);
+	if (ret)
+		goto err_adc;
 
-	max8925_device_init(chip, pdata);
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
-- 
2.43.0

