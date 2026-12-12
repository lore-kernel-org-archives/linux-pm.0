Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067911;
	b=tVV38MYeH48awQB/Y42Q+wy6ucuFbTo+kbMYwGJVFW9PeJxwmd1BG3XjysI2O8c0/a61
	 ZK8v3Gs7xu4Bwo7y+YbKHbSqTaOR+nAV68fDpIsl/W8LWkLbrg3YapXidLm6mKpdtl5MH
	 JERlsC7SvorZcHVoK/ypUw8ci89sbhyseiurPhVH+HWE/xnvTrmxwV35q4Tnnjtz48kfm
	 aPAr53pLUOwT22B1efXQcQWaSOpB/93FVk3NsvQ+Sqx0yw3KT4kHxpJjPsNlEKId7FBpi
	 yFQNID9N/k5YsK2MX7hRJ5bqOBhCtaLB/SAs+WkGr2BC0pDbRofvbKr5GcFk36f5t2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067911;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=MQwZa8qAscgVqEYDRFgVbt3COGR/b4qx4qLllaNAw9Q=;
	b=nE1kG0ipUkD/XNeEg0fmuqqn41xqhIKMo1SpnYnaDopO3mB5SoZktGsQhEJiN1efXay4
	 hPE8aOCDtHZEGxgiwTfcZ7rzIztevo1vf1noWjEj9Rtsw7Ef78EpSyS7UHqPJLYXDjwKZ
	 OLFLXnzE/PnENyS13LBmuFeWaRVyBM2cSlH/KmsRWXgdrWf/mWW/i7k5B73sGBPeT0BwV
	 qfAmpm/iuBorUecz82hBhFu+QRvS8KiXIxDjpM9lKmQXOPZcfzCdPxqLdZB8O3hdBbnq1
	 wixJCOHj6VAiq8g+SxWsPuhr3/omUt98ocjZuJfAibRHKKNzC5nUCZxGXE0tISskKIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=gI8kGiqM;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5886606A330;
	Sat, 12 Dec 2026 09:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5886606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=gI8kGiqM
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad99ffd;
	Sat, 12 Dec 2026 17:31:47 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Sebastian Reichel <sre@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] power: supply: charger-manager: unregister before destroying wq
Date: Sat, 12 Dec 2026 17:31:46 +0800
Message-Id: <20261212093146.2754757-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2699820d403a1kunm83142ad811137c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCQh9JVh0fT0hMQh9KSx8aQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=gI8kGiqMWI6AMdEF4WdO7M5fGFdLJw7E29em4Fi8RCohHDqpyLRFC/2QhNsbTrLEypUBBBsMsIcYYzxyHg3fld+FJ6K9wk4LeqtGdAkTWM+oyAaswnLTn5uBa/f5asOQ65giZug9lSGvefb0DiLs2tbBzADh5fD+R/TY7Ax3aNM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=MQwZa8qAscgVqEYDRFgVbt3COGR/b4qx4qLllaNAw9Q=;
	h=date:mime-version:subject:message-id:from;

charger_manager_cleanup() destroys cm_wq and sets it to NULL before
platform_driver_unregister()
(drivers/power/supply/charger-manager.c:1775-1778). The platform device is
still bound at that point, and the extcon notifier of the driver is
registered with devm_extcon_register_notifier() (charger-manager.c:1006),
so it is unregistered later, from devres_release_all() during the unbind
that platform_driver_unregister() triggers. An extcon event that arrives
in that window runs charger_extcon_work(), which calls
queue_delayed_work(cm_wq, &cm_monitor_work, 0) (charger-manager.c:932-933)
with cm_wq already NULL, and __queue_work() dereferences the NULL
workqueue. The window stays open until the device is unbound and the devm
notifier is released, so a periodic extcon source such as USB cable state
changes reaches it.

The KASAN report below was captured on 7.4-rc6 (292ac9b693fa) with the
unmodified charger-manager module, and the same report reproduces on
current mainline (07aa4b02beee).

Unregister the platform driver before destroying the workqueue.
platform_driver_unregister() synchronously unbinds the bound device:
charger_manager_remove() runs, and devres_release_all() unregisters the
devm extcon notifier, so no new charger_extcon_work() can be queued once
it returns. destroy_workqueue() afterwards still drains any work that was
queued earlier. This order also removes a secondary problem:
charger_manager_remove() calls cancel_work_sync(&setup_polling) and
cancel_delayed_work_sync(&cm_monitor_work) on an already destroyed
workqueue with the old order. Only the two existing statements are
reordered.

Fixes: d829dc75bafb ("charger-manager: Poll battery health in normal state")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
(07aa4b02beee) with CONFIG_KASAN=y, CONFIG_KASAN_OUTLINE=y,
CONFIG_DEBUG_SHIRQ=y and a stub platform environment (fake regulator,
power supplies and extcon provider) for the unmodified driver. A helper
toggles the extcon cable state while the bound device is being unbound by
rmmod, and a sleeping devres action keeps the teardown path open. Without
this patch the report below appears in 3/3 runs on 7.4-rc6 and in 1/1 run
on mainline. With this patch it does not appear in 2/2 runs, while the
same helper is seen entering the window. A reproducer is available
privately on request.

[    8.723822] BUG: KASAN: null-ptr-deref in __queue_work+0x91/0xaa0
[    8.723840] Read of size 4 at addr 00000000000001c0 by task kworker/1:2/33
[    8.723860] Workqueue: events charger_extcon_work [charger_manager]
[    8.723900]  __queue_work+0x91/0xaa0
[    8.723923]  queue_delayed_work_on+0x7b/0x90
[    8.723951]  ? __pfx_charger_extcon_work+0x10/0x10 [charger_manager]
[    8.724018] BUG: kernel NULL pointer dereference, address: 00000000000001c0
[    8.747015] RIP: 0010:__queue_work+0x91/0xaa0
[    8.749513] RBX: 0000000000000000

 drivers/power/supply/charger-manager.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
diff --git a/drivers/power/supply/charger-manager.c b/drivers/power/supply/charger-manager.c
--- a/drivers/power/supply/charger-manager.c
+++ b/drivers/power/supply/charger-manager.c
@@ -1772,10 +1772,10 @@
 
 static void __exit charger_manager_cleanup(void)
 {
+	platform_driver_unregister(&charger_manager_driver);
+
 	destroy_workqueue(cm_wq);
 	cm_wq = NULL;
-
-	platform_driver_unregister(&charger_manager_driver);
 }
 module_exit(charger_manager_cleanup);
 
-- 
2.43.0
