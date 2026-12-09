Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807246;
	b=LdEg+3lTIlHtbJmvkF1iOIUUuT8H+8KRoy8SojTWyeup0yFmoRk8ddvobAZ3c2dStH4l
	 /l8xx3UHg71C0p/AHchvCZe22RkH3axQYvcm1vouoTnRvgJxB5E4SJpjLU9lFkLuWpsUL
	 sqJpGsjeb3TLN3jp4eS54r8XsexjH+FTkVun9rkOZEtEbf7Mkfjf4Lai64w7kSBDJtBs9
	 bEopO6WVUp+8bkjwjCQz+1iXHseQYIUZR16iM6l2jSTRutaQybHqd9XoXBHXZDTD2wXta
	 CSeGkShpT6nbxGoMtS6M0tIez00FsNEbRk2utUPHiMP/iz3slGQVGQR8pdsmgPagQwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807246;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=uWRZ2zPTLypmDLmGcLfuPN4QcC485Gz43FU8jADMyag=;
	b=shlEKwJXpHSwKz03Lt9UgNMI3JsWH3n6HxLTY7Do3Hh6mYVERXRnwa7JcS5syy66FHjT
	 yEsg//zGW/0D6gdGk0RNZimxMgXy5owDdx4O7nDsgLlXNA8zKqOkOmyT6UoQYnCbiiZ/8
	 hdaQseX1ihxksPjZmr3SqgJBvgJj0oHx5ZahN9Bv8jwqcN1xynyn/B4+dyZEyOoSTMjqb
	 GOkW6FvGcIW/dJ0VHRLsBYXEi23RV9C7a4OAMlTDfXbFKYEPXnkj+W5m5h/b6RuRDFyjE
	 0l7keANKu3re7hvcE1gbRdErWgO03YLaDN0ka4i4/sTKe3YxizrDU4GUXL+t8rawnAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=eYBCGiaA;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB3B606A31D;
	Wed,  9 Dec 2026 09:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB3B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=eYBCGiaA
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 704a38e3a;
	Wed, 9 Dec 2026 17:07:18 +0800 (GMT+08:00)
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
Subject: [PATCH] thermal: rcar_thermal: release the IRQs before the sensors in
 ->remove()
Message-Id: <96ACCE72-CF79-4C6F-91CB-60C57EB0B3C4@stu.pku.edu.cn>
Date: Wed, 9 Dec 2026 17:07:07 +0800
Cc: linux-kernel@vger.kernel.org,
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: =?utf-8?Q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.com>,
 Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>,
 linux-renesas-soc@vger.kernel.org,
 linux-pm@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25a0ea2a103a1kunm45f4c0e43bda5
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTh9IVh8ZGkxKSB9MQkkeS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=eYBCGiaAX/Db2w4owFHP/Kw00wzdS/djJ/hdXroSWIRTn6yoyPFVMParaWpvFqKG45VbHscEKnlVw+iPQq1oKI2wujUXuBSs3lKKzkobdMdmPleU2m6O+zNAg+DRZPoF+UYwFHDMPZ1eFDekAIK7w3KSdf+hMuWKCzK3ZQ9zIuE=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=uWRZ2zPTLypmDLmGcLfuPN4QcC485Gz43FU8jADMyag=;
	h=date:mime-version:subject:message-id:from;

rcar_thermal_remove() only masks the interrupts and cancels the work;
the IRQs stay requested until the devres list is released after =
->remove()
returns.  That list is torn down in reverse order, so the per-sensor
structs (allocated after the IRQs) are freed before devm_irq_release()
drops the handler.  rcar_thermal_irq() walks common->head without any
guard, so an interrupt arriving in that window - and, with
CONFIG_DEBUG_SHIRQ, the synchronous call made by free_irq() itself -
reads the freed sensor structs.

KASAN reports a slab-use-after-free in rcar_thermal_irq+0xbb/0x120 (read
of size 4, priv->id in rcar_thermal_had_changed), reached from =
free_irq()
via release_nodes(), devres_release_all() and device_unbind_cleanup().
An excerpt of the report is included below the --- line.  It was
reproduced by unbinding the driver in a QEMU VM running 7.4-rc6 with
CONFIG_KASAN=3Dy and CONFIG_DEBUG_SHIRQ=3Dy.

Remember the IRQ numbers that were requested successfully and release
them with devm_free_irq() at the start of ->remove(), while the sensors
are still alive.  Disable the channels (ENR =3D 0) before that, guarding
the MMIO against the error pointer that common->base holds when the
probe fails early, because ->remove() is reused for the probe rollback.

Fixes: e0a5172e9eec ("thermal: rcar: add interrupt support")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested in QEMU on 7.4-rc6 (KASAN, CONFIG_DEBUG_SHIRQ=3Dy) with the =
in-tree
rcar_thermal module and a stub device-tree node.  Unbinding the driver
gives the report below in 3 of 3 boots of the unmodified driver; with
this patch applied, the same unbind produces no warning or KASAN report
(1 boot).  With a device node that makes the probe fail, so that the
probe error path calls ->remove(), the probe returns -EINVAL before and
with the patch (1 boot each).

