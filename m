Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821487;
	b=DzFkbVtIoItkvEX6f0FGPDuC7ki2YTM7vlnR6GlJrs77i6kvj3vNrb6FCl2njdd0+BaA
	 fd5NaVxXUzKCpmNnQieTjC8xDZjEU7UVuq5eeA1l8soXNLzxQJPFk5/onnw6IrEqOPR1z
	 w97LitHn+dOxnNkVmSoEXQXA1L69h+Q9q9ToQHpX3+tMeC5kaG5iPHIvWM5Sk0e0LGdLy
	 BYBw4TQXbeiuzwlpqtYbX57Qxe7i+27jejtEKpeHMNySRsDMuQppOuG/808bTCEy/mCkI
	 kTZ8VG+LizZsu8Fl3nGlUMhxhdp+efPi/asnR4n01rvRJ6Z8DYQlITRpy26/tRfrm2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821487;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=xvMiMZXhuKH/GsCxwSsNJ0igmsP2Hn7Rcn2MQMoGaUY=;
	b=U0TIqgQ4hhVLPvo+TLl3xSfBTH9QhV3flelW0SEHnWdJ7dlFWdwjYjpHjTcW23vfVn9h
	 lBsLxN3PMnFKNaeTqSXtg9OXqMPFydQ9ubzsfteda4irgXi/8fHCYs+zqdclGwN+ZEQWV
	 LMeuzfYElTFvCL3NJpaGSaIsSRtGcDHVMcEC4K1fZAJvCa6JCpO1bcPMnEbn4r5BdYdkP
	 0MRdD0np27ISMOzp4Xa6OQ/UWGmortXubCcV/4U12ttFfAO7JvUKeUxyGzs64Y2Cs0/xD
	 xwVN8qyvjd0+KQ19vqAK0i+m/a4DuxE4bA/8mk8kglohzbOjkjf6PO8LJ/hmCK6JyzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PJczqZoB;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C056606A330
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 13:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C056606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PJczqZoB
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70511ed0c;
	Wed, 9 Dec 2026 21:04:43 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lee@kernel.org
Cc: mfd@lists.linux.dev,
	sre@kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 3/3] mfd: 88pm860x: Release the PM8607 IRQ domain on removal
Date: Wed,  9 Dec 2026 21:04:39 +0800
Message-ID: <20261209130439.4178606-4-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa25ae7fefc03a1kunme981c2a548caa
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTB5JVkgZQxhCGE1KQ0NOH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=PJczqZoBir+7m1/3z5kxr3crmvqsKgKB/7FxEsAf5a8HELH4GSOJORdNR1XB08W0f42W+/YIxKasf3yBasEPXpjxO+ivwV4+7L+redqrl1KpGmhaYT7+JVOuRECeyJEiBvhL4dYcP4MnTfbOaoVHMudSaMyzv3uxbYmK6ww2K90=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=xvMiMZXhuKH/GsCxwSsNJ0igmsP2Hn7Rcn2MQMoGaUY=;
	h=date:mime-version:subject:message-id:from;

The PM8607 IRQ domain and its mappings retain pointers to the chip
after removal. Tie the battery IRQs to the battery device so they are
freed along with the other child IRQs before removing the mappings
and domain.

Start at IRQ 1 since IRQ 0 cannot be disposed of as a mapping. Free
the descriptors if domain creation fails.

This issue was found by our static analysis tool under development.

Fixes: 837c8293ba24 ("mfd: 88pm860x: Use irqdomain")
Fixes: 2a9123f185ca ("88pm860x_battery: Convert to using managed resources")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/mfd/88pm860x-core.c             | 22 +++++++++++++++++++---
 drivers/power/supply/88pm860x_battery.c |  4 ++--
 include/linux/mfd/88pm860x.h            |  1 +
 3 files changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/mfd/88pm860x-core.c b/drivers/mfd/88pm860x-core.c
index c64a13e677a7..b1bee4b997cb 100644
--- a/drivers/mfd/88pm860x-core.c
+++ b/drivers/mfd/88pm860x-core.c
@@ -616,15 +616,22 @@ static int device_irq_init(struct pm860x_chip *chip,
 	if (pdata && pdata->irq_base)
 		irq_base = pdata->irq_base;
 	nr_irqs = ARRAY_SIZE(pm860x_irqs);
-	chip->irq_base = irq_alloc_descs(irq_base, 0, nr_irqs, 0);
+	chip->irq_base = irq_alloc_descs(irq_base, 1, nr_irqs, 0);
 	if (chip->irq_base < 0) {
 		dev_err(&i2c->dev, "Failed to allocate interrupts, ret:%d\n",
 			chip->irq_base);
 		ret = -EBUSY;
 		goto out;
 	}
-	irq_domain_create_legacy(dev_fwnode(&i2c->dev), nr_irqs, chip->irq_base, 0,
-				 &pm860x_irq_domain_ops, chip);
+
+	chip->irq_domain = irq_domain_create_legacy(dev_fwnode(&i2c->dev), nr_irqs,
+						    chip->irq_base, 0,
+						    &pm860x_irq_domain_ops, chip);
+	if (!chip->irq_domain) {
+		irq_free_descs(chip->irq_base, nr_irqs);
+		return -ENOMEM;
+	}
+
 	chip->core_irq = i2c->irq;
 	if (!chip->core_irq)
 		goto out;
@@ -1080,8 +1087,17 @@ static int pm860x_device_init(struct pm860x_chip *chip,
 
 static void pm860x_device_exit(struct pm860x_chip *chip)
 {
+	unsigned int i;
+
 	device_irq_exit(chip);
 	mfd_remove_devices(chip->dev);
+
+	if (!chip->irq_domain)
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(pm860x_irqs); i++)
+		irq_dispose_mapping(irq_find_mapping(chip->irq_domain, i));
+	irq_domain_remove(chip->irq_domain);
 }
 
 static int verify_addr(struct i2c_client *i2c)
diff --git a/drivers/power/supply/88pm860x_battery.c b/drivers/power/supply/88pm860x_battery.c
index daf14a208798..046d72a15d63 100644
--- a/drivers/power/supply/88pm860x_battery.c
+++ b/drivers/power/supply/88pm860x_battery.c
@@ -956,13 +956,13 @@ static int pm860x_battery_probe(struct platform_device *pdev)
 		return PTR_ERR(info->battery);
 	info->battery->dev.parent = &pdev->dev;
 
-	ret = devm_request_threaded_irq(chip->dev, info->irq_cc, NULL,
+	ret = devm_request_threaded_irq(info->dev, info->irq_cc, NULL,
 					pm860x_coulomb_handler, IRQF_ONESHOT,
 					"coulomb", info);
 	if (ret < 0)
 		return ret;
 
-	ret = devm_request_threaded_irq(chip->dev, info->irq_batt, NULL,
+	ret = devm_request_threaded_irq(info->dev, info->irq_batt, NULL,
 					pm860x_batt_handler,
 					IRQF_ONESHOT, "battery", info);
 	if (ret < 0)
diff --git a/include/linux/mfd/88pm860x.h b/include/linux/mfd/88pm860x.h
index 6fa21791fc85..afcd6c6d872c 100644
--- a/include/linux/mfd/88pm860x.h
+++ b/include/linux/mfd/88pm860x.h
@@ -388,6 +388,7 @@ struct pm860x_chip {
 	int			id;
 	int			irq_mode;
 	int			irq_base;
+	struct irq_domain	*irq_domain;
 	int			core_irq;
 	unsigned char		chip_version;
 	unsigned char		osc_status;
