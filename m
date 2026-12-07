Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632506;
	b=b4glnVij9FpubZSYh2Ro8wkUFpn4TRnKzqx2HSC6WvAzgjILeQiIeUUG3GOmix7vJSXa
	 WsWQhevrqxmQMvQP2SDv+glirhKwkQjXAnEtIWDATlwWhAwbkXbSjnr5n1zvnpH3mlYhb
	 kTHO0ZEsq7BZ7mOYGteP3s8bld9yQZcmHVPeAU1RizB/KlIJ+wYEUs8Q+9fTzU85F6li9
	 t44yOjddCYvCbI0blHO3bRyL9ef+qUwY6aUifFunWa0rpwCXWBMgr/Qa5wxGIiRyGgMRJ
	 lsB6lzH7FwIi2lqsaT9WaUh4xGGELGrJYCTESlzLfYHu4iWZpYVDLTONqgt7k45LDXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632506;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IzeEmpcJYlOyj0drEcBTURtCYNXEU6m5USUfaotRkxM=;
	b=jFdeo1nvhvm1b8+5uVheRhWkCy1iglH6QF1TaSoPI0035W7vyURQiBtYhQZLOq4yDei/
	 QOrV8JqTqqpJplIzazcJbLk8gw3Ifkne59aIa3DxBxm8NVto5eeZZGJE1PWnqlGSIRhGK
	 ynGM3t232QLzq6hGw0IAuLAiqb/0PwqNgk8075Nni8mVOSXQxzCwhWHyOrBvQZ2KVeqZS
	 NoRScw5ImEEgNCxXiHCD3VFYwWVZEVvaWFfln72281IMVy7u0xWJ7oK2j4aIaUvCKxnTN
	 2JzmI87PKNCIKLAu+E41RzRnLJMigYJbb9dwghfyP2Ji7zemS9hlMkOankHNv2np7YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YG+hDBGn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83850606A33E;
	Mon,  7 Dec 2026 08:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YG+hDBGn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FCF51F00A13;
	Mon,  7 Dec 2026 08:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632506;
	bh=IzeEmpcJYlOyj0drEcBTURtCYNXEU6m5USUfaotRkxM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=YG+hDBGnzy8WDe5AbiFsqB+HznIFZ4BLv8oKhhpjUna2tDa0eejULoY63V0TW/sUw
	 MDXJsHJSYL/G2vL/tGus/0FQhz09hFerEABKJgxu18KjmKuI3xiNK2xy/IBrfWXhDO
	 8kUP7755kiSgRdggg3wp/f782LreJrzxWrQrT6J6xSJX2O8N2181UkhTIqeSMJ/XfC
	 2j9ID1vds3LgbMOEYX9DezcZOE7lO+81L9IAie7FNnn4bk6gyjoxLsrnP+eh5108P1
	 o1F7sxiLnR4rShiixhFmTv+Fm/WmqyKKCyN3d2e5g4om4YHJymt3SoC8hBRumlDr26
	 wSM+Sjx0MmqrQ==
From: Joshua Crofts <crofts@kernel.org>
Date: Mon, 07 Dec 2026 09:34:55 +0100
Subject: [PATCH v5 2/2] PM: runtime: add debugfs entry for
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
Message-Id: <20261207-pm-runtime-summary-v5-2-c95472bcb19f@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796632502; l=3387;
 i=crofts@kernel.org; s=20260422; h=from:subject:message-id;
 bh=OehYyok+I1cRMw58utr95qKLZ/oM5FWCMavEC0ia/C0=;
 b=Oby4eLS4S4MPORu2pOEf3DhIhk1Jvkis6JM26NWbyLKzy+hx+dDx+MWVjwpOBHvAP7Iu5UEmO
 DAVt8453FtgCj5/xrMrW7Q+qDUq+abZgv/NIyys4eyAJqJ0wg6b6Ak1
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=Xd+UVoRPiiI0K3LHQ2XIcXmO0jvVuFTv9eTx3lgBphI=

Add a debugfs entry for showing the runtime statistics for devices with
PM runtime enabled.

Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
 drivers/base/power/runtime.c | 86 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
index 9737e83945ee..c08f6a9c6781 100644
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
@@ -2217,3 +2219,87 @@ bool pm_runtime_need_not_resume(struct device *dev)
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

