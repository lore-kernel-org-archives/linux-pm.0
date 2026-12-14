Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240569;
	b=QKtjystR3nO0/mQkLgl28PbLKywSWAhmGL4o18/b++gYzrpQfnSHqNks2F0obGjU0Mw9
	 GMC5npdASI7YwcYmI5ZmmWFz9SFa8zuNFqXAUusk5Z5FjZsw7xR3ia0GAhrcudhU8i7+S
	 Z71MDJ3gQNcTzS5HoLp45gWi4iErw6EzGX6//2psyxy/0TVNEDvkZ0UWZErFS8/hQHdUK
	 3k14XRpifYPXMMeem0Y0gEE1JvtqCS4fRJ95bvX3exVZYStFgptr9i0nHXCJwpPclV1jF
	 BNBEa1Lr/9W7xo6eE7VPiWm4PkRr0Nc2TcG/uAokM2oeePup6AWY1n2mXEcil/lw2Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240569;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PI0kFB2w4cXdFeCzn5x+7bNC4KAz2GMitwjXGVUDPug=;
	b=QwBtfsjGft52GC6nPGjLD6iV4PTnNy5PupdUdXZ/tc9UEOr+j9tZ/TlmA4pTLxgCdVRt
	 6WTuZaS03C5Xz8jebQjG5S/LVSZH9Y8bMpmwmwiza+i2PkYhe5Px0be54tYrl/YyGgD8I
	 Zb1fvu0ygRn/R9um7J3mNijGeoXnchMfH/mDpXPfwbJZQzJTUURNcDw6yrHbykOeAgPwb
	 KBW5WuH1H1HObhIoSkYAZGDpqiMEjajzndIqPWeRaUOy7BQAQvRG4J2FU3++skyjU3E7i
	 WybJmwCHx15yGp4mATzNNBjCIxoI+CaU/iB4GgHCJuNwO+/A/kfDIFtyLOt1a5ewA/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vh2t+YRB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AA8606A33C;
	Mon, 14 Dec 2026 09:29:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vh2t+YRB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A8201F00936;
	Mon, 14 Dec 2026 09:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240568;
	bh=PI0kFB2w4cXdFeCzn5x+7bNC4KAz2GMitwjXGVUDPug=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Vh2t+YRBn2UYSEo03qUZcSZolVRHLT01Ousl2QEzBL1e2DvOI7xc3tk5hkRRVwGBi
	 raKX15FQsQdXY164cupcY9DFGXUhv8YB+5EpFn2m5xDIV8ZQfup7eZNetlTklwLzub
	 09qWq+IfUy/NBn0mcRSCy8TuXaAW6LAg8+EfrvVgcRG38QNLPatsKCXg/4WmDUxJg2
	 wbulqCnkRYjDxnhgEJfhSD1sz6mthRgQYdVIHLHV1V4ExX0fkTzXvo1/PUqDBNb3Uw
	 qNtNCqY9cg3NGWM97QRdtLTriSoRhtd0QpYsTuK6xa7e9MLINmE6ldNPfoZFkp3c4Q
	 phauee3+EWQ3w==
From: Joshua Crofts <crofts@kernel.org>
Date: Mon, 14 Dec 2026 10:29:20 +0100
Subject: [PATCH v6 2/2] PM: runtime: add debugfs entry for
 pm_runtime_summary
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
Message-Id: <20261214-pm-runtime-summary-v6-2-838be855a575@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797240562; l=6798;
 i=crofts@kernel.org; s=20260422; h=from:subject:message-id;
 bh=DsEpiUhkS0/zRSYGjrbEcIyMyfizrwoM0+b58RGw+7M=;
 b=LoiX3r32ck3/59schFh8V/fFjeVdYPG3dmeAKmhAichx1kjyb/mvDGapNA48iXKEwRYqZWp2p
 PSFWeKxzoqVCcQFBJGq/19YJg3tFYcwYYzz1+h+VP4sTH1o8Y09G8fe
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=Xd+UVoRPiiI0K3LHQ2XIcXmO0jvVuFTv9eTx3lgBphI=

