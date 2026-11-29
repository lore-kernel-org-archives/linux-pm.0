Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937339;
	b=DkUDRctBQ+aKTK2yi8IoIFHFJB5I2gfONyzPbej9t2SmvfOGQzC17qEVGVIKJuC5m2F5
	 k9t8PgVXN4yv8yEbk4wN3pMCXIHka+rFWuq2597v6EGBWQUaB6un0hsZx6wfCwm5j8Y/S
	 wbQlt6lrmt3kDKgFL5YLqRsRsAru/bfEWnCNDpmkIOZsTam/ZbnV913grmn1Qjn7N3CSb
	 AVhNVABarUnNz/I/jVk/6j0MfeCjHZO/g1vd8U3/jCgH4LuVrwGa199Uwk0mVnI14k2DR
	 RrnDl1W4xpEbCb+XoszSTLfupuUicsw8geBTxLFigMTvQ4J2WT6MohCwRfCGtE8Ki3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937339;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TBX46Jh0jARSaaF26l1UwZ3S9jvr6rlIqSkU5eQUV0I=;
	b=IDd90wt/QwJp9Vpizwvsc2g1Qw4bHvi200hmUj1VXTxtxD8JxB1qHFUdihko17Gpx3Qq
	 qrXyAx7rWo8vGh+OFS/ebfZ9oTUrLWd1x7PWSaD6RiXifABAhPLDEZ7dZIOo14z02eGOK
	 z/zMi5AGADCIThHmRDPVr3xELNQCRQs8c7rHTRGt9WE6ZjocCVp3a5xtZsoFtmM0EsCSD
	 SLaEp+xLfeRoLCMuxeVwqNZfUO5Ut/K7Td69Cllaf3z1Dk+TnHLGN5C5543foGtNC9v8m
	 E/xB/k8ImEVYUD/hymI6HHMsR1xRmjIEIV5AbvpfPrGekPtVFd0ShkJP+TjznzWJYag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUnS17NE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFE8606A31C
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 07:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PUnS17NE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937338;
	b=IJouE4G576ZxW6Yis8LXL0GSBNai9FXJdhDHVm3QbAwOrwNc2FyD4ZWak1EddEkLcvwN
	 NJPcUnTejq8mX677QHT5xt6Hpzl1KvsCMrw26K0Oyegj+F3hCwfN4N511j/sTEda7vbLa
	 Bmptrg48nZjXrPjx+g8SkYYRN+wYkMFFCNEJ8E8D5nwDzNO03+bTHbb51Y4cMeEf3e5Ni
	 CfY/hP7aJ6a/ZuWQLEXdYNacoUOapp2TzyjkdN2yiSerQVeB98in2/zmv+PP+xYBDh0Hg
	 xqCZ3lTE0/j8Vpp4frEAoMydVA0m+4mjCeDxAE7OdAKsQVC3wFJmWCrqgVyZvjJ5ciA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937338;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TBX46Jh0jARSaaF26l1UwZ3S9jvr6rlIqSkU5eQUV0I=;
	b=rY0UeoyH5oWuvXVr87R+t2ohPvGetOyxpPtsPiJfCJ6p6YHRGcNZCERT8odgYhpQKhXe
	 QNkNAf+aEMvTTuGN+2uFCZ6s7KTQZtM9cGKTQnHL0hXYmkNvtrkuYa65V8K7vLt2zclYu
	 r5nL3jzb1xYsecG75iE7BJkwneT/7v/JINCbsmSzq4v+4P2CmYkhd7M/0NsVEn08HWuGr
	 2BQmWasOwW/RvIHlz9+u94x+sTV4ASqkoRehFb5p1XEXXeAz8E6n6oadVNeOSXkrrkGqE
	 Kvkb4KS2kFUC4a6XvNdu4b/eb7SfJ9gM3Hnh9ju1BHf30NwJb6sWdYqhSTsHs3o8sbQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1E3531F00896;
	Sun, 29 Nov 2026 07:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937338;
	bh=TBX46Jh0jARSaaF26l1UwZ3S9jvr6rlIqSkU5eQUV0I=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=PUnS17NEWfMdJuxF+piE8ThWLOpp7hzf+TwmRO6sNXh/xl8KVUj4O5INTCFwVHlR3
	 pPyq9DMAQ9w13T/0Bnf46/j/VNvOIDt1QvaCkZecs/ZyHClKqiw3B4UgiLVBdn8UCt
	 bvvuBSrW5tg79f0LUwbVtRdlu36q4px3VQF6+E4Ona6mVAdEWLn+imdDcXhr+CY62C
	 PrTr0Lo0B0WxJrqzGw+sPp++9UVxed+l1A7rVTdQ7WH8yN2EswXjGut/TuKboN8d3K
	 A2ScYArNKV0cg+zKNvCQ2gV+uCowWGTNsdi0gcPMrpeicqwqw+5kgWQC9lvJgc0gXe
	 68bo84TzDPmMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 85A354E390;
	Sun, 29 Nov 2026 07:28:55 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:28:53 +0400
