Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732581;
	b=Crgsl2MWiupIWTZv5wx/0xZi/wVQ8g/8PYz3ZWOj+wipmM8ni4kEvFQZ3FBrMqBanq+7
	 OC6eOtioV5VVmOdxhq5THw0cwYoxFxx9sNey8Mf24VGvuunrSrJwwABko23eIJf1HhmFL
	 cJNIpV4RY8pMR/Iwjy49AkL4tIt+e6ktG78Pw1zZVENiWvVF+o1t/bb3CjULyGCPo4Q8c
	 UnosdMmribRFqmEWyoQv0UF8HmFcw8CS317FBM0pzJ5tLDiDTd3msg/EEsNjrao3zLAmk
	 dHAfAfWcTMigEJd58dejK6rJQcSPB3qWA8Yv00dPdhNEmxs2C+lftLDhdu3Fpvk0jEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732581;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=/HWzqCPcBp2chi9SRCBC2xjAN+CPBj368yFob3WyKdI=;
	b=aGFfBkb9UzXv//cyVnoIk3JW314xWReJD+Ba/fKeA4jFgwseAzH82maIig5oSjxRx544
	 ZNuHpLZHy9sTfh9L1/094txNAgYXWqZlp9Fd2ewy7h2azgmUUBl2OE/OPgaJLJFGkGRnY
	 Jx3Xy+U+67OLWmj92xvBzfpkjHBbCoWfcvP0MbqB2RZrb03isGKiM7mmyYsxiFca60LCR
	 jysaKDSWAas6lF3lmnES8DDhDEh24WzZ8umMPXrPDK4eOBPpK5t4nWcPeNbzAzlWjSb04
	 GwXgVwC0tHZwk6GS/OUq0qZDWOnFCAzv2rPEx8Dk5rPXrPYVtktZcrJfI/p17BkKIjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=h2yMrmKG;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B30606A31D;
	Tue,  8 Dec 2026 12:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B30606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=h2yMrmKG
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7029e808e;
	Tue, 8 Dec 2026 20:22:55 +0800 (GMT+08:00)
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
Subject: [PATCH] power: supply: max77705: allocate bat_info before psy
 registration
Message-Id: <B726A1E6-1306-4B15-A508-C553539C141B@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:22:44 +0800
Cc: linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Sebastian Reichel <sre@kernel.org>,
 linux-pm@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa2559b5d0703a1kunm52fe80bb1646e2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGUJMVkNLHUoeQ0pPS04dTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=h2yMrmKGhNDaEL0EaWqoF/dBaaCV6zI7vCuLbbHA2H7q3xz853dF15Mn8qqHKlJU2rlW/Fr0BZFOzhd44nj63EF7eLF2FgqlNalZvs5T9Peyj3l/YiSrkFfXy/clkP6HSKoCTItb21L8hf/3tmzkPwrTQn7pxSYhmudBqyJIQ4s=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=/HWzqCPcBp2chi9SRCBC2xjAN+CPBj368yFob3WyKdI=;
	h=date:mime-version:subject:message-id:from;

max77705_charger_probe() registers the power supply before it looks up
the battery info: devm_power_supply_register() is at
drivers/power/supply/max77705_charger.c:639, and the
max77705_charger_initialize() call that sets chg->bat_info is at :657,
with the assignment at :499 (master 292ac9b693fa).

Once devm_power_supply_register() has returned, userspace can read the
attributes under /sys/class/power_supply/max77705-charger/ and
max77705_chg_get_property() runs with chg->bat_info still NULL.  The
POWER_SUPPLY_PROP_VOLTAGE_MAX_DESIGN case dereferences it (:416), a read
through the NULL pointer.

Trace from a v7.3 KASAN test kernel with an unmodified max77705_charger
module.  The read came from a second CPU while the probe thread was held
for 1 s right after devm_power_supply_register() by a kretprobe test
module:

 BUG: KASAN: null-ptr-deref in max77705_chg_get_property+0x2fc/0x510 =
[max77705_charger]
 Read of size 4 at addr 0000000000000010 by task cat/83
 CPU: 1 UID: 0 PID: 83 Comm: cat Tainted: G           O        7.3.0 #1 =
PREEMPT(lazy)
 Call Trace:
  <TASK>
  max77705_chg_get_property+0x2fc/0x510 [max77705_charger]
  power_supply_format_property+0x165/0x520
  dev_attr_show+0x3b/0x90
  sysfs_kf_seq_show+0x129/0x1b0
  seq_read_iter+0x2a3/0x7d0
  copy_splice_read+0x2e5/0x590
  splice_direct_to_actor+0x198/0x470
  do_splice_direct+0xe8/0x160
  do_sendfile+0x5a2/0x670
  __x64_sys_sendfile64+0x142/0x160
  do_syscall_64+0x116/0x5f0
  entry_SYSCALL_64_after_hwframe+0x77/0x7f
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000010
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0x10 is the offset of voltage_max_design_uv in struct
power_supply_battery_info.  On a kernel without KASAN the same read
faults in max77705_chg_get_property() and the reading task is killed by
the Oops.

Allocate an empty battery info and assign it to chg->bat_info before the
power supply is registered, so that a read in the window finds a zeroed
battery info instead of a NULL pointer. max77705_charger_initialize()
still overwrites it with the looked-up battery info, and if that lookup
fails the probe returns an error as before.  The allocation is
devm-managed, so the failure paths need no extra cleanup.

Fixes: a6a494c8e3ce ("power: supply: max77705: Add charger driver for =
Maxim 77705")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/power/supply/max77705_charger.c | 4 ++++
 1 file changed, 4 insertions(+), 0 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
max77705_charger module built from an unmodified v7.3 source: a read of
/sys/class/power_supply/max77705-charger/voltage_max_design from a
second CPU while the probe thread was held for 1 s right after
devm_power_supply_register() by a kretprobe test module produced the
report above in 3/3 runs.  With this patch applied the same test gave no
KASAN report or Oops in 1/1 run and the read returned normally; the
negative-control module was built from an earlier copy of this patch
whose only difference is one explanatory comment. checkpatch --strict is
clean.  The order in max77705_charger_probe() is the same on master
292ac9b693fa, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/power/supply/max77705_charger.c =
b/drivers/power/supply/max77705_charger.c
index 63b0b4f0cd21..f1cf9cad515b 100644
--- a/drivers/power/supply/max77705_charger.c
+++ b/drivers/power/supply/max77705_charger.c
@@ -636,6 +636,10 @@ static int max77705_charger_probe(struct i2c_client =
*i2c)
 	pscfg.fwnode =3D dev_fwnode(dev);
 	pscfg.drv_data =3D chg;
=20
+	chg->bat_info =3D devm_kzalloc(dev, sizeof(*chg->bat_info), =
GFP_KERNEL);
+	if (!chg->bat_info)
+		return -ENOMEM;
+
 	chg->psy_chg =3D devm_power_supply_register(dev, =
&max77705_charger_psy_desc, &pscfg);
 	if (IS_ERR(chg->psy_chg))
 		return PTR_ERR(chg->psy_chg);