Add a read-only debugfs file (/sys/kernel/debug/pm_runtime_summary) under
CONFIG_DEBUG_FS to display a table of per-device runtime PM statistics
across all registered devices.

Exposing these metrics through a single debugfs summary avoids requiring
userspace tools to traverse every device's sysfs power directory, avoids
adding new per-device sysfs attributes at boot time, and provides
cumulative runtime PM state since boot without requiring tracepoints to
be enabled in advance.

The summary table reports Device, Status, Resumes, Suspends, Active(ms),
Suspend(ms), Last(ms), Min(ms), and Max(ms). Devices are included if
runtime PM is enabled, if a fatal runtime_error is recorded (shown as
"error"), or if they have non-zero resume or suspend counts (shown as
"disabled" when runtime PM is currently disabled without an error).

Iterate over devices_kset using streaming seq_operations so the debugfs
entry does not depend on CONFIG_PM_SLEEP and does not trigger full
buffer-doubling rescans when the output exceeds PAGE_SIZE. Share the
enum rpm_status string conversion helper rpm_status_str() with
runtime_status_show() in sysfs.c.

Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
 drivers/base/power/power.h   |   1 +
 drivers/base/power/runtime.c | 121 +++++++++++++++++++++++++++++++++++++++++++
 drivers/base/power/sysfs.c   |  17 +-----
 3 files changed, 124 insertions(+), 15 deletions(-)

diff --git a/drivers/base/power/power.h b/drivers/base/power/power.h
index 8823aceeac8b..93b98f11628e 100644
--- a/drivers/base/power/power.h
+++ b/drivers/base/power/power.h
@@ -22,6 +22,7 @@ extern void pm_runtime_init(struct device *dev);
 extern void pm_runtime_reinit(struct device *dev);
 extern void pm_runtime_remove(struct device *dev);
 extern u64 pm_runtime_active_time(struct device *dev);
+extern const char *rpm_status_str(enum rpm_status status);
 
 #define WAKE_IRQ_DEDICATED_ALLOCATED	BIT(0)
 #define WAKE_IRQ_DEDICATED_MANAGED	BIT(1)
diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
index de7ffaccb26a..69ec57900342 100644
--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -12,6 +12,8 @@
 #include <linux/pm_runtime.h>
 #include <linux/pm_wakeirq.h>
 #include <linux/rculist.h>
+#include <linux/debugfs.h>
+#include <linux/seq_file.h>
 #include <trace/events/rpm.h>
 
 #include "../base.h"
@@ -2202,3 +2204,122 @@ bool pm_runtime_need_not_resume(struct device *dev)
 }
 
 #endif /* CONFIG_PM_SLEEP */
