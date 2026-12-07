Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669492;
	b=WUFcz3fRTLL3j9rsCNSUf/1RR8IDriQkOJFrkDtYF61ymiZ3JjMANO86S+YOmjknM23F
	 J+6pAQgQj1/J1HS1xVLpYKw03D/vvZ4CqkbD//c6PIxWlFG2RYRkz5BagsXze0uuQRG5b
	 E0e2qn9ynR+ZLTl0LnYwHo4QRDI9JD/UOv0/4OJPscLPvQz4sEF1ZcE8suNSdJPH/71w3
	 o6sWL9C60/lB2yufOSEHmYvfaa+2/p8kFn123NcU+qL7jnsP0gglDhtm5KKdwu8Ib9qh9
	 0npAfGq7qQ/xkTjVQJoQ30Qfa6nudk9xuCN28LYhE7lNL5k/fRALfFA5e1UYzcc6N2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669492;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=/F0hrwwgnIrl8jy+pj3mfdnySTRKxvbuKocj4SCnHYI=;
	b=WcfcMy2aaxxDQeRtGmOQUJssJJau3k6XEtjvQBmTU8duD07ty7Us/5VW4IYDVwxoTrPN
	 butqqw7fXoCbW7b3wmyT6cefx3ZCbM6FwITQvcUmviTD6Vg+9V4pXWrsSYzGieyKDZvqK
	 tLa1S31n4T5tlyPbLQv8OvTd7YElfAF3Ut1UH9jC60RLtYMW6WSfhXHc7XCcp/HWy0rof
	 hrXmMNIzrDrYSpbvAOZY7qjlv12wU7fxZ9aZTzkxRy5WNPjEkbvk5Ye1QdtxgcbqwZz2a
	 J9dWCE4fJ4G5DhoCFxm5jLo8uGE8oZpv2DCd2sg1rmPczVU9m76beaI+PJ/DodhE3uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=HgUXLCTb;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7812D606A31D;
	Mon,  7 Dec 2026 18:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7812D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=HgUXLCTb
Received: from smtpclient.apple (unknown [IPV6:240e:305:1b9d:c001:b47a:e9f6:978c:2c06])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700a2ea58;
	Tue, 8 Dec 2026 02:51:27 +0800 (GMT+08:00)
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
Subject: [PATCH] power: supply: cw2015: Allocate battery info before 
 registering
Message-Id: <A8F16B4F-D0F0-4A5A-A48E-B247AD6C8BDB@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 02:51:16 +0800
Cc: linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Sebastian Reichel <sre@kernel.org>,
 Tobias Schramm <t.schramm@manjaro.org>,
 Linus Walleij <linusw@kernel.org>,
 linux-pm@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa251d8b86a03a1kunmd82a1ec8125fba
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHkMZVhlCSUJDH0JCGkhNQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJT0seQUhLTkFKGUIfQRhLS0pBGU9MGkEeQh1NQUJMQxhBSR
	hLTVlXWRYaDxIVHRRZQVlPS0hVSktJSE5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=HgUXLCTbQMpWgmb5NgsrkwDemNa7T02VG/4Ct6gUDhwwbmQ+OiRQoEs2aUNyQNLzxVGqGhR0vfTmcFTrTVZP4EnT1LqGc7sfjb/a1bh/bG4QmXpDbYpS/zDmSWhTMURWK/JGsM61vL2W1sjo+9yQiVIu89JC/wEAdXe5ZfpVqco=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=/F0hrwwgnIrl8jy+pj3mfdnySTRKxvbuKocj4SCnHYI=;
	h=date:mime-version:subject:message-id:from;

cw_bat_probe() registers the power supply before cw_bat->battery is set.
The pointer is only assigned afterwards, by =
power_supply_get_battery_info()
or by the devm_kzalloc_obj() fallback, but the sysfs attributes are =
already
readable once devm_power_supply_register() has returned, and
cw_battery_get_property() dereferences cw_bat->battery for charge_full,
charge_full_design, charge_now and current_now without a NULL check.

A read of one of these attributes that overlaps probe() oopses:

    BUG: KASAN: null-ptr-deref in cw_battery_get_property+0x236/0x300 =
[cw2015_battery]
    Read of size 4 at addr 0000000000000008 by task reader/93
    CPU: 1 UID: 1000 PID: 93 Comm: reader Not tainted 7.3.0 #1 =
