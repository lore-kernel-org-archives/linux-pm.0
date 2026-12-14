Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240566;
	b=lhTa2iL2bRFPHvrVdmNGse9OLXrhkyaDu81rbWDDQAVxXSIdXHo49UkdlN/hN8sOFMwZ
	 xxF+oDKQDaN5KzrGLa0wQuXLAi2aRWmmODWc3SGIShQQQlXZ5OWvBuT/8X4pBCy2IEnbP
	 jUUDs64/VqS4y8f3PCgWL1Se+wdKM/MFlenOFqH9RhfsgZ5FNSz2EH4xjCc6Ay05go2CH
	 ISn1lvk3kxQFO6ALP6bLZtRtGmLoN+xOl1H7EGbGmfUwch+CWnIXBDRRw2DrDBaoLjCL2
	 KKvGFO7rs8BH3eFEAvwSaoW+WOO/OiY8EcB4f5V6JhqkjPtONUxlww6GY6gJeOdyVFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240566;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YyWghKO3jMCOUKsif4qrVPx7+o/7SUBkCD21B0tQtP8=;
	b=Z3NwaC+LTBuR8BovTECwP3GBEK4sAUi5ekFpIpLah/ye3foMVmwvXRFNlnjCNRYFaGHu
	 O6RRNucSlqBi7BHeRclWOQTeXtfl/opEp//K8Gmu2tiWhn16jmGsm0c0ByxyfHg4POUMv
	 RswG1SQ37hvg0eSCinAPPAgf92pd8GrlCcFB6HN2Fg+tlrXGSi8mueV5l8XZBRIaaVWQL
	 8JMuD640wyCIDdcf9liu5AK+4OMzK9/epIkX007rfxWLRDOe2+zIeot8Iri8NQyw/xMWf
	 f60gcby6qJuTrWjxqyMoS8/h5gskqmjLjUPA3AUcCEs1Qz+ej25ZLyo4RoZzlpKFULw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ilDtXePw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AAE3606A31D;
	Mon, 14 Dec 2026 09:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ilDtXePw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E82E01F01563;
	Mon, 14 Dec 2026 09:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240565;
	bh=YyWghKO3jMCOUKsif4qrVPx7+o/7SUBkCD21B0tQtP8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ilDtXePwLyqiHpDuYA+taNws7MdJAv0ANsKpEI7H8ITnB1Y0JaBbGVwQmJkx06GWT
	 vu004KYFtWE0xExnhHtNIOhwn+INuUTo0ePuQNVfBAWLL5fMl44DOs+fAd8cUlwtgm
	 eiv//sc1gUUUAIYRMtTV7czMV9x/pAOYPGl4bZKsNoqqjT1YmXKrE3NVD4itjtpmIo
	 qMZ++BM79sugh4NCp/eIDpHEtB7/pIrJjyWdB//EataWyrOhuyC65WQA0V5NRCEEMk
	 oto9pNYfgJQYhkoVaaF88mHBSN0zCZvB8oifGwdeYiwcLfL2g1o0BGggqyPVh6oGXf
	 FeUdwQr28HLsA==
From: Joshua Crofts <crofts@kernel.org>
Date: Mon, 14 Dec 2026 10:29:19 +0100
Subject: [PATCH v6 1/2] PM: runtime: add additional suspend/resume metrics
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
Message-Id: <20261214-pm-runtime-summary-v6-1-838be855a575@kernel.org>
References: <20261214-pm-runtime-summary-v6-0-838be855a575@kernel.org>
In-Reply-To: <20261214-pm-runtime-summary-v6-0-838be855a575@kernel.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Samuel Wu <wusamuel@google.com>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797240562; l=7130;
 i=crofts@kernel.org; s=20260422; h=from:subject:message-id;
 bh=TuZBp9OnCaqraGCWWk2fKLdwm1wwFiWVU/QJJah0dZs=;
 b=3r7ix2Nz511eqTsaN9rdv6sLfQEgY+0VA5D/dWMaoSJNCbQ+1fpES8DeXUM9OqcBQ0INJb1uJ
 JfZlrl0jaxUAtlB1YW6dfKuLy5pvLJUdqUr0brjgjR8F1QklzxWoCCO
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=Xd+UVoRPiiI0K3LHQ2XIcXmO0jvVuFTv9eTx3lgBphI=

