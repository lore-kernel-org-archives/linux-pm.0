Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591664;
	b=kr1RTGkkd/NM24W6LDgxZbgJKiPECLvpawNfHLEmSVrNgi9PDxmeVgyIeZAf1RUXq1L6
	 eWJd4uNtllzULdYscOU11V5tzFWiRRE7ytS3DqlBbsJnECG6EIOY/vOCIKx3Qp5ldMHhU
	 QtXJg+TXgUdeULdDUy6jjnNrq7TpWv1zNHldT5ndOi6k4PGw2xbUCNCExJUPseZnx6opu
	 RXVDnSVQzR6yh9RmpyKYpprsIJluMYmzIS/OAapFWXHDeBzRj+q3SUpU7cFmEtMfvm4+N
	 PelgihknPAjnEaYhx1oNG23diKLBUHDWUnBEeKtI21QzbDsUaGCHI/MWG27hb6MIuIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591664;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6pVn0kbMkC9cb8oab5xF2TB/qo1HPwkI+pjnV06Mf2E=;
	b=MV6VBeOinKeSdKv9gar373YB0mz1XeR6cmrbymngoSs/xIj8CLB75l+juWgHjVQZO+Ow
	 tAQLOx/YiLvppE7R3sdPiQ1Ff2lNEsOHQJx6U7JukZbZzrxzGUKPrXhgta5Q4HOC0gQtz
	 bI6xAslgiUM/TM1dlA29sGX8RfI9C9aaswe6jj2HLnzngNnXanYCekWR5JuENbrbNlCPd
	 EYcmKPyx3GQQX8msvjxOI15Ok0viJXyaNU6OTMtU/5VWBDx/PqmpFGBbyaDFYdRb1gxd6
	 R5yFZR542gTWcz7wVf/5oVEArLl4eZMcXwVERk2yHdOI++XhnJxyOu5N6mriT9dkdGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ch9uXPiR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C94606A32D
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 11:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ch9uXPiR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3B251F000D9;
	Fri, 18 Dec 2026 11:01:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591664;
	bh=6pVn0kbMkC9cb8oab5xF2TB/qo1HPwkI+pjnV06Mf2E=;
	h=From:Date:Subject:To:Cc;
	b=Ch9uXPiRuF8dzdBsmHPqOzHJXvsz+p2JCjvvJQvoJd80/4R5cK2SFC/oVbB575c+p
	 uk9xD3bLiVxl/jzOJtYrm52Ps75+TGQFIJaxHSu29naha4B+Nc6oN13+aKA8tq85CA
	 qofQVIUyexQIfNw1YKHNP0S40bZT/r+XxWeWkelTHEhP0mHF3I4JmDfRT3Pcidx6Z1
	 /TG8dp9DhmLX5hNEun7bqeOrbJeOAx2o0/i8dlzVsk1RSs5djtd7Uro+XrXmR+jrBT
	 HfBQT6s0qr8NXCb62zVBWB5N7AnhJ1xSjkBUQuKF82+fr/APIjn1nBk8oAcesxH79o
	 CPhzz+frGStSQ==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Fri, 18 Dec 2026 12:00:56 +0100
Subject: [PATCH] cpufreq: Assign separate lockdep classes to policy QoS
 notifiers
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
Message-Id: <20261218-topic-cpufreq_devfreq_lockdep-v1-1-6cdb7864f2fd@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWduEzgKJVzHGwMyPjhpaWyAmh
 LtbcfXybd5KGcmQ6VStlLBYtjAW+ENFcu/GG5xpMXHNjWffuilEEydxHhLeV8Wy9xXkqYiuk75
 RPtbK2lJ5xITBPvv/fPk7z/0DMv2mtG1fWXVoLoEAAAA=
X-Change-ID: 20261218-topic-cpufreq_devfreq_lockdep-acb6d270d2d8
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Matthias Kaehlcke <mka@chromium.org>, Leonard Crestez <cdleonard@gmail.com>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, 
 linux-pm@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797591661; l=2857;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=+SW8Cczx7nuSwgIxV2K3tCrmgEszdjKP1/9PF5c9MD8=;
 b=lJFsjFBtoLT7nTQoyMR9yO5vW4+PgNAly5JV5TAcBP0JI+cijO8Kqv80BxDIULhlHWQvkf2CG
 HeoPpV/aWXLCm2L7j3/S8nKHEVUE0Ts/sfIzxHTKu13Lr+LTN8bFMPs
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

freq_constraints_init() initializes both min_freq_notifiers and
max_freq_notifiers via BLOCKING_INIT_NOTIFIER_HEAD(), which assigns the
same static lockdep key to the rwsem of every struct freq_constraints
instance.

As a result, lockdep conflates cpufreq's policy->constraints notifier
rwsems (acquired under subsys_interface_register()'s subsys mutex during
cpufreq_online()) with dev_pm_qos's qos->freq notifier rwsems used by
devfreq devices (acquired around devfreq->lock in qos_notifier_call()).
When a devfreq driver such as UFS also acquires locks under
devfreq->lock that tie into cpu_hotplug_lock (e.g. &shost->scan_mutex ->
&set->tag_list_lock -> blk_mq_cpuhp_lock -> cpu_hotplug_lock), lockdep
reports a false-positive circular locking dependency:

  &devfreq->lock --> subsys mutex --> &(c->notifiers)->rwsem

Assign dedicated lock_class_key instances to
policy->constraints.min_freq_notifiers.rwsem and
policy->constraints.max_freq_notifiers.rwsem in cpufreq_policy_alloc()
so that cpufreq policy QoS notifiers are tracked independently from
dev_pm_qos frequency notifiers.

Fixes: 36a8015f89e4 ("PM / QoS: Restore DEV_PM_QOS_MIN/MAX_FREQUENCY")
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
This did indeed trigger a warn on a Qualcomm SC8280XP CRD device where
UFS and GPU use devfreq.
---
 drivers/cpufreq/cpufreq.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 48b2ccaa8c0b..3242a75f7983 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -21,6 +21,7 @@
 #include <linux/device.h>
 #include <linux/init.h>
 #include <linux/kernel_stat.h>
+#include <linux/lockdep.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/pm_qos.h>
@@ -1247,6 +1248,8 @@ static void cpufreq_policy_put_kobj(struct cpufreq_policy *policy)
 
 static struct cpufreq_policy *cpufreq_policy_alloc(unsigned int cpu)
 {
+	static struct lock_class_key min_freq_notifiers_key;
+	static struct lock_class_key max_freq_notifiers_key;
 	struct cpufreq_policy *policy;
 	struct device *dev = get_cpu_device(cpu);
 	int ret;
@@ -1284,6 +1287,10 @@ static struct cpufreq_policy *cpufreq_policy_alloc(unsigned int cpu)
 	}
 
 	freq_constraints_init(&policy->constraints);
+	lockdep_set_class(&policy->constraints.min_freq_notifiers.rwsem,
+			  &min_freq_notifiers_key);
+	lockdep_set_class(&policy->constraints.max_freq_notifiers.rwsem,
+			  &max_freq_notifiers_key);
 
 	policy->nb_min.notifier_call = cpufreq_notifier_min;
 	policy->nb_max.notifier_call = cpufreq_notifier_max;

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261218-topic-cpufreq_devfreq_lockdep-acb6d270d2d8

Best regards,
--  
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

