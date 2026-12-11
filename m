Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998298;
	b=5gPzf+1HiOdABPTuIEJkxguuDQKRIgQuis7HdTlU3Dqw3O8MNE+12+HKJz2GNwNPsHqh
	 9CUJxj/gx5mCoxTZeWuu2kMDOK48IQEzhNvN79CWCMeSd18jGeOb+3eBSzcqc3xqtLJgH
	 gP02WFh1Y9gXcnrgm2gcWfOV9HYfedZZUAvaiMFvlRVN+G85TiDfX/ZHW456JBoE8a7pI
	 PXD8zUUPPSefkLVVJgGdQlklS1IRUdALTuZ1kkpLQxnNCHbDHgGw4+kUIMcdthewA/uw7
	 M7sDCovDnUA2OF3cb+ff3mAQrQxGe6MuJdNgJHAMX8smdedVVmXPP21tnY8KpARjStQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lVpX7txGL7j/vz9WaZzhiUzkZXBp1eQcfNhte5kDo6o=;
	b=0nsuyThD/ukf3k2+Kn+YaKOTp4ULCtzOJHzpLgbVLz1a0JoqyAQNb5LW5c2FoEDoJFFg
	 xt8EQ3XohP4q8vUjkMfWOpXbnBeLUPCwACZrgIrBKIxY56FIzSZX4Xm4pkGEq5XYLsRHb
	 w/qiiYdllAsLzOXXu2DY0LhUd3IXweP+IBZz13v84nxADQi0g1YHyFh7wY5f4b/CST8z6
	 NRKdRjQERCQ3o0F2AFQyyRw7HgEdj+wYYkpT/omFBldAgqROVNdZXCciotwgHNVn5XE5H
	 Ofl+8tXgQd/iZJ2r/FWd5q8S983fxt2NoPn5dLgHcyFOwP+B+Jj2Xxv6Hy423f+yCnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Xz1vCS+8;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9642A60A263D
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9642A60A263D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Xz1vCS+8
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491846221ffso560546f8f.3
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998296; x=1797603096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lVpX7txGL7j/vz9WaZzhiUzkZXBp1eQcfNhte5kDo6o=;
        b=Xz1vCS+8qwqB0J1nwOad0Dra9UHNXxLa+FsncuK5PYCuhmsQ0+B5I+OOdNLobmE3+q
         syLBSp7ih3NUMLg5CWXQxiw04lxHzKBaeSedmnx0zl/9HWZsartVQabf0Txb7Yimix2h
         M1J7c0LfZUk27F4f1Gb629PXN1QyEan/L94XeRsHT36SHAA8Jol1RGBKW4fCtu5wM163
         8+rfY22suxES5jSfUjdEzopMryNfElSCWDA9ayn5rtg4Vm52UaI7pyDNUjgK8CaSvLnE
         gALbK4b72PR1K+AdjHwPCCmpRkMw2eC++byyaIvr4NukZjQmVEoAIx49AkbA8/XgWDt0
         Hrkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998296; x=1797603096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lVpX7txGL7j/vz9WaZzhiUzkZXBp1eQcfNhte5kDo6o=;
        b=VRMhmaf6ht3WfR7lRUetfSckldZ9y6OKzhIW3YAOKE+Y90hAfpQPeg96uks7/+ei/C
         RfeC+921x/csrqB00i5uZ/0noCGl7AViL7H9JkOI8oHSpfLT2VeY3gtb59ZblBi4Vv+I
         0za38wyEfCO3XfCdBFTzq/C9l65Pm+4sgaCtTKwIChJyUkPldpXd62Nt1QClWJv3JPLf
         8M8Pr9/REp2Lb4Op/5DMRpDnjN52//zzS8C+YSvQos3QTjs3/VFxRJvfmBAJA5tedXBT
         Zc8EpUzUB8qVdP+0JFnH2ggcl4Gk2J0jUEFmipdexVKfY90UZMqfnm/a6GlzVHcwPHSD
         dK/w==
X-Forwarded-Encrypted: i=1; AL+hErFrXVQDvwgclx1em7t6+Cv6VOEi+ovbafBxW9Pld1QO9nu1woBj6QtRXLLwVCGdn/V+ii8SnUZToA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGK6UsVkNApIe7FELreexQTdBcZ2dH4TSNyoOt4huL7DnDIzEwx
	viaJ+qwgJt5j4ZO93z8RWyU3/vVzloPCkJPG+eui7PVWjALaw+GhKqLMazmJTVZcbpQ=