PREEMPT(lazy)
    Call Trace:
     <TASK>
     cw_battery_get_property+0x236/0x300 [cw2015_battery]
     power_supply_format_property+0x165/0x520
     dev_attr_show+0x3b/0x90
     sysfs_kf_seq_show+0x129/0x1b0
     seq_read_iter+0x2a3/0x7d0
     vfs_read+0x40c/0x5b0
     ksys_read+0xc9/0x160
     do_syscall_64+0x116/0x5f0
     entry_SYSCALL_64_after_hwframe+0x77/0x7f
     </TASK>
    BUG: kernel NULL pointer dereference, address: 0000000000000008
    Oops: 0000 [#1] SMP KASAN NOPTI

The same read racing with unbind hits freed memory instead: the fallback
allocation is a devres of the parent device that is registered after the
power supply, so it is released before the power supply is unregistered =
and
its attributes are removed (KASAN: slab-use-after-free in the same
function).

Allocate the empty battery info before registering the power supply, so
that cw_bat->battery stays valid for as long as the attributes exist.  =
If
power_supply_get_battery_info() succeeds it replaces the pointer with =
the
parsed information, and the unused empty allocation is released with the
other device-managed resources.

Fixes: 25fd330370ac ("power: supply_core: Pass pointer to battery info")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on v7.3 with KASAN and lockdep (x86_64 QEMU, 2 CPUs, driver bound
to an i2c-stub device), with this change ported to that tree
(devm_kzalloc() instead of devm_kzalloc_obj()).  Before: a read of
charge_full overlapping probe() oopses in 15/15 runs on the unmodified
driver, 6 of them with no help and 9 with the probe thread held for 1 s
by an out-of-tree kretprobe test module, also as an unprivileged user; a
read racing unbind hits freed memory (3/3).  After: 40 bind/unbind =
rounds
under the same readers without any report, the attributes read as =
before,
unbind and rebind work.  No new compiler warnings on v7.3 and master,
checkpatch --strict is clean.  The unmodified driver still reproduces on
v7.4-rc6 (292ac9b693fa): 4/4 runs show the same signature (KASAN
null-ptr-deref in cw_battery_get_property+0x236/0x300 [cw2015_battery],
followed by Oops 0000); the driver module was taken unmodified from that
tree and loaded with i2c-stub, with a kprobe_widen module holding the
probe thread for 1000 ms.  A reproducer is available privately on
request.
---
 drivers/power/supply/cw2015_battery.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/power/supply/cw2015_battery.c =
b/drivers/power/supply/cw2015_battery.c
index 9fab56756dcf..bb826edac249 100644
--- a/drivers/power/supply/cw2015_battery.c
+++ b/drivers/power/supply/cw2015_battery.c
@@ -672,6 +672,17 @@ static int cw_bat_probe(struct i2c_client *client)
 	psy_cfg.drv_data =3D cw_bat;
 	psy_cfg.fwnode =3D dev_fwnode(cw_bat->dev);
=20
+	/*
+	 * Allocate an empty battery info before registering the power
+	 * supply: once it is registered, .get_property() can be called =
via
+	 * sysfs and it dereferences cw_bat->battery.  If
+	 * power_supply_get_battery_info() succeeds, it replaces the =
pointer
+	 * with the parsed information.
+	 */
+	cw_bat->battery =3D devm_kzalloc_obj(&client->dev, =
*cw_bat->battery);
+	if (!cw_bat->battery)
+		return -ENOMEM;
+
 	cw_bat->rk_bat =3D devm_power_supply_register(&client->dev,
 						    &cw2015_bat_desc,
 						    &psy_cfg);
@@ -683,15 +694,9 @@ static int cw_bat_probe(struct i2c_client *client)
 	}
=20
 	ret =3D power_supply_get_battery_info(cw_bat->rk_bat, =
&cw_bat->battery);
-	if (ret) {
-		/* Allocate an empty battery */
-		cw_bat->battery =3D devm_kzalloc_obj(&client->dev,
-						   *cw_bat->battery);
-		if (!cw_bat->battery)
-			return -ENOMEM;
+	if (ret)
 		dev_warn(cw_bat->dev,
 			 "No monitored battery, some properties will be =
missing\n");
-	}
=20
 	cw_bat->battery_workqueue =3D =
devm_alloc_ordered_workqueue(&client->dev,
 								 =
"rk_battery", 0);
--=20
2.43.0

