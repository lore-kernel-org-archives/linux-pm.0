Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285771;
	b=03eqcHULh1qroE/SzttC9NxCz8TjgK67AwMICrSHVVX73WcLILLWqxCNToOStjGQcTQM
	 1sGmKgHMdJ58KJod8KBYhpJzGlBFkOfOb028jxrwD/1FEpBDIhhiQ9b2GSN3qisjxi4c7
	 zVtQLP4rsX2EwH4IqEZ6BirrZN+SmInBiXeBXRyVjqkSTVj1QyB+cBkJiWBe21Vh8npxe
	 AwoO0qU3X857Z94bszow2SmoMVz8QVkBZwz+nXyBn0ghg6v91IQEKmWy8j0CYL0+qkCqq
	 8K0yY1X8W2TPqABYFl+5o+k3gq9eGtXrSV7QEJ1BQNKxyS1HXW+w94P9o/DZ8AEDm2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285771;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oI55H8PwIwDcqXYeSW8dhfiBxVonj4PyrJwj2Q+1C4s=;
	b=gq3V6l8iL46HWiO7xw5EX2BmpAKr97HInthXaQPo3d56OLkvOV/nTFRP+hBa1qGE7h9G
	 21UmxZMI5icnFua822tPHZauM/oP8XcIHOyi7c7iVVPPI8JquthKHNGecNGmBGc426xzq
	 FOREbotEIHhIUQ3+mAC1q1HQpWIbvOwThFFEg87f0wbvW7SaILhRWAQ67fvWjdosVFuYy
	 9s4jzeWGvo49RpSUdwdRfbvErVnKgOx3060od0GPt6M8lsBOV7kOZcEl728BoSgrZJY3z
	 cFjhAGjlubYljH1wRxicla72C24NZW/3Kb7MQ5lOHZZd0LajvRAYwWXHOEaZB76alOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIurZvr4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9FEF606A33E;
	Sat, 26 Dec 2026 11:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIurZvr4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285771;
	b=mPcTSa8e6DjMXZoBjLsQNrcbX4xns4yioow3yQJSE3dDAh6uJebyqkJ7gAYUoVhmF119
	 OHldAmirJueezfb7eM+st3G7H2mrp8Qe0bVcb6qVUgHDOi3TXmMmp0aLk0sBgEQ2xL/RS
	 Twk09ME8MjrlMxnEbcG4WHCPerEvIITuaVbfuoNmFcB7dAEwNH4C7OrJcoHZCQ6T7DDp5
	 5LtTwZlNMz3uIIuNxZZUjsAeednp1k1Xu+pkjslTyBs5U0YnO1ZxtChmnv4O6ScZ5rUMD
	 bEk8BqAzXBbhGQpYANAfP7jkz7ffaGmoRnELjk8mTfabCJoCJIp3ZY8bl/VF6F1kxmg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285771;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oI55H8PwIwDcqXYeSW8dhfiBxVonj4PyrJwj2Q+1C4s=;
	b=a+2RptgyO/BaAape+/PWm6ci9x5b8N/uIK8m6dDayk4VC4zLTRgwOQ+azJfnxPfPQEvm
	 N1HMRR4uW2+lEIIsKIx4+H2rhsuWXFIW0VtWx+ETwVBl5PKHoYJ6SnEbDFNCxLeEmDswn
	 5cgXY+b0NufAm1GWlzd6LiZugOLNKpJAoYCppM894GRbGQmhDkgZuQgIFX1aw+C9t44or
	 pyahHgEEVQJz/hE0hgtldQ1mccgFDPrLEnubRSUneWuGlQtRhXqJdWP4ozNBCqvYsqR5h
	 PziW/3vlDq4Gx0Q0PHhG0n+HtmZw5Mr/kRgvCryp9xQVsr7fNF3zUtlnqL22bAXC8FA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 149601F00ACA;
	Sat, 26 Dec 2026 11:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285771;
	bh=oI55H8PwIwDcqXYeSW8dhfiBxVonj4PyrJwj2Q+1C4s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AIurZvr4Y3vZQyiPnMCNaM9S4PU8wzlte1h+XFd2HwK8TIRpQ9Gdimj83Q9QLR3Fw
	 2F+PNV9mMkP6pMetap7d9nTMZsnbumkCMX2E+VjfCJ5ggUjjfH30CAv+I/dFKVkDjD
	 AYSbDGKJQZJMuYkkcl7Spm81gm4yfh7NmRelOIKBXS02XF4lFW367NXz/DrB0WwJPN
	 L6RdFkHJRAtp25R1g2hSI9q2Ex5zG8I2d3jwgTn/dQlaz+lvGcABA4yuQqm32Q0ryn
	 E+ZkrgHOs14rL/x7XSAl3BAZQsGw4G5YDtRPy6A+amUGqpxbKBaVlIRO968VN6/33q
	 QL7F1lyVxGuCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9506E57C69;
	Sat, 26 Dec 2026 11:49:30 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:49:30 +0000