+
+const char *rpm_status_str(enum rpm_status status)
+{
+	switch (status) {
+	case RPM_SUSPENDED:
+		return "suspended";
+	case RPM_SUSPENDING:
+		return "suspending";
+	case RPM_RESUMING:
+		return "resuming";
+	case RPM_ACTIVE:
+		return "active";
+	default:
+		return NULL;
+	}
+}
+
+#ifdef CONFIG_DEBUG_FS
+static void *rpm_summary_seq_start(struct seq_file *s, loff_t *pos)
+	__acquires(&devices_kset->list_lock)
+{
+	spin_lock(&devices_kset->list_lock);
+	return seq_list_start_head(&devices_kset->list, *pos);
+}
+
+static void *rpm_summary_seq_next(struct seq_file *s, void *v, loff_t *pos)
+{
+	return seq_list_next(v, &devices_kset->list, pos);
+}
+
+static void rpm_summary_seq_stop(struct seq_file *s, void *v)
+	__releases(&devices_kset->list_lock)
+{
+	spin_unlock(&devices_kset->list_lock);
+}
+
+static int rpm_summary_seq_show(struct seq_file *s, void *v)
+{
+	struct device *dev;
+	unsigned long flags;
+	u64 active_time, suspended_time;
+	u64 last_suspended, min_suspended, max_suspended;
+	u64 resumes, suspends;
+	const char *status_str;
+	bool enabled;
+
+	if (v == &devices_kset->list) {
+		seq_printf(s, "%-32s %-12s %8s %8s %12s %12s %10s %10s %10s\n",
+			   "Device", "Status", "Resumes", "Suspends",
+			   "Active(ms)", "Suspend(ms)", "Last(ms)", "Min(ms)",
+			   "Max(ms)");
+		seq_puts(s, "--------------------------------------------------------------------------------------------------------------------------\n");
+		return 0;
+	}
+
+	dev = list_entry(v, struct device, kobj.entry);
+
+	spin_lock_irqsave(&dev->power.lock, flags);
+
+	enabled = pm_runtime_enabled(dev);
+	if (!enabled && !dev->power.runtime_error &&
+	    !dev->power.resume_count && !dev->power.suspend_count) {
+		spin_unlock_irqrestore(&dev->power.lock, flags);
+		return 0;
+	}
+
+	update_pm_runtime_accounting(dev);
+
+	if (dev->power.runtime_error)
+		status_str = "error";
+	else if (!enabled)
+		status_str = "disabled";
+	else
+		status_str = rpm_status_str(dev->power.runtime_status) ?: "unknown";
+
+	active_time = dev->power.active_time;
+	suspended_time = dev->power.suspended_time;
+	resumes = dev->power.resume_count;
+	suspends = dev->power.suspend_count;
+	last_suspended = dev->power.last_suspended_time;
+	min_suspended = dev->power.min_suspended_time;
+	max_suspended = dev->power.max_suspended_time;
+
+	spin_unlock_irqrestore(&dev->power.lock, flags);
+
+	do_div(active_time, NSEC_PER_MSEC);
+	do_div(suspended_time, NSEC_PER_MSEC);
+	do_div(last_suspended, NSEC_PER_MSEC);
+	do_div(min_suspended, NSEC_PER_MSEC);
+	do_div(max_suspended, NSEC_PER_MSEC);
+
+	seq_printf(s, "%-32s %-12s %8llu %8llu %12llu %12llu %10llu %10llu %10llu\n",
+		   dev_name(dev), status_str, resumes, suspends,
+		   active_time, suspended_time,
+		   last_suspended, min_suspended, max_suspended);
+
+	return 0;
+}
+
+static const struct seq_operations pm_runtime_summary_sops = {
+	.start	= rpm_summary_seq_start,
+	.next	= rpm_summary_seq_next,
+	.stop	= rpm_summary_seq_stop,
+	.show	= rpm_summary_seq_show,
+};
+DEFINE_SEQ_ATTRIBUTE(pm_runtime_summary);
+
+static int __init pm_runtime_debugfs_init(void)
+{
+	if (!devices_kset)
+		return -ENODEV;
+
+	debugfs_create_file("pm_runtime_summary", 0444, NULL, NULL,
+			    &pm_runtime_summary_fops);
+
+	return 0;
+}
+late_initcall(pm_runtime_debugfs_init);
+#endif /* CONFIG_DEBUG_FS */
diff --git a/drivers/base/power/sysfs.c b/drivers/base/power/sysfs.c
index 13b31a3adc77..e8012189a3c7 100644
--- a/drivers/base/power/sysfs.c
+++ b/drivers/base/power/sysfs.c
@@ -156,22 +156,9 @@ static ssize_t runtime_status_show(struct device *dev,
 	} else if (dev->power.disable_depth) {
 		output = "unsupported";
 	} else {
-		switch (dev->power.runtime_status) {
-		case RPM_SUSPENDED:
-			output = "suspended";
-			break;
-		case RPM_SUSPENDING:
-			output = "suspending";
-			break;
-		case RPM_RESUMING:
-			output = "resuming";
-			break;
-		case RPM_ACTIVE:
-			output = "active";
-			break;
-		default:
+		output = rpm_status_str(dev->power.runtime_status);
+		if (!output)
 			return -EIO;
-		}
 	}
 	return sysfs_emit(buf, "%s\n", output);
 }

-- 
2.47.3

