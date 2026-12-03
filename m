Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796292555;
	b=rFanlvZIva9ostaQk4ZhA19WsYA3VKLJaCheCljtZXaKJDSt/SMl/1xqtM6uoaO47UQU
	 VB7J9PDTBYqdKsPALXypwHXKvP6e2kU0gxaLkXw6xLmVEmVsOKrzljhwJgkDPF99MgRDn
	 CbnE7ymk3fSn7MaBgUVfi3pnCh/2Rkj+hHEdxu5jFOiferqWxGNO30M5vuhRYsar9NT5S
	 VTcmf098Ql/SLGwhZh84Tq5+kqVfR+2MCDThVsJhv0WAyS2vO51tyXNQpZP4HB0+AZJgz
	 QrUmefG60g1bvu0bROJQGgX9E5O9iTPe7s08/AaOPUTY6DiczUBOKnbYBAH1TpqgIXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292555;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kCGN27XZ2ij1mhVU5u1NT4LDJl1/1JwTcT6+2RN4yNE=;
	b=pr8lcM7jTPlGYl8PFgSSchR4gylNIxc/0uWN1pWdxvtIRZtW70tg3NPgds5sqaXyUd6V
	 4+VxSwMZIBuAtLLi5na+zXz74XuhlypHiJZKdf2vxT9TZNhpMnSntYxgnNYQdjL3HC8sQ
	 +Hyh7b64+393pC7WxvkSD7WHWijf6mXkw1YsSFYq2ArzcmxaxvysorXfyeXNoEiuWkH2P
	 1kG7kxOtIJKBRzSnpFwz2P4tsvf9zSAPI9S6E8sPYcGRLmcqBaK6kx9bz3b0vQsFEiJEq
	 SysA62L4VDtQoVqCwly25ASQwEkjwJ9y2f1Mwz5IvA8sFc0ODgG4bcmBlthb5zjdnWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dtR/gXOY";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4541606A322;
	Thu,  3 Dec 2026 10:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtR/gXOY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796292554;
	b=Cqgyeiua51pZk94YqObl5rHZtbXGGsx7ZtcV9s6mULnhAbT2Qq2An58l8YavNf81McaA
	 vfJwIymGuuCPDLEIrnDKuwAOa5tnUTffvYIhVPGtAekzj8a3EcrHQ+ZSsNpKvj4BfnwYy
	 2rI5PVW40hPK5q9nr2+DVR1wQLpmeC3sKMhtp8CPo0RHLfZzJoBHLDkXzuwrZMUaCIAh1
	 eWekqiH2esKuBkFQasLLqQ25ICr8uYWdiDex7bKLIMcjPq2uqv41JdmN2tulX3rnoOMxt
	 tu5DwTIIiWCoFrC3m9CyltSfmVlQzoP8B8+9mL0ht7mhSBfW9pIHbcC+aRBY64vV56w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796292554;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kCGN27XZ2ij1mhVU5u1NT4LDJl1/1JwTcT6+2RN4yNE=;
	b=FsjTBVpkkiMnAK+b8M+wjTD/Q917JnIQCFbRxD7rFPTcv6I8bsUTuoYjLihW42cyWqtF
	 ab52AMgjJO74zz2F27SVivG+avehwnJMXOtCZ2n6DXin/+ymFlfGo9gbezzgIL7HlfEF1
	 uLGST8Dh/y/VqMOKD5H7D/DrJGOX6DuTUczV6PWa5ySwY1Ib8sUtB3axDI7Fasqy3J+l1
	 f+gBH//5dV57hzkFJbbhQhRs3rCrgEmzS3p5Jov0NF3/dLocfcxoyJLxPK4VHkPWY/1FG
	 qDaZsTBBHxmWwEx/4ijIEVpKP3vACopuevLfAPyDUgCOW44sa7SrsADuVEV8mJ5vT+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DB27D1F00893;
	Thu,  3 Dec 2026 10:09:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796292554;
	bh=kCGN27XZ2ij1mhVU5u1NT4LDJl1/1JwTcT6+2RN4yNE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dtR/gXOYQnOoKZ0uwOpLh7yNf4g1ZqxnGyg6dv64Va5K3zgrl/oKE4LUvEcnyDSMt
	 bMeHXMNkSeMhiczmOkrrH9Zp+b1FTEB5uDjSOUIQgSiwdhYpFXt1z1f40OGDcSvpZj
	 eOWYgkEq8SmI4imM93d1VZxzvsq7Il++qBH0B4YS7fmCEZ8eOM7GdImZ0YM/FHtycc
	 qPlTRXpkMrvshdMDS9GVgkLRtKqZbovluJFJPh3otkLT+3vkkcqoaulbovthaFvQJe
	 FK8CXy4PM/CyTWglJGnYR7Skv3WL9qqabV+p9bpN4gODQCPx3LvUyN/yTcG8m7EULr
	 nl5hdIc8KiK/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A94E4F8DF;
	Thu,  3 Dec 2026 10:09:13 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Date: Thu, 03 Dec 2026 18:09:11 +0800
