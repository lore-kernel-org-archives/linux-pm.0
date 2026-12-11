Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998299;
	b=YQP7biNy64XLGipEuuKJVmUaGW+38BpOccIuy2gklRCVTVxxbmdnJYQq1fK4F5U1AMvU
	 xtWZsvjQujbE2Qae7+gXT7Cjpflh0hg6s7CUjIxkfabP5ihyWB4yOQ+OdhKcX8g3cq6TX
	 IUv7FfeSJIXMNr2iRYZa3NtewxPcgtVIOmitrCjszIgTO7FWesJnghvpQ+i2tfTpBkjjy
	 WPx6+gyMB0sm+oaqfVEcE1JIik4HdhZ31LtbRVupiQPv2wKBg9FqN0BUkRh401tbeWx8T
	 OqR0VlijX57fq6hdQIHUwM1qlwYifer6de7NzVkdbX2+hcejGGqrDX5++fLhUH6DtsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+fYfB+rU+BXg1CY9BvaoJ7g0S1lgfWkMDH3SApdavZc=;
	b=lU/uGvYJSfewBB/Q/MRn3PBxgb1Yf1/Yms6SmANRFj+Lj4Q0C6rgGxNvkQSGQLOrbWnA
	 RicLIb3N1n2HEaiMFvc5y6wzk/Q1TKgfb7980JhPgxaE6DptBTkcC2yG00omZyYn4bdTO
	 BfJl6rZQHxJwNR2pEf5WIVwO8zTKQN8rfGiSfJlM3SZB5H60szeYIlQmhlCDkvzbJgV8y
	 OnlMjQn+C4gSEsX6ruFEgYJK9sQQNeaAHYqj90bXu4y2YEu8YWJ3PJpHQfPFmA9khxKGR
	 KgOBFTD8yH6AyFFzdS9U+agQNmUY5BTkla9Z8omn2U3bw9fFA6Tsg5trp2qcuAmXOxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KuRlSvlV;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A535660A3816
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A535660A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KuRlSvlV
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso6464565e9.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998297; x=1797603097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+fYfB+rU+BXg1CY9BvaoJ7g0S1lgfWkMDH3SApdavZc=;
        b=KuRlSvlVpFf8CY9wADgRKYowbK8TRFN1JIfHKZJarrXwHxP5DfgqhGFRnexZLgJgYi
         d8/t4pdRHnSmSalGUuUM06yz50DPT0xcKVR0ZrBFLEfvTXNRbRESy7FYfy6dwask8Puy
         GSwINP5d3sqJ5lp/L0n/9UPSncwBVA8Bo1IrzARfj+zoHaokly+1a1wPWarbawhrGjiT
         xizV8MQ5Bo1t+lDM4nh7nJ5pqeq3WEVhT2b1ohAQvZAX75fSYWWYsQ7ktHUmezFs8yQN
         cw7uSc0XIYpFHN7qoAj2BS/8jcO72KZFKjH6QtawUoKmy7A/vqRAwtgJsXqDPF14Xkjl
         aXlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998297; x=1797603097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+fYfB+rU+BXg1CY9BvaoJ7g0S1lgfWkMDH3SApdavZc=;
        b=XflhOEmdjvP7JuOtrqNJDJNcL9Tba5M9E8UtbVoqbDhT8zPLLvfl4uEfsxKKweGsUl
         Vup+VwkLyVHQ2/Bk/9YHG068nvGuCVVNXz09eeWDm64WrZ3pnQtx7zT2Kl1eADHgX59g
         e9jTiSiuA8dv3AOErx+JS8HwecF4vuZZ/am4QW5uSJrJSHCE5Iq2d06851YxbnWMm9cP
         5ZurJ3jdDGBTKWxmZvY9F/FhOSPnTxAPeZzVUZ174MLgPxSzdHqbA7a0GIbrqmWA9UpP
         brF5tz2vcMH7RMaktLFF/LcXpV2vOc5RO66A0lK4Wd9ISTuOwPCC/vjlANDwBalh8tMW
         Vt+g==
X-Forwarded-Encrypted: i=1; AL+hErEPnPL/85OPqexk/rR+FEe7qpvB/GSSi8QeA4kIQmzqZJlrOIf569BX5VWugBSoVVt4nRTWQO6iYA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ONXthmMQGMkgaotGdYdKymUqp6QgFr/8ukjr6rROzFv4Zqo5o
	vhtAIoSGIYMg49a7J0GOMjDKMHex55MtBDvvZlmVb1hal8z2o5MheGers4lW2CvXFRY=
