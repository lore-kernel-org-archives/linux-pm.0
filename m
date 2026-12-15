Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347142;
	b=GvQgh6NC1urmXfpQTVd0QL3JrULoFA+za3hUjXx0rvsGsl+YrxOqkYWH1/F1oFOxSyKt
	 hZbBH+rAZ0H31wuCoGfu2PL6XOrXsF2viP2dYxtPBLuP656vyfdON8g9+UW7boeNpgTlm
	 AmrY9Mkq32bsPVO98yWZ9mFL7Ujc3FQ1Xe971R4VqxxqUfaS8pXt1N7xaNuqSYIrusAK3
	 OvNCFCIZOh2+FP7TneLJeEZUcukPMVmnt7lf/tcN6y1U/wuQyf0XOZ6SuDYG74LVYy6DH
	 SIMLaXNXuAJOMYASTIaFTExxB/oqcJE6NiO8yoIm6ddClMGyUEy/ckql/bS4WcdYifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347142;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+ih+7Bsnyu4slMEbB/wy3mW5jRFQbEAeRRU3LrfrjBE=;
	b=XnNuyDn/hG89XxwT74ht/KekCasGb7haVBQL0lUbECKwR+Neu8jix88gQwEIFWCk6FSh
	 2KEhnZyM5eZMfryDtIUCfOmMOSlu+6OTPsHgnFyVN9j25Nxf0sN3OBAkNcKvI1R3+MrDs
	 jiE56wD72Fe51VSwMEdYqopRbARf8wYZVCz2yeEGgiYeMTDK8Dnqv4a3jjD6zK7lyrIZN
	 MFBc2XBwgzh6jVyT1TzCMaJgiS7fMs6tgyo54Yvh00pP1mi+j3jtEo1Vf4SD0zK6Cf2fJ
	 4XivPmhev1+qB+iMzYIqO3v6B/W88MRv0NxgfysrV8TqS+GOF16v5D7jJYBXmORQDbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HohlRzXJ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2EFEB606A339;
	Tue, 15 Dec 2026 15:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EFEB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HohlRzXJ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E18691476;
	Tue, 15 Dec 2026 07:05:37 -0800 (PST)
Received: from e123648.arm.com (unknown [10.57.22.48])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 284693F632;
	Tue, 15 Dec 2026 07:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797347140; bh=xHmt3my7RCkqUpX4bQQZr8fT+6oqKLKrQTLyEaOzBX8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=HohlRzXJ7KIzzHSK2tTfiLBdh1DvBkidDjnh9n7KpQrBvnzc+96Fc0oiLoTCfOu9D
	 E+ITsqJI62OFqfXS7UTPxoHmRDu9BwNj4fg+HJdLRuMcECjM+zyLtuLr3OevhiJb+1
	 5IHL6gCS7HQQqsk+yJSRUy28m/SStqxX3XO+6lkM=
From: Lukasz Luba <lukasz.luba@arm.com>
To: rafael@kernel.org,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org
Cc: dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] sched/fair: Use one EM table per performance domain in EAS
Date: Tue, 15 Dec 2026 15:05:28 +0000
Message-Id: <20261215150529.304774-2-lukasz.luba@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261215150529.304774-1-lukasz.luba@arm.com>
References: <20261215150529.304774-1-lukasz.luba@arm.com>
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

Energy Aware Scheduling (EAS) estimates the energy cost of placing a
waking task on a CPU by comparing the energy of the performance domain
(PD) with and without the task.

Each call to em_cpu_energy() looks up the Energy Model (EM) table
independently. RCU keeps the table alive, but a concurrent EM update
can replace it between the baseline and candidate estimates.

If the update lowers the cost of a performance state, the estimated
energy with the task can fall below the baseline without the task.
find_energy_efficient_cpu() interprets this as a change in CPU
utilization and stops evaluating candidates.

Use em_perf_state_from_pd_all() in find_energy_efficient_cpu() to
look up the EM table once per PD. Pass the same table through
compute_energy() to em_cpu_energy() for the baseline and all candidate
placements in that PD. The existing RCU read-side critical section in
the wakeup path keeps the table valid throughout the comparison.

Fixes: 977230d5d503 ("PM: EM: Introduce em_dev_update_perf_domain() for EM updates")
Cc: <stable@vger.kernel.org>
Signed-off-by: Lukasz Luba <lukasz.luba@arm.com>
---
 include/linux/energy_model.h | 43 +++++++++++++++++++++++++++++++-----
 kernel/sched/fair.c          | 20 +++++++++++------
 2 files changed, 50 insertions(+), 13 deletions(-)

diff --git a/include/linux/energy_model.h b/include/linux/energy_model.h
index c909a8ba22e8..e7117b617dac 100644
--- a/include/linux/energy_model.h
+++ b/include/linux/energy_model.h
@@ -224,10 +224,38 @@ em_pd_get_efficient_state(struct em_perf_state *table,
 	return max_ps;
 }
 
