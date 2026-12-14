Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258165;
	b=tfqBSDRH7PyoYg+0X+C06TyHK7/RCyG6AnLprNS/VEDUdOF+6ZXJigv8a5cvQvQ3Uyuu
	 g4hiR3LSdossNnRtFs98sXYIPQ8YkHueAvW5nMBlhSbkUHMOEU3+nuZ/ZSSoKDAEml9dF
	 iNVoNOyA0c2uSRpdtcNEDbvruF8rD88oZ9zyiJrf8N2AVRE9pDt4V6LrAQaSYcublOqsS
	 /gthUN04aevKdrvZrICAbpQ98PbScc5qkR6UKJPQ9sJZ/vNAiERAUfcovY0j38fEKBoya
	 jNckUOECg6miQW/59uvhBRNofvtDEoMOjB17UakdaArfplVtW3nhDueXz/DC59ASz5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258165;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=KTiR+kc0HnHIMcPkxASfbQUmnnBeRdz+S4IjVzdXWk4=;
	b=pieesBhtjcPkPnFCqlT/RRTa6cPU8u3JaI5AmGCyan/aD9fVLfeeOdmDWCrnoXBvzziR
	 kvQhYpHtzRE0VMGxQKm1sLHv1cYpBalrAxDY89bNiGCBmbAxj3K02kpOFeOmJlpVNPApI
	 pdJSjMFBJrMugnKFq9aEo0oCIr10romfPluAFHlCs5CqtdmXa0LMuKb8RRHmqYpsJwUoj
	 hfH3GexkaiQGwlaNxReoadVsjSOqN0nqGTt8l7pPp5WvQY9BW2xGLGVoiFaN8xh6M1reU
	 iS1XwZvGn+4Kx6BO4YNfhZ/65H2NjUJJfccSeKCvBi5w/lMUiX0Tyk0d8tCZbMX0/ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksC8v7e6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B7E606A31D;
	Mon, 14 Dec 2026 14:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksC8v7e6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F44C1F00936;
	Mon, 14 Dec 2026 14:22:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258164;
	bh=KTiR+kc0HnHIMcPkxASfbQUmnnBeRdz+S4IjVzdXWk4=;
	h=From:To:Cc:Subject:Date;
	b=ksC8v7e6FdtpFkgl8WOyx9pjX8ER55/xS9k6RyYfD8UleaKXhgpHLAGyIVOzcucfW
	 2wOSYeGoBiP4lFdKJ2vjY7Z9ohEpkqa5Msc+2KmIR/oh/uPIRfwFF5snpoXrDRM4Jb
	 BD8vH8k2aYtCpEfBEGiNDkKXER2GHbEJizfunkNdG5Ixs1NJu+KYmvT78B8t48fvHi
	 l4v63X1ITuCWt6B2Xu/aBmfwi9z4SG4P57/dEqLKLYR6HBcsj/En6O6LxwyrATaEgq
	 nr6LzqxDFX/MaRnMSF5RYBi8ZHBKkCMStXk/U2PfYLiJFG9toIWm+net5EvVL8cK9E
	 fA9l9ncK60deg==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux PM <linux-pm@vger.kernel.org>
Cc: Linux Driver Core Development <driver-core@lists.linux.dev>,
 Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject:
 [PATCH v1] PM: sleep: Avoid setting smart_suspend for driverless devices
Date: Mon, 14 Dec 2026 15:22:42 +0100
Message-ID: <13040759.O9o76ZdvQC@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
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
catches devices without syste-wide PM callbacks.  As a result,
smart_suspend can be set for a device that has runtime PM callbacks
even though it does not have system-wide PM callbacks which then
leads to problems during system resume [1].

Extend that check to also look for runtime PM callbacks of the device.

Fixes: bca84a7b93fd ("PM: sleep: Use DPM_FLAG_SMART_SUSPEND conditionally")
Link: https://lore.kernel.org/linux-pm/20261102-b4-pm-sleep-hibernation-fixes-v1-1-51fac96d080d@oss.qualcomm.com/ [1]
Link: https://github.com/raspberrypi/linux/pull/7853
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/base/power/main.c    |    7 ++++---
 drivers/base/power/power.h   |    2 ++
 drivers/base/power/runtime.c |    6 ++++++
 3 files changed, 12 insertions(+), 3 deletions(-)

--- a/drivers/base/power/main.c
+++ b/drivers/base/power/main.c
@@ -2179,14 +2179,15 @@ static bool device_prepare_smart_suspend
 
 	/*
 	 * The "smart suspend" feature is enabled for devices whose drivers ask
-	 * for it and for devices without PM callbacks.
+	 * for it and for devices without any PM callbacks (including runtime PM
+	 * callbacks).
 	 *
 	 * However, if "smart suspend" is not enabled for the device's parent
 	 * or any of its suppliers that take runtime PM into account, it cannot
 	 * be enabled for the device either.
 	 */
-	if (!dev->power.no_pm_callbacks &&
-	    !dev_pm_test_driver_flags(dev, DPM_FLAG_SMART_SUSPEND))
+	if (!dev_pm_test_driver_flags(dev, DPM_FLAG_SMART_SUSPEND) &&
+	    (!dev->power.no_pm_callbacks || pm_runtime_callbacks_exist(dev)))
 		return false;
 
 	if (dev->parent && !dev_pm_smart_suspend(dev->parent) &&
--- a/drivers/base/power/power.h
+++ b/drivers/base/power/power.h
@@ -134,6 +134,8 @@ extern void wakeup_source_sysfs_remove(s
 
 extern int pm_wakeup_source_sysfs_add(struct device *parent);
 
+extern bool pm_runtime_callbacks_exist(struct device *dev);
+
 #else /* !CONFIG_PM_SLEEP */
 
 static inline void device_pm_sleep_init(struct device *dev) {}
--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -2195,4 +2195,10 @@ bool pm_runtime_need_not_resume(struct d
 		 dev->power.ignore_children);
 }
 
+bool pm_runtime_callbacks_exist(struct device *dev)
+{
+	return !dev->power.no_callbacks && (GET_CALLBACK(dev, runtime_resume) ||
+		GET_CALLBACK(dev, runtime_suspend));
+}
+
 #endif /* CONFIG_PM_SLEEP */



