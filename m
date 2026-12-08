Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732653;
	b=KFbr0fItr2UqoPzFul60yquqT0NIuigt0Z7WRnan02ULCJbloZuOy5ixNysp4tb3LJEa
	 5qcHKHYSa2g1/MwGRipLsNP6ft7l4XMm9iThWtWd/fi6fEGipch32s9x6eLsuttFTEqb/
	 cuQJcFK3X9J7B+wiS2hiKvoCm5HohSi8zq5NpHDPXUlLSZvfIBYFMC/JSEZrP7qwDNECU
	 yi8f3LZNGhsDIxQUalvU3BpbAhYeL66QhVbuOYi7o2UueRtebHEzAXK8DqFr6MB2yKR7G
	 IFqHnsfQZWvA3NIOvUZ6z1PrbMFwA3qTGaTq9vSNzzsDQVA8nCU8THN3YerNiD9tC4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732653;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=wLUE73Ks+kqAlxf9g+loHXYn18knYD6pQFrfId/g3jU=;
	b=jWSjGTX5+21VfagqMgqeowV3JYyxm/hEWYpkUQR7z3HS60mvQLapKonBQOjFYxvmySto
	 2yRnux7LJ+51XNOEY0BZ6f/pl+QQoDIPaRBPFwoip2L4EVqAeKyICTBFRPtBbIOq/XGrA
	 Do2CMctVPVrCz5o1MzFoOYahMO2sVqSG4KGiBsJ+L7LgjgFeOYy6LkMnXile6XF+RQ3OO
	 NiUJAMACqSfoDe70z0f2/sS3J5/z1agNmsQWB4Me20G+na9rcxVsdoVwRGQAReYlz10QO
	 guB44j9p8Zoj8zTLb6Hp/iHFlIoqEB17FWfDc9F6jx92f88rPVwCoSTxvHIAmUYzptw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TzUYOA5u;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF50606A680;
	Tue,  8 Dec 2026 12:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CF50606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TzUYOA5u
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7029ed372;
	Tue, 8 Dec 2026 20:24:07 +0800 (GMT+08:00)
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
Subject: [PATCH] power: supply: sc27xx_fuel_gauge: gate properties on hw init
Message-Id: <5DE2EE5C-3243-40BD-B9E5-029BD092730D@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:23:56 +0800
Cc: Orson Zhai <orsonzhai@gmail.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 Chunyan Zhang <zhang.lyra@gmail.com>,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Sebastian Reichel <sre@kernel.org>,
 linux-pm@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa2559c775e03a1kunm75e8e7f7164815
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSh9OVkhKQ01DTklJSRhNTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=TzUYOA5uasf660rX5e0xb2zIX1GFwDcPrj6wNrZxfybs05/GcEnwe69xOWFliKFEHE2CWzlNnzlVHBLOb6NUQsP7yAHEQZQO7TUURVrdZHx2tQnuG4Cr+7GtDW7nCRq0xhNwJdBclpATwdPWXlEh7BxQ4FSwTUFa5qxLZHMvbc0=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=wLUE73Ks+kqAlxf9g+loHXYn18knYD6pQFrfId/g3jU=;
	h=date:mime-version:subject:message-id:from;

sc27xx_fgu_probe() registers the power supply before it initializes the
hardware: devm_power_supply_register() is at
drivers/power/supply/sc27xx_fuel_gauge.c:1207 and sc27xx_fgu_hw_init()
at :1214 (master 292ac9b693fa).  hw_init() is what fills the calibration
data the properties are computed from: cur_1000ma_adc is assigned only
by sc27xx_fgu_calibration() (:984, called from hw_init at :1044),
total_cap at :1004 and cap_table at :1017.  Until then these fields
still hold the zeroes of the devm_kzalloc_obj() at :1147.

Once devm_power_supply_register() has returned, /sys/class/power_supply/
sc27xx-fgu is live and a read of an attribute runs the driver's
callback: __power_supply_register() increments psy->use_cnt before it
returns (drivers/power/supply/power_supply_core.c:1852), so the -EAGAIN
guard in __power_supply_get_property() (:1394) passes.  Reading capacity
calls sc27xx_fgu_get_property()
(drivers/power/supply/sc27xx_fuel_gauge.c:573);
POWER_SUPPLY_PROP_CAPACITY (:616) calls sc27xx_fgu_get_capacity()
(:423), get_capacity() converts the coulomb counter delta with
sc27xx_fgu_adc_to_current() at :439, and at :139 that divides by
data->cur_1000ma_adc.  Nothing on the path checks the divisor for zero.

