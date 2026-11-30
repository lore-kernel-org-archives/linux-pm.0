Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036264;
	b=z0DbulGmBu4ZVtpKD4nyz+oSv5rEzAzTG2s5/tTQy2j+xCQEZWlEDVE7Kj/o3hF/taxd
	 hhr69J550XlQDzzx1pZjvDg2Vss5c8UhvPr6nYADCOhtzKmvubK2YxnBR5gnrOcN5F2Gi
	 Ei6dgg/H7BELKbW3M6ixMwiefQUib7JgEGYKXPnj8okHMMs9hYapNZFWhZX+rmC/vqiV4
	 vKeDcIK/lXfZ70olTxm+z0Ebte12frifTU2yGNqoDq7rdzguED/eYy7GIb4X4nPrRENnU
	 Yjjwf3ID3/Uu2xohy/GCzGMqenhk5hlUekbXJDm3WzFeXIwsF5mShhppSfBkFl5e5BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036264;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mz+NEnAs6uQBgMWOdazpCakjoyugTKKM75uyBMs8QP4=;
	b=cDYKJmeAUd7439R0OcajUhVbLlqg9vb734nS9jUEGm4JCnE56tEbUaNm+mh0XZT2xskJ
	 zrBOpqRYrnA5q+P7ulkA5nx2/3kRxFHsl2EWT/SwCmGHL2uIQdAOdckFMgkRUAAu9No/Q
	 EnP2OGWE5PAlMgVE2yvJNy/LNNX+pwsi/5UzYP4dyFMXhY58+rnB2RK7P4WqBsH7Kd4xi
	 OgJbzCPZznqpXcLbdpXdZb9M59APgAxzFp/n6K9Kbo6wIOqe79HK4ctKcZNNuFTkSiLS+
	 51j8n7LP4wbBJcybimlBfk9rvxrsYPDwafpK85y8H/i4tAfGy4aMIb0Rau48jhPeTdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AK88dWMy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E913606A334;
	Mon, 30 Nov 2026 10:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AK88dWMy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B05371F00899;
	Mon, 30 Nov 2026 10:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036263;
	bh=mz+NEnAs6uQBgMWOdazpCakjoyugTKKM75uyBMs8QP4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AK88dWMyBfZA5/5CCWUiPfB/w1VWvCxFjjGV0IjAhRk87O/ptwqDNHpWrusbw9wPP
	 jY94xZpt69iUolJI+pVpMgSImWnJFSpVyUUCL+siu8gPrquyCmKKGxfc8WjthdHDHZ
	 vQwJtanHh+m54Z7SQthFh7VegHsy6rtQ4JHczLWaeY1dDmAmg6K+/zulHcBeBtU3u/
	 7xzobdva7r83eaPvu7vkrduu8br5JZ/gYx6tbq1I+D4Y07fO8Z7F2cIMjIZQuC6p4R
	 BZsB+Q0Y7oN32B0wZVd8ky609wSRFMUWizfb3SSnXqxBAkJMarFSnuNmhEeNDRd64B
	 tDdrSd8+t5eaw==
From: Joshua Crofts <crofts@kernel.org>
Date: Mon, 30 Nov 2026 11:57:37 +0100
Subject: [PATCH v4 1/2] PM: runtime: add additional suspend/resume metrics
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
Message-Id: <20261130-pm-runtime-summary-v4-1-154a4c079ea7@kernel.org>
References: <20261130-pm-runtime-summary-v4-0-154a4c079ea7@kernel.org>
In-Reply-To: <20261130-pm-runtime-summary-v4-0-154a4c079ea7@kernel.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Samuel Wu <wusamuel@google.com>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036261; l=5094;
 i=crofts@kernel.org; s=20260422; h=from:subject:message-id;
 bh=fZLjxKPybE+MLdXvZ23UXwnmC2sY0eWzcu/AHhWEiIo=;
 b=jaruangq5rDVPcpDb+u/eBHOmM3j0Hg3QBzvGqd+4ozCdS6oYDxGQ9iI+Aa6ONqzU3sD8imwi
 FF50IfNpwdKCiXfrMkI9Af9e629hzbqkYx06RkM5yJ89CZm/ZbpT52J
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
 drivers/base/power/runtime.c | 65 ++++++++++++++++++++++++++++++++++++++++++++
 include/linux/pm.h           | 18 +++++++++++-
 2 files changed, 82 insertions(+), 1 deletion(-)

diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
index 4e9c23059a40..5b010abede5d 100644
--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -103,11 +103,74 @@ static void update_pm_runtime_accounting(struct device *dev)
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
+	if (!dev->power.min_suspended_time || duration < dev->power.min_suspended_time)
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
+	if (old_status != RPM_SUSPENDED && status == RPM_SUSPENDED)
+		rpm_account_suspend(dev);
+	else if (old_status != RPM_ACTIVE && status == RPM_ACTIVE)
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
+	dev->power.active_sleep = false;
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
@@ -1870,6 +1933,8 @@ void pm_runtime_init(struct device *dev)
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

