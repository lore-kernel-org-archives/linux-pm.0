Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036267;
	b=uySv6pPNnnaAMRW53XvLidGDy0hjvKXd2uJmiw+Fff2y6KBfcPav1rtrD9i1VoXvVHZa
	 5j3I6tnRFuFnsl5bpw7hVqs1JG6qtkVVILwQ68bnLPygHvagnP0HyAthZTSyNToG1YiKh
	 8omhMJ5ByL3aT+lWu8pNJBulDI5rMQ9bw67W/SkV1TNuBgVV/gOQj3RMTdyZZQ+NyHkm8
	 +d111r+QCSfB+oZGpyHTODNgTcxsf23nQ3/tnbHMwPlrvSuHxrjT1dVZnWYKprextYtt7
	 sPiZvulWIgNq8NgoODlwJ0s0OQ+YfDUiEjj2iq4h5rZgN9pefdloY2ZrEAyGOO61oVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036267;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qSzA1I+G1w38RYiMpHbXj1otXNOlAtuFKdNmWNGupWc=;
	b=vhtbG8OFSq4+i2hXNAHxNw4rb3l98OiuEUQJPs/w5bIy0yUjDajGe0r0DoboxC+dopGp
	 DP51XUVIpkKuXTu4iOs50L43OaNKyvOnhKawgIMS3vkXd5ysBHl3BNiKLiWbkjXWBDsQH
	 vVcHnYHU93dMZLY84P0efo3h5zU+mHwuNMJhklziqLbAP1fEMAGUZhlWlaPcUmpovzwVC
	 79FShrH6ugVyoTOAvIQfFPHnirn5g5TWtMjVR2ZmRo6JDwK+mJ89d8Ng+QAG9PmqLKz7G
	 VYAkX3LqoIJ8Fju6oP8FnMcqzO3Qf24iqSAeg75AafxMpxVEU+rk6No2sr5D7dGn4ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcKsI9mB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9916C606A331;
	Mon, 30 Nov 2026 10:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcKsI9mB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2AB31F00A29;
	Mon, 30 Nov 2026 10:57:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036266;
	bh=qSzA1I+G1w38RYiMpHbXj1otXNOlAtuFKdNmWNGupWc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AcKsI9mBikpVaO3AlvKNKtYxHzcWG9Edd1DGPe/9Zw4nFW1ijpqPQ70/ANbO083bn
	 uMtkKyJLGcceUbOrQ58DizttfnFos97U3ddhbMUJAnqHNOocTN12ZjLXbsr+nqlr1c
	 aTFhwv/JnEsC3p08dHaaDEJ9a43pM9y9eC4k29q/zBe5jhQouD5xt4SY8qZsipnPra
	 jpdCDW9IFvu+IcoztKX8ZcNHuAbtophw38gu/v70uZvg4hH+sU6eBe5pQcq66ewDux
	 GrPy4mLrSVU9nexN2ybEyuyuCiT0eqi2c7pHahzNgbRnqdn1ozw4cgP9PYiS2ybkRB
	 YN4x+LG0JvYgg==
From: Joshua Crofts <crofts@kernel.org>
Date: Mon, 30 Nov 2026 11:57:38 +0100
Subject: [PATCH v4 2/2] PM: runtime: add debugfs entry for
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
Message-Id: <20261130-pm-runtime-summary-v4-2-154a4c079ea7@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036261; l=3387;
 i=crofts@kernel.org; s=20260422; h=from:subject:message-id;
 bh=T84dSMHu6qChOVgVNukZ2I3By8UNsT6vNc+zEF1Xw5E=;
 b=YISc660vhK3EHV6cZM+nHV0aYRfU9hSD2kmMlHRkpzUb5kwG61B/ForzNveaVDCl3TCz/yTqa
 /DLR6MO00WFDznqdNGPfmV7zgfZB9UckSidHX24GygT8SImZv/4f7Ny
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=Xd+UVoRPiiI0K3LHQ2XIcXmO0jvVuFTv9eTx3lgBphI=

Add a debugfs entry for showing the runtime statistics for devices with
PM runtime enabled.

Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
 drivers/base/power/runtime.c | 86 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
index 5b010abede5d..ae475da01e03 100644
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
@@ -2205,3 +2207,87 @@ bool pm_runtime_need_not_resume(struct device *dev)
 }
 
 #endif /* CONFIG_PM_SLEEP */
+
+#if defined(CONFIG_DEBUG_FS) && defined(CONFIG_PM_SLEEP)
+static void rpm_summary_show_dev(struct device *dev, void *data)
+{
+	struct seq_file *s = data;
+	unsigned long flags;
+	u64 active_time, suspended_time;
+	u64 last_sleep, min_sleep, max_sleep;
+	u64 resumes, suspends;
+	const char *status_str;
+	bool enabled;
+
+	spin_lock_irqsave(&dev->power.lock, flags);
+
+	enabled = pm_runtime_enabled(dev);
+	if (!enabled && !dev->power.resume_count && !dev->power.suspend_count) {
+		spin_unlock_irqrestore(&dev->power.lock, flags);
+		return;
+	}
+
+	update_pm_runtime_accounting(dev);
+
+	switch (dev->power.runtime_status) {
+	case RPM_ACTIVE:
+		status_str = "active";
+		break;
+	case RPM_SUSPENDED:
+		status_str = "suspended";
+		break;
+	case RPM_SUSPENDING:
+		status_str = "suspending";
+		break;
+	case RPM_RESUMING:
+		status_str = "resuming";
+		break;
+	default:
+		status_str = "unknown";
+		break;
+	}
+
+	active_time = dev->power.active_time;
+	suspended_time = dev->power.suspended_time;
+	resumes = dev->power.resume_count;
+	suspends = dev->power.suspend_count;
+	last_sleep = dev->power.last_suspended_time;
+	min_sleep = dev->power.min_suspended_time;
+	max_sleep = dev->power.max_suspended_time;
+
+	spin_unlock_irqrestore(&dev->power.lock, flags);
+
+	do_div(active_time, NSEC_PER_MSEC);
+	do_div(suspended_time, NSEC_PER_MSEC);
+	do_div(last_sleep, NSEC_PER_MSEC);
+	do_div(min_sleep, NSEC_PER_MSEC);
+	do_div(max_sleep, NSEC_PER_MSEC);
+
+	seq_printf(s, "%-32s %-12s %8llu %8llu %12llu %12llu %10llu %10llu %10llu\n",
+		   dev_name(dev), enabled ? status_str : "disabled",
+		   resumes, suspends, active_time, suspended_time,
+		   last_sleep, min_sleep, max_sleep);
+}
+
+static int pm_runtime_summary_show(struct seq_file *s, void *unused)
+{
+	seq_printf(s, "%-32s %-12s %8s %8s %12s %12s %10s %10s %10s\n",
+		   "Device", "Status", "Resumes", "Suspends",
+		   "Active(ms)", "Suspend(ms)", "Last(ms)", "Min(ms)", "Max(ms)");
+	seq_puts(s, "--------------------------------------------------------------------------------------------------------------------------\n");
+
+	dpm_for_each_dev(s, rpm_summary_show_dev);
+
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(pm_runtime_summary);
+
+static int __init pm_runtime_debugfs_init(void)
+{
+	debugfs_create_file("pm_runtime_summary", 0444, NULL, NULL,
+			    &pm_runtime_summary_fops);
+
+	return 0;
+}
+late_initcall(pm_runtime_debugfs_init);
+#endif /* defined(CONFIG_DEBUG_FS) && defined(CONFIG_PM_SLEEP) */

-- 
2.47.3

