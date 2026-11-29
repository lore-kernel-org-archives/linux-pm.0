Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945672;
	b=kjV4MgBcYWejiTGZryTZIJpLwDJ3bXFPTdSPaJ9uwAyAXbMq9CIhisN6cSFdWIQzUcDK
	 Sl/saUAm++0y6/iy6PyRYEm+vRll4N1JFkXZmpsxCbE2/q8KHm240kJ9oeIL83MiCX8BN
	 hlhyeB4d/4ZD0zjv1xs02MwN2cF2gy6kLX9SkJBd2Zk1sJlj7IUEf82Ytvo2HWYAS8Pyl
	 8O14QSkOD41lQ+S0wo+/KQUy0EapzS0oHGLrsQS5JJiMddE3N/X2DF4u8WUM6q9/33BtR
	 H2uBXp5EjsF6lOWa8FgXf4Gq1LQsqb0bkxzDorEodAQwruHnjPRrz9bNVrhqBluttUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945672;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=3Btwt76imO99WvWta34x8PnyG2obppFVj7/4wjCcm04=;
	b=Fd2QtBqJLFUTzCZu8cgWkTPArW21yq0YjDJvQLT5R5RiQTXKIiE2DgRpx+FNcUzJa+PU
	 +3cVoGFGnVgsF5n8G3d65A4nNmomv9rTMdtnF1/fg+jR+gyyRmdN9oJmCNXPlCLOTMoO6
	 pBa5lWRy3tOQQhBpCHY1K4m/tRmokPnPTNXPwilEdGGzbydyU8Exb+EkD0wrDMX1GGnPI
	 D2qLaDUJUIS/Bu9NhxQ5/E07BUdop1Ib7P6o4x98XE700tBTXywY7M7LLnh7TJtXdEbGr
	 Q/FjUIuPP7u4gfzWUQzWTVcbyfISg5AWkVqiiTfToBuC+xvfPBl29mLvGLozgv91jGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=M2M7HE6v;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2410D606A337
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 09:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2410D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=M2M7HE6v
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566121f9c;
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
Subject: [PATCH 3/4] power: reset: ocelot: Unregister the restart handler on removal
Date: Sun, 29 Nov 2026 17:47:43 +0800
Message-Id: <20261129094744.1691778-4-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa226b41d8703a2kunm4cd5e46d3ff283
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTUhOVh5KTU4dSEhKHkpNSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=M2M7HE6v/XTgsfE6BGtXJGTpSW52xoMmIiHCKtZ6Zm6PNGfXR0l3r/3NVqiT/7vOiuT1SfBuoG3f9Smt0via3tBMNGww9B7xAZbpj8OOeQg1Nw/k+/YrWFLZTqc8c4E7iNfRxt7lz7hcd5yibcTeFFDRU7FqDNoXyfE126Gx85M=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=3Btwt76imO99WvWta34x8PnyG2obppFVj7/4wjCcm04=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

The restart handler is embedded in the device-managed reset context.
Unregister it on removal so the restart notifier chain no longer
references the context when devres frees it.

This issue was found by our static analysis tool under development.

Fixes: 6ab739bc1d00 ("power: reset: Add a driver for the Microsemi Ocelot reset")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/power/reset/ocelot-reset.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/power/reset/ocelot-reset.c b/drivers/power/reset/ocelot-reset.c
index 0acfa63b6b5d..4f0010994940 100644
--- a/drivers/power/reset/ocelot-reset.c
+++ b/drivers/power/reset/ocelot-reset.c
@@ -87,6 +87,7 @@ static int ocelot_reset_probe(struct platform_device *pdev)
 		return PTR_ERR(ctx->cpu_ctrl);
 	}
 
+	platform_set_drvdata(pdev, ctx);
 	ctx->restart_handler.notifier_call = ocelot_restart_handle;
 	ctx->restart_handler.priority = 192;
 	err = register_restart_handler(&ctx->restart_handler);
@@ -96,6 +97,13 @@ static int ocelot_reset_probe(struct platform_device *pdev)
 	return err;
 }
 
+static void ocelot_reset_remove(struct platform_device *pdev)
+{
+	struct ocelot_reset_context *ctx = platform_get_drvdata(pdev);
+
+	unregister_restart_handler(&ctx->restart_handler);
+}
+
 static const struct reset_props reset_props_jaguar2 = {
 	.syscon		 = "mscc,ocelot-cpu-syscon",
 	.protect_reg     = 0x20,
@@ -143,6 +151,7 @@ static const struct of_device_id ocelot_reset_of_match[] = {
 
 static struct platform_driver ocelot_reset_driver = {
 	.probe = ocelot_reset_probe,
+	.remove = ocelot_reset_remove,
 	.driver = {
 		.name = "ocelot-chip-reset",
 		.of_match_table = ocelot_reset_of_match,

-- 
2.43.0

