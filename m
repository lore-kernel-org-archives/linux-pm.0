Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821491;
	b=2JLK8BJEW0UhGntyj5BUPwzofjAFjSwykkyQ1NR1zY3wz19yhNSvwmqviRULozbzriCQ
	 M9RASiShSGToc8vanqqX5Fp+KJppemyNnLHkW1YW0gsm29v5oZpO8Dx19xrMiodORYIUW
	 vGReqCZ15Mumm4P1smeAkOPNYR07JOuQ/Z2fIUHXWcXrTyTaxg4njer+Z0mO6LvrGOveO
	 4Y1rmZFMz6WFgu+J6/ISWtTLwGL84Wkr/JEs1Kzjr3grmMCDhWXpFbJG31A5ozs7CQgAF
	 YbaWYhgh7M2iLccss3IK7qJpnd5oOfUdKUUbt2r/oaiVeSrUfY6mE15zoIMmqnr9RZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821491;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=EklqsVr66YAfil3eC7ZOeVgaNylg+xpZnHaE9viD93Q=;
	b=fHrD6s8xUuYVtZXRJWjaciMnKkevN6XKW9KuSiQCApc/vmqETUT7Cvd2eAMONf9gn1hx
	 KwKjFmRA+4mXVavmssqRYqdBP3o42n5Y45f9xAVn+pGaEtGGUf8AqDy3ZVioyVDi54txA
	 VpAZqkv79eFOtci6jhZGT87Q49LZPegD8cflRNTw6WX/vKY4O5disYa4R/5Dg4Jv9krJ2
	 4rbPB8gf5u8xaG9J07GtHzhLApKxGo/z1CPAnQlDHzab+3lKuqfyBdP2ZIY3OGa85JQfF
	 +umJi2xxS0XaQ/whNxiqxNGeckwRUEsCcFfys1u/LaWdqwNNMYv9B+9+iEqOs+zNheg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=JRsuwge7;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A66606A31D
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 13:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=JRsuwge7
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7051207a1;
	Wed, 9 Dec 2026 21:04:42 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lee@kernel.org
Cc: mfd@lists.linux.dev,
	sre@kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 2/3] mfd: max8998: Remove the IRQ domain on probe failure
Date: Wed,  9 Dec 2026 21:04:38 +0800
Message-ID: <20261209130439.4178606-3-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa25ae7fbe903a1kunme981c2a548ca7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGkodVkofHh4ZQx9MH0IdGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=JRsuwge7Ao/yekVtalEWdru4bh0bT2AwVOhEJ3hWzwa3KUhC9QvXqYdZsS778hQXjunl3AQZyusn0Z8hfmBCJppoonSkqWZh7xEBaMzcrcgdhlNjcGDzGQPl5DZFzRR7PyAwRt+YpD+daaCu/xSvVjNR2TzIthiBWDSW3byC/Cc=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=EklqsVr66YAfil3eC7ZOeVgaNylg+xpZnHaE9viD93Q=;
	h=date:mime-version:subject:message-id:from;

A failed parent IRQ request or child registration leaves the IRQ
domain and its mappings pointing at the device-managed MAX8998 data.

Propagate IRQ setup errors to probe. Release only the parent IRQs
that were requested successfully and dispose of the mappings before
removing the domain.

This issue was found by our static analysis tool under development.

Fixes: 443c6ae253e9 ("mfd: max8998: Add irq domain support")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/mfd/max8998-irq.c | 22 +++++++++++++++++++---
 drivers/mfd/max8998.c     |  5 ++++-
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/max8998-irq.c b/drivers/mfd/max8998-irq.c
index b0773fa6e07f..d5af49b45765 100644
--- a/drivers/mfd/max8998-irq.c
+++ b/drivers/mfd/max8998-irq.c
@@ -206,6 +206,16 @@ static const struct irq_domain_ops max8998_irq_domain_ops = {
 	.map = max8998_irq_domain_map,
 };
 
+static void max8998_irq_domain_remove(struct max8998_dev *max8998)
+{
+	int i;
+
+	for (i = 0; i < MAX8998_IRQ_NR; i++)
+		irq_dispose_mapping(irq_find_mapping(max8998->irq_domain, i));
+	irq_domain_remove(max8998->irq_domain);
+	max8998->irq_domain = NULL;
+}
+
 int max8998_irq_init(struct max8998_dev *max8998)
 {
 	int i;
@@ -244,6 +254,7 @@ int max8998_irq_init(struct max8998_dev *max8998)
 	if (ret) {
 		dev_err(max8998->dev, "Failed to request IRQ %d: %d\n",
 			max8998->irq, ret);
+		max8998_irq_domain_remove(max8998);
 		return ret;
 	}
 
@@ -253,18 +264,23 @@ int max8998_irq_init(struct max8998_dev *max8998)
 	ret = request_threaded_irq(max8998->ono, NULL, max8998_irq_thread,
 				   IRQF_TRIGGER_FALLING | IRQF_TRIGGER_RISING |
 				   IRQF_ONESHOT, "max8998-ono", max8998);
-	if (ret)
+	if (ret) {
 		dev_err(max8998->dev, "Failed to request IRQ %d: %d\n",
 			max8998->ono, ret);
+		max8998->ono = 0;
+	}
 
 	return 0;
 }
 
 void max8998_irq_exit(struct max8998_dev *max8998)
 {
+	if (!max8998->irq_domain)
+		return;
+
 	if (max8998->ono)
 		free_irq(max8998->ono, max8998);
 
-	if (max8998->irq)
-		free_irq(max8998->irq, max8998);
+	free_irq(max8998->irq, max8998);
+	max8998_irq_domain_remove(max8998);
 }
diff --git a/drivers/mfd/max8998.c b/drivers/mfd/max8998.c
index ec9fa4487f01..d5fc4a28cb4a 100644
--- a/drivers/mfd/max8998.c
+++ b/drivers/mfd/max8998.c
@@ -188,7 +188,9 @@ static int max8998_i2c_probe(struct i2c_client *i2c)
 	}
 	i2c_set_clientdata(max8998->rtc, max8998);
 
-	max8998_irq_init(max8998);
+	ret = max8998_irq_init(max8998);
+	if (ret)
+		goto err_rtc;
 
 	pm_runtime_set_active(max8998->dev);
 
@@ -217,6 +219,7 @@ static int max8998_i2c_probe(struct i2c_client *i2c)
 err:
 	mfd_remove_devices(max8998->dev);
 	max8998_irq_exit(max8998);
+err_rtc:
 	i2c_unregister_device(max8998->rtc);
 	return ret;
 }
