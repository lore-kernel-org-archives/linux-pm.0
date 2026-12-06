Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796521597;
	b=WdpMU1cNKQ91HA9AhQ+3saqDpFNHDZugZZi9U/5A2r1LuGmFFhpUvwZwoXo+WxHjmyjM
	 zJKuGSxj07Qws/MKSKW+pJHGOy5cyT4gEYz7lYQ5qJu/syx1ciXWlNaRzOIPu5NxPJ1Nn
	 Fuq2xfSHpumGLVZDnFKltEF4fyPrpZFC4GV9hcyE9s2Hn6J08p1W1g3kYFI+b2+vragcZ
	 tP/WGsDNvt3KYtYTqyDdKD7rUQ9TUrI14LEZrNpA1uQolUPJMlvtmaIk3CtiK4a0wkfe3
	 SMCUO8+G9GtNvmUK9PnKs7hCfmSclpDZZjk7g6qCefm0b+5ZmmpETqdMOqXUPg4lHfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796521597;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=NXNOdJnlgtAKVGksf7RM7XleZlfMa+bm0XMzSzIB4QE=;
	b=R9JnK+P4LZJbLUY6DXgiWRH/8F68ebGG/zuSe0xFbL2x1FHq6XqjZsdaRGX6vPButNnm
	 rIF+Ylr//BduxrG5NwTHPJ9AsyUhlj33lQZsz4B15jHJ88/u8AACy9Ul1niy5oktclb+0
	 FED3/oGtx7ArSUMp8Mk/Y7zQhBSfac2nK0d80++s6fadeUy82P90Ykhmy1asuSdCq9phX
	 8rgaR5M11lSqQOZmO/VJgpW3q1YJMQjCniivo1akx9cH/TKA59AL+Cki3gmV7p4N3/ice
	 0acnWBul6h4u8/rYv12L12IJNxSEdHGjK81S0RHdWcSrUVbYAuG/AymfL7lIqW+7Uyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=K9YGb2DX;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D5C606A31F
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 01:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D5C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=K9YGb2DX
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fdb41435;
	Sun, 6 Dec 2026 09:46:33 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: sre@kernel.org
Cc: linux-pm@vger.kernel.org
Subject: [PATCH v2] power: reset: hisi: Manage restart handler and MMIO mapping
Date: Sun,  6 Dec 2026 09:46:32 +0800
Message-Id: <20261206014632.3414204-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa249080aa803a2kunm9576156098d6a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSUxIVklPQh1JT0tIT0wfGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=K9YGb2DX4dtMKcCw4e4BD5JXmweZJlW2/cane0KpzEEnZ8qKRtUai3YznaBLbKgfMFAzzV8YrtCBjaQTdu3ApGvu4O6JCwLg0fjz/OLGTEJhWj+T7YFrPq4shRLNE8gBRvgzEJ0rDb754TXlEvsBlnxc9n0UI9LaXaEPcF+5KZA=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=NXNOdJnlgtAKVGksf7RM7XleZlfMa+bm0XMzSzIB4QE=;
	h=date:mime-version:subject:message-id:from;

The HiSilicon reboot driver leaves its restart handler registered and
its MMIO mapping in place when the device is unbound.

Keep the reboot registers and offset in per-device data and pass that
data to a managed restart handler. Map the registers before registering
the handler so devres unregisters the handler before unmapping the
registers and freeing the callback data. Keep the existing restart
priority.

Fixes: 6724534c79ea ("power/reset: hisi: Register with kernel restart handler")
Suggested-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
v2:
- Use devm_platform_ioremap_resource() and devm_register_sys_off_handler()
  as suggested by Sebastian.
- Send this patch on its own. The other three drivers already have
  fixes in the maintainer's for-next branch.

v1: https://lore.kernel.org/r/20261129094744.1691778-3-202300460064@mail.sdu.edu.cn

 drivers/power/reset/hisi-reboot.c | 61 +++++++++++++++----------------
 1 file changed, 30 insertions(+), 31 deletions(-)

diff --git a/drivers/power/reset/hisi-reboot.c b/drivers/power/reset/hisi-reboot.c
index 344093405..0b6570964 100644
--- a/drivers/power/reset/hisi-reboot.c
+++ b/drivers/power/reset/hisi-reboot.c
@@ -8,23 +8,27 @@
  * Author: Haojian Zhuang <haojian.zhuang@linaro.org>
  */
 
-#include <linux/delay.h>
+#include <linux/err.h>
 #include <linux/io.h>
 #include <linux/module.h>
 #include <linux/notifier.h>
-#include <linux/of_address.h>
+#include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/reboot.h>
+#include <linux/slab.h>
 
 #include <asm/proc-fns.h>
 
-static void __iomem *base;
-static u32 reboot_offset;
+struct hisi_reboot {
+	void __iomem *base;
+	u32 offset;
+};
 
-static int hisi_restart_handler(struct notifier_block *this,
-				unsigned long mode, void *cmd)
+static int hisi_restart_handler(struct sys_off_data *data)
 {
-	writel_relaxed(0xdeadbeef, base + reboot_offset);
+	struct hisi_reboot *reboot = data->cb_data;
+
+	writel_relaxed(0xdeadbeef, reboot->base + reboot->offset);
 
 	while (1)
 		cpu_do_idle();
@@ -32,36 +36,31 @@ static int hisi_restart_handler(struct notifier_block *this,
 	return NOTIFY_DONE;
 }
 
-static struct notifier_block hisi_restart_nb = {
-	.notifier_call = hisi_restart_handler,
-	.priority = 128,
-};
-
 static int hisi_reboot_probe(struct platform_device *pdev)
 {
-	struct device_node *np = pdev->dev.of_node;
-	int err;
+	struct device *dev = &pdev->dev;
+	struct hisi_reboot *reboot;
+	int ret;
+
+	reboot = devm_kzalloc(dev, sizeof(*reboot), GFP_KERNEL);
+	if (!reboot)
+		return -ENOMEM;
 
-	base = of_iomap(np, 0);
-	if (!base) {
-		WARN(1, "failed to map base address");
-		return -ENODEV;
-	}
+	ret = of_property_read_u32(dev->of_node, "reboot-offset",
+				   &reboot->offset);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to read reboot-offset\n");
 
-	if (of_property_read_u32(np, "reboot-offset", &reboot_offset) < 0) {
-		pr_err("failed to find reboot-offset property\n");
-		iounmap(base);
-		return -EINVAL;
-	}
+	reboot->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(reboot->base))
+		return PTR_ERR(reboot->base);
 
-	err = register_restart_handler(&hisi_restart_nb);
-	if (err) {
-		dev_err(&pdev->dev, "cannot register restart handler (err=%d)\n",
-			err);
-		iounmap(base);
-	}
+	ret = devm_register_sys_off_handler(dev, SYS_OFF_MODE_RESTART, 128,
+					    hisi_restart_handler, reboot);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to register restart handler\n");
 
-	return err;
+	return 0;
 }
 
 static const struct of_device_id hisi_reboot_of_match[] = {

base-commit: a543e120d437eb518c9b27182eb1d219194b3c77
-- 
2.55.0.windows.5