The current runtime PM accounting only tracks the total accumulated time
a device spends in the suspended or active states.

Add tracking for the following metrics under CONFIG_DEBUG_FS, so they can
be exposed through debugfs while avoiding overhead on systems without
debugfs, and pack the tracking flags into the existing bitfield in struct
dev_pm_info to avoid extra alignment padding:
- resume_count: number of successful runtime resume transitions
- suspend_count: number of successful runtime suspend transitions
- last_suspended_time: duration of the most recent completed runtime
  suspension cycle (ns)
- min_suspended_time / max_suspended_time: shortest and longest completed
  runtime suspension cycle durations to help detect power thrashing (ns)

Update transition counters and suspension cycle tracking directly on
runtime suspend/resume completions rather than on generic status updates,
so in-flight transitions racing with pm_runtime_disable() are still
accounted, failed callbacks and redundant pm_runtime_set_suspended() calls
do not corrupt suspension residency, and initial probe resumes before any
runtime suspend do not poison min_suspended_time.

Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
 drivers/base/power/runtime.c | 62 ++++++++++++++++++++++++++++++++++++++++++++
 include/linux/pm.h           | 26 +++++++++++++++++++
 2 files changed, 88 insertions(+)

diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
index 4e9c23059a40..de7ffaccb26a 100644
--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -103,6 +103,63 @@ static void update_pm_runtime_accounting(struct device *dev)
 		dev->power.active_time += delta;
 }
 
