Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632504;
	b=k2XGDR0Ol8+DghsuFcxoJgcjUj30teztEen1LXLTCT93SJ0ZYe0kAS3h3VrNOKd4s1Zw
	 BV8KhYptbyKpJWu3p6++tZXo4elzenPNmPHAX32JpJ26UYmMfPZhvFS0pinYDyP0Rjh2N
	 wWQbeB3D0yZe/kUQwZ7xGXqlxfK89Jvj6CKKP2VS7Ywi+vy2GsqkSX3jYjfMnhrVlf0NT
	 P9xKswsQiZnJnFaBXBVz6JHzs4qDNLBT6D0AdEXjMUAm+qhRozzOAjuxqr5eUq56SKivb
	 saH8WK4UgQpj4eL6r1GLALCO5MbdFO/1fXc8ktYLxZqym9yxY4RGe6jhF4U4Eths9/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632504;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ibHsRjGCJtixumbZB6g4uzNeUY3112T3LpWIG9J1UuM=;
	b=f6uWbl6KlvEUYNByqA6p14p+FuBMht69Me0l/DshsISjyYmcqFYz4/r0V1PTozGOdrMP
	 xJT29lQfsqcFmnYbAT+q28NHQfzrQU2cJPexnDPY8tIA7DNonxHalh63aucvy446hoDXx
	 G2LQsJAZyZQKTRxyMZOLs9Rk1dUIxnQDAwjThQaJvtgTMRvybF/Zsn/TDgP4cVwm47Eco
	 /mNZ2t2bISGjZO0T3GpMFy3hHHZ6NFKiFVa1pB/VKYOKtY383ISkRgs9PVDB8cAXi3M7H
	 zirZ2fAGLNL7q/XJOg00VeNst+hJsdjokRkbYeiVxp3zgOMvJU9Y4u+HSrWwDdCG31A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhcG7Xq7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201C5606A31F;
	Mon,  7 Dec 2026 08:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dhcG7Xq7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C51991F0093B;
	Mon,  7 Dec 2026 08:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632503;
	bh=ibHsRjGCJtixumbZB6g4uzNeUY3112T3LpWIG9J1UuM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dhcG7Xq7ntHzCBALA1iRstX5+yTZAQLaCYtIKPorDzP4lpzQwoCCiq2ZXBHfyTybR
	 2gtH7nHtmZJcsyyBK4pKOs8a1O5cYnE293syr1FnEmmvNDu6hzchIfDeFDphM5wbUR
	 Z4FVJ/g9LBcxHfrIDPK9RcreTODHIjTRJXHnLAzwZIpzRnSrOvREwXY08sfPNlG7hD
	 PPnS56S9/EmR0+JRkdbpIFl0s929OUJrgum9GWvf+JdSNTn3eqCMSc2tcf6XhWoIup
	 WGnQFAG6ARgDmxDdwTWI+7TYHaY6Z/bwK6Qh+iDaFJQblimQsUBZ/1vRf34UE/JoxE
	 6ELb0od7WnCmg==
From: Joshua Crofts <crofts@kernel.org>
Date: Mon, 07 Dec 2026 09:34:54 +0100
Subject: [PATCH v5 1/2] PM: runtime: add additional suspend/resume metrics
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-pm-runtime-summary-v5-1-c95472bcb19f@kernel.org>
References: <20261207-pm-runtime-summary-v5-0-c95472bcb19f@kernel.org>
In-Reply-To: <20261207-pm-runtime-summary-v5-0-c95472bcb19f@kernel.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Samuel Wu <wusamuel@google.com>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796632502; l=5436;
 i=crofts@kernel.org; s=20260422; h=from:subject:message-id;
 bh=ZYH1lPGmUTfWIdIvq0cHUApO86bCmXcL1EBDFJ+PI4g=;
 b=qGGXy/YD7I5w+PlD60ZX5bzz/hrOyLqVH4xHlTZPhZ+SoG6sDWelYZI1XJn8YfjkOu1ljCrC6
 Zld8fPjCj82C+QNCSZyGlX72nFUDOw/ZRssEou5gcPxu65ajGAX9z0s
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=Xd+UVoRPiiI0K3LHQ2XIcXmO0jvVuFTv9eTx3lgBphI=

The current implementation only logs the total accumulated time a device
spends in suspended or active states.

Add tracking for the following metrics, which will be available through
debugfs:
- resume_count: number of successful transitions to active
- suspend_count: number of successful transitions to suspended
- last_suspended_time: duration of the most recent sleep cycle (ns)
- min_suspended_time / max_suspended_time: shortest and longest sleep
  cycle durations to help detect power thrashing (ns)

Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
 drivers/base/power/runtime.c | 77 ++++++++++++++++++++++++++++++++++++++++++++
 include/linux/pm.h           | 18 ++++++++++-
 2 files changed, 94 insertions(+), 1 deletion(-)

diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
index 4e9c23059a40..9737e83945ee 100644
--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -103,11 +103,86 @@ static void update_pm_runtime_accounting(struct device *dev)
 		dev->power.active_time += delta;
 }
 
