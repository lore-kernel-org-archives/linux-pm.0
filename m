Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942332;
	b=S8bOM6Ssg82EVfyf1v4rgh92M1QXXNlY/E8jpeJwu9vriIvwpuKgz9dSwlPNwWhlNUhN
	 ttCYbLpUTyEbd7EKYeN4lyyjBnp+PU9bS/znitqk5JYjpbqRhj6uVEVv125Sc1k18qyPi
	 hMOcoTeZDta5IGMF36qSJPPLihONY8ZeCx0Sj3N7i0X/jC2Cv5Jmw5CLGFTuDeM+96uGr
	 u1Y/hXIqXJbaMNMCER7sZF2tVin1G2IFoRm1hR/EJ85PYt3EXSIGLj4XqbFiVU0RuGKEd
	 d+mw5jA3njYjYUWuBzR6WhqoaIFKxoT4Wnjxmd2XxPZ5scnZbnyXWcr0Ym93ycBz/HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942332;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=j9JZAr7bQG4hyWYhI1h0Rbf9J0RHoXn9jmltImSuJB8=;
	b=LC0r02n4ObSPsuu2aD9H6+9wRlHz70AsJh2Z/cMKYXSaBTuUfu5aFIQNOAmUutUlm7MV
	 PlOeqKEI/LtphIM+AQcSh8f2k1b0c7mFVROoDDjFeDhNmjJI2VyF9ZphMmtepkGM/wNd3
	 DkEnDhMedH59sHwLwbydPqRfKh4tYf9Rgm2/6jElF1FGYc/BebaX8+89++Oip68UR9wHP
	 BfAquEkM4w3/p4ZsUgfa41/6uhaiHhddHnrUxuoWQsR0BNJg4lO3OUsRNq32A2pvod8g4
	 AUE0ugr7qvpXeMoK3rPHzFyF+JONd9DKNvMt9T8zCR/SD6/H7bS9n3pH1sVII3XPYCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=TkT1aV5H;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8D5606A6B4;
	Tue, 22 Dec 2026 12:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B8D5606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=TkT1aV5H
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71d932143;
	Tue, 22 Dec 2026 20:25:25 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lee@kernel.org,
	sre@kernel.org
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2 4/4] mfd: 88pm860x: Release the PM8607 IRQ domain on removal
Date: Tue, 22 Dec 2026 20:25:19 +0800
Message-ID: <20261222122519.1097131-5-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa29db6b09903a1kunme6171a6e1410a4
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQh0ZVk0fGhpJSUlCTE9IGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTE
	1NVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=TkT1aV5H8Ep1FrCG+8EVFEYVOzh21VqgMoyu6L3L6IlXDw43KScZeIQ11t1XVy3CeUmE7ix+NlNymJXfg0TuBBLmKhH+3dfTpbM6lO+crodeOg88xmzcbnQxToG82KGatpE8z54Pj7X5dgX4HLcZyNPCP3S1qTy/4XDfoSk11uU=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=j9JZAr7bQG4hyWYhI1h0Rbf9J0RHoXn9jmltImSuJB8=;
	h=date:mime-version:subject:message-id:from;

device_irq_init() creates a legacy IRQ domain backed by struct
pm860x_chip, yet neither a failed core IRQ request nor pm860x_remove()
disposes of its mappings or removes the domain.

Skip descriptor allocation and domain creation when i2c->irq is absent
so device_8607_init() still registers the subdevices without leaving an
unused domain behind. Start descriptor allocation at IRQ 1 so every
mapped interrupt can be disposed of, free the descriptors if domain
creation fails, and tear down the mappings and domain both if requesting
core_irq fails and after mfd_remove_devices() in pm860x_device_exit().

Fixes: 837c8293ba24 ("mfd: 88pm860x: Use irqdomain")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
- Split the 88pm860x_battery managed IRQ fix into the preceding patch
  (required at runtime before disposing of the PM8607 mappings).
- Check !i2c->irq before allocating IRQ descriptors and creating the
  legacy domain, and clean up the domain if request_threaded_irq()
  fails.
- Declare the loop counter in for (int i = 0; ...).

 drivers/mfd/88pm860x-core.c  | 33 +++++++++++++++++++++++++++------
 include/linux/mfd/88pm860x.h |  1 +
 2 files changed, 28 insertions(+), 6 deletions(-)

diff --git a/drivers/mfd/88pm860x-core.c b/drivers/mfd/88pm860x-core.c
index c64a13e677a7..f0ac213d103c 100644
--- a/drivers/mfd/88pm860x-core.c
+++ b/drivers/mfd/88pm860x-core.c
@@ -611,29 +611,42 @@ static int device_irq_init(struct pm860x_chip *chip,
 	if (ret < 0)
 		goto out;
 
+	if (!i2c->irq)
+		goto out;
+
 	mutex_init(&chip->irq_lock);
 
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
-	chip->core_irq = i2c->irq;
-	if (!chip->core_irq)
+
+	chip->irq_domain = irq_domain_create_legacy(dev_fwnode(&i2c->dev),
+						    nr_irqs, chip->irq_base, 0,
+						    &pm860x_irq_domain_ops,
+						    chip);
+	if (!chip->irq_domain) {
+		irq_free_descs(chip->irq_base, nr_irqs);
+		ret = -ENOMEM;
 		goto out;
+	}
 
+	chip->core_irq = i2c->irq;
 	ret = request_threaded_irq(chip->core_irq, NULL, pm860x_irq,
 				   flags | IRQF_ONESHOT, "88pm860x", chip);
 	if (ret) {
 		dev_err(chip->dev, "Failed to request IRQ: %d\n", ret);
-		chip->core_irq = 0;
+		for (int i = 0; i < nr_irqs; i++)
+			irq_dispose_mapping(irq_find_mapping(chip->irq_domain, i));
+		irq_domain_remove(chip->irq_domain);
+		chip->irq_domain = NULL;
+		goto out;
 	}
 
 	return 0;
@@ -1082,6 +1095,14 @@ static void pm860x_device_exit(struct pm860x_chip *chip)
 {
 	device_irq_exit(chip);
 	mfd_remove_devices(chip->dev);
+
+	if (!chip->irq_domain)
+		return;
+
+	for (int i = 0; i < ARRAY_SIZE(pm860x_irqs); i++)
+		irq_dispose_mapping(irq_find_mapping(chip->irq_domain, i));
+	irq_domain_remove(chip->irq_domain);
+	chip->irq_domain = NULL;
 }
 
 static int verify_addr(struct i2c_client *i2c)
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
-- 
2.43.0