Subject: [PATCH] pmdomain: core: Propagate power-on errors during system
 resume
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
Message-Id: <20261203-fix-genpd-resume-power-on-v1-1-0ef791a73783@qq.com>
X-B4-Tracking: v=1; b=H4sIAMY/EWsC/yXMUQrCMBCE4auUfXYhjUHFq4gPNpnWFUzCrlWh9
 O5Gffxg5l/IoAKjY7eQ4ikmJTf0m47i9ZInsKRm8s7veu+2PMqbJ+SaWGHzHVzLC8olc9wfEIb
 gQkgjtX9VtPGvfTr/bfNwQ3x8g7SuH/kESct9AAAA
X-Change-ID: 20261203-fix-genpd-resume-power-on-c78e4b4044df
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rjw@rjwysocki.net>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796292551; l=5440;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=72M6e1Y8MaqCoWhwgloaBzJ2+7ZBNNRYAFmEqxs89PM=;
 b=0/0GItbiVb3eZ9ICbQWGJRQZSeyCJXU4ttWfuaEaP8GNLBB0hZ9r4API8+ufbskWNXpb4rbxs
 9CimowyK2LAA1zQITdipaH4cEXD2U35P0+9qTJFlGyRZT+so64xddcX
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com
Content-Transfer-Encoding: 7bit

From: Cunhao Lu <1579567540@qq.com>

genpd_sync_power_on() ignores power-on errors and marks the domain on.
Genpd can then attempt to power on a child after its parent fails and
run device start and noirq resume callbacks with the domain off.

Mark each domain on only after power-on succeeds and return the first
error before either callback runs. On failure, drop the parent
subdomain references acquired by the attempt and try to power off the
parents already processed, in reverse order.

Balance suspended_count even on failure so the next suspend waits for
all devices to stop before powering off a shared domain. The void
dev_pm_genpd_resume() path logs the domain name and errno.

Fixes: 802d8b49a770 ("PM / Domains: Introduce simplified power on routine for system resume")
Cc: stable@vger.kernel.org
Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
I found this issue while testing RK3572 power domain support.

genpd_sync_power_on() discards power-on errors and marks domains as
on. Device start and noirq resume can then run with the domain off.

This patch returns the power-on error to the PM core before either
callback runs for the affected device, unwinds parent references and
balances the suspend count. dev_pm_genpd_resume() logs the error.

Validation:

- Tested in QEMU with injected power-on errors. Before the fix, device
  start and noirq resume ran after the errors. With the fix, the PM
  core received the original errors and genpd skipped both callbacks
  for the affected device. In a two-device test with a power-on failure,
  the shared domain's suspend count returned to zero after resume. On
  the next suspend, the domain powered off only after both devices
  stopped.

- Tested on OK3572-C by injecting NPU parent and child power-on
  failures and a shift-ready timeout. Genpd returned the original
  errors and skipped the NPU consumer's noirq resume callback.
