Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998303;
	b=2cD/7GCCBS5oQPI6jtmgDwAITO3nmTg6+bGUTOa+jfuL7/y7LnlEO+D1dKEvMHh1X1lX
	 YkZcO9z5rKmH6ajlR0OWIqh+vfIaudKv3PBjZXhak4JFCH/m68BbihBEqF8zlkIY1YquK
	 PlG0VMeVq4ZSROrwbTqIA2pYZPXwSZ01DuhQnCrHD0adua8BC8WeM468EIenqsYVYW0Zj
	 AhGeLOtFT5idzOm0x5bKoioGeu9z7oJhQMIxC0HEXNs10waAcIS9yW+C6ZrH1z+8aMZjw
	 8dCBSBPoarWO22sX52chSHP26x5CUvvpkQE7NFxg1Bl/gN9CcXbtDWHQ9x5TghU23aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N/UZxVTM5ou9TuvPRBiA2+GZNHmVEwzgKynqavj71Rc=;
	b=05TzhV1n9G8vgxR0tC8SXEQDE1RdwfwaFFrEXM/O4GnmZaCW7CuHnRnQHTmOPsHqlF8c
	 2rOh2HHYNP5cn/UlX49LcDHLVlNYBodiIX18rWHJT2xIwSIDG3Rd7cJq6JLzoYb0vfn/x
	 n4yfP2iFKLMlvv2UO7033T+uKeLDG/Tcn0Nb3DIPAWjaKBlbr6r1QX9tw+V9IlIOQroRK
	 1S+pnRYx13xpBQUoRDsC4XOIBSn++KH2EMitFjelkb9eZtyoABBZyeuH8UHcO4dc5C5xV
	 I/8/zFzSmPQUtI0xAQkeJ94N0RfwH+slwsYzLDjwJX4PbXO3XKT+CP4+6vtCDtXpOyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RRC5+wJM;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F61F60A2617
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F61F60A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RRC5+wJM
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c527383d51eso122874066b.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998301; x=1797603101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/UZxVTM5ou9TuvPRBiA2+GZNHmVEwzgKynqavj71Rc=;
        b=RRC5+wJMKltsTtHXrEnPjYIFmxHNghygiARz5U7sASGaoYvNq49R66QtfquWe8Ud/d
         H2YtnMRlqmDmQIzDNsFnoHJeT5vAStptd/40sK3VLnw2wP4KN2yEbSVntsGwHVKlfqA2
         Gvzfe75rk7tLbtU2j8VjbbOJyBz7LfR/7vzni+iR6qbolEtOrynLFCzeE2fy1uhzBCON
         gbd+M75CZWHVQ9Oc2rgWpOrhh66OCx9eYaxGlcgzRnplZyrGqegQYQ4eFe8A/5lbM+4O
         CXtG7mEcCNQcMpnTVezNeqN6SMc6H1wAB4TeD/8f+mbXcXluEKg3Pj6GAmBtsI6Hetqv
         FSVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998301; x=1797603101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/UZxVTM5ou9TuvPRBiA2+GZNHmVEwzgKynqavj71Rc=;
        b=DbwiR20NESobok43DGCTqBp1xVSDvTTKv2AH26wEtShT7BEkvsR2unpVLXrAHQXfNh
         FcOVl8omEEs1nQagrHEJPxR60lp1alXI1zbXCrUr8pdWvCBFgjyE5sljH2tTjJXhW7ig
         4oLZKLcYgnZRtIqjSm/Qo9TUGwS0Z6K4Bd+8lfihEVxWNLyEVOv49PQ9gzyNrQSAFSrm
         GXgALKOgUOuolmdagy8TaroP5cHzhGG/eEFzvtdTRi/RGRtsu/GiGF4BcjLpvoiHSeDO
         MJYtvFYjMrO4F9H7Wc6PdwlkMGuEu3zx/fChRyt4y2gMKvZAgs66UIdoJDxo0MNwOpEi
         379w==
X-Forwarded-Encrypted: i=1; AL+hErGIIqlkXH7mfPi3Xr1mXNHE8NkrLsc78y/M+6NG/Ozj+RC9F54OmoHetUbttFN4ExAU0RHEspOoyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFrfwyQ1api9apQe4hIzNYQri/JNRap8TLWwfyPEP8Kc6Glb2qa
	3rktbJPe3Uew8Q+xkcttaa075sWC9PaqeADFeiO1eJZKj0gaEV1em69q1c2crrYF9vQ=
