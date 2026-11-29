Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945673;
	b=5buuDEIl2iPX+fN33dE1Z6WdXzhdZQH8cVaqch7nfytSMm8gXa419UBeEkXN1oLY4rQv
	 7/+qCbhZxyKA8CaDNWUrE4jk9AvFIr0ZRXAynx5/g9zHV1B/vegyhb/60XOQ31Vxs9FoK
	 nRK3hOaxx5+II3cB/uSOkb/4aTYcyRBKiZmecIn+GZuaMeA2NLWkABoB/7r33oQFvBT5I
	 LIfgkBV+UO7dj8kC9QbhuNl2lb/6aLPRlwrG83jZPh7G103+rbPb/Kjy8eVNaXp2ssgqy
	 gliR7oOtyl2e50wa5lsvwxsn8U0TUyZnnz8BUhYe13layrW6pU5J4BoTViBH7+3Q09A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945673;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=i1pa7T7n6EIRCYZFmLUwx1xfLJBlsrOy+M8dtsNl7rE=;
	b=5Nn590r0+yLjYTn3jgwv7yAeKl9ForVgIhj0drTgWAPLe3jCthsGXa63aNnJ9qTXCm4H
	 v0bt9f9swKuhkKSUE3nc+4UvITlHkcGEcdoJ17Bxqrr13Gm79SmtuhKFPzp/a6vQS5Sph
	 W7V/La+dehBtO6SuBavu0PsALIFGxmr3qmZftw8ZAnde70L/tH3NrlhX9Jqo9CSxsTizx
	 WPcoR2A0SFff9TLXidwJkIZPdqgCKdFcuJQUx4M1EmIcF+oyAk2+/VGaIpIUKnhqjvx4K
	 nUY/wavWGhWTmLFjocb5GNn+6yFoXswLEtwA4ABEit+ad3gDGqLhxa2kd7LMGVCHX2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=AeoFdG35;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE378606A339
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 09:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE378606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=AeoFdG35
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566121f9d;
	Sun, 29 Nov 2026 17:47:48 +0800 (GMT+08:00)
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
Subject: [PATCH 4/4] power: reset: syscon-reboot: Unregister the restart handler on removal
Date: Sun, 29 Nov 2026 17:47:44 +0800
Message-Id: <20261129094744.1691778-5-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa226b420f603a2kunm4cd5e46d3ff287
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSx8eVkkaGEMeSR9DSx0fH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=AeoFdG35d5lwPqH6I0HdfsvDaiSXjzSyctpUNKaAqyCLAovm4vpfK9st/ufKECMPK1HgFDCfSzpY8mJkrzEzZtlE070toxjxKDB3CsFipbyjVZUeoSTHhZVT6Dgy/twpsRAF8Vvr2pkbEeigVLh9NpxEhztrjixtGwdWajIksgg=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=i1pa7T7n6EIRCYZFmLUwx1xfLJBlsrOy+M8dtsNl7rE=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

The restart notifier remains registered after devres releases its
driver data. Arrange for the device to unregister the notifier
before that storage goes away.

This issue was found by our static analysis tool under development.

Fixes: 09fb07bcaf52 ("power: reset: Add generic SYSCON register mapped reset")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/power/reset/syscon-reboot.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/power/reset/syscon-reboot.c b/drivers/power/reset/syscon-reboot.c
index 3b0a20a2729f..9eae99ad2b2a 100644
--- a/drivers/power/reset/syscon-reboot.c
+++ b/drivers/power/reset/syscon-reboot.c
@@ -63,6 +63,11 @@ static int syscon_restart_handle(struct notifier_block *this,
 	return NOTIFY_DONE;
 }
 
+static void syscon_reboot_unregister(void *data)
+{
+	unregister_restart_handler(data);
+}
+
 static int syscon_reboot_probe(struct platform_device *pdev)
 {
 	struct syscon_reboot_context *ctx;
@@ -117,9 +122,10 @@ static int syscon_reboot_probe(struct platform_device *pdev)
 	ctx->restart_handler.priority = priority;
 	err = register_restart_handler(&ctx->restart_handler);
 	if (err)
-		dev_err(dev, "can't register restart notifier (err=%d)\n", err);
+		return dev_err_probe(dev, err, "cannot register restart notifier\n");
 
-	return err;
+	return devm_add_action_or_reset(dev, syscon_reboot_unregister,
+					&ctx->restart_handler);
 }
 
 static const struct reboot_data gs101_reboot_data = {

-- 
2.43.0