Trace from a v7.3 KASAN test kernel with an unmodified sc27xx_fuel_gauge
module.  The read came from a second CPU while the probe thread was held
for 1.5 s right after devm_power_supply_register() by a kretprobe test
module:

 Oops: divide error: 0000 [#1] SMP KASAN NOPTI
 CPU: 1 UID: 0 PID: 87 Comm: cat Tainted: G           O        7.3.0 #1 =
PREEMPT(lazy)
 RIP: 0010:sc27xx_fgu_get_capacity+0x109/0x1e0 [sc27xx_fuel_gauge]
 Call Trace:
  <TASK>
  sc27xx_fgu_get_property+0x464/0x570 [sc27xx_fuel_gauge]
  power_supply_format_property+0x165/0x520
  dev_attr_show+0x3b/0x90
  sysfs_kf_seq_show+0x129/0x1b0
  seq_read_iter+0x2a3/0x7d0
  copy_splice_read+0x2e5/0x590
  do_splice_direct+0xe8/0x160
  do_sendfile+0x5a2/0x670
  __x64_sys_sendfile64+0x142/0x160
  do_syscall_64+0x116/0x5f0
  entry_SYSCALL_64_after_hwframe+0x77/0x7f
  </TASK>

+0x109 is the idiv of DIV_S64_ROUND_CLOSEST() at :139, with the divisor
register holding 0.  On a kernel without KASAN the same integer division
by zero raises the divide error and the reading task is killed by the
Oops.

The registration cannot simply move below the init: sc27xx_fgu_hw_init()
reads power_supply_get_battery_info(data->battery) (:998), which needs
the registered supply.  Add a bool initialized to struct
sc27xx_fgu_data, set it under data->lock once sc27xx_fgu_hw_init() has
succeeded, and have sc27xx_fgu_get_property() return -ENODEV for every
property until then; readers hold the same mutex (:581), so the store is
ordered against them.  The flag is only set after hw_init() succeeded,
and everything after it in the probe is devm-managed, so the failure
paths need no change.

Fixes: 195ca1703784 ("power: supply: Add Spreadtrum SC27XX fuel gauge =
unit driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/power/supply/sc27xx_fuel_gauge.c | 10 ++++++++++
 1 file changed, 10 insertions(+), 0 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
sc27xx_fuel_gauge module built from an unmodified v7.3 source: a read of
/sys/class/power_supply/sc27xx-fgu/capacity from a second CPU while the
probe thread was held for 1.5 s right after devm_power_supply_register()
by a kretprobe test module produced the report above in 3/3 runs.  With
this patch applied the same test gave no Oops in 1/1 run; the
negative-control module was built from an earlier copy of this patch
whose only difference is one explanatory comment.  checkpatch --strict
is clean.  The probe order is the same on master 292ac9b693fa, where the
patch applies.

A reproducer is available privately on request.

diff --git a/drivers/power/supply/sc27xx_fuel_gauge.c =
b/drivers/power/supply/sc27xx_fuel_gauge.c
index 0999fc5bc662..c64bef1d103d 100644
--- a/drivers/power/supply/sc27xx_fuel_gauge.c
+++ b/drivers/power/supply/sc27xx_fuel_gauge.c
@@ -119,6 +119,7 @@ struct sc27xx_fgu_data {
 	int calib_resist;
 	struct power_supply_battery_ocv_table *cap_table;
 	struct power_supply_resistance_temp_table *resist_table;
+	bool initialized;
 };
=20
 static int sc27xx_fgu_cap_to_clbcnt(struct sc27xx_fgu_data *data, int =
capacity);
@@ -580,6 +581,11 @@ static int sc27xx_fgu_get_property(struct =
power_supply
=20
 	mutex_lock(&data->lock);
=20
+	if (!data->initialized) {
+		ret =3D -ENODEV;
+		goto error;
+	}
+
 	switch (psp) {
 	case POWER_SUPPLY_PROP_STATUS:
 		ret =3D sc27xx_fgu_get_status(data, &value);
@@ -1217,6 +1223,10 @@ static int sc27xx_fgu_probe(struct =
platform_device
 		return ret;
 	}
=20
+	mutex_lock(&data->lock);
+	data->initialized =3D true;
+	mutex_unlock(&data->lock);
+
 	ret =3D devm_add_action_or_reset(dev, sc27xx_fgu_disable, data);
 	if (ret) {
 		dev_err(dev, "failed to add fgu disable action\n");