+/**
+ * em_perf_state_from_pd_all() - Get the performance states of a PD
+ * @pd: Performance domain for which the states are requested
+ *
+ * Similar to em_perf_state_from_pd(), but accepts any RCU read-side
+ * critical section. An explicit rcu_read_lock() is not required when
+ * preemption or interrupts are already disabled, as in the scheduler
+ * wakeup path.
+ * This function must be used only for CPU devices. There is no validation.
+ * It is called from the scheduler code quite frequently.
+ *
+ * The caller must remain in the RCU read-side critical section for
+ * the entire duration of the performance states table access.
+ *
+ * Return: A pointer to the array of performance states of @pd.
+ */
+static inline struct em_perf_state *
+em_perf_state_from_pd_all(struct em_perf_domain *pd)
+{
+	struct em_perf_table *table;
+
+	lockdep_assert(rcu_read_lock_any_held());
+
+	table = rcu_dereference_all(pd->em_table);
+	return table->state;
+}
+
 /**
  * em_cpu_energy() - Estimates the energy consumed by the CPUs of a
  *		performance domain
  * @pd		: performance domain for which energy has to be estimated
+ * @table	: pointer to the performance states table
  * @max_util	: highest utilization among CPUs of the domain
  * @sum_util	: sum of the utilization of all CPUs in the domain
  * @allowed_cpu_cap	: maximum allowed CPU capacity for the @pd, which
@@ -241,15 +269,13 @@ em_pd_get_efficient_state(struct em_perf_state *table,
  * a capacity state satisfying the max utilization of the domain.
  */
 static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
+				struct em_perf_state *table,
 				unsigned long max_util, unsigned long sum_util,
 				unsigned long allowed_cpu_cap)
 {
-	struct em_perf_table *em_table;
 	struct em_perf_state *ps;
 	int i;
 
-	lockdep_assert(rcu_read_lock_any_held());
-
 	if (!sum_util)
 		return 0;
 
@@ -267,9 +293,8 @@ static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
 	 * Find the lowest performance state of the Energy Model above the
 	 * requested performance.
 	 */
-	em_table = rcu_dereference_all(pd->em_table);
-	i = em_pd_get_efficient_state(em_table->state, pd, max_util);
-	ps = &em_table->state[i];
+	i = em_pd_get_efficient_state(table, pd, max_util);
+	ps = &table[i];
 
 	/*
 	 * The performance (capacity) of a CPU in the domain at the performance
@@ -375,7 +400,13 @@ static inline struct em_perf_domain *em_pd_get(struct device *dev)
 {
 	return NULL;
 }
+static inline struct em_perf_state *
+em_perf_state_from_pd_all(struct em_perf_domain *pd)
+{
+	return NULL;
+}
 static inline unsigned long em_cpu_energy(struct em_perf_domain *pd,
+			struct em_perf_state *table,
 			unsigned long max_util, unsigned long sum_util,
 			unsigned long allowed_cpu_cap)
 {
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index ea90e0c3d0ce..40e0629e9075 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -9755,7 +9755,8 @@ eenv_pd_max_util(struct energy_env *eenv, struct cpumask *pd_cpus,
  */
 static inline unsigned long
 compute_energy(struct energy_env *eenv, struct perf_domain *pd,
-	       struct cpumask *pd_cpus, struct task_struct *p, int dst_cpu)
+	       struct em_perf_state *table, struct cpumask *pd_cpus,
+	       struct task_struct *p, int dst_cpu)
 {
 	unsigned long max_util = eenv_pd_max_util(eenv, pd_cpus, p, dst_cpu);
 	unsigned long busy_time = eenv->pd_busy_time;
@@ -9764,7 +9765,8 @@ compute_energy(struct energy_env *eenv, struct perf_domain *pd,
 	if (dst_cpu >= 0)
 		busy_time = min(eenv->pd_cap, busy_time + eenv->task_busy_time);
 
-	energy = em_cpu_energy(pd->em_pd, max_util, busy_time, eenv->cpu_cap);
+	energy = em_cpu_energy(pd->em_pd, table, max_util, busy_time,
+			       eenv->cpu_cap);
 
 	trace_sched_compute_energy_tp(p, dst_cpu, energy, max_util, busy_time);
 
@@ -9853,6 +9855,7 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
 		long prev_spare_cap = -1, max_spare_cap = -1;
 		unsigned long rq_util_min, rq_util_max;
 		unsigned long cur_delta, base_energy;
+		struct em_perf_state *em_table;
 		int max_spare_cap_cpu = -1;
 		int fits, max_fits = -1;
 
@@ -9929,13 +9932,16 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
 			continue;
 
 		eenv_pd_busy_time(&eenv, cpus, p);
+
+		/* Get snapshot of EM table data for computing energy */
+		em_table = em_perf_state_from_pd_all(pd->em_pd);
 		/* Compute the 'base' energy of the pd, without @p */
-		base_energy = compute_energy(&eenv, pd, cpus, p, -1);
+		base_energy = compute_energy(&eenv, pd, em_table, cpus, p, -1);
 
 		/* Evaluate the energy impact of using prev_cpu. */
 		if (prev_spare_cap > -1) {
-			prev_delta = compute_energy(&eenv, pd, cpus, p,
-						    prev_cpu);
+			prev_delta = compute_energy(&eenv, pd, em_table, cpus,
+						    p, prev_cpu);
 			/* CPU utilization has changed */
 			if (prev_delta < base_energy)
 				return target;
@@ -9958,8 +9964,8 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
 			    (cpu_actual_cap <= best_actual_cap))
 				continue;
 
-			cur_delta = compute_energy(&eenv, pd, cpus, p,
-						   max_spare_cap_cpu);
+			cur_delta = compute_energy(&eenv, pd, em_table, cpus,
+						   p, max_spare_cap_cpu);
 			/* CPU utilization has changed */
 			if (cur_delta < base_energy)
 				return target;
-- 
2.34.1

