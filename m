Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945671;
	b=4753fxHYOxueyjYWcyZ32ooYmkRvP7lJ6iz6lNlsZEGx5QMWCm2toTEHTI8lgQPE0xAA
	 DB3kHnV4XRHe2n1eiEexgr5lMHfHH8iMCiVxvta0XvaHLxi0HFy09CLMtjl+5ItvirZN4
	 bPOIa8GrWokYoZPt45uEpedKtLr9F9Wkp9ukn2coZXKaR3FDJqjJZviR1H1KUrOnEvRRU
	 fR8C8OQ1vD/YfPVhZyPNavNzjiKB8xfy5hGQd123EMu1bNiC19F1qYWIUYrQRfsxL9NhU
	 yfcGFvKXM/Xd38zJDfM+Dh2q+qvfAhs2dnNh4YmqnIbdNUUz2UzwO6YePiCQypBqBmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945671;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=1muObGX6lMv08F68rLBFcfSoOx7eATgXwPxV49hUeqI=;
	b=m2dAfTZNo+jOenrbL0huLYyrCG6BeKvo4Y2bu/CeWPZmLQi3taA+q/u/e1EjBF+5tmi2
	 hyfpFjI3ibaaqcEhX6WxM+NB0AKwextUubQ8zDnpMmkk3biI+UzgYubw5sgeeuXRiZiSK
	 UD7CsLJS/WZJxlw9RNn/BtGFx+AyUZhZXm3lAA26SYYxAGtFh8D9PmsZRAtAwqZuH9utC
	 nZlBxnE1gKL6XdqSfz/WgnJDMbzEFfs9weOdYzPodUrQqvipmkhzoImn3fW/8DaHpEz51
	 OeOTG0kZ9aGf4x8P5YUnBY4JyE9Ghu0YMNhkecnT3YsUBaoWhxTQfGK/fFCfKVL6/Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Z8q59qtY;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E045606A325
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 09:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E045606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Z8q59qtY
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566121f9b;
	Sun, 29 Nov 2026 17:47:47 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: sre@kernel.org,
	nikita.shubin@maquefel.me,
	arnd@arndb.de,
	vkoul@kernel.org,
	linux@roeck-us.net,
	alexandre.belloni@bootlin.com,
	fkan@apm.com
Cc: linux-pm@vger.kernel.org,
	liguangshuo@mail.sdu.edu.cn
Subject: [PATCH 2/4] power: reset: hisi: Unregister the restart handler on unbind
Date: Sun, 29 Nov 2026 17:47:42 +0800
Message-Id: <20261129094744.1691778-3-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261129094744.1691778-1-202300460064@mail.sdu.edu.cn>
References: <20261129094744.1691778-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa226b419bf03a2kunm4cd5e46d3ff280
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTkJLVkMeTR4aHx0fTUNLGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=Z8q59qtY8O5MJyp86qosE/ktqX5PZrIMUI4tRRTTK5HmP/ayN8f829N6/u58oDHdMduMypjpJ9qe4xzAFFELwfvc+8KxOaFh59vgNn1tHVobc80JPz6P3AZQbnxZM699kV8UfClgTu+5lApa0OYD5h+6n2pFYjcHIQ/+9E3I/jI=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=1muObGX6lMv08F68rLBFcfSoOx7eATgXwPxV49hUeqI=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Removing the driver leaves its restart handler registered and the
register mapping in use. Keep both in per-device data, unregister the
handler on removal, then unmap its registers.

This issue was found by our static analysis tool under development.

Fixes: 6724534c79ea ("power/reset: hisi: Register with kernel restart handler")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/power/reset/hisi-reboot.c | 46 +++++++++++++++++++++----------
 1 file changed, 32 insertions(+), 14 deletions(-)

diff --git a/drivers/power/reset/hisi-reboot.c b/drivers/power/reset/hisi-reboot.c
index 34409340528f..e106e9f0acaf 100644
--- a/drivers/power/reset/hisi-reboot.c
+++ b/drivers/power/reset/hisi-reboot.c
@@ -15,16 +15,22 @@
 #include <linux/of_address.h>
 #include <linux/platform_device.h>
 #include <linux/reboot.h>
+#include <linux/slab.h>
 
 #include <asm/proc-fns.h>
 
-static void __iomem *base;
-static u32 reboot_offset;
+struct hisi_reboot {
+	struct notifier_block nb;
+	void __iomem *base;
+	u32 offset;
+};
 
 static int hisi_restart_handler(struct notifier_block *this,
 				unsigned long mode, void *cmd)
 {
-	writel_relaxed(0xdeadbeef, base + reboot_offset);
+	struct hisi_reboot *reboot = container_of(this, struct hisi_reboot, nb);
+
+	writel_relaxed(0xdeadbeef, reboot->base + reboot->offset);
 
 	while (1)
 		cpu_do_idle();
@@ -32,38 +38,49 @@ static int hisi_restart_handler(struct notifier_block *this,
 	return NOTIFY_DONE;
 }
 
-static struct notifier_block hisi_restart_nb = {
-	.notifier_call = hisi_restart_handler,
-	.priority = 128,
-};
-
 static int hisi_reboot_probe(struct platform_device *pdev)
 {
 	struct device_node *np = pdev->dev.of_node;
+	struct hisi_reboot *reboot;
 	int err;
 
-	base = of_iomap(np, 0);
-	if (!base) {
+	reboot = devm_kzalloc(&pdev->dev, sizeof(*reboot), GFP_KERNEL);
+	if (!reboot)
+		return -ENOMEM;
+
+	reboot->base = of_iomap(np, 0);
+	if (!reboot->base) {
 		WARN(1, "failed to map base address");
 		return -ENODEV;
 	}
 
-	if (of_property_read_u32(np, "reboot-offset", &reboot_offset) < 0) {
+	if (of_property_read_u32(np, "reboot-offset", &reboot->offset) < 0) {
 		pr_err("failed to find reboot-offset property\n");
-		iounmap(base);
+		iounmap(reboot->base);
 		return -EINVAL;
 	}
 
-	err = register_restart_handler(&hisi_restart_nb);
+	platform_set_drvdata(pdev, reboot);
+	reboot->nb.notifier_call = hisi_restart_handler;
+	reboot->nb.priority = 128;
+	err = register_restart_handler(&reboot->nb);
 	if (err) {
 		dev_err(&pdev->dev, "cannot register restart handler (err=%d)\n",
 			err);
-		iounmap(base);
+		iounmap(reboot->base);
 	}
 
 	return err;
 }
 
+static void hisi_reboot_remove(struct platform_device *pdev)
+{
+	struct hisi_reboot *reboot = platform_get_drvdata(pdev);
+
+	unregister_restart_handler(&reboot->nb);
+	iounmap(reboot->base);
+}
+
 static const struct of_device_id hisi_reboot_of_match[] = {
 	{ .compatible = "hisilicon,sysctrl" },
 	{}
@@ -72,6 +89,7 @@ MODULE_DEVICE_TABLE(of, hisi_reboot_of_match);
 
 static struct platform_driver hisi_reboot_driver = {
 	.probe = hisi_reboot_probe,
+	.remove = hisi_reboot_remove,
 	.driver = {
 		.name = "hisi-reboot",
 		.of_match_table = hisi_reboot_of_match,

-- 
2.43.0

