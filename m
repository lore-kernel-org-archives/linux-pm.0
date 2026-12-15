Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342735;
	b=LLMFcK2Hlow3Rr2AySsXRMcHxK7uajxAloBRq2vpqCjYYmPrhTe9nVp4ij7laFVlcUny
	 BO7seUJQpEgN0uH9zzJwuQvGFi9t9Mb4B3H6kk2BH4Mp2teDOZlSIPm5uzqM1narNOLSl
	 OHcYVXcB48H6kHaKi1QAotIRL5oBU5c2LpKyb615IJY2V9ecUBesvPIV6vh53vDwZjsm+
	 vwnf/O7XaCs5bj5QH/H2BZI9vK63POqwhcBhQG8gGoDFFnNUPO72fCqZZgX0w61/JrqZo
	 jDyIESldytEdvZCi6FF1rh71YBRQtvM9ADRTUC0dLg+mU3QTBh4bLj1cssRzySYJzCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=kM3y3KRK3jurEXww54iCSFRqTOWt76YqaikADuDbfPI=;
	b=f4jvCslrPqYvwjMe4i/noZt5XA0daLFgAMVso8JXMv101nQcw5jDonT0Tc1n9IjL3oiw
	 Hf2pAZHEKJALsjssXR42psecmhKvvbaQtXM94wVpBNEtGERPLbJMJlnTZFqKtB1aACGZy
	 IqhOuFu1li39gx2NmOr5AStdvlFhm1trYTznEobp8sGb3xOmPUv/aVV0d+LdW1O+QVN5h
	 zj9CDw2X8DcL8AIEjE5HTKPI95WlFlO29ak3gAqQ60r4OGUFEYdxKzmrTpUkuS5neQ+Ze
	 SXt7bAsZsfvLGP9b0M6wqoovPaKTMYXxc/9iN6D7OF7kPxYfv/tMxGJMO09IkwYd2+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hv4ma8GX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66732606A685;
	Tue, 15 Dec 2026 13:52:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hv4ma8GX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 154E71F01564;
	Tue, 15 Dec 2026 13:52:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342735;
	bh=kM3y3KRK3jurEXww54iCSFRqTOWt76YqaikADuDbfPI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hv4ma8GX9uSENwzlKDjueBkmcmO0NlfJ764bF4JkPj76pejChGPReFldTVJdv/3By
	 q0e27jHWC/F+hc5IEyBXhZ7uuG3W3g5lz/6uDkDJAFwmgF8AXXtN0gyx6Iugczitgb
	 sUPx8IC7+WBIo+3kQ19cJPwYvtL/HEsgWAkLDJRpLD7YM3p2nxNrWZ+oCX3hBpcFsa
	 87nBOfl6WOsbeoYtIK5+2u4lW5YhUGdfn40DKHKvLYptehi0Sgp4fXQuTnjdbRlIt3
	 WCcNL7W71O9Dx1vkJIvI1FB6su7grEgLg4pgZFh6bVXT4DDmT3sVBHSTFx0DMHr0cW
	 8lhqcwoSIstxA==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux PM <linux-pm@vger.kernel.org>
Cc: Linux Driver Core Development <driver-core@lists.linux.dev>,
 Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>, Dom Cobley <popcornmix@gmail.com>
Subject:
 [PATCH v2 2/2] PM: sleep: Rename no_pm_callbacks flag to no_s_r_callbacks
Date: Tue, 15 Dec 2026 14:52:01 +0100
Message-ID: <14156513.uLZWGnKmhe@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
In-Reply-To: <4784375.LvFx2qVVIh@rafael.j.wysocki>
References: <4784375.LvFx2qVVIh@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>

Setting the no_pm_callbacks flag means that the given device has no
system-wide suspend-resume callbacks, but it may have hibernate
callbacks or runtime PM callbacks, so its name is confusing.

Rename it to no_s_r_callbacks to address that.

