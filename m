Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067713;
	b=IHuBn71wgB+EqRgiBiHx3C43QACpr895O/OJLkIhw6yKgL4rALdrCTPqpRJJymWWW/Is
	 OTYa9przqS56AlFgGZyZINy+Jy0XVXvcii16dh8V6QqSX2bZT4lkdLyKwrP9rbTNspSTV
	 mIXAazxAOjtJB0Kir3OUzrbG4Xc53Dh2kmB+6GoP2iQ1YVfgsJyZpCncGwSawpylLBs0C
	 xj9UXZ3xIe067xtTGLtfPHHpxWjcL/6sekwcnp7mZc3h4NgcLjA021MnncbposrxURcxs
	 Kx+Zzqwzo9D/nSu5AB0veDF7VFe0y8OVAiamXc5ereCCV1IDXPdpDluThrF/pXoO7Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067713;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=VoTh18URVLcjeG6ggO1hnMLmjc20G+l8k2Ir0Ljs+Jo=;
	b=Xq6P1VJCxk8Pz2jh9FE8Psd7lWiwDDNhRrXqfsJCMHDIIU7OCCqaD9j9tU+HrRaZzSvd
	 7t3HE+zbb53GK7HbHd56fFCQrk8Q6lZnyzXsAgQ+NGk4TJgnrsnQw7pnYl32TPhETgKZy
	 X8ggWAoBpTcyMFHkfkf0lQalQbk4plaudpMOhJkgETjnc4d7QzK3VF/PzpdQ8Hr97D+JR
	 vlNvTPkCouc1S38W4wXkb7fdo3kJauZkezrsb4VqvZ27kdpKtiAfGNFgmTW28+tdkBk2i
	 IeBd3RDYciEAEVxm7Mo596fh3zDvHqrgj2xqeMDxv56MiwJYmRt0aIis0NRUG6KxE1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=azN9tLAF;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F35A7606A327;
	Sat, 12 Dec 2026 09:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F35A7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=azN9tLAF
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad91da3;
	Sat, 12 Dec 2026 17:28:28 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Sebastian Reichel <sre@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] power: supply: ds2760: disable work before destroying its wq
Date: Sat, 12 Dec 2026 17:28:26 +0800
Message-Id: <20261212092826.2752938-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26995185103a1kunm8f25714c1110b3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZS0xNVkMeGUgaQ0hIHR8dSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=azN9tLAFJgls3qZqaQMeVOqcsRbwjdj/WQAKhYi9OyY5jr1vQ8dKxzGCstTeeDnniepwDcZdgnMKg1flpFT2uDqD0l16nMH2z/siDt5VGbqzcfS2jZVJtK9hlVA2gvJCLYcbA41CihX9M4ofHZbBRd1jP5IaEV3/NJiK6So1Wzs=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=VoTh18URVLcjeG6ggO1hnMLmjc20G+l8k2Ir0Ljs+Jo=;
	h=date:mime-version:subject:message-id:from;

w1_ds2760_remove_slave() cancels di->monitor_work and destroys
di->monitor_wqueue (drivers/power/supply/ds2760_battery.c:727-728) while the
power supply registered by devm_power_supply_register() (ds2760_battery.c:695)
is still registered.  It is unregistered later from devres_release_all(),
after device_unregister(&sl->dev) (drivers/w1/w1.c:807-808).  Until
power_supply_unregister() sets psy->removing (power_supply_core.c:1959),
power_supply_external_power_changed() can still call
ds2760_battery_external_power_changed(), which runs
mod_delayed_work(di->monitor_wqueue, &di->monitor_work, HZ/10)
(ds2760_battery.c:487).  destroy_workqueue() frees the workqueue through RCU,
so the delayed timer armed inside that window fires on a freed workqueue and
__queue_work() dereferences it.  The callback has to arrive between
destroy_workqueue() and psy->removing = true, so the window is short.

The KASAN report below was captured on 7.4-rc6 (292ac9b693fa) with the
unmodified ds2760_battery module, and the same report reproduces on current
mainline (07aa4b02beee).

Replace cancel_delayed_work_sync() with disable_delayed_work_sync() before
destroy_workqueue().  disable_delayed_work_sync() disables, cancels and
drains the work item: once the disable count is set, later mod_delayed_work()
calls from ds2760_battery_external_power_changed() are dropped by the
workqueue core, including one that races with the removal.  The monitor work
is only queued from that callback, from the tail of ds2760_battery_work() and
from the PM notifier, which is unregistered just above, so no path can queue
it after the disable.  destroy_workqueue() stays where it is and cannot be
reached by a work item any more.  disable_delayed_work_sync() is already
declared in include/linux/workqueue.h and exported by kernel/workqueue.c, so
the change is self-contained.

Fixes: fe0e3153acfe ("[BATTERY] 1-Wire ds2760 chip battery driver")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
(07aa4b02beee) with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y and
kasan_multi_shot=1.  A stub w1 master registers a ds2760 slave, and a helper
calls power_supply_external_power_changed() for it while the slave is being
removed; a sleeping release action on the slave device's devres list keeps
the teardown window open.  Without this patch the report below appears in
3/3 runs on 7.4-rc6 and in 1/1 run on mainline.  With this patch it does not
appear, and the helper is seen entering the window before it closes.
A reproducer is available privately on request.

[    8.268846] workqueue: cannot queue ds2760_battery_work [ds2760_battery] on wq ds2760-battery.0
[   10.706725] BUG: KASAN: slab-use-after-free in __queue_work+0x91/0xaa0
[   10.706748] Read of size 4 at addr ffff88800be8f1c0 by task swapper/1/0
[   10.706973]  __queue_work+0x91/0xaa0
[   10.707071]  ? __pfx_delayed_work_timer_fn+0x10/0x10
[   10.707085]  call_timer_fn+0x120/0x3a0
[   10.707179]  __run_timers+0x30f/0x560
[   10.707981] Allocated by task 73:
[   10.708036]  __alloc_workqueue+0x78/0xb40
[   10.708061]  w1_ds2760_add_slave+0x43d/0x5c0 [ds2760_battery]
[   10.708218] Freed by task 0:
[   10.708270]  kfree+0x31f/0x500
[   10.708281]  rcu_core+0x3f8/0xdc0

 drivers/power/supply/ds2760_battery.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
diff --git a/drivers/power/supply/ds2760_battery.c b/drivers/power/supply/ds2760_battery.c
--- a/drivers/power/supply/ds2760_battery.c
+++ b/drivers/power/supply/ds2760_battery.c
@@ -724,7 +724,7 @@
 	struct ds2760_device_info *di = sl->family_data;
 
 	unregister_pm_notifier(&di->pm_notifier);
-	cancel_delayed_work_sync(&di->monitor_work);
+	disable_delayed_work_sync(&di->monitor_work);
 	destroy_workqueue(di->monitor_wqueue);
 }
 

-- 
2.43.0
