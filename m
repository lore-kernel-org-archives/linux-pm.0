Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507880;
	b=fw0+7M+m1MvwEzdOx6n/guWYUwYvTYat6HsUuFJENTohva2WFCixFDQdQBq2rIrTTT6y
	 j8srSWgCkkcVZbpCbzrBgU+RkDuEFpeNQP3O3Fk20njQaGWcHaBfyRNmxyAwU40d9k/Qh
	 QJhVZYVxX2kzNYAe4XOGPDVktbz+4P3zJ8bs0E0iVyZLEQ4YC4if60zAFRPM0moL0d/9f
	 OC04e7aKb/P2hc6HS8N3s1GAUXYAHx8segZ4u+jixjhLzV3/dMKuySiWofdRNnYA2aeJY
	 +Y12cXAg2eWZs4VGCDb3M7oHiFr+IXNIP4PY/czsa9nzvoi/q0P7xMJqf5sKwL9OlAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507880;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i8+HpCMNe9m77INLjFljP96Jq8hMjonWu43CQeJZQVQ=;
	b=hHq4+K2Fe65M6WSMpOwIKPMmBC55U8o9eZAJjE0w0+W8/cy+aQ7q88Ai4fQCVwOUmpHm
	 RnFnz3vn6FiS/TW0Y4QkN8otCeD3wXzTle5rcr//vY5ZbvKVVPw1p67kF9BkCriC/k0vP
	 AxsfY0mFtCtDijsQyuzzAOJByAe7woe0/X78EmL/vWx1nfYEOY0r9suw41rbjU4p0IZcj
	 hfe6pqf7oe1rErDSIgTRMlne5Jq4OcsfbViQq6gyc3OruYnZMlmGoyb4ezGKyLhlyNXW9
	 irkRCj1GpD+1t5pF5kdRyiYp8bQ7UHtGbx+evIfK3745HfXK3rX4/UWQQhIAcIknFDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXwYORqX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D833E606A686;
	Tue, 29 Dec 2026 01:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NXwYORqX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC9FD1F008B0;
	Tue, 29 Dec 2026 01:31:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507880;
	bh=i8+HpCMNe9m77INLjFljP96Jq8hMjonWu43CQeJZQVQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NXwYORqXDnvHcyJadSU1IX7uIUMgOdjF8LTazUaMwC8k0lpeB9au9bEIhck7usGDv
	 E1CeWUw0es3vzdo5gS1ojShH3Zn6fDBvOItLbqJOxloTjwrt4a4o2NO1HqJr+5My1T
	 Aico9xfJTrFHuO35tLFDQYg1M6xEEPGPyVxraPPYrAsK2mUf25yJ5rmhlstSH+agk5
	 RHN6GemTb5Ky27ovxvWURBeY3PG6cDWB3aOGNIa7/Pu414xbqrJxa9+aKEkjqS3gr6
	 QBfRaKSpmuF9FTj2lnH+lhl6ntVU/R3jMl715iPeofL9SNK2jP86dyouc+cXbj8hXq
	 cYS2rfEegB5hA==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	artem.bityutskiy@linux.intel.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	david@kernel.org,
	dmatlack@google.com,
	graf@amazon.com,
	juri.lelli@redhat.com,
	kexec@lists.infradead.org,
	liveupdate@lists.linux.dev,
	luto@kernel.org,
	mingo@redhat.com,
	pbonzini@redhat.com,
	peterz@infradead.org,
	pratyush@kernel.org,
	rafael@kernel.org,
	seanjc@google.com,
	ssengar@linux.microsoft.com,
	tglx@kernel.org,
	tim.c.chen@linux.intel.com,
	tony.luck@intel.com,
	vincent.guittot@linaro.org,
	vinicius.gomes@intel.com,
	x86@kernel.org
Cc: bsegall@google.com,
	dietmar.eggemann@arm.com,
	eddie.dong@intel.com,
	hpa@zytor.com,
	kprateek.nayak@amd.com,
	kvm@vger.kernel.org,
	lenb@kernel.org,
	liam@infradead.org,
	linux-acpi@vger.kernel.org,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	mgorman@suse.de,
	mhocko@suse.com,
	mtosatti@redhat.com,
	riel@surriel.com,
	rostedt@goodmis.org,
	rppt@kernel.org,
	sheng@linux.intel.com,
	vbabka@kernel.org,
	vschneid@redhat.com
Subject: [PATCH v3 17/19] sched/deadline: Avoid O(N^2) dl_server bandwidth walks during root_domain rebuilds
Date: Mon, 28 Dec 2026 20:30:17 -0500
Message-ID: <20261229013019.4014719-18-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229013019.4014719-1-tatashin@kernel.org>
References: <20261229013019.4014719-1-tatashin@kernel.org>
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