X-Gm-Gg: AZFdTZf3vJ+BQtllUUeX24ug43MtNASgMrwH68nP0JItJxtdMRSntLv16DAXXjgXgit
	HlB0CAZ7nwka64E67hKHayN9YhgLrm4TU8vk7FnWBI2DxLmWzQS7+49b81ESmV2JXuMvY6KTApf
	kHIcl+YmOVP7KdbABYJmqHGg1xJgvZVjL4WSwZzmC2W4Ridr40p+jyN1S9qkAOQDV1KbBmJkrLP
	VYsm58PaxhplxrqNNrWWyau17RaG63gNLxTkq8G1gimXj6rdYOuxU3ESeGJBaZfZZR9SFHxYJZK
	oTeKmXgdFBtZbo69YhgxWtFLCV5XAaivQ7Wp+cyb01MmawCSC+VAdKuRnKJbwUZEOPs2qytDeHR
	z+dZQpPUKQ3irodkbWXfMp0kXYhB8QjsVqg+GjHE97ZimcrRox7Q+2X4XFscoYXSFGW2mNQoOZi
	5f95jMC7fBoVmulpPqOQJX7ZiaS9PXBkjEyfaB4fDpM0JnLdyq4FNaH5l/H2dQ/DR0XGWoyJg0J
	0yjZrJmD0Dl9rRfoNFdWOLcD4wDV6baYBbwG+iFrrqnF0+fufLXRasE3Gd2Ob+0fscSTN4wik22
	b727Oa9m0claS6kaJYgYxKdtSAEyC9f/n5rCWNkYlTzZBQ==
X-Received: by 2002:a05:600c:4292:b0:4bc:5bc:a123 with SMTP id 5b1f17b1804b1-4bc2bff8deemr22665845e9.1.1796998297063;
        Fri, 11 Dec 2026 06:11:37 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:36 -0800 (PST)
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
Subject: [PATCH 09/20 v4] sched/fair: Support not wakeup case in select_idle_sibling
Date: Fri, 11 Dec 2026 15:11:07 +0100
Message-ID: <20261211141119.1442608-10-vincent.guittot@linaro.org>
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

With push callback mechanism, select_task_rq_fair() can be called for a
task that is already enqueued. Take into account this case when choosing
an idle CPU.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 43 +++++++++++++++++++++++++++++--------------
 1 file changed, 29 insertions(+), 14 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 3d34a708a22c..018e8103a157 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -8223,10 +8223,32 @@ static int choose_sched_idle_rq(struct rq *rq, struct task_struct *p)
 	return sched_idle_rq(rq) && !task_has_idle_policy(p);
 }
 
+static inline unsigned int cfs_h_nr_delayed(struct rq *rq)
+{
+	return (rq->cfs.h_nr_queued - rq->cfs.h_nr_runnable);
+}
+
+static int idle_rq_without(struct rq *rq, struct task_struct *p);
+static unsigned int task_running_on_cpu(int cpu, struct task_struct *p);
+
+static int choose_idle_rq_without(struct rq *rq, struct task_struct *p)
+{
+	if ((rq->nr_running - cfs_h_nr_delayed(rq)) != 1)
+		return 0;
+
+	if (!task_running_on_cpu(cpu_of(rq), p))
+		return 0;
+
+	return idle_rq_without(rq, p);
+}
+
 static int choose_idle_cpu(int cpu, struct task_struct *p)
 {
+	struct rq *rq = cpu_rq(cpu);
+
 	return available_idle_cpu(cpu) ||
-	       choose_sched_idle_rq(cpu_rq(cpu), p);
+	       choose_sched_idle_rq(rq, p) ||
+	       choose_idle_rq_without(rq, p);
 }
 
 static void
@@ -8559,11 +8581,6 @@ static bool dequeue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	return true;
 }
 
-static inline unsigned int cfs_h_nr_delayed(struct rq *rq)
-{
-	return (rq->cfs.h_nr_queued - rq->cfs.h_nr_runnable);
-}
-
 /* Working cpumask for: sched_balance_rq(), sched_balance_newidle(). */
 static DEFINE_PER_CPU(cpumask_var_t, load_balance_mask);
 static DEFINE_PER_CPU(cpumask_var_t, select_rq_mask);
@@ -12775,23 +12792,21 @@ static unsigned int task_running_on_cpu(int cpu, struct task_struct *p)
 }
 
 /**
- * idle_cpu_without - would a given CPU be idle without p ?
- * @cpu: the processor on which idleness is tested.
+ * idle_rq_without - would a given CPU be idle without p ?
+ * @rq: the runqueue on which idleness is tested.
  * @p: task which should be ignored.
  *
  * Return: 1 if the CPU would be idle. 0 otherwise.
  */
-static int idle_cpu_without(int cpu, struct task_struct *p)
+static int idle_rq_without(struct rq *rq, struct task_struct *p)
 {
-	struct rq *rq = cpu_rq(cpu);
-
 	if (rq->curr != rq->idle && rq->curr != p)
 		return 0;
 
 	/*
 	 * rq->nr_running can't be used but an updated version without the
 	 * impact of p on cpu must be used instead. The updated nr_running
-	 * be computed and tested before calling idle_cpu_without().
+	 * be computed and tested before calling idle_rq_without().
 	 */
 
 	if (rq->ttwu_pending)
@@ -12834,9 +12849,9 @@ static inline void update_sg_wakeup_stats(struct sched_domain *sd,
 		sgs->sum_nr_running += nr_running;
 
 		/*
-		 * No need to call idle_cpu_without() if nr_running is not 0
+		 * No need to call idle_rq_without() if nr_running is not 0
 		 */
-		if (!nr_running && idle_cpu_without(i, p))
+		if (!nr_running && idle_rq_without(rq, p))
 			sgs->idle_cpus++;
 
 		/* Check if task fits in the CPU */
-- 
2.53.0

