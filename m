Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518621;
	b=IwP9qi81im/dJtQuI4B3x//3noTTGMz0KbuUkM6gi6B/zHQ44peDQ+0bW5jnYnzJimJR
	 eZ9LlNuRPHKGBdrC1fR7Mgq+145cnTMgoYX+r3w0V/zGWzJ5RAJk7nUShvawMcy5qxeK+
	 ZeIRCWwG8xgPY5WRVSFRc8/Z+CrL3uhhD2I6/lv9nKwmXdNXCQ+qD04ZkgZFQenlx2359
	 fBrKC/gdRkNS0xxmOPxybep0qUZDntPDh1clalq/J8Vs69996mB+zv9EjZOXb1RxDgl8/
	 B7Ty8LzR94h7rQ1jeGw+nGuSZ/7jEbXc6MszDaGWruONF2u7HYTTrb/S/JYMAzqblrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518621;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=lgYCSwNBWXo39XDXDdThRCHbWxTGIv0CpM1hvhhEFnQ=;
	b=NGY1ckbWM9vDQPDv4jPzzuV9lXCwCTY4++DcOyZ066+o1+CS2JZULcUn/a1DMLIlorgw
	 aZT0BRkj8T8Jkg+CaSCUYQRmRifl8GkvvYyjbTRBbIVcr0g5ekB4cLfTlshYtB6Q7mxgw
	 UIxYgC0ukOPFBFYfwAAkOxsm9bBOWskRViBkUL9NjrKqQLX77upTzzY0ytxtGGdKKL1S8
	 j+mowtrqFy9UmKPEefWr7M4NWwkbK5i0enP1hHeLQxfL+oen3R1MgszLEfkb1HKVrn2/e
	 GuDMrRFVCHjTnY1yeZp32c3LBhe1WGiUzOuCQC7nYNejXNltOLdPgddxeW6GywEmqcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 59834606A32F
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 14:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59834606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app2 (Coremail) with UTF8SMTP id IQEQrMBmL8kO9SNrjugFAA--.17589S2;
	Thu, 17 Dec 2026 22:43:26 +0800 (CST)
Received: from pride-PowerEdge-R740.. (unknown [222.20.126.129])
	by gateway (Coremail) with SMTP id _____wCHj5sH9SNrjVkHAA--.17406S2;
	Thu, 17 Dec 2026 22:43:21 +0800 (CST)
From: Quan Sun <m202672221@hust.edu.cn>
To: linux-pm@vger.kernel.org,
	rafael@kernel.org,
	pavel@kernel.org,
	lenb@kernel.org,
	gregkh@linuxfoundation.org,
	dakr@kernel.org,
	johan@kernel.org
Cc: dianders@chromium.org,
	ulfh@kernel.org,
	Quan Sun <m202672221@hust.edu.cn>,
	Lei Guo <M202572300@hust.edu.cn>
Subject: [PATCH] PM: runtime: Skip ->runtime_suspend() from the devm release action
Date: Thu, 17 Dec 2026 22:42:28 +0800
Message-ID: <20261217144228.3203975-1-m202672221@hust.edu.cn>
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
X-CM-TRANSID:IQEQrMBmL8kO9SNrjugFAA--.17589S2
Authentication-Results: app2; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxXr13XF43Jr1rWF4xGryDWrg_yoW5ZF17p3
	yxZF4akw1DX342yFsFywnrZFy5Z34rKFW3A34DGa1a9w1rC3WktF4rJa4YvF4jyrW8A3ZF
	y3Wrt343CF1qyF7anT9S1TB71UUUUj7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUHjb7Iv0xC_tr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAaw2AFwI0_JF
	0_Jw1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0EF7xvrVAajcxG14v26r
	4UJVWxJr1lYx0E74AGY7Cv6cx26r4fZr1UJr1lYx0Ec7CjxVAajcxG14v26r4UJVWxJr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r1q6r43Mx
	kIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4fZr1UJr1l4I8I
	3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJV
	WUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAK
	I48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F
	4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY
	6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUs_OzDUUUU
X-CM-SenderInfo: bpsqjlqxssjio6kx23oohg3hdfq/

pm_runtime_disable_action() calls pm_runtime_dont_use_autosuspend() before
pm_runtime_disable().  Clearing use_autosuspend makes update_autosuspend()
call rpm_idle(dev, RPM_AUTO), which synchronously runs rpm_suspend() and
the driver's ->runtime_suspend() callback, because disable_depth is still
zero at that point.

The action is a devres callback, so this happens inside
devres_release_all(): remove_nodes() has already detached every devres
node from dev->devres_head, and device_set_driver(dev, NULL) has not run
yet.  Devres lookups fail from there, so a driver following the documented
->remove() pattern that touches a managed resource from ->runtime_suspend()
gets NULL back.  sound/soc/codecs/wsa884x.c does exactly that:

  static int wsa884x_runtime_suspend(struct device *dev)
  {
          struct regmap *regmap = dev_get_regmap(dev, NULL);

          regcache_cache_only(regmap, true);

regcache_cache_only() then dereferences map->lock, and the driver oopses
on every unbind of an idle device:

  KASAN: null-ptr-deref in range [0x90-0x97]
  RIP: regcache_cache_only+0x2d/0x330
    rpm_suspend+0x21d
    rpm_idle+0x122
    pm_runtime_disable_action+0x8a
    release_nodes+0x9b
    devres_release_all+0x100
    device_unbind_cleanup+0x76

Call pm_runtime_disable() first.  With disable_depth already raised,
rpm_check_suspend_allowed() makes rpm_idle() return -EACCES and the
callback is skipped.  Clearing use_autosuspend afterwards still has the
intended effect, because pm_runtime_reinit() later on will not re-arm the
autosuspend timer.

Fixes: b4060db9251f ("PM: runtime: Have devm_pm_runtime_enable() handle pm_runtime_dont_use_autosuspend()")
Reported-by: Lei Guo <M202572300@hust.edu.cn>
Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
---
 drivers/base/power/runtime.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
index 344e0c437..6302cd11b 100644
--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -1691,8 +1691,21 @@ EXPORT_SYMBOL_GPL(devm_pm_runtime_set_active_enabled);
 
 static void pm_runtime_disable_action(void *data)
 {
-	pm_runtime_dont_use_autosuspend(data);
+	/*
+	 * Raise disable_depth before clearing use_autosuspend.  The latter runs
+	 * rpm_idle() -> rpm_suspend() synchronously when it drops the flag, and
+	 * this action is called from devres_release_all(), where remove_nodes()
+	 * has already detached every devres node.  A ->runtime_suspend()
+	 * callback that looks up a managed resource from there, such as
+	 * dev_get_regmap(), gets NULL back and dereferences it.
+	 *
+	 * With disable_depth already raised, rpm_check_suspend_allowed() makes
+	 * rpm_idle() return -EACCES and the callback is skipped.  Clearing
+	 * use_autosuspend still has the intended effect: pm_runtime_reinit()
+	 * later on will not re-arm the autosuspend timer.
+	 */
 	pm_runtime_disable(data);
+	pm_runtime_dont_use_autosuspend(data);
 }
 
 /**

base-commit: 7161004595a766697526af856704f9cebad77ff6
-- 
2.43.0

