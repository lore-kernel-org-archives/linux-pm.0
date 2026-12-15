Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342738;
	b=EMjxrXNguI1RtFT5x2yixHgw6Qgea1cZAACSAYG4rp+bH0yjJ+DWyPxLjUdv6ZdA/jhk
	 pSXhvbDJkjS515g28074j+tuX4G5OLMRhppYfw7wJCSHAhKd3/gQwD8RVgrz0Zi1I0A2f
	 1Lju/yIzGguJCzoUTL2rQuedG0gpmFp1LN+AdRw6cyu1XMldUiP1SxdwUIuTdA1iigbwZ
	 H0n+pEBmecoUXCm9HinEjz8bgEMj/65/aezgbcf06jRljEO4wudf4f0zZYmeUU7JQXAvl
	 VEfoMV8IJLvSp6ngaSAz/zb16KtijjHjRFmzGbcG7jzFtMuYPl5089t1NB59SoA+D5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342738;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=I4h+5iCCmGCITjhnVXTQU0eQ5NaCmb5YwKzVe4OizVk=;
	b=oEirLCB2dihnf6J4pwgAMvgAvqJ5KlsHLLaFhiw76vGKKv5ihwAtXVXeoPGe905muPAh
	 /nOqKCiNRqTCvMhD7f9iHMideqS+Q2haC8U4TzWdXHBo4nIAcDN+iYNf/QZu+Ux7G3edL
	 KiYYR56AIo247gEhmkLOFVkYT1idtRwEXihX9i5eDNz0QdoWJePeCuifydYQH/FGQe1cO
	 qnWpgNkFK8+dT7OroKU/DJOmapvnwARx50xGENF0OHIou7ukUxrCzBmoGagGdPpedXFMt
	 n9P+3zdHBkHxInTshCKW7HSfvnzXKZ27YwNH3wkIGwMRNsxfIUrFpf2TaVycxEFYksQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NjUoKCQS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42063606A31F;
	Tue, 15 Dec 2026 13:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NjUoKCQS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB2311F01564;
	Tue, 15 Dec 2026 13:52:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342737;
	bh=I4h+5iCCmGCITjhnVXTQU0eQ5NaCmb5YwKzVe4OizVk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NjUoKCQS1miLAU9sFlrMO5+USVyRZUWkMk2RNw7Kr9ACG2zx/KXPnSF5Q9pOQs6gV
	 G/7KTfL6d0MaLTsgX+LFNeaekIUQDUYejPGuUoOjtY70iTWfMA5LYwmztxttvk+Lbo
	 8K2vsxO3x0n/U6x8+QTzKIJwHEaKWsUDwRRlrxxrLQj93lTo7I/1lF7h1XZkLNkTAQ
	 dTI4fxqpB++ZKgFG7Rl4rtVG7N+EeQjK2paMIN6poIqktJVp68unA1tbUbpCrDkDrv
	 I2nBPb/wEZK65D9kvVSo6yuqGh1yvo1HpmRHVV5zo6097Dp8S1RJP/+HeT80vPH2az
	 2uXqe2iPLu+Dw==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux PM <linux-pm@vger.kernel.org>
Cc: Linux Driver Core Development <driver-core@lists.linux.dev>,
 Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>, Dom Cobley <popcornmix@gmail.com>
Subject:
 [PATCH v2 1/2] PM: sleep: Fix no callbacks check in
 device_prepare_smart_suspend()
Date: Tue, 15 Dec 2026 14:50:19 +0100
Message-ID: <1977142.tdWV9SEqCh@rafael.j.wysocki>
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

The dev->power.no_pm_callbacks check in device_prepare_smart_suspend()
is supposed to catch devices without any PM callbacks, but it only
catches devices without system-wide suspend-resume callbacks.  As a
result, smart_suspend can be set for a device that has runtime PM
callbacks or hibernate callbacks, even though it does not have system-
wide suspend-resume callbacks, which then leads to problems during
system resume [1].

To address that, add a no_any_callbacks device PM flag updated by
device_pm_check_callbacks() along with power.no_pm_callbacks to indicate
the lack of any PM callbacks, including runtime PM and hibernate ones,
and modify the check in question to look at power.no_any_callbacks.

Fixes: bca84a7b93fd ("PM: sleep: Use DPM_FLAG_SMART_SUSPEND conditionally")
Link: https://lore.kernel.org/linux-pm/20261102-b4-pm-sleep-hibernation-fixes-v1-1-51fac96d080d@oss.qualcomm.com/ [1]
Link: https://github.com/raspberrypi/linux/pull/7853
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---

v1 -> v2:
   * Use a new device PM flag computed upfront instead of trying to
     retrieve runtime PM callbacks on the fly on every suspend attempt
     which was racy (Sashiko)
   * Take hibernate callbacks into account