X-Gm-Gg: AZFdTZcnoQ6UepyFpTKVm2LC+NqZhNU/FpbysxlZo3ElaMG3VdluzvDrvHrtqY2ApVc
	nCjm/q/MJsOvWm5Z3ToIJYtSo8T0MVCgRaaCyNBmbO4WVqJP0uBxKxfOupJbM+/bFt8ZRA2H65a
	SWfpA1Cbz4njPYLT4OMEACvxwDoZHzMHxJRLh07KIDtil5VGPGPBzdn8as1HqL6WQQbZTCSWLlK
	JvQLgVv2ASS73k4Vtz1VGsPuM2YavYY8sLh7rtMc+NUlg+47QChVo61Rr+9zJqNXFzDWghMImYX
	VAN+be2pMYblgr5lj4+vA1JUB+i7pbLU9jm+FZBJsG2MRRpCNPAWJmjCX34FlSJcvIDoBGd3LEG
	GJ2tj5Qyw3wfhcJWGyw3ChTf+TExS3GxHfMFYy0dMwrR0NlZRTsZ3E4XIFw9su3k2qKjYWbHqpJ
	zW2BOFcmHuolYIdsMlUC/j9E4z6j9ddpdKFM4yeJ72WANTho9TuKl16bCBDs1sgZhwZ+19jhZAr
	gtc7Fx9e+c/i2YAo19aGqpkvBNHwIans9x3L/aD0h/4HcNyeRY9D1cmAmaJwbBpsLuZ2aZ/NIrt
	/vrV/zKak9mwrzBjLzk7viwbp33uvngI6fSTSjfsC7QYstvnOx85qG+W+//4ZAuTsf4=
X-Received: by 2002:a5d:5f50:0:b0:4e4:3cc1:d565 with SMTP id ffacd0b85a97d-4e43cc1d5f9mr1263708f8f.15.1796998295933;
        Fri, 11 Dec 2026 06:11:35 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:35 -0800 (PST)
From: Vincent Guittot <vincent.guittot@linaro.org>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	lukasz.luba@arm.com,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	tj@kernel.org,
	void@manifault.com,
	arighi@nvidia.com,
	changwoo@igalia.com,
	sched-ext@lists.linux.dev
Cc: qyousef@layalina.io,
	christian.loehle@arm.com,
	pierre.gondois@arm.com,
	sshegde@linux.ibm.com,
	kayracizmeci@gmail.com,
	tim.c.chen@linux.intel.com,
	elif.topuz@arm.com,
	qiliang.yuan@linux.dev,
	Vincent Guittot <vincent.guittot@linaro.org>
Subject: [PATCH 08/20 v4] sched/fair: Prepare select_task_rq_fair() to be called for new cases
Date: Fri, 11 Dec 2026 15:11:06 +0100
Message-ID: <20261211141119.1442608-9-vincent.guittot@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211141119.1442608-1-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Update select_task_rq_fair() to be called outside of the 3 current cases:
- wake up
- exec
- fork

We want to select a rq in some new cases like pushing a runnable task on a
better CPU than the local one. In such case, it's not a wakeup , nor an
exec nor a fork. We ensure to not disturb these cases but still go through
EAS and fast-path.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 75 +++++++++++++++++++++++++++++----------------
 1 file changed, 48 insertions(+), 27 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 4021ff44a1be..3d34a708a22c 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -6212,6 +6212,18 @@ static void sync_entity_load_avg(struct sched_entity *se)
 	__update_load_avg_blocked_se(last_update_time, se);
 }
 
+/*
+ * Synchronize task load avg of dequeued entity without locking
+ * the previous rq.
+ */
+static void sync_task_load_avg(struct task_struct *p)
+{
+	if (task_on_rq_queued(p))
+		return;
+
+	sync_entity_load_avg(&p->se);
+}
+
 /*
  * Task first catches up with cfs_rq, and then subtract
  * itself from the cfs_rq (task must be off the queue now).
@@ -8854,7 +8866,7 @@ static inline int sched_balance_find_dst_cpu(struct sched_domain *sd, struct tas
 	 * prev_cpu's last_update_time.
 	 */
 	if (!(sd_flag & SD_BALANCE_FORK))