Subject: [PATCH] power: reset: ep93xx: Use
 devm_register_sys_off_handler(RESTART)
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
Message-Id: <20261129-s2p-d72-v1-1-3c6bf692bcd8@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDVph1S4iljQDsYC6SAScXfF8
 kv+9y4QCkwCVXJBoIOFlznCpAm4sZ0HUuyjATVaY7BUgqvyBSpryzYnnZHHHmK9Bur5/J7q5rf
 s3URue+dw3w9d5DE5awAAAA==
X-Change-ID: 20261129-s2p-d72-669a4e03ed2f
To: Sebastian Reichel <sre@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Nikita Shubin <nikita.shubin@maquefel.me>, Arnd Bergmann <arnd@arndb.de>
Cc: linux-pm@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937334; l=2340;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=pn7gwePhVwOIXM7SLpA6shA99QYzz22oSw3N9KPoiy0=;
 b=H5innXaQEWabp7X2pTgcjCs17FKgDLFh+o6dqcSLBB2lrywXBC4MBc3rIRkILr1lnF9cXEz22
 5z6nAr0nUGyBQISURCgV6AI6+KuTUCWKfefCZ7YZm7WRVzpfNZWM8Bw
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

The driver registers its restart handler but never unregisters it:
there is no remove callback and the notifier block lives in the
devm-allocated private data. After the auxiliary device is unbound the
freed notifier stays on the restart handler list, and the next reboot
calls into freed memory.

Use the device-managed registration, which unregisters the handler on
driver unbind. The priority stays at 128.

Fixes: 9fa7cdb4368f ("power: reset: Add a driver for the ep93xx reset")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/power/reset/ep93xx-restart.c | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/drivers/power/reset/ep93xx-restart.c b/drivers/power/reset/ep93xx-restart.c
index 46415a3071e7..eb52e509b211 100644
--- a/drivers/power/reset/ep93xx-restart.c
+++ b/drivers/power/reset/ep93xx-restart.c
@@ -22,14 +22,11 @@
 
 struct ep93xx_restart {
 	struct ep93xx_regmap_adev *aux_dev;
-	struct notifier_block restart_handler;
 };
 
-static int ep93xx_restart_handle(struct notifier_block *this,
-				 unsigned long mode, void *cmd)
+static int ep93xx_restart_handle(struct sys_off_data *data)
 {
-	struct ep93xx_restart *priv =
-		container_of(this, struct ep93xx_restart, restart_handler);
+	struct ep93xx_restart *priv = data->cb_data;
 	struct ep93xx_regmap_adev *aux = priv->aux_dev;
 
 	/* Issue the reboot */
@@ -58,12 +55,10 @@ static int ep93xx_reboot_probe(struct auxiliary_device *adev,
 
 	priv->aux_dev = rdev;
 
-	priv->restart_handler.notifier_call = ep93xx_restart_handle;
-	priv->restart_handler.priority = 128;
-
-	err = register_restart_handler(&priv->restart_handler);
+	err = devm_register_sys_off_handler(dev, SYS_OFF_MODE_RESTART, 128,
+					    ep93xx_restart_handle, priv);
 	if (err)
-		return dev_err_probe(dev, err, "can't register restart notifier\n");
+		return dev_err_probe(dev, err, "can't register restart handler\n");
 
 	return 0;
 }

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d72-669a4e03ed2f

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