---
 drivers/pmdomain/core.c | 56 ++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 46 insertions(+), 10 deletions(-)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 4e0a76f1f08f..00211ed76d4a 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -1586,17 +1586,19 @@ static void genpd_sync_power_off(struct generic_pm_domain *genpd, bool use_lock,
  * @use_lock: use the lock.
  * @depth: nesting count for lockdep.
  *
- * This function is only called in "noirq" and "syscore" stages of system power
- * transitions. The "noirq" callbacks may be executed asynchronously, thus in
- * these cases the lock must be held.
+ * Noirq callers must hold the domain lock as callbacks may run asynchronously.
+ * Also used in syscore, cpuidle and CPU hotplug paths.
+ *
+ * Return: 0 on success or the power-on error.
  */
-static void genpd_sync_power_on(struct generic_pm_domain *genpd, bool use_lock,
-				unsigned int depth)
+static int genpd_sync_power_on(struct generic_pm_domain *genpd,
+			       bool use_lock, unsigned int depth)
 {
 	struct gpd_link *link;
+	int ret;
 
 	if (genpd_status_on_unlocked(genpd))
-		return;
+		return 0;
 
 	list_for_each_entry(link, &genpd->child_links, child_node) {
 		genpd_sd_counter_inc(link->parent);
@@ -1604,14 +1606,40 @@ static void genpd_sync_power_on(struct generic_pm_domain *genpd, bool use_lock,
 		if (use_lock)
 			genpd_lock_nested(link->parent, depth + 1);
 
-		genpd_sync_power_on(link->parent, use_lock, depth + 1);
+		ret = genpd_sync_power_on(link->parent, use_lock, depth + 1);
 
 		if (use_lock)
 			genpd_unlock(link->parent);
+
+		if (ret) {
+			genpd_sd_counter_dec(link->parent);
+			goto err;
+		}
 	}
 
-	_genpd_power_on(genpd, false);
+	ret = _genpd_power_on(genpd, false);
+	if (ret)
+		goto err;
+
 	genpd->status = GENPD_STATE_ON;
+
+	return 0;
+
+ err:
+	list_for_each_entry_continue_reverse(link,
+					     &genpd->child_links,
+					     child_node) {
+		genpd_sd_counter_dec(link->parent);
+
+		if (use_lock)
+			genpd_lock_nested(link->parent, depth + 1);
+
+		genpd_sync_power_off(link->parent, use_lock, depth + 1);
+		if (use_lock)
+			genpd_unlock(link->parent);
+	}
+
+	return ret;
 }
 
 /**
@@ -1737,10 +1765,13 @@ static int genpd_finish_resume(struct device *dev,
 		return resume_noirq(dev);
 
 	genpd_lock(genpd);
-	genpd_sync_power_on(genpd, true, 0);
+	ret = genpd_sync_power_on(genpd, true, 0);
 	genpd->suspended_count--;
 	genpd_unlock(genpd);
 
+	if (ret)
+		return ret;
+
 	if (genpd->dev_ops.stop && genpd->dev_ops.start &&
 	    !pm_runtime_status_suspended(dev)) {
 		ret = genpd_start_dev(genpd, dev);
@@ -1861,6 +1892,7 @@ static void genpd_switch_state(struct device *dev, bool suspend)
 {
 	struct generic_pm_domain *genpd;
 	bool use_lock;
+	int ret;
 
 	genpd = dev_to_genpd_safe(dev);
 	if (!genpd)
@@ -1875,7 +1907,11 @@ static void genpd_switch_state(struct device *dev, bool suspend)
 		genpd->suspended_count++;
 		genpd_sync_power_off(genpd, use_lock, 0);
 	} else {
-		genpd_sync_power_on(genpd, use_lock, 0);
+		ret = genpd_sync_power_on(genpd, use_lock, 0);
+		if (ret)
+			pr_err("Failed to resume PM domain %s: %d\n",
+			       genpd->name, ret);
+
 		genpd->suspended_count--;
 	}
 

---
base-commit: f38b782ce0702cd07438e982ee42e1f9427d8946
change-id: 20261203-fix-genpd-resume-power-on-c78e4b4044df

Best regards,
--  
Cunhao Lu <1579567540@qq.com>