A reproducer is available privately on request.

[    5.089536] BUG: KASAN: slab-use-after-free in =
rcar_thermal_irq+0xbb/0x120 [rcar_thermal]
[    5.089541] Read of size 4 at addr ffff88800b765198 by task =
init.sh/76
[    5.089543]=20
[    5.089546] CPU: 1 UID: 0 PID: 76 Comm: init.sh Tainted: G           =
O        7.4.0-rc6 #2 PREEMPT(lazy)=20
[    5.089550] Tainted: [O]=3DOOT_MODULE
[    5.089551] Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, =
arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
[    5.089553] Call Trace:
[    5.089554]  <TASK>
[    5.089555]  dump_stack_lvl+0x68/0xa0
[    5.089564]  print_report+0xcb/0x5f0
[    5.089569]  ? __virt_addr_valid+0x19b/0x300
[    5.089574]  ? rcar_thermal_irq+0xbb/0x120 [rcar_thermal]
[    5.089577]  kasan_report+0x96/0xd0
[    5.089580]  ? rcar_thermal_irq+0xbb/0x120 [rcar_thermal]
[    5.089585]  rcar_thermal_irq+0xbb/0x120 [rcar_thermal]
[    5.089589]  free_irq+0x350/0x4c0
[    5.089595]  release_nodes+0x5a/0x90
[    5.089600]  devres_release_all+0xec/0x140
[    5.089604]  ? __pfx_devres_release_all+0x10/0x10
[    5.089609]  device_unbind_cleanup+0x4d/0x120
[    5.089613]  device_release_driver_internal+0x25a/0x2f0
[    5.089617]  unbind_store+0xb1/0xc0
 ...
[    5.089745] Freed by task 76:
[    5.089746]  kasan_save_stack+0x24/0x50
[    5.089748]  kasan_save_track+0x14/0x40
[    5.089750]  kasan_save_free_info+0x3b/0x60
[    5.089753]  __kasan_slab_free+0x57/0x80
[    5.089755]  kfree+0x324/0x510
[    5.089757]  release_nodes+0x72/0x90
[    5.089759]  devres_release_all+0xec/0x140
[    5.089762]  device_unbind_cleanup+0x4d/0x120
[    5.089764]  device_release_driver_internal+0x25a/0x2f0
[    5.089767]  unbind_store+0xb1/0xc0
[    5.089769]  kernfs_fop_write_iter+0x1f3/0x2b0
[    5.089773]  vfs_write+0x5fd/0x7d0
[    5.089776]  ksys_write+0xc9/0x160
[    5.089777]  do_syscall_64+0x11a/0x610
[    5.089780]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
---
 drivers/thermal/renesas/rcar_thermal.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/renesas/rcar_thermal.c =
b/drivers/thermal/renesas/rcar_thermal.c
index af6d09a75bb6..afe967e4c61d 100644
--- a/drivers/thermal/renesas/rcar_thermal.c
+++ b/drivers/thermal/renesas/rcar_thermal.c
@@ -39,11 +39,14 @@
 /* THSSR */
 #define CTEMP	0x3f
=20
+#define RCAR_THERMAL_MAX_IRQS	2
+
 struct rcar_thermal_common {
 	void __iomem *base;
 	struct device *dev;
 	struct list_head head;
 	spinlock_t lock;
+	int irqs[RCAR_THERMAL_MAX_IRQS];
 };
=20
 struct rcar_thermal_chip {
@@ -376,9 +379,22 @@ static void rcar_thermal_remove(struct =
platform_device *pdev)
 	struct rcar_thermal_common *common =3D =
platform_get_drvdata(pdev);
 	struct device *dev =3D &pdev->dev;
 	struct rcar_thermal_priv *priv;
+	int i;
=20
-	rcar_thermal_for_each_priv(priv, common) {
+	if (!IS_ERR_OR_NULL(common->base))
+		rcar_thermal_common_write(common, ENR, 0);
+
+	rcar_thermal_for_each_priv(priv, common)
 		rcar_thermal_irq_disable(priv);
+
+	for (i =3D 0; i < RCAR_THERMAL_MAX_IRQS; i++) {
+		if (common->irqs[i] > 0) {
+			devm_free_irq(dev, common->irqs[i], common);
+			common->irqs[i] =3D 0;
+		}
+	}
+
+	rcar_thermal_for_each_priv(priv, common) {
 		cancel_delayed_work_sync(&priv->work);
 		if (priv->chip->use_of_thermal)
 			thermal_remove_hwmon_sysfs(priv->zone);
@@ -448,6 +464,7 @@ static int rcar_thermal_probe(struct platform_device =
*pdev)
 				       IRQF_SHARED, dev_name(dev), =
common);
 		if (ret)
 			goto error_unregister;
+		common->irqs[i] =3D irq;
=20
 		/* update ENR bits */
 		if (chip->irq_per_ch)
--=20
2.43.0