---
 drivers/base/power/main.c    |   20 ++++++++++++++++++--
 drivers/base/power/power.h   |    3 +++
 drivers/base/power/runtime.c |    6 ++++++
 include/linux/pm.h           |    4 +++-
 4 files changed, 30 insertions(+), 3 deletions(-)

--- a/drivers/base/power/main.c
+++ b/drivers/base/power/main.c
@@ -2179,13 +2179,14 @@ static bool device_prepare_smart_suspend
 
 	/*
 	 * The "smart suspend" feature is enabled for devices whose drivers ask
-	 * for it and for devices without PM callbacks.
+	 * for it and for devices without any PM callbacks (including runtime PM
+	 * and hibernate callbacks).
 	 *
 	 * However, if "smart suspend" is not enabled for the device's parent
 	 * or any of its suppliers that take runtime PM into account, it cannot
 	 * be enabled for the device either.
 	 */
-	if (!dev->power.no_pm_callbacks &&
+	if (!dev->power.no_any_callbacks &&
 	    !dev_pm_test_driver_flags(dev, DPM_FLAG_SMART_SUSPEND))
 		return false;
 
@@ -2446,6 +2447,14 @@ static bool pm_ops_is_empty(const struct
 	       !ops->complete;
 }
 
+static bool has_hibernate_callbacks(const struct dev_pm_ops *ops)
+{
+	return ops && (ops->freeze || ops->freeze_late || ops->freeze_noirq ||
+		ops->thaw_noirq || ops->thaw_early || ops->thaw ||
+		ops->poweroff || ops->poweroff_late || ops->poweroff_noirq ||
+		ops->restore_noirq || ops->restore_early || ops->restore);
+}
+
 void device_pm_check_callbacks(struct device *dev)
 {
 	unsigned long flags;
@@ -2459,6 +2468,13 @@ void device_pm_check_callbacks(struct de
 		(!dev->pm_domain || pm_ops_is_empty(&dev->pm_domain->ops)) &&
 		(!dev->driver || (pm_ops_is_empty(dev->driver->pm) &&
 		 !dev->driver->suspend && !dev->driver->resume));
+	dev->power.no_any_callbacks = dev->power.no_pm_callbacks &&
+		!(dev->bus && has_hibernate_callbacks(dev->bus->pm)) &&
+		!(dev->class && has_hibernate_callbacks(dev->class->pm)) &&
+		!(dev->type && has_hibernate_callbacks(dev->type->pm)) &&
+		!(dev->pm_domain && has_hibernate_callbacks(&dev->pm_domain->ops)) &&
+		!(dev->driver && has_hibernate_callbacks(dev->driver->pm)) &&
+		!pm_runtime_has_callbacks(dev);
 	spin_unlock_irqrestore(&dev->power.lock, flags);
 }
 
--- a/drivers/base/power/power.h
+++ b/drivers/base/power/power.h
@@ -134,6 +134,9 @@ extern void wakeup_source_sysfs_remove(s
 
 extern int pm_wakeup_source_sysfs_add(struct device *parent);
 
+/* drivers/base/power/runtime.c */
+extern bool pm_runtime_has_callbacks(struct device *dev);
+
 #else /* !CONFIG_PM_SLEEP */
 
 static inline void device_pm_sleep_init(struct device *dev) {}
--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -2195,4 +2195,10 @@ bool pm_runtime_need_not_resume(struct d
 		 dev->power.ignore_children);
 }
 
+bool pm_runtime_has_callbacks(struct device *dev)
+{
+	return RPM_GET_CALLBACK(dev, runtime_resume) ||
+		RPM_GET_CALLBACK(dev, runtime_suspend);
+}
+
 #endif /* CONFIG_PM_SLEEP */
--- a/include/linux/pm.h
+++ b/include/linux/pm.h
@@ -688,7 +688,8 @@ struct pm_subsys_data {
  * @work_in_progress: Asynchronous PM operation in progress.
  * @wakeup_path: Device is in the wakeup path or can wake the system up.
  * @syscore: Device participates in syscore power management operations.
- * @no_pm_callbacks: Device has no PM callbacks; handled by parent or subsystem.
+ * @no_pm_callbacks: Device has no system-wide suspend-resume callbacks.
+ * @no_any_callbacks: Device has no system-wide or runtime PM callbacks at all.
  * @smart_suspend: Driver requested smart-suspend behavior.
  * @must_resume: Device must be resumed during system resume.
  * @may_skip_resume: Set by subsystems to indicate driver resume callbacks may
@@ -778,6 +779,7 @@ struct dev_pm_info {
 	bool			wakeup_path:1;
 	bool			syscore:1;
 	bool			no_pm_callbacks:1;	/* Owned by the PM core */
+	bool			no_any_callbacks:1;	/* Owned by the PM core */
 	bool			smart_suspend:1;	/* Owned by the PM core */
 	bool			must_resume:1;		/* Owned by the PM core */
 	bool			may_skip_resume:1;	/* Set by subsystems */



