Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665767;
	b=uLpmPcVuuk4yFrnY2tp+jluX4k8XhILay3ZL6LFaaRsfmGJgfYFUdWb2AAhsHLdBO/XS
	 jf1GaEPyYCiulS6uX+V/EH0YVcUV8ztB0xByaRjaXxlb1lK3ObyBadLlZxChEVux5Gmn/
	 7X7RUUcVZfz+0VAaOJQWiiZAaHdhh+p2tc9MYk9Gqk3i3vMUdKu6aQXvSbiZPYxAX48Pj
	 FLf44o7VbP/lQ3Ya7wFYnuB45N96pnHQ0pRngIRaE/X+A7p9l9phDNHXBGVf2/R4Ub8Sm
	 ANq+8xgmEFe7F/jadaEGOpNi/wRNlZcju4gXvCamsTXDlxRXQcxPqWdJP2/knxYWLig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665767;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=w2eIdSrCycVDWsniDUAgfCnZ90MMQG8HV77/1Bf2Lgw=;
	b=bQA7OOCm3O7AfiUsXvb5PjWErKQR2F5x8YIWjtY+lXvTaGFAcZ0nUQyBjSp4i2U1Mw7N
	 l5swdhAWO4TLwZiMANLrFXbkIZcjUbduqpVkUV62MOa8PkC+IPeJC1Cqzl8G+PYUzqbwM
	 zjbga95Hif4SZg8+479rQjzD+En8SC8Jc2x+30pkmCuJnLIy0aNUndpBLJbVsu+wnuMVP
	 rCOLx6+Grp5q15SfrlrpEQBicnipwRhCFB1QFdR8omvnYI2fhQRWsXVqWpNuRHJ31qNok
	 pg82lJ04zWZjKpN1trLyCJaeeuTypy+1Hjg756H5JszdADfgVURQXkCyw/8BfuD715A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=h78FwWD5;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FCF0606A31D;
	Mon,  7 Dec 2026 17:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FCF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=h78FwWD5
Received: from smtpclient.apple (unknown [219.143.180.254])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7008ffa5f;
	Tue, 8 Dec 2026 01:49:20 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] power: supply: ds2760_battery: init monitor work before 
 registering
Message-Id: <5384F193-5A90-4F10-AAD2-D119D3E80C9A@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 01:49:10 +0800
Cc: linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: linux-pm@vger.kernel.org,
 Sebastian Reichel <sre@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa2519fdbe203a1kunm44fc6887123b78
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHUsYVh5DQkhCT0pOS0xOTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSkJVSk9IVUpDS1VJTk9ZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=h78FwWD5rmtyV8CybWt5O6ogUZuA0pNVDP3kJ3cHmFzlRScrdm1kma93C8Wx2E4iiMH5rvcM2pjwh2p4CblXXWnevjtxiLycPTVPZIKumBe4Ej8GguHLBgiLzv0d8waRl52yAxvCzFiBA2+8YWZwqS/UKvoVJRq9VS4MTXOYyCI=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=w2eIdSrCycVDWsniDUAgfCnZ90MMQG8HV77/1Bf2Lgw=;
	h=date:mime-version:subject:message-id:from;

w1_ds2760_add_slave() registers the battery with
devm_power_supply_register() before it calls INIT_DELAYED_WORK() on
di->monitor_work and assigns di->monitor_wqueue.  Once
__power_supply_register() has incremented use_cnt,
ds2760_battery_external_power_changed() is reachable: a
power_supply_changed() on a supply that the battery is declared to be
supplied by runs it on the system workqueue, and it calls
mod_delayed_work(di->monitor_wqueue, &di->monitor_work, HZ/10).

If that happens before INIT_DELAYED_WORK(), __queue_delayed_work()
warns twice and the timer is dropped because it has no function yet,
so the notification is lost.  If it happens after INIT_DELAYED_WORK()
but before di->monitor_wqueue is assigned, the timer is armed with
dwork->wq =3D=3D NULL and, HZ/10 later, expires into __queue_work(),
which dereferences it:

 BUG: kernel NULL pointer dereference, address: 00000000000001c0
 RIP: 0010:__queue_work+0x96/0x970
 Call Trace:
  <IRQ>
  call_timer_fn+0x125/0x3b0
  __run_timers+0x30f/0x560
  run_timer_softirq+0xa7/0x120
  handle_softirqs+0xf8/0x570
  </IRQ>
 Kernel panic - not syncing: Fatal exception in interrupt

