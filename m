Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945670;
	b=knIYXrhlKwjzwKYp6JzTK9xfKN15d7RG2m/s32Vek/Kn6xCPyVlSlqnmpIbentkFjW1w
	 S3JZxJP+UwTtaLgOV36tDXi4co0yMABlfqkRmuTTeW+NhTdgCGRWY0UC/T5xfPAJqxTWR
	 z5QUn0/uDAjwNE8xeCYLk5iSH1bkqNeA0KCVFwB73J7SUUMVZm7GBJevry/hGYmgM8iHl
	 w27uCoCaAOhtvS8j+sfP278vkXDe8tmaHodCyEx5pEaM/JmrEjkWamv+Mz5p+zBC+G3kr
	 8/+RlRW08HdJS/iFicvA+Zkw6IWZeNTflRTQfZhnrlBlbs2Za7Gd579lB/qC/El9TSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945670;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=SxZeURQu+ZrVxkkYBfsZTszEBK5elqmkGaGW8Mw0K54=;
	b=ygLuKj70JdzRE/zQNTw/Ra3Kml3Fxq+BPHgyDr2bkq3+skMhoO82qdvpeAL+2TYaR2vX
	 3i8iZdVwYCfSuAm0FB9EmFd142RB8/PnlJ2WTImgBzGCGSrW9+JumiacQSeR69XERydDu
	 GQa77651FQH7LFkXFdgaIoJCIw8aYBteXoQWZRwmTtuefZw/d7rx+2e9YOlssYdIr1R5F
	 i2CC+XmnXZtS+XqlnuoalHDkesqgdeCr8EeJpyoqXS27nNu3H8D4oEMAmbOHttT3vEnCT
	 AvW++nPbUl4EHOCE0ExVu6oaOx4q5z/Lmo3g7KkLzZlhbYX/KT7ssgF43VX7R9oGxag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=aDMcL31v;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F174606A327
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 09:47:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F174606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=aDMcL31v
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566121f9a;
	Sun, 29 Nov 2026 17:47:46 +0800 (GMT+08:00)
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
Subject: [PATCH 1/4] power: reset: ep93xx: Unregister the restart handler on removal
Date: Sun, 29 Nov 2026 17:47:41 +0800
Message-Id: <20261129094744.1691778-2-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa226b4163603a2kunm4cd5e46d3ff27c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHxodVhoaGU1MTB9NSxgeSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=aDMcL31vDr1zDEgvFdTREAJ+C/0I0egqaiFbPsUpz1XzCJ6sSH+rmJk76v1hMrvJizcLFRAysIl/MEUI9SvSZ9U3R+wCIp0wxZNaoAPKuZwAZ3YTlQ32zAIc7t0hT21pSV9SjetqgOvyKiVNlGnQrdWrhi2+RGpoQCGyfp5jFJY=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=SxZeURQu+ZrVxkkYBfsZTszEBK5elqmkGaGW8Mw0K54=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

The restart notifier remains registered after devres releases its
driver data. Arrange for the device to unregister the notifier
before that storage goes away.

This issue was found by our static analysis tool under development.

Fixes: 9fa7cdb4368f ("power: reset: Add a driver for the ep93xx reset")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/power/reset/ep93xx-restart.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/power/reset/ep93xx-restart.c b/drivers/power/reset/ep93xx-restart.c
index 46415a3071e7..a65c84e4e5a7 100644
--- a/drivers/power/reset/ep93xx-restart.c
+++ b/drivers/power/reset/ep93xx-restart.c
@@ -41,6 +41,11 @@ static int ep93xx_restart_handle(struct notifier_block *this,
 	return NOTIFY_DONE;
 }
 
+static void ep93xx_reboot_unregister(void *data)
+{
+	unregister_restart_handler(data);
+}
+
 static int ep93xx_reboot_probe(struct auxiliary_device *adev,
 			       const struct auxiliary_device_id *id)
 {
@@ -65,7 +70,8 @@ static int ep93xx_reboot_probe(struct auxiliary_device *adev,
 	if (err)
 		return dev_err_probe(dev, err, "can't register restart notifier\n");
 
-	return 0;
+	return devm_add_action_or_reset(dev, ep93xx_reboot_unregister,
+					&priv->restart_handler);
 }
 
 static const struct auxiliary_device_id ep93xx_reboot_ids[] = {

-- 
2.43.0

