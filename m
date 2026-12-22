Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942328;
	b=AzZQsfQPwpJzIoQkXtz7Wr29fvADD6uXVlaMVC30pcJgjEA0TgmoAXekLEGKBr/8UnMC
	 L2fM7zge+5p6MVUZvUlhCde2QrRR8dfjwpAqZR7d469kAEgYrBaiVZ4RpaaAF48jTcccY
	 eht9GWx9JtutZUWH1duxhWZxJT6yjPazNPP/l4n2iBLtMvB1IYEwNMWsPx4TkP1PUbSBc
	 CODK4p025nXlspSSNXnl1ASQ7PAANVnW/Z8TH0FXJXCwysG+Grtiz3LcP6TWf6PcykPP2
	 /qgdrJ2WkU+Se9317+oPjn56d9go3Q7y8p3VWdQZTN0OJ0uatuaXcUoQ3zjdturPdsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942328;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=ljxLMzR+dkEbqRAHfkDC2FiNr+bttKNLeFmuIsnmjkQ=;
	b=n1Op+fPXK0lQBHSCiT7ZK79ZqbrQ2Sl8vmtIUGXtV+mhQsAzw7V8lE/fOV1/U/wM0SiS
	 cxmeZTBSPEtQerXpgi4hqORTdULSFrzURY9uCFRzrvnHlrLf/3mbwdatbE34hld47bTzx
	 x3UlWoaCkTsHe968mEhfumwd462QnHMXzxINiTlO8NOTRstahDp0PpT98HO6LyK5Atz1m
	 PUYvUdDP6KmGABD/SVhgRia6MN6g7hS+5y0pK+S/oah9atHXlJ+zAxNO1cWf6VDUbuNxj
	 aitm7H0owtaPoiakl3UYf4LJIHaQOeeuJLGwrtgVkQKQUNEOvcILRVt0iWCPeLd6irQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b="gNFO/NQ4";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63CB606A339;
	Tue, 22 Dec 2026 12:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B63CB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=gNFO/NQ4
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71d93211c;
	Tue, 22 Dec 2026 20:25:23 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lee@kernel.org,
	sre@kernel.org
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2 2/4] mfd: max8998: Remove the IRQ domain on probe failure
Date: Tue, 22 Dec 2026 20:25:17 +0800
Message-ID: <20261222122519.1097131-3-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa29db6a80603a1kunme6171a6e141097
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSkIYVh0ZTUtJTB5NTEpPSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTE
	1NVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=gNFO/NQ4aItZ+a3NwnBeei6Kw/wBbSLBrK3I2ZUsXHXDOq7EcCqTkBmyx+PCq/d6TOVJk14oXJdl/6wAwkRBaoPLmUIPdZOUUWlulba1H4IkKqxiNgBBfqrunwO5u5W0k/G70/PjAa9MHS9iYREYY3gX0+1eRvHplGhb8TJE2aY=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=ljxLMzR+dkEbqRAHfkDC2FiNr+bttKNLeFmuIsnmjkQ=;
	h=date:mime-version:subject:message-id:from;

max8998_i2c_probe() ignores the return value of max8998_irq_init(), and
neither a failed parent IRQ request nor a later child registration error
removes max8998->irq_domain. That leaves the domain and any mappings
pointing at device-managed max8998 state after probe fails.

Propagate max8998_irq_init() failures to probe, dispose of any mappings,
and remove the IRQ domain when IRQ setup or child registration fails.
Keep max8998->ono request failures non-fatal with dev_warn() and clear
max8998->ono so max8998_irq_exit() only frees IRQs that were acquired;
on boards such as exynos4210-universal_c210, the same GPIO line (gpx2-7)
is listed for both gpio-keys and the PMIC ono interrupt.

Fixes: 443c6ae253e9 ("mfd: max8998: Add irq domain support")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
- Declare the loop counter in for (int i = 0; ...).
- Downgrade the non-fatal max8998->ono request failure message from
  dev_err() to dev_warn() and document why it stays optional.

 drivers/mfd/max8998-irq.c | 24 +++++++++++++++++++-----
 drivers/mfd/max8998.c     |  5 ++++-
 2 files changed, 23 insertions(+), 6 deletions(-)

diff --git a/drivers/mfd/max8998-irq.c b/drivers/mfd/max8998-irq.c
index b0773fa6e07f..1ac7ebd11ca3 100644
--- a/drivers/mfd/max8998-irq.c
+++ b/drivers/mfd/max8998-irq.c
@@ -206,6 +206,14 @@ static const struct irq_domain_ops max8998_irq_domain_ops = {
 	.map = max8998_irq_domain_map,
 };
 
+static void max8998_irq_domain_remove(struct max8998_dev *max8998)
+{
+	for (int i = 0; i < MAX8998_IRQ_NR; i++)
+		irq_dispose_mapping(irq_find_mapping(max8998->irq_domain, i));
+	irq_domain_remove(max8998->irq_domain);
+	max8998->irq_domain = NULL;
+}
+
 int max8998_irq_init(struct max8998_dev *max8998)
 {
 	int i;
@@ -244,6 +252,7 @@ int max8998_irq_init(struct max8998_dev *max8998)
 	if (ret) {
 		dev_err(max8998->dev, "Failed to request IRQ %d: %d\n",
 			max8998->irq, ret);
+		max8998_irq_domain_remove(max8998);
 		return ret;
 	}
 
@@ -253,18 +262,23 @@ int max8998_irq_init(struct max8998_dev *max8998)
 	ret = request_threaded_irq(max8998->ono, NULL, max8998_irq_thread,
 				   IRQF_TRIGGER_FALLING | IRQF_TRIGGER_RISING |
 				   IRQF_ONESHOT, "max8998-ono", max8998);
-	if (ret)
-		dev_err(max8998->dev, "Failed to request IRQ %d: %d\n",
-			max8998->ono, ret);
+	if (ret) {
+		dev_warn(max8998->dev, "Failed to request IRQ %d: %d\n",
+			 max8998->ono, ret);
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
-- 
2.43.0