No functional impact.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/base/power/main.c |   10 +++++-----
 include/linux/pm.h        |    4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)

--- a/drivers/base/power/main.c
+++ b/drivers/base/power/main.c
@@ -1141,7 +1141,7 @@ static void device_resume(struct device
 		 * Allow new children to be added under the device after this
 		 * point if it has no PM callbacks.
 		 */
-		if (dev->power.no_pm_callbacks)
+		if (dev->power.no_s_r_callbacks)
 			dev->power.is_prepared = false;
 
 		/* Match the pm_runtime_disable() in device_suspend(). */
@@ -2251,7 +2251,7 @@ static int device_prepare(struct device
 	dev->power.wakeup_path = false;
 	dev->power.out_band_wakeup = false;
 
-	if (dev->power.no_pm_callbacks)
+	if (dev->power.no_s_r_callbacks)
 		goto unlock;
 
 	if (dev->pm_domain)
@@ -2294,7 +2294,7 @@ unlock:
 	 * applies to suspend transitions, however.
 	 */
 	dev->power.direct_complete = state.event == PM_EVENT_SUSPEND &&
-		(ret > 0 || dev->power.no_pm_callbacks) &&
+		(ret > 0 || dev->power.no_s_r_callbacks) &&
 		!dev_pm_test_driver_flags(dev, DPM_FLAG_NO_DIRECT_COMPLETE);
 
 	spin_unlock_irq(&dev->power.lock);
@@ -2460,7 +2460,7 @@ void device_pm_check_callbacks(struct de
 	unsigned long flags;
 
 	spin_lock_irqsave(&dev->power.lock, flags);
-	dev->power.no_pm_callbacks =
+	dev->power.no_s_r_callbacks =
 		(!dev->bus || (pm_ops_is_empty(dev->bus->pm) &&
 		 !dev->bus->suspend && !dev->bus->resume)) &&
 		(!dev->class || pm_ops_is_empty(dev->class->pm)) &&
@@ -2468,7 +2468,7 @@ void device_pm_check_callbacks(struct de
 		(!dev->pm_domain || pm_ops_is_empty(&dev->pm_domain->ops)) &&
 		(!dev->driver || (pm_ops_is_empty(dev->driver->pm) &&
 		 !dev->driver->suspend && !dev->driver->resume));
-	dev->power.no_any_callbacks = dev->power.no_pm_callbacks &&
+	dev->power.no_any_callbacks = dev->power.no_s_r_callbacks &&
 		!(dev->bus && has_hibernate_callbacks(dev->bus->pm)) &&
 		!(dev->class && has_hibernate_callbacks(dev->class->pm)) &&
 		!(dev->type && has_hibernate_callbacks(dev->type->pm)) &&
--- a/include/linux/pm.h
+++ b/include/linux/pm.h
@@ -688,7 +688,7 @@ struct pm_subsys_data {
  * @work_in_progress: Asynchronous PM operation in progress.
  * @wakeup_path: Device is in the wakeup path or can wake the system up.
  * @syscore: Device participates in syscore power management operations.
- * @no_pm_callbacks: Device has no system-wide suspend-resume callbacks.
+ * @no_s_r_callbacks: Device has no system-wide suspend-resume callbacks.
  * @no_any_callbacks: Device has no system-wide or runtime PM callbacks at all.
  * @smart_suspend: Driver requested smart-suspend behavior.
  * @must_resume: Device must be resumed during system resume.
@@ -778,7 +778,7 @@ struct dev_pm_info {
 	bool			work_in_progress;	/* Owned by the PM core */
 	bool			wakeup_path:1;
 	bool			syscore:1;
-	bool			no_pm_callbacks:1;	/* Owned by the PM core */
+	bool			no_s_r_callbacks:1;	/* Owned by the PM core */
 	bool			no_any_callbacks:1;	/* Owned by the PM core */
 	bool			smart_suspend:1;	/* Owned by the PM core */
 	bool			must_resume:1;		/* Owned by the PM core */