-		sync_entity_load_avg(&p->se);
+		sync_task_load_avg(p);
 
 	while (sd) {
 		struct sched_group *group;
@@ -9367,7 +9379,7 @@ static int select_idle_sibling(struct task_struct *p, int prev, int target)
 	 * that the task fits with CPU's capacity.
 	 */
 	if (sched_asym_cpucap_active()) {
-		sync_entity_load_avg(&p->se);
+		sync_task_load_avg(p);
 		task_util = task_util_est(p);
 		util_min = uclamp_eff_value(p, UCLAMP_MIN);
 		util_max = uclamp_eff_value(p, UCLAMP_MAX);
@@ -9961,7 +9973,7 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
 
 	target = prev_cpu;
 
-	sync_entity_load_avg(&p->se);
+	sync_task_load_avg(p);
 	if (!task_util_est(p) && p_util_min == 0)
 		return target;
 
@@ -10109,46 +10121,55 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
 }
 
 /*
- * select_task_rq_fair: Select target runqueue for the waking task in domains
- * that have the relevant SD flag set. In practice, this is SD_BALANCE_WAKE,
- * SD_BALANCE_FORK, or SD_BALANCE_EXEC.
+ * select_task_rq_fair: Select a target runqueue for the task.
+ * There are 2 ways to select the target runqueue:
+ * - The fast path which only looks for an idle CPU in the LLC or the smallest
+ *   asymmetric domain (i.e. the lowest domain with all compute capacities).
+ * - The slow path which looks for the idlest CPU in the highest domain with
+ *   the relevant SD flag set.
  *
- * Balances load by selecting the idlest CPU in the idlest group, or under
- * certain conditions an idle sibling CPU if the domain has SD_WAKE_AFFINE set.
+ * In practice, WF_EXEC and WF_FORK uses the slow path whereas WF_TTWU and no
+ * flag (Push) uses the fast path.
  *
- * Returns the target CPU number.
  */
 static int
-select_task_rq_fair(struct task_struct *p, int prev_cpu, int wake_flags)
+select_task_rq_fair(struct task_struct *p, int prev_cpu, int select_flags)
 {
-	int sync = (wake_flags & WF_SYNC) && !(current->flags & PF_EXITING);
+	int sync = (select_flags & WF_SYNC) && !(current->flags & PF_EXITING);
+	int want_sibling = !(select_flags & (WF_EXEC | WF_FORK));
+	int new_cpu, cpu = smp_processor_id();
 	struct sched_domain *tmp, *sd = NULL;
-	int cpu = smp_processor_id();
-	int new_cpu = prev_cpu;
-	int want_affine = 0;
 	/* SD_flags and WF_flags share the first nibble */
-	int sd_flag = wake_flags & 0xF;
+	int sd_flag = select_flags & 0xF;
+	int want_affine = 0;
 
 	/*
-	 * required for stable ->cpus_allowed
+	 * Required for stable ->cpus_allowed
 	 */
 	lockdep_assert_held(&p->pi_lock);
-	if (wake_flags & WF_TTWU) {
+
+	if (select_flags & WF_TTWU) {
 		record_wakee(p);
 
-		if ((wake_flags & WF_CURRENT_CPU) &&
+		if ((select_flags & WF_CURRENT_CPU) &&
 		    cpumask_test_cpu(cpu, p->cpus_ptr))
 			return cpu;
+	}
 
-		if (!is_rd_overutilized(rcu_dereference_root_domain(this_rq()->rd))) {
-			new_cpu = find_energy_efficient_cpu(p, prev_cpu);
-			if (new_cpu >= 0)
-				return new_cpu;
-			new_cpu = prev_cpu;
-		}
+	/*
+	 * We don't want EAS to be called for exec or fork but it should be
+	 * called for any other case such as wake up or push callback.
+	 */
+	if (!is_rd_overutilized(rcu_dereference_root_domain(this_rq()->rd)) && want_sibling) {
+		new_cpu = find_energy_efficient_cpu(p, prev_cpu);
+		if (new_cpu >= 0)
+			return new_cpu;
+	}
 
+	if (select_flags & WF_TTWU)
 		want_affine = !wake_wide(p) && cpumask_test_cpu(cpu, p->cpus_ptr);
-	}
+
+	new_cpu = prev_cpu;
 
 	for_each_domain(cpu, tmp) {
 		/*
@@ -10182,8 +10203,8 @@ select_task_rq_fair(struct task_struct *p, int prev_cpu, int wake_flags)
 	}
 
 	/* Fast path */
-	if (wake_flags & WF_TTWU)
-		return select_idle_sibling(p, prev_cpu, new_cpu);
+	if (want_sibling)
+		new_cpu = select_idle_sibling(p, prev_cpu, new_cpu);
 
 	return new_cpu;
 }
-- 
2.53.0