Subject: [PATCH v4 2/5] mfd: max77843: Remove children before releasing the
 charger regmap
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
Message-Id: <20261226-power-supply-max77843-charger-v4-2-3ed918e7fe64@gmail.com>
References: <20261226-power-supply-max77843-charger-v4-0-3ed918e7fe64@gmail.com>
In-Reply-To: <20261226-power-supply-max77843-charger-v4-0-3ed918e7fe64@gmail.com>
To: lee@kernel.org, sre@kernel.org, krzk@kernel.org, cw00.choi@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285768; l=4987;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=dNL7FFPoWcyE9RGp+xi9FZNew+AWdVKcJ6mQjKNS+xY=;
 b=bc5gmkoUuGVe1x9C4MWSTJDVVIomKy44MP501VIeM16QzPim8269M5z3laODn2OnvIO1YC0vj
 b+tduQDM09gAWq1EOcunTdHgHLxSekJEs8RmEFOsmmIwAGnVdjh4Ojk
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

The MAX77843 driver is built in, but removing its I2C adapter can
still remove the client. Without a remove callback the MFD children
outlive their parent's data and the dummy client's charger regmap.
Probe failures after charger setup also leave the address occupied.

Manage the TOPSYS IRQ chip, dummy client, children and wakeup state
on the parent. Release the children before unregistering the dummy
client and freeing the shared regmap.

Fixes: c7f585fe46d8 ("mfd: max77843: Add max77843 MFD driver core driver")
Fixes: 38f70da3c932 ("mfd: max77843: Make it explicitly non-modular")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/mfd/max77843.c | 67 ++++++++++++++++++++------------------------------
 1 file changed, 26 insertions(+), 41 deletions(-)

diff --git a/drivers/mfd/max77843.c b/drivers/mfd/max77843.c
index d38f1da..21fcdfd 100644
--- a/drivers/mfd/max77843.c
+++ b/drivers/mfd/max77843.c
@@ -6,6 +6,7 @@
 // Author: Jaewon Kim <jaewon02.kim@samsung.com>
 // Author: Beomho Seo <beomho.seo@samsung.com>
 
+#include <linux/device.h>
 #include <linux/err.h>
 #include <linux/i2c.h>
 #include <linux/init.h>
@@ -14,6 +15,7 @@
 #include <linux/mfd/max77693-common.h>
 #include <linux/mfd/max77843-private.h>
 #include <linux/platform_device.h>
