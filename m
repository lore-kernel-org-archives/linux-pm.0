Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998290;
	b=FbhbWWXuOu7KrRoSCduwDOKpZGxu5FFC62iiXzdFATR0gWpJbxrzGsT+KaM0DaX0jWeA
	 fah+Ogf55+xTS3tX5TvnsBO8ArXr8XXgh5BpGw25r8AxkZlrovo+1rcrr+sa4DX60ocr4
	 T1QHszQKR3+xzvTIb8DQfaS+/Qpc6iWcvs5L9CMsnm730sRBtl96SD+8R0+/Vf/gei+uO
	 XHScg+AroZdxqW/EBh9Hg63Pdn99zXPp2/K3YEM8h9LW8obKjBHqDFe7MO5HeUBiHoo0y
	 VooXXMCUPE8pGXAQpiM8j3QkRY0XgXp2EyASVCwpbSmMFjcERLCK91bUblRYnlcjS1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EJ3T7zwG6Hmi8jbjauCkQPWB2ES8CAvyt+4FqEg6FOY=;
	b=LvFmooGW+vAkNOq5heN0TDsb1fcSRw0L7lhraY+pAb7/wYDh7M8UqOGabm/vRKlNT9bE
	 955mgTmnYIzNwfCjdhpGQtKXQIsTFRUG/S915d9qV1vVHY75lF7TCtm6Ib8YQU4L4Ewik
	 zi2m5bwUCzRaTvox3xxyw3AqfL96bfRpJ7kx0VQs/yHDhQboCOMhMzYQXEPSMdDEvrc9n
	 y93LLkPaQ7Mmi7wBbWfProjbvA53mEk2Roa1UKqODqCrKR2RSiHpKKxUAhEvGlAnxFVQD
	 Yds0cb8m5VZL9fTN1qmxlk7gYh7ZKt4MA6VUevq4LZxz4ttKc3qyQpdHZRJsYi36GIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vWQDCPCx;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD0E606A32E
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDD0E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vWQDCPCx
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a9be758734so457515f8f.1
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998288; x=1797603088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EJ3T7zwG6Hmi8jbjauCkQPWB2ES8CAvyt+4FqEg6FOY=;
        b=vWQDCPCx/+ZeR5hBO5Ca3nQdTnIh76LGIpSNSp9S8Z2q2fRcf+Ap4rRFVCOgXGWzac
         BreKZzmfXP/OFHwiuZAxH5Z/SqTgcnLB9qMZsq77YjM5p4W6LmjpaN1GXaXIZB2WqRD5
         B0Axy+3I8GPjLR/4LxT4LSjnU6kfuMtR3N6jxj8JgzH/+s+1WlSkBGf/VPYSK1z0kkYU
         R8OoNC0TJIGD/xMyt4OwPIdk9U/kBXld3CqrJur5qpnyMVQc6d7VXLbZorjJgPFWojPI
         R0PkrIMlWjfaKce4rPZA3Yxvmsr86PDJbh2EaN0HJ0UQ0QT3mbmeb3UvIFifgbrdTc/a
         ga/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998288; x=1797603088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EJ3T7zwG6Hmi8jbjauCkQPWB2ES8CAvyt+4FqEg6FOY=;
        b=XTE1FdfS1rGkxtj1SLRqq41afRqLXKSkrRpNTBxgoBq3jQvRwmwIZlpXMzbk8X6DN4
         wb2kC0ozqFK/MDJ7weyeGh0IH0QlBY+iDIedOKySwxz8OpYQZ2VHPST0PAGHQ0TJ8QZe
         EhdwEhcs4G84X4jm9IOM9HoU1u66ayJa3/rgJ/47WJUVYfV1wRnhWg7IMiX7hftQMiLX
         FWohCApZ6rKQjjYxNMw7JLkfR3oMP1DszizmvgQoGBV60uXgW4QSbRtyO4Th/Pi15eMm
         5iiQuP95zyv+hN1HfV85ouhNAQzAe7YUWZ9wWqRp4zu/KbJth6U26AMJA97R+SEvkbSq
         k/7w==
X-Forwarded-Encrypted: i=1; AL+hErFeIoLwUDI2c7GnWOJW4hFWt37iuNwnuJiW6aF8BLYgyx0A5PN4udHKgXysiZyOvnsAJezomydByg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEKVSI9WogTLPjptvVXSZNMI0Q8aihDQiUvc6G3uEv9bu2OxK0T
	Ng6AkTUIJ/sANGkHtsbZegY9DEFo/Xj56O1zQ9TGWnqmxJ9AG/hOuFndx4SifymA12E=
X-Gm-Gg: AZFdTZcimMzfWZuF9ZoUQsUUl5XJ0As/sbASvJBMiEAVCBxRqJKTOsqFGz/kNnp/TBk
	ynp+fELjsS+HrsqQ5dxsy8eOkFR4HOCF42elH5q1eitusI5F4AivgkwIBIF8WV8/wVP7HJRPd9i
	RqSz+JlD/o+c7LQF0NDg+WE/N5yNeVmNQX20p2OwWUzLQCPlt5GP2D+fsnqGoIzHf+pVTOLnWss
	PiYqR3YJ+tlsH1nREtyhhmHRqniLOvlHV/gheruTAaTBIFGOoRvI5DXZLQP4OBnMCPnJgKxuT7w
	MHT29SeMy0kvkcZ/vEauh64tBLJPiZxXw8XpzHIdCUmjSP55qGCEARzSBUjA9VerA5Lgqa+wDG6
	UCjra9alxD76bf+qlRUlJmRZLHSFKKncTrpt9o/tgiQCWaia3+KIpB4snl5LpX9wldfqmrKZyR9
	fzMcUVob22ulJwNAWYw1dWF8rKzLkpovghIFARHGFiRCSUBzF+8ur+rOHEFSEazp0kVCC6F/ujI
	hr78itbAi3p1lMx+4ZESWHyZ5AfflRmfwHK2nK5Gc+hEvAN9sesP2l/5pRVoTSlee+9yTgxRD8n
	yVuu1F2lT1Ea7Lc3btIOD1Q9vP0VL+NH0ZTDO0MYTPIgUlA=