Every CPU runqueue carries a default deadline server (fair_server, and
optionally ext_server). Whenever a root domain is rebuilt on CPU hotplug
or cpuset changes, bandwidth accounting currently walks all active CPUs
in three separate O(N^2) passes (O(N^3) across sequential hotplug): once
while detaching CPUs onto the default root domain, once while attaching
them to the new root domain (recomputing extra bandwidth on each partial
span only to discard it milliseconds later), and once in
dl_clear_root_domain() while resetting and re-adding each CPU's server
bandwidth with interrupts disabled.

We still need the root domain's total bandwidth updated while each
runqueue is online so concurrent debugfs or sched_ext bandwidth updates
do not underflow or spuriously return -EBUSY. With CONFIG_CPUSETS
enabled, accumulate only total bandwidth in O(1) when attaching a CPU
and defer updating per-CPU extra bandwidth to the single rebuild pass at
the end (leaving !CONFIG_CPUSETS unchanged). Replace the nested loop in
dl_clear_root_domain() with one pass to sum total bandwidth and a second
to update extra bandwidth, and make the helper static.

2-socket, 480-CPU Intel Xeon 6985P-C (N=479, mean of 10 runs):
  Offline:   4.90 s ->  3.71 s (-24.3%)
  Online:    3.83 s ->  2.31 s (-39.8%)
  Total:     8.73 s ->  6.02 s (-31.1%)
  dl_clear_root_domain() (cpu479, via dl_clear_root_domain_cpu() after):
    4,866.8 us -> 68.7 us (-98.6%) off / 4,915.6 us -> 69.8 us (-98.6%) on
  dl_rebuild_rd_accounting() (cpu479 offline / online):
    4,922.2 us -> 77.9 us (-98.4%) / 5,161.3 us -> 79.9 us (-98.5%)

2-socket, 512-CPU AMD EPYC 9B45 (N=511, mean of 10 runs):
  Offline:   3.50 s ->  2.99 s (-14.6%)
  Online:    2.12 s ->  1.61 s (-23.8%)
  Total:     5.62 s ->  4.60 s (-18.1%)
  dl_clear_root_domain() (cpu511, via dl_clear_root_domain_cpu() after):
    1,755.4 us -> 13.0 us (-99.3%) off / 1,772.8 us -> 20.4 us (-98.8%) on
  dl_rebuild_rd_accounting() (cpu511 offline / online):
    1,753.4 us -> 14.5 us (-99.2%) / 1,773.3 us -> 22.0 us (-98.8%)

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
Tested-by: Saurabh Sengar <ssengar@linux.microsoft.com> # boot
---
 include/linux/sched/deadline.h |  1 -
 kernel/sched/deadline.c        | 66 +++++++++++++++++++++++-----------
 2 files changed, 45 insertions(+), 22 deletions(-)

diff --git a/include/linux/sched/deadline.h b/include/linux/sched/deadline.h
index 273538200a44..6f03357f05c7 100644
--- a/include/linux/sched/deadline.h
+++ b/include/linux/sched/deadline.h
@@ -31,7 +31,6 @@ static inline bool dl_time_before(u64 a, u64 b)
 
 struct root_domain;
 extern void dl_add_task_root_domain(struct task_struct *p);
-extern void dl_clear_root_domain(struct root_domain *rd);
 extern void dl_clear_root_domain_cpu(int cpu);
 /*
  * Return whether moving DL task @p to @new_mask requires moving DL
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 33fea0ce25dc..ebf403c663e9 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2026,9 +2026,20 @@ void __dl_server_attach_root(struct sched_dl_entity *dl_se, struct rq *rq)
 	if (!dl_se->dl_bw_attached)
 		return;
 
-	dl_b = dl_bw_of(cpu_of(rq));
+	dl_b = dl_bw_of(cpu);
 	guard(raw_spinlock)(&dl_b->lock);
 
+	if (IS_ENABLED(CONFIG_CPUSETS)) {
+		/*
+		 * Keep total_bw populated while rq->online is set so concurrent
+		 * dl_server updates (debugfs, sched_ext) cannot observe zero
+		 * bandwidth before dl_rebuild_rd_accounting() updates extra_bw.
+		 */
+		if (cpu_active(cpu))
+			dl_b->total_bw += new_bw;
+		return;
+	}
+
 	if (!dl_bw_cpus(cpu))
 		return;
 
