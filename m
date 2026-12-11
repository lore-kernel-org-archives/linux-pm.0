Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998291;
	b=Ywbb8p9vZtR/OHjEpCSjBrtFmbAPov4PzOZMcw1nkIDVbi9E+6zGrEWbrecNJN5U83Vk
	 YHTD8x6FnCC8V75c8rBN+7gx2svBc+lhx5FY+tvAvUZBK1L4vdxYQKYrIBBvcsTU7Tg2v
	 rEuMUUYXWHELOwbD8iSYAZ/j7fkGusWE1EN3aKAE//L0JtJksI3KNuqDLnkfr0bisvSFn
	 eYUNhce4B9eGnXZF0THgKzMVqxKb/6fgEHKkBDhkQ+rr0cKSf27C2BF+FVrk1sjVCSlhr
	 6XttCmvIjXCXcX240iNqV7CsP52eJ71swkmEeNsl3ljpfjBB/hLq+p71QwFiczjvmkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UzfTB6b6HTtpEFDnraFkGc6/vWDttXOOY33gXnk8ab8=;
	b=jJ9BQpK5GaJ68LOHKBScwbGmGXk2wzHadCtsZrbwI6ZQwEammAoExUF4s561tsbTkuVK
	 DqLsffeMeRr8Zx2Y2UJHa5DXfbHMYXQn3/DN1qZd/X2XX6f8PRw9hs4YY4ZPeMLrjhQgq
	 oqQVEv0T8gEBLNROobj0akHNDz5LsLDdHTgubeKsl0KbD//CajpGCLLxufKLfbJWCujgr
	 JPwdKCIqH2I2RpBf6bkoRbMfWHsIxLbgb0GjVdmPcCf3QuOGHSih5ri20fgPqGTIhGifz
	 DA5a8Wi04LjcGOQXhUzLRkgx4BGnYG0+V7hNx8Jz9a7xIkAyPuY9GMlqKe9vW8Fq/Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iifBRml3;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E354A606A681
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E354A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iifBRml3
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc28257948so8736375e9.3
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998289; x=1797603089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UzfTB6b6HTtpEFDnraFkGc6/vWDttXOOY33gXnk8ab8=;
        b=iifBRml3oTz9uQyXcSGSXMMDdoe2CLzpG1lFsfLidk2f9IQ3vOelR6joeOU/ocUeuj
         Yzs1eBB07vOGvrldksZjvhWaXOl1wbxk2zPhOpfGN6Q17hnQdt1gGknQ2BAU2lbl9i/z
         I/AoQK8OXzxUmM5vB0vy7qS9KbhI1IKP7u8wwXKK/d47Y6ublQX3zPWNoMr6NBCC6+oB
         T64yycc+xClI6+rEdIpCwJ8yN4GqvdBOHD3xR6n1OziWYz4d9Wt3thKog3PEOaxwj2bv
         LBJTnfJ0G/isI/oeUngJnVxCkX86QhBONVaEXqmb+3RH30zPAF6aWbSeeUCZR1aWzLvm
         2S3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998289; x=1797603089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UzfTB6b6HTtpEFDnraFkGc6/vWDttXOOY33gXnk8ab8=;
        b=X3OWrlRH57DtuMyEObvmw2vqBh6y7zqYXE+uWGYLsleNzwftjv0sp5qvki5Au3YZpe
         3kEA+r4Wn1wuoriGQndPi3fSMPGabM2bXgrVgIFBmWg1JQcaI7H8wZNz59E43BwQp5t2
         sYZ1Tt1JpOxAwm/c4Yi8+7i+XjlnAsWOZkpwck+MF0TvMZvN3mDNe71ByLk8E0lGGUBJ
         a6l1Bjrq1KgN+MM3NsNHgBw3VMbTO+qT5GWbinJufoiax2rvXD9HAWfamR1UT+Q3mGw8
         XLS+4QuvOG1kklffE2IeZQXmpAm2uXo7MBcE4885at+5N/pwaEYJ+qskDnLe1vltb1cx
         42sg==
X-Forwarded-Encrypted: i=1; AL+hErEv45PfEGJK5EF+m7W7aCws8vjRq3hn3UV9fuXCaZ7JG0/SF5Y9rF/Oag29TkheZpxDl4t9vkidlg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+JcRDL20HTSPcenBsPw9RB7C4li23WYX5EevTMegIXHEihGQPS
	qP1o7sQQSSX7G6KuhbHxDKbk7nmFzOcR7gfw4rbLG8++jb7Hp0omeqjPO6MJthWcK4o=
X-Gm-Gg: AZFdTZeQ5+VZbYKb9UxSEAAIG3u5IhWG+DLIEjPwRqJR0ezHgZ0cD7UQVzPdd1tj0Wi
	DpHIO0vwbMbo7kgEE5qi+T5HH+naOAz8kKPEwg4QuC3hLU9XaWm0zlh61ul8snRiOr1l3a1BoX0
	xGN6QU58DAKAhgGWSGSGlJlWkQRnGAmAFatJB4gJ/bJAdLb5CpU3FDi5AtOOwi8BXF8HCLQT8Fl
	/SpvE9aZFPJjn2S9zjBnNl5Zih9+8GRI796oAkrcXHu4xS+14zHeH4oQ2gOfwFc7PBunhVGSRe3
	Rt781g6sAWtzMrV24hjTdA8e8pWvY8Ic1wRBaAttPcWJhyaSWdxuM7A1bX9opgM/lxSRHyQPMIo
	/mkmW5427Za1G/X1ZlHT1heLWT2UI9M6hZI87UynkVgz8g2rxsIWORcfh8cri6iCztAan2FrQjx
	CbY7XkHBFCeiyYmlsEx+agF4ikd3BAoqK8tFsmDnanFfDW7Z4sG8PUrZEr+1LAJ1OjjFcLH0+Ib
	zPIzgmnz3yqBJ0NAdykR+gDzqVTaYLEedhUf/PlZ+JgvCXZzr6b1JSA/Cy2HyLrbhRZU5ZZhjF/
	gDXNCfZtK5G/4dpooXDN1hxxb+IzTeWrDA8oeUrgxPOu7g==