+#ifdef CONFIG_DEBUG_FS
+static void rpm_account_suspend(struct device *dev)
+{
+	dev->power.suspend_time = dev->power.suspended_time;
+	dev->power.suspend_count++;
+	dev->power.suspend_tracked = true;
+}
+
+static void rpm_account_resume(struct device *dev)
+{
+	u64 duration;
+
+	dev->power.resume_count++;
+
+	if (!dev->power.suspend_tracked)
+		return;
+
+	duration = dev->power.suspended_time - dev->power.suspend_time;
+	dev->power.last_suspended_time = duration;
+
+	if (!dev->power.has_suspended_time ||
+	    duration < dev->power.min_suspended_time) {
+		dev->power.min_suspended_time = duration;
+		dev->power.has_suspended_time = true;
+	}
+
+	if (duration > dev->power.max_suspended_time)
+		dev->power.max_suspended_time = duration;
+
+	dev->power.suspend_tracked = false;
+}
+
+static void rpm_account_set_status(struct device *dev, enum rpm_status status)
+{
+	if (status == RPM_ACTIVE)
+		dev->power.suspend_tracked = false;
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
+	dev->power.suspend_tracked = false;
+	dev->power.has_suspended_time = false;
+}
+#else
+static inline void rpm_account_suspend(struct device *dev) {}
+static inline void rpm_account_resume(struct device *dev) {}
+static inline void rpm_account_set_status(struct device *dev,
+					  enum rpm_status status) {}
+static inline void rpm_init_debugfs_metrics(struct device *dev) {}
+#endif /* CONFIG_DEBUG_FS */
+
 static void __update_runtime_status(struct device *dev, enum rpm_status status)
 {
 	update_pm_runtime_accounting(dev);
@@ -704,6 +761,7 @@ static int rpm_suspend(struct device *dev, int rpmflags)
 
  no_callback:
 	__update_runtime_status(dev, RPM_SUSPENDED);
+	rpm_account_suspend(dev);
 	pm_runtime_deactivate_timer(dev);
 
 	if (dev->parent) {
@@ -954,6 +1012,7 @@ static int rpm_resume(struct device *dev, int rpmflags)
 	} else {
  no_callback:
 		__update_runtime_status(dev, RPM_ACTIVE);
+		rpm_account_resume(dev);
 		pm_runtime_mark_last_busy(dev);
 		if (parent)
 			atomic_inc(&parent->power.child_count);
@@ -1403,6 +1462,7 @@ int __pm_runtime_set_status(struct device *dev, unsigned int status)
 
  out_set:
 	__update_runtime_status(dev, status);
+	rpm_account_set_status(dev, status);
 	if (!error)
 		dev->power.runtime_error = 0;
 
@@ -1870,6 +1930,8 @@ void pm_runtime_init(struct device *dev)
 	pm_suspend_ignore_children(dev, false);
 	dev->power.runtime_auto = true;
 
+	rpm_init_debugfs_metrics(dev);
+
 	dev->power.request_pending = false;
 	dev->power.request = RPM_REQ_NONE;
 	dev->power.deferred_resume = false;
diff --git a/include/linux/pm.h b/include/linux/pm.h
index ef3f1310e749..b11c16fbf9a8 100644
--- a/include/linux/pm.h
+++ b/include/linux/pm.h
@@ -730,6 +730,10 @@ struct pm_subsys_data {
  *   autosuspend rather than a normal suspend when the timer expires.
  * @memalloc_noio: Indicates memory allocation during runtime PM transitions
  *   must avoid I/O (GFP_NOIO).
+ * @suspend_tracked: Indicates whether a runtime suspension cycle is currently
+ *   being tracked for duration accounting.
+ * @has_suspended_time: Indicates whether at least one runtime suspension cycle
+ *   duration has been recorded.
  * @links_count: Number of device links that require runtime PM coordination.
  * @request: Type of pending runtime PM request (valid if request_pending is
  *   set).
@@ -747,6 +751,16 @@ struct pm_subsys_data {
  *   state.
  * @accounting_timestamp: Timestamp in nanoseconds of the last runtime PM state
  *   accounting update.
+ * @resume_count: Number of successful runtime resume transitions.
+ * @suspend_count: Number of successful runtime suspend transitions.
+ * @suspend_time: Snapshot of @suspended_time when the device entered
+ *   %RPM_SUSPENDED via runtime suspend.
+ * @last_suspended_time: Duration in nanoseconds of the last completed runtime
+ *   suspension period.
+ * @min_suspended_time: Shortest completed runtime suspension duration in
+ *   nanoseconds.
+ * @max_suspended_time: Longest completed runtime suspension duration in
+ *   nanoseconds.
  * @subsys_data: Subsystem-specific power management data.
  * @set_latency_tolerance: Callback for setting latency tolerance.
  * @qos: Per-device PM Quality of Service (QoS) constraints.
@@ -806,6 +820,10 @@ struct dev_pm_info {
 	bool			use_autosuspend:1;
 	bool			timer_autosuspends:1;
 	bool			memalloc_noio:1;
+#ifdef CONFIG_DEBUG_FS
+	bool			suspend_tracked:1;
+	bool			has_suspended_time:1;
+#endif
 	unsigned int		links_count;
 	enum rpm_request	request;
 	enum rpm_status		runtime_status;
@@ -816,7 +834,15 @@ struct dev_pm_info {
 	u64			active_time;
 	u64			suspended_time;
 	u64			accounting_timestamp;
+#ifdef CONFIG_DEBUG_FS
+	u64			resume_count;
+	u64			suspend_count;
+	u64			suspend_time;
+	u64			last_suspended_time;
+	u64			min_suspended_time;
+	u64			max_suspended_time;
 #endif
+#endif /* CONFIG_PM */
 	struct pm_subsys_data	*subsys_data;  /* Owned by the subsystem. */
 	void (*set_latency_tolerance)(struct device *, s32);
 	struct dev_pm_qos	*qos;

-- 
2.47.3