@@ -2094,8 +2105,9 @@ static int __dl_server_attach_bw_locked(struct sched_dl_entity *dl_se,
 	 * Always update @rq->dl.this_bw, but only update @dl_b->total_bw
 	 * (and run the overflow check it gates) while this CPU is active.
 	 *
-	 * This mirrors dl_server_add_bw() during root-domain rebuilds, which
-	 * only publishes bandwidth from active CPUs into @dl_b.
+	 * This mirrors dl_clear_root_domain() / dl_server_sum_bw() during
+	 * root-domain rebuilds, which only publishes bandwidth from active
+	 * CPUs into @dl_b.
 	 */
 	if (cpu_active(cpu_of(rq))) {
 		cap = dl_bw_capacity(cpu_of(rq));
@@ -2134,7 +2146,8 @@ static void __dl_server_detach_bw_locked(struct sched_dl_entity *dl_se,
 
 	/*
 	 * Update @dl_b only while this CPU is active, matching
-	 * dl_server_add_bw() during root-domain rebuilds.
+	 * dl_clear_root_domain() / dl_server_sum_bw() during root-domain
+	 * rebuilds.
 	 *
 	 * If this CPU is inactive, its bandwidth is not currently accounted in
 	 * @dl_b->total_bw: either attach skipped adding it, or a rebuild
@@ -3591,18 +3604,22 @@ void dl_add_task_root_domain(struct task_struct *p)
 	raw_spin_unlock_irqrestore(&p->pi_lock, rf.flags);
 }
 
-static void dl_server_add_bw(struct root_domain *rd, int cpu)
+static void dl_server_sum_bw(int cpu, int cpus, u64 *total_bw, s64 *extra_bw)
 {
 	struct sched_dl_entity *dl_se;
 
 	dl_se = &cpu_rq(cpu)->fair_server;
-	if (dl_server(dl_se) && dl_se->dl_bw_attached && cpu_active(cpu))
-		__dl_add(&rd->dl_bw, dl_se->dl_bw, dl_bw_cpus(cpu));
+	if (dl_server(dl_se) && dl_se->dl_bw_attached) {
+		*total_bw += dl_se->dl_bw;
+		*extra_bw -= (s32)dl_se->dl_bw / cpus;
+	}
 
 #ifdef CONFIG_SCHED_CLASS_EXT
 	dl_se = &cpu_rq(cpu)->ext_server;
-	if (dl_server(dl_se) && dl_se->dl_bw_attached && cpu_active(cpu))
-		__dl_add(&rd->dl_bw, dl_se->dl_bw, dl_bw_cpus(cpu));
+	if (dl_server(dl_se) && dl_se->dl_bw_attached) {
+		*total_bw += dl_se->dl_bw;
+		*extra_bw -= (s32)dl_se->dl_bw / cpus;
+	}
 #endif
 }
 
@@ -3623,26 +3640,33 @@ static u64 dl_server_read_bw(int cpu)
 	return dl_bw;
 }
 
-void dl_clear_root_domain(struct root_domain *rd)
+static void dl_clear_root_domain(struct root_domain *rd)
 {
-	int i;
+	u64 total_bw = 0;
+	s64 extra_bw = 0;
+	int i, cpus;
 
 	guard(raw_spinlock_irqsave)(&rd->dl_bw.lock);
 
-	/*
-	 * Reset total_bw to zero and extra_bw to max_bw so that next
-	 * loop will add dl-servers contributions back properly,
-	 */
-	rd->dl_bw.total_bw = 0;
-	for_each_cpu(i, rd->span)
-		cpu_rq(i)->dl.extra_bw = cpu_rq(i)->dl.max_bw;
-
 	/*
 	 * dl_servers are not tasks. Since dl_add_task_root_domain ignores
 	 * them, we need to account for them here explicitly.
 	 */
-	for_each_cpu(i, rd->span)
-		dl_server_add_bw(rd, i);
+	cpus = cpumask_weight_and(rd->span, cpu_active_mask);
+	if (cpus) {
+		for_each_cpu_and(i, rd->span, cpu_active_mask)
+			dl_server_sum_bw(i, cpus, &total_bw, &extra_bw);
+	}
+
+	rd->dl_bw.total_bw = total_bw;
+	for_each_cpu(i, rd->span) {
+		struct rq *rq = cpu_rq(i);
+		u64 bw = rq->dl.max_bw;
+
+		if (cpu_active(i))
+			bw += extra_bw;
+		WRITE_ONCE(rq->dl.extra_bw, bw);
+	}
 }
 
 void dl_clear_root_domain_cpu(int cpu)
-- 
2.98.0.rc2.307.g244b56dba8-goog