+#ifdef CONFIG_DEBUG_FS
+static void rpm_account_suspend(struct device *dev)
+{
+	if (dev->power.active_sleep)
+		return;
+
+	dev->power.suspend_time = dev->power.suspended_time;
+	dev->power.suspend_count++;
+	dev->power.active_sleep = true;
+}
+
+static void rpm_account_resume_complete(struct device *dev)
+{
+	u64 duration;
+
+	if (!dev->power.active_sleep)
+		return;
+
+	duration = dev->power.suspended_time - dev->power.suspend_time;
+	dev->power.last_suspended_time = duration;
+
+	/* Update min/max extrema at the exact same moment as last_suspended_time */
+	if (!dev->power.resume_count || duration < dev->power.min_suspended_time)
+		dev->power.min_suspended_time = duration;
+
+	if (duration > dev->power.max_suspended_time)
+		dev->power.max_suspended_time = duration;
+
+	dev->power.resume_count++;
+	dev->power.active_sleep = false;
+}
+
+static void rpm_update_runtime_metrics(struct device *dev,
+				       enum rpm_status old_status,
+				       enum rpm_status status)
+{
+	if (dev->power.disable_depth > 0) {
+		if (status == RPM_ACTIVE) {
+			dev->power.active_sleep = false;
+		} else if (status == RPM_SUSPENDED) {
+			dev->power.suspend_time = dev->power.suspended_time;
+			dev->power.active_sleep = true;
+		}
+		return;
+	}
+
+	if ((old_status == RPM_SUSPENDING || old_status == RPM_ACTIVE) &&
+	    status == RPM_SUSPENDED)
+		rpm_account_suspend(dev);
+	else if ((old_status == RPM_RESUMING || old_status == RPM_SUSPENDED) &&
+		 status == RPM_ACTIVE)
+		rpm_account_resume_complete(dev);
+}
+
+static void rpm_init_debugfs_metrics(struct device *dev)
+{
+	dev->power.resume_count = 0;
+	dev->power.suspend_count = 0;
+	dev->power.suspend_time = 0;
+	dev->power.last_suspended_time = 0;
+	dev->power.min_suspended_time = 0;
+	dev->power.max_suspended_time = 0;
+	dev->power.active_sleep = true;
+}
+#else
+static inline void rpm_update_runtime_metrics(struct device *dev,
+					      enum rpm_status old_status,
+					      enum rpm_status status) {}
+static inline void rpm_init_debugfs_metrics(struct device *dev) {}
+#endif /* CONFIG_DEBUG_FS */
+
 static void __update_runtime_status(struct device *dev, enum rpm_status status)
 {
+	enum rpm_status old_status = dev->power.runtime_status;
+
 	update_pm_runtime_accounting(dev);
 	trace_rpm_status(dev, status);
 	dev->power.runtime_status = status;
+
+	rpm_update_runtime_metrics(dev, old_status, status);
 }
 
 static u64 rpm_get_accounted_time(struct device *dev, bool suspended)
@@ -1870,6 +1945,8 @@ void pm_runtime_init(struct device *dev)
 	pm_suspend_ignore_children(dev, false);
 	dev->power.runtime_auto = true;
 
+	rpm_init_debugfs_metrics(dev);
+
 	dev->power.request_pending = false;
 	dev->power.request = RPM_REQ_NONE;
 	dev->power.deferred_resume = false;
diff --git a/include/linux/pm.h b/include/linux/pm.h
index ef3f1310e749..077153b26c19 100644
--- a/include/linux/pm.h
+++ b/include/linux/pm.h
@@ -747,6 +747,13 @@ struct pm_subsys_data {
  *   state.
  * @accounting_timestamp: Timestamp in nanoseconds of the last runtime PM state
  *   accounting update.
+ * @resume_count: Number of transitions from suspended -> active
+ * @suspend_count: Number of transitions from active -> suspended
+ * @suspend_time: Snapshot when device entered RPM_SUSPENDED mode
+ * @last_suspended_time: Residency of the last sleep period (ns)
+ * @min_suspended_time: Shortest sleep duration
+ * @max_suspended_time: Longest sleep duration
+ * @active_sleep: Whether a runtime suspend cycle is currently being tracked
  * @subsys_data: Subsystem-specific power management data.
  * @set_latency_tolerance: Callback for setting latency tolerance.
  * @qos: Per-device PM Quality of Service (QoS) constraints.
@@ -816,7 +823,16 @@ struct dev_pm_info {
 	u64			active_time;
 	u64			suspended_time;
 	u64			accounting_timestamp;
-#endif
+#ifdef CONFIG_DEBUG_FS
+	u64			resume_count;
+	u64			suspend_count;
+	u64			suspend_time;
+	u64			last_suspended_time;
+	u64			min_suspended_time;
+	u64			max_suspended_time;
+	bool			active_sleep;
+#endif /* CONFIG_DEBUG_FS */
+#endif /* CONFIG_PM */
 	struct pm_subsys_data	*subsys_data;  /* Owned by the subsystem. */
 	void (*set_latency_tolerance)(struct device *, s32);
 	struct dev_pm_qos	*qos;

-- 
2.47.3