X-Received: by 2002:a05:6000:2b89:b0:492:ea10:b073 with SMTP id ffacd0b85a97d-4e33c9af3fdmr2950015f8f.18.1796998287823;
        Fri, 11 Dec 2026 06:11:27 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:26 -0800 (PST)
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
Subject: [PATCH 02/20 v4] sched/fair: Cleanup task accounting
Date: Fri, 11 Dec 2026 15:11:00 +0100
Message-ID: <20261211141119.1442608-3-vincent.guittot@linaro.org>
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

Split account_entity_en/dequeue and move the task accounting part in
en/dequeue_task_fair instead of the en/dequeue_hierarchy

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 42 +++++++++++++++++-------------------------
 1 file changed, 17 insertions(+), 25 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index f36aa3f31ddf..77f0e1ba141b 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1929,7 +1929,7 @@ void account_mm_sched(struct rq *rq, struct task_struct *p, s64 delta_exec)
 
 	mm_sched_llc = get_pref_llc(p, grp);
 
-	/* task not on rq accounted later in account_entity_enqueue() */
+	/* task not on rq accounted later in account_task_enqueue() */
 	if (task_running_on_cpu(rq->cpu, p) &&
 	    READ_ONCE(p->preferred_llc) != mm_sched_llc) {
 		account_llc_dequeue(rq, p);
@@ -4702,35 +4702,23 @@ static inline void update_scan_period(struct task_struct *p, int new_cpu)
 #endif /* !CONFIG_NUMA_BALANCING */
 
 static void
-account_entity_enqueue(struct cfs_rq *cfs_rq, struct sched_entity *se)
+account_task_enqueue(struct rq *rq, struct task_struct *p)
 {
-	WARN_ON_ONCE(cfs_rq != cfs_rq_of(se));
-	update_load_add(&cfs_rq->load, se->load.weight);
-	if (entity_is_task(se)) {
-		struct task_struct *p = task_of(se);
-		struct rq *rq = rq_of(cfs_rq);
+	struct sched_entity *se = &p->se;
 
-		account_numa_enqueue(rq, p);
-		account_llc_enqueue(rq, p);
-		list_add(&se->group_node, &rq->cfs_tasks);
-	}
-	cfs_rq->nr_queued++;
+	account_numa_enqueue(rq, p);
+	account_llc_enqueue(rq, p);
+	list_add(&se->group_node, &rq->cfs_tasks);
 }
 
 static void
-account_entity_dequeue(struct cfs_rq *cfs_rq, struct sched_entity *se)
+account_task_dequeue(struct rq *rq, struct task_struct *p)
 {
-	WARN_ON_ONCE(cfs_rq != cfs_rq_of(se));
-	update_load_sub(&cfs_rq->load, se->load.weight);
-	if (entity_is_task(se)) {
-		struct task_struct *p = task_of(se);
-		struct rq *rq = rq_of(cfs_rq);
+	struct sched_entity *se = &p->se;
 
-		account_numa_dequeue(rq, p);
-		account_llc_dequeue(rq, p);
-		list_del_init(&se->group_node);
-	}
-	cfs_rq->nr_queued--;
+	account_numa_dequeue(rq, p);
+	account_llc_dequeue(rq, p);
+	list_del_init(&se->group_node);
 }
 
 /*
@@ -6587,7 +6575,8 @@ enqueue_entity(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
 	 */
 	update_cfs_group(se);
 
-	account_entity_enqueue(cfs_rq, se);
+	update_load_add(&cfs_rq->load, se->load.weight);
+	cfs_rq->nr_queued++;
 
 	check_schedstat_required();
 	update_stats_enqueue_fair(cfs_rq, se, flags);
@@ -6696,7 +6685,8 @@ dequeue_entity(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
 	update_stats_dequeue_fair(cfs_rq, se, flags);
 
 	se->on_rq = 0;
-	account_entity_dequeue(cfs_rq, se);
+	update_load_sub(&cfs_rq->load, se->load.weight);
+	cfs_rq->nr_queued--;
 
 	/* return excess runtime on last dequeue */
 	return_cfs_rq_runtime(cfs_rq);
@@ -8288,6 +8278,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 		place_entity(cfs_rq, se, flags);
 
 	weight = enqueue_hierarchy(p, flags);
+	account_task_enqueue(rq, p);
 
 	if (!curr) {
 		reweight_eevdf(cfs_rq, se, weight, false);
@@ -8410,6 +8401,7 @@ static bool __dequeue_task(struct rq *rq, struct task_struct *p, int flags)
 	}
 
 	dequeue_hierarchy(p, flags);
+	account_task_dequeue(rq, p);
 
 	if (sched_feat(PLACE_REL_DEADLINE) && !task_sleep) {
 		se->deadline -= se->vruntime;
-- 
2.53.0

