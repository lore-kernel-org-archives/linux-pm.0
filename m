Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061279;
	b=z+ZGx81suUf3SpufxKp4vFmiMsePfxiCGPq2VKGQc8VxIO3SW/JgBmTUrQJvld7UJyXV
	 xBj06TU8HOuYyO5OxLt/G9nASN1P85ZUxPWqGAJwJCcKR0Tkq9tcLGICYcK8w9qUzHlS+
	 BjnVRn9E9K0ZoAVQX+XtLg0+MFoGzkyOCQPWPnAPdtl+vONPy7VQjNgwoIqzQ+GV71Skq
	 23GnC+oxiXAk4DpqMoqUZxIlD5FYI07Rdmc1jwf56HJ1cqZzTLQvLOSDmYJdWOan284DZ
	 BL+bjJrSdjDYLDJ95VEfymosVdFq+aNF6OuKInVFHE9PwrtxSH1N/ZFKlBKHJg//3Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061279;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=67PSLz7dn7rmu7VVCk07/DxK8ZEf1EoKu9u1fEUiQVM=;
	b=QQa89TmgY57UrcABtHHNUPdtRyIaisLRMRp3EcE+ZLjWTG4oN1m8XWq3GYEfuFxSMsJn
	 /Ubb2/4Xq/CDkcOKRyW/Rhkw6dJuj0X6QsHAcJOmwVLDuIqcN+DZU2pBMuQo5Orb2OPyj
	 kpP9CJ3/aPuLEGi81IrSidXxeE841aZ8Nd8DOlXEL0e1X5lNIHnwPH8k6anHwgQ20h3yq
	 /AQZ4JZFflp1kcT5ALblqyrXGn/hpLrwCdBPKDtKIKusxnETHeWr/9HJ2IwV8iEBWZNw+
	 GsMkoIwFrJDrpzWvAUwcc9v24s85AUXNqaUwF+6ExCgPW6jV1U5ZFEJekbKqtHWaysQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=iL8csRy6;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A51606A31A;
	Sat, 12 Dec 2026 07:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88A51606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=iL8csRy6
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ac4c2c0;
	Sat, 12 Dec 2026 15:41:14 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: sre@kernel.org
Cc: chiaen_wu@richtek.com,
	andy.shevchenko@gmail.com,
	stable@vger.kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] power: supply: mt6370-charger: Init attach_lock before registering psy
Date: Sat, 12 Dec 2026 15:41:12 +0800
Message-ID: <20261212074113.3138834-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa26932e9d803a1kunm2f79015210be21
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQk4eVh1CGEkaTUpOGh1OGVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=iL8csRy6iIcBfI6KOvyMVFOd1EStWPBYFAUo5nb5Lv4uDJ2lD0X51Ic+e/8uVmnVG7Kbsd+CWClPNkI1m4mauxHS82rkc+a9JynGlxCSQd1fnmsK1VjFie1HoPaqvZZuTVlvEybBnsCna+1sbWcTHqY0iT3X0Xm6YjOqMSZXIHw=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=67PSLz7dn7rmu7VVCk07/DxK8ZEf1EoKu9u1fEUiQVM=;
	h=date:mime-version:subject:message-id:from;

mt6370_chg_probe() calls mt6370_chg_init_psy(), which registers the
power supply device, before devm_mutex_init() initializes
priv->attach_lock. Once devm_power_supply_register() returns, the psy
device is visible in /sys/class/power_supply/ and psy->use_cnt > 0, so
a read of the "online" attribute reaches mt6370_chg_get_online(), which
executes mutex_lock(&priv->attach_lock) on a mutex that is still all
zeroes from the devm_kzalloc_obj() allocation. With CONFIG_DEBUG_MUTEXES
this triggers DEBUG_LOCKS_WARN_ON(lock->magic != lock) in
__mutex_lock(). On a kernel without the debug options the read is
silently unlocked, and a write to "online" (root-writable) in the same
window calls queue_work(priv->wq, ...) while priv->wq is still NULL.