X-Received: by 2002:a05:600c:19ce:b0:4ab:cc03:7f60 with SMTP id 5b1f17b1804b1-4bc27a1191bmr53898775e9.18.1796998289211;
        Fri, 11 Dec 2026 06:11:29 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:28 -0800 (PST)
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
Subject: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Fri, 11 Dec 2026 15:11:01 +0100
Message-ID: <20261211141119.1442608-4-vincent.guittot@linaro.org>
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

When prev CPU entered idle while a task was sleeping, we assume that the
latter received enough running time and the lag can be cleared similarly to
what happens for a negative lag.
Track CPU's idle phase and save it when a task goes to sleep. Then check if
the local CPU entered idle while the task was sleeping when enqueuing the
waking task.
This only applies if the task didn't migrate at wakeup.

Suggested-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 include/linux/sched.h |  1 +
 kernel/sched/fair.c   | 34 +++++++++++++++++++++++++++++++---
 kernel/sched/sched.h  |  1 +
 3 files changed, 33 insertions(+), 3 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 4b592b2ad58e..db6ba89e4de8 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -593,6 +593,7 @@ struct sched_entity {
 	u64				vruntime;
 	/* Approximated virtual lag: */
 	s64				vlag;
+	u32				vlag_seq;
 	/* 'Protected' deadline, to give out minimum quantums: */
 	u64				vprot;
 	u64				slice;
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 77f0e1ba141b..6a7c7f1ce772 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -909,10 +909,32 @@ bool update_entity_lag(struct cfs_rq *cfs_rq, struct sched_entity *se)
 			vlag = min(vlag, 0);
 	}
 	se->vlag = vlag;
+	se->vlag_seq = cfs_rq->idle_seq;
 
 	return avruntime - vlag != se->vruntime;
 }
 
+static __always_inline
+void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
+{
+	struct sched_entity *se = &p->se;
+
+	WARN_ON_ONCE(se->on_rq);
+
+	if (unlikely(se->vlag == 0))
+		return;
+
+	/* Lag of migrating task is handled during migration */
+	if (flags & ENQUEUE_MIGRATED)
+		return;
+
+	/* CPU has been idle in between so the lag has been removed */
+	if (se->vlag_seq != cfs_rq->idle_seq) {
+		se->vlag = 0;
+		return;
+	}
+}
+
 /*
  * Entity is eligible once it received less service than it ought to have,
  * eg. lag >= 0.
@@ -8228,7 +8250,7 @@ static void
 enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 {
 	int rq_h_nr_queued = rq->cfs.h_nr_queued;
-	int task_new = !(flags & ENQUEUE_WAKEUP);
+	int task_wake = flags & ENQUEUE_WAKEUP;
 	struct sched_entity *se = &p->se;
 	struct cfs_rq *cfs_rq = &rq->cfs;
 	unsigned long weight;
@@ -8258,7 +8280,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	}
 
 	/* Wakeup of delayed tasks must be handled above. */
-	WARN_ON_ONCE(!task_new && se->sched_delayed);
+	WARN_ON_ONCE(task_wake && se->sched_delayed);
 
 	/*
 	 * If in_iowait is set, the code below may not trigger any cpufreq
@@ -8268,6 +8290,9 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	if (p->in_iowait)
 		cpufreq_update_util(rq, SCHED_CPUFREQ_IOWAIT);
 
+	if (task_wake)
+		clear_entity_local_lag(cfs_rq, p, flags);
+
 	curr = (cfs_rq->curr == se);
 	/*
 	 * This can actually happen with CFS_BANDWIDTH, a task can be throttled
@@ -8306,7 +8331,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	 * into account, but that is not straightforward to implement,
 	 * and the following generally works well enough in practice.
 	 */
-	if (!task_new)
+	if (task_wake)
 		check_update_overutilized_status(rq);
 
 	assert_list_leaf_cfs_rq(rq);
@@ -8412,6 +8437,9 @@ static bool __dequeue_task(struct rq *rq, struct task_struct *p, int flags)
 
 	sub_nr_running(rq, 1);
 
+	if (!rq->nr_running)
+		WRITE_ONCE(cfs_rq->idle_seq, cfs_rq->idle_seq + 1);
+
 	/* balance early to pull high priority tasks */
 	if (unlikely(!was_sched_idle && sched_idle_rq(rq)))
 		rq->next_balance = jiffies;
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index c6337416d03d..7a44f208be4d 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -696,6 +696,7 @@ struct cfs_rq {
 	u64			sum_weight;
 	u64			zero_vruntime;
 	unsigned int		sum_shift;
+	u32			idle_seq;
 
 #ifdef CONFIG_SCHED_CORE
 	unsigned int		forceidle_seq;
-- 
2.53.0