X-Gm-Gg: AZFdTZeNXqM7vHNJCCfKSuNm1HelCkePuv2rfkCF/AeTBSa6177K6Y4Cpejhmeu0BLA
	fJHh/vQnQPq6KDsyGd0er940K7ejiowuXC1d5U4GMN6j7JE2cW5eo3k1JcNVECvz8PWv8nlH9fI
	lmTz134ChyhBRCuafFKhCa3zL/P+MAS3sX9Mh1tjMyRLu6P6ZSG5fNuaMgSGVX+F6eAQvzegMAG
	KC5ra24Au34gr4W/jDxMzqFBuJoj9H1ZdLdtKJ7xL1ZlHAkCjQrYPxMtkkR3VU8Cdh1BFee3jK0
	lnUfNs7RncAreoV9sihiNJ8/yx1kaKKA5WfEX94eiWyHbFhA3mC1ScN1HWIAKf+ctu6OPBEb2I3
	puTalPepAQNumYJB1Ty4eQo03eMAh+431PEwu3T3TtEFKOOHJ5RCljhN5wWoJPfb7FFrj1CoYaz
	53MKJW08bFH1QLiDzg8w9p2uqwNUNBoEkLfrBPP/lqNYyTlENVl02iAJJYXtLyczqlQ4TQSCyPa
	KevuTbBk5dt9Z7CR9P+6swx7qJLYiw06K24D14bXnVWF4BQVRVHMZhC9KuvlyI7PvIzWJSnA0vp
	CAWq+Rn8UygVnD/w0Rl9kycJ1hn/xJ2W08MAoYlAOv1/GQ==
X-Received: by 2002:a17:907:c20:b0:c52:5ee1:f2c with SMTP id a640c23a62f3a-c55d7090115mr142497766b.26.1796998300848;
        Fri, 11 Dec 2026 06:11:40 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:39 -0800 (PST)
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
Subject: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
Date: Fri, 11 Dec 2026 15:11:09 +0100
Message-ID: <20261211141119.1442608-12-vincent.guittot@linaro.org>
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

Add a push task mechanism that enables fair scheduler to push runnable
tasks on a better CPU instead of waiting for a CPU to periodically check
the system load balance and pull some tasks. Because the Push mechanism
applies to the task instead of the CPU, it allows us to account for task
specificities.

Also EAS relies on wakeup events to efficiently place tasks on the system,
but there are cases where a task no longer has wakeup events or at too
low a pace. In such situations, we can take advantage of the task being
put back in the enqueued list to check if it should be pushed to another
CPU.

EAS will be one user but other features like short slice task migration or
filling idle CPUs can also take advantage of it.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/core.c     |   4 +-
 kernel/sched/fair.c     | 129 ++++++++++++++++++++++++++++++++++++++++
 kernel/sched/features.h |   5 ++
 kernel/sched/sched.h    |   3 +
 4 files changed, 139 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4277091f62e0..17f53d4a377d 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -2617,8 +2617,8 @@ static inline bool is_cpu_allowed(struct task_struct *p, int cpu)
  *
  * Returns (locked) new rq. Old rq's lock is released.
  */
-static struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
-				   struct task_struct *p, int new_cpu)
+struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
+			    struct task_struct *p, int new_cpu)
 	__must_hold(__rq_lockp(rq))
 {
 	lockdep_assert_rq_held(rq);
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 00cc24580325..3705712312dc 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -10137,6 +10137,130 @@ static int find_energy_efficient_cpu(struct task_struct *p, int prev_cpu)
 	return target;
 }
 