The warning below is from a Linux 7.4.0-rc6 QEMU guest with
CONFIG_DEBUG_MUTEXES=y, CONFIG_PROVE_LOCKING=y and KASAN, with the
driver built unchanged as a module and the device created by a stub
platform device; a helper module held the window open for 1 s by
pausing the return of devm_power_supply_register() while an
unprivileged read of the "online" attribute landed inside it:

 DEBUG_LOCKS_WARN_ON(lock->magic != lock)
 WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xa5d/0x1510, CPU#1: cat/87
 Call Trace:
  <TASK>
  mt6370_chg_get_property+0xbc/0x500 [mt6370_charger]
  ? __power_supply_get_property.part.0+0x87/0x260
  power_supply_get_property+0x78/0xc0
  power_supply_format_property+0x165/0x570
  dev_attr_show+0x3b/0x90
  sysfs_kf_seq_show+0x129/0x1b0
  seq_read_iter+0x2a3/0x7d0
  </TASK>

Move the psy registration after the attach_lock, workqueue and delayed
work initialization so that the lock and the workqueue are ready before
the device becomes visible. Registering the psy last would also make
devres unregister it first on the failure and unbind paths, while
devm_work_autocancel() cancels bc12_work later, and bc12_work calls
power_supply_changed(priv->psy). Add a devm action after the psy
registration that cancels bc12_work, so the work is quiesced before the
psy is unregistered. The moved block only depends on priv, and on the
failure exits between the old and the new position the psy has not been
registered yet, so no other error path changes.

Fixes: 233cb8a47d65 ("power: supply: mt6370: Add MediaTek MT6370 charger driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/power/supply/mt6370-charger.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

Tested on a Linux 7.4-rc6 kernel with CONFIG_DEBUG_MUTEXES=y,
CONFIG_PROVE_LOCKING=y and KASAN, with the driver built unchanged as a
module and the device created by a stub platform device. Reading the
"online" attribute inside the window after devm_power_supply_register()
returned produced the warning shown above in 4/4 runs without this
patch; with this patch applied, the same run produced no warning 1/1.
These runs used a kprobe_widen helper module to hold the window open
for 1 s; the natural window is the few instructions between
devm_power_supply_register() returning and devm_mutex_init(), and the
unwidened case was not demonstrated. On torvalds/master this patch was
only applied with git am and checked with checkpatch.pl --strict.

diff --git a/drivers/power/supply/mt6370-charger.c b/drivers/power/supply/mt6370-charger.c
index ceb246b8bf34..603f3f2c66a4 100644
--- a/drivers/power/supply/mt6370-charger.c
+++ b/drivers/power/supply/mt6370-charger.c
@@ -748,6 +748,13 @@ static int mt6370_chg_init_otg_regulator(struct mt6370_priv *priv)
 	return PTR_ERR_OR_ZERO(priv->rdev);
 }
 
+static void mt6370_chg_quiesce_bc12_work(void *data)
+{
+	struct mt6370_priv *priv = data;
+
+	cancel_work_sync(&priv->bc12_work);
+}
+
 static int mt6370_chg_init_psy(struct mt6370_priv *priv)
 {
 	struct power_supply_config cfg = {
@@ -874,10 +881,6 @@ static int mt6370_chg_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to init OTG regulator\n");
 
-	ret = mt6370_chg_init_psy(priv);
-	if (ret)
-		return dev_err_probe(dev, ret, "Failed to init psy\n");
-
 	ret = devm_mutex_init(dev, &priv->attach_lock);
 	if (ret)
 		return ret;
@@ -896,6 +899,14 @@ static int mt6370_chg_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to init mivr delayed work\n");
 
+	ret = mt6370_chg_init_psy(priv);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to init psy\n");
+
+	ret = devm_add_action_or_reset(dev, mt6370_chg_quiesce_bc12_work, priv);
+	if (ret)
+		return ret;
+
 	ret = mt6370_chg_init_setting(priv);
 	if (ret)
 		return dev_err_probe(dev, ret,
-- 
2.43.0