The window is short, but it is open on every attach of the battery:
whenever a w1 bus search finds it and whenever this module is loaded
for an already attached battery.

Set up the delayed work and allocate the workqueue before registering
the power supply, so that the callback always finds both in place.
The error paths are unchanged.  If the registration fails, the
workqueue is released by w1_ds2760_remove_slave(), which the w1 core
calls when the slave is detached, whatever add_slave() returned.

Fixes: fe0e3153acfe ("[BATTERY] 1-Wire ds2760 chip battery driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on v7.3 in QEMU (2 CPUs, KASAN, lockdep, DEBUG_OBJECTS_TIMERS)
with an out-of-tree w1 bus master stub that presents one DS2760 and a
charger power supply whose supplied_to names the battery.  The probe
thread was held with a kretprobe while power_supply_changed() was
called on the charger from the other CPU:

 held after devm_power_supply_register():  WARNING at
   kernel/workqueue.c:2606 and :2608 before the patch (4/4 with an
   8 s hold, 2/2 with 80 ms); none after (4/4, 80 ms hold)
 held after alloc_workqueue_noprof():  NULL deref and panic before
   the patch (4/4); none after (4/4)

With an 8 s hold after devm_power_supply_register() the patched
driver oopses in ds2760_battery_work() instead: the hold also stops
the probe thread before the store to di->bat, and the monitor work,
which runs HZ/10 later, then finds di->bat =3D=3D NULL.  A notification
after the probe has finished is harmless with or without the patch.
On master the patch was only applied and checked with checkpatch.

A reproducer is available privately on request.

The conversion to devm-managed resources posted in August
(Message-ID: 20260813004113.29943-1-skunkolee@gmail.com) keeps the
registration ahead of the delayed work and workqueue setup, so this
ordering is not changed there; the two patches touch the same lines.

On the unmodified driver at v7.4-rc6 (292ac9b693fa) the bug still
reproduces: 6 of 9 QEMU runs hit the target signature (WARNING at
kernel/workqueue.c:2715 in __queue_delayed_work), using the in-tree
ds2760_battery.ko from that master tree unchanged.
---
 drivers/power/supply/ds2760_battery.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/power/supply/ds2760_battery.c =
b/drivers/power/supply/ds2760_battery.c
index 49184fce26ea..1c5a2bba4846 100644
--- a/drivers/power/supply/ds2760_battery.c
+++ b/drivers/power/supply/ds2760_battery.c
@@ -692,6 +692,13 @@ static int w1_ds2760_add_slave(struct w1_slave *sl)
 	if (current_accum)
 		ds2760_battery_set_current_accum(di, current_accum);
=20
+	INIT_DELAYED_WORK(&di->monitor_work, ds2760_battery_work);
+	di->monitor_wqueue =3D alloc_ordered_workqueue(name, =
WQ_MEM_RECLAIM);
+	if (!di->monitor_wqueue) {
+		retval =3D -ESRCH;
+		goto workqueue_failed;
+	}
+
 	di->bat =3D devm_power_supply_register(dev, &di->bat_desc, =
&psy_cfg);
 	if (IS_ERR(di->bat)) {
 		dev_err(di->dev, "failed to register battery\n");
@@ -699,12 +706,6 @@ static int w1_ds2760_add_slave(struct w1_slave *sl)
 		goto batt_failed;
 	}
=20
-	INIT_DELAYED_WORK(&di->monitor_work, ds2760_battery_work);
-	di->monitor_wqueue =3D alloc_ordered_workqueue(name, =
WQ_MEM_RECLAIM);
-	if (!di->monitor_wqueue) {
-		retval =3D -ESRCH;
-		goto workqueue_failed;
-	}
 	queue_delayed_work(di->monitor_wqueue, &di->monitor_work, HZ * =
1);
=20
 	di->pm_notifier.notifier_call =3D ds2760_pm_notifier;
--=20
2.43.0