+static inline bool  __check_pushable_fair_task(struct rq *rq, struct task_struct *p)
+{
+	if (!task_is_runnable(p))
+		return false;
+
+	if (p->nr_cpus_allowed <= 1)
+		return false;
+
+	if (is_migration_disabled(p))
+		return false;
+
+	if (task_is_blocked(p))
+		return false;
+
+	if (task_is_throttled(p))
+		return false;
+
+	if (task_current_donor(rq, p))
+		return false;
+
+	if (task_current(rq, p))
+		return false;
+
+	return true;
+}
+
+static bool fair_check_pushable_task(struct rq *rq, struct task_struct *p)
+{
+	return false;
+}
+
+static inline int has_pushable_tasks(struct rq *rq)
+{
+	struct cfs_rq *cfs_rq = &rq->cfs;
+
+	return (cfs_rq->h_nr_runnable > 1);
+}
+
+static int
+select_task_rq_fair(struct task_struct *p, int prev_cpu, int wake_flags);
+
+/*
+ * See if the non running fair tasks on this rq can be sent on other CPUs
+ * that fits better with their profile.
+ */
+static void fair_push_task(struct rq *rq, struct task_struct *next_task)
+	__must_hold(__rq_lockp(rq))
+{
+	int prev_cpu, new_cpu;
+	struct rq_flags rf;
+	struct rq *cur_rq;
+
+	/* We might release rq lock */
+	get_task_struct(next_task);
+
+	prev_cpu = rq->cpu;
+
+	/*
+	 * We need to release rq lock and take both task and rq w/o
+	 * triggering a deadlock.
+	 */
+	raw_spin_rq_unlock(rq);
+
+	cur_rq = task_rq_lock(next_task, &rf);
+
+	/* Task already migrated */
+	if (cur_rq->cpu != prev_cpu)
+		goto skip_push;
+
+	new_cpu = select_task_rq_fair(next_task, prev_cpu, 0);
+
+	/* Task doesn't need to migrate */
+	if (new_cpu == prev_cpu)
+		goto skip_push;
+
+	update_rq_clock(cur_rq);
+	cur_rq = move_queued_task(cur_rq, &rf, next_task, new_cpu);
+
+skip_push:
+	task_rq_unlock(cur_rq, next_task, &rf);
+
+	/* Restore rq state */
+	raw_spin_rq_lock(rq);
+	put_task_struct(next_task);
+}
+
+#define SCHED_NR_PUSH_BREAK 8
+
+static void fair_push_tasks(struct rq *rq)
+{
+	struct list_head *tasks = &rq->cfs_tasks;
+	struct sched_entity *se;
+	struct task_struct *p;
+	int max_loop = min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH_BREAK);
+
+	while (!list_empty(tasks)) {
+		if (--max_loop <= 0)
+			return;
+
+		p = list_first_entry(tasks, struct task_struct, se.group_node);
+
+		se = &p->se;
+		list_move_tail(&se->group_node, tasks);
+
+		if (!__check_pushable_fair_task(rq, p))
+			continue;
+
+		if (!fair_check_pushable_task(rq, p))
+			continue;
+
+		fair_push_task(rq, p);
+	}
+}
+
+static DEFINE_PER_CPU(struct balance_callback, fair_push_head);
+
+static inline void fair_queue_push_tasks(struct rq *rq)
+{
+	if (!sched_feat(PUSH_FAIR) || !has_pushable_tasks(rq))
+		return;
+
+	queue_balance_callback(rq, &per_cpu(fair_push_head, rq->cpu), fair_push_tasks);
+}
+
 /*
  * select_task_rq_fair: Select a target runqueue for the task.
  * There are 2 ways to select the target runqueue:
@@ -10618,6 +10742,9 @@ static void put_prev_task_fair(struct rq *rq, struct task_struct *prev, struct t
 	cfs_rq->curr = NULL;
 	if (se->on_rq)
 		__enqueue_entity(cfs_rq, se);
+
+	if (next && next->sched_class != &fair_sched_class)
+		fair_queue_push_tasks(rq);
 }
 
 /*
@@ -15829,6 +15956,8 @@ static void set_next_task_fair(struct rq *rq, struct task_struct *p, enum snt_e
 	sched_fair_update_stop_tick(rq, p);
 
 repick:
+	fair_queue_push_tasks(rq);
+
 	/*
 	 * A same-task repick skips put_prev_task_fair(), but
 	 * pick_task_fair() refreshed the entity hrtick_start_fair() reads
diff --git a/kernel/sched/features.h b/kernel/sched/features.h
index 8f0dee8fc475..70d64a1d4da2 100644
--- a/kernel/sched/features.h
+++ b/kernel/sched/features.h
@@ -23,6 +23,11 @@ SCHED_FEAT(RUN_TO_PARITY, true)
  * current.
  */
 SCHED_FEAT(PREEMPT_SHORT, true)
+/*
+ * Allow fair scheduler to push tasks instead of waiting for the periodic pull
+ * algorithm.
+ */
+SCHED_FEAT(PUSH_FAIR, true)
 
 /*
  * Prefer to schedule the task we woke last (assuming it failed
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 9258443864de..a4b03fb2a57c 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -4331,6 +4331,9 @@ void move_queued_task_locked(struct rq *src_rq, struct rq *dst_rq, struct task_s
 	wakeup_preempt(dst_rq, task, 0);
 }
 
+struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
+			    struct task_struct *p, int new_cpu);
+
 static inline
 bool task_is_pushable(struct rq *rq, struct task_struct *p, int cpu)
 {
-- 
2.53.0