+#include <linux/pm_wakeup.h>
 
 static const struct mfd_cell max77843_devs[] = {
 	{
@@ -66,29 +68,22 @@ static const struct regmap_irq_chip max77843_irq_chip = {
 /* Charger and Charger regulator use same regmap. */
 static int max77843_chg_init(struct max77693_dev *max77843)
 {
-	int ret;
+	struct device *dev = max77843->dev;
 
-	max77843->i2c_chg = i2c_new_dummy_device(max77843->i2c->adapter, I2C_ADDR_CHG);
-	if (IS_ERR(max77843->i2c_chg)) {
-		dev_err(&max77843->i2c->dev,
-				"Cannot allocate I2C device for Charger\n");
-		return PTR_ERR(max77843->i2c_chg);
-	}
-	i2c_set_clientdata(max77843->i2c_chg, max77843);
+	max77843->i2c_chg = devm_i2c_new_dummy_device(dev, max77843->i2c->adapter,
+						      I2C_ADDR_CHG);
+	if (IS_ERR(max77843->i2c_chg))
+		return dev_err_probe(dev, PTR_ERR(max77843->i2c_chg),
+				     "Cannot allocate I2C device for charger\n");
 
+	i2c_set_clientdata(max77843->i2c_chg, max77843);
 	max77843->regmap_chg = devm_regmap_init_i2c(max77843->i2c_chg,
-			&max77843_charger_regmap_config);
-	if (IS_ERR(max77843->regmap_chg)) {
-		ret = PTR_ERR(max77843->regmap_chg);
-		goto err_chg_i2c;
-	}
+						    &max77843_charger_regmap_config);
+	if (IS_ERR(max77843->regmap_chg))
+		return dev_err_probe(dev, PTR_ERR(max77843->regmap_chg),
+				     "Failed to init charger regmap\n");
 
 	return 0;
-
-err_chg_i2c:
-	i2c_unregister_device(max77843->i2c_chg);
-
-	return ret;
 }
 
 static int max77843_probe(struct i2c_client *i2c)
@@ -115,9 +110,9 @@ static int max77843_probe(struct i2c_client *i2c)
 		return PTR_ERR(max77843->regmap);
 	}
 
-	ret = regmap_add_irq_chip(max77843->regmap, max77843->irq,
-			IRQF_TRIGGER_LOW | IRQF_ONESHOT | IRQF_SHARED,
-			0, &max77843_irq_chip, &max77843->irq_data_topsys);
+	ret = devm_regmap_add_irq_chip(&i2c->dev, max77843->regmap, max77843->irq,
+				       IRQF_TRIGGER_LOW | IRQF_ONESHOT | IRQF_SHARED,
+				       0, &max77843_irq_chip, &max77843->irq_data_topsys);
 	if (ret) {
 		dev_err(&i2c->dev, "Failed to add TOPSYS IRQ chip\n");
 		return ret;
@@ -127,15 +122,13 @@ static int max77843_probe(struct i2c_client *i2c)
 			MAX77843_SYS_REG_PMICID, &reg_data);
 	if (ret < 0) {
 		dev_err(&i2c->dev, "Failed to read PMIC ID\n");
-		goto err_pmic_id;
+		return ret;
 	}
 	dev_info(&i2c->dev, "device ID: 0x%x\n", reg_data);
 
 	ret = max77843_chg_init(max77843);
-	if (ret) {
-		dev_err(&i2c->dev, "Failed to init Charger\n");
-		goto err_pmic_id;
-	}
+	if (ret)
+		return ret;
 
 	ret = regmap_update_bits(max77843->regmap,
 				 MAX77843_SYS_REG_INTSRCMASK,
@@ -143,24 +136,16 @@ static int max77843_probe(struct i2c_client *i2c)
 				 (unsigned int)~MAX77843_INTSRC_MASK_MASK);
 	if (ret < 0) {
 		dev_err(&i2c->dev, "Failed to unmask interrupt source\n");
-		goto err_pmic_id;
-	}
-
-	ret = mfd_add_devices(max77843->dev, -1, max77843_devs,
-			      ARRAY_SIZE(max77843_devs), NULL, 0, NULL);
-	if (ret < 0) {
-		dev_err(&i2c->dev, "Failed to add mfd device\n");
-		goto err_pmic_id;
+		return ret;
 	}
 
-	device_init_wakeup(max77843->dev, true);
-
-	return 0;
-
-err_pmic_id:
-	regmap_del_irq_chip(max77843->irq, max77843->irq_data_topsys);
+	/* Remove the children before releasing their shared charger regmap. */
+	ret = devm_mfd_add_devices(max77843->dev, PLATFORM_DEVID_NONE, max77843_devs,
+				   ARRAY_SIZE(max77843_devs), NULL, 0, NULL);
+	if (ret)
+		return dev_err_probe(&i2c->dev, ret, "Failed to add MFD devices\n");
 
-	return ret;
+	return devm_device_init_wakeup(max77843->dev);
 }
 
 static const struct of_device_id max77843_dt_match[] = {

-- 
2.98.0


