Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998308;
	b=NMEE5RjiRCwkpXY5WwdaZULENHHFzALRvPJxaJ8qSqXwOpbVVdhdO+V/r10ZA0hNSnRh
	 1YNaOlbwkI71GfQlu6RHTbBUOzyWsaMQdt2OW/f2NQK+MFXtPjTEJuq+51NoRAcTABBgK
	 M4GJrrYE3BtNePDhruXziRvZHu0hvyZ87oNwxw5ySL5eqSrF5EOnlDq7/VVZdbKzBCVlR
	 sGYKmExwe/9B9Kli3VxHmVM1uI7RK64Flqkj/CUOtNJjB3IqHXJPYfToyNXoRzTBNr0Nx
	 ekLQlgoq6VFoo5Q+lpmTx3RDglsSwDHq0MDadIl1bfSCUYm+1CMh8BUtZ26s37JX4ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SXcygfNV+uhq8XFRngfMO23rlu5MMHY0ue7sTsCqzOc=;
	b=y8dRgIFXE1mYZfkyb5Enn8txVUUSr+XEJkXfPHXQI/pv4x7ULzsCCit6t64q4KxMfN8P
	 FINZSCDsV6c1NN0efZGW8SgU1pNlJv48hwP0zk9Yj4Zkl901iRXp/7uPrPoYYOSimjjhB
	 oXncAFja97AWmGeL+7N7ZWnK23h8jOFM5cWk26k7jcSya329sGVwCWeJvhF0SAKiliSZj
	 BTkKZk4C7kkBXGGqWtLIc//Vg4+uRZLv5LFldSaZM6fRuV3DxpDNnxXHUJIq1L8/2G8c8
	 xIB3gHc+s4ziq1582IyaGGc0g3UfcTsminmII0oaFNyJVhPDKQrB/6lUcyVKoAdmq+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=i2D0hSWX;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8BA606A32E
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB8BA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=i2D0hSWX
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so7951515e9.1
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998306; x=1797603106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SXcygfNV+uhq8XFRngfMO23rlu5MMHY0ue7sTsCqzOc=;
        b=i2D0hSWXedODAfeXGtVMDiFw1DyDndkcb9OZqW2+U+0j4bEnCO3EmWCL8ZIVOvDWl7
         yYtF9EqhUy1xFwhI5/2dxSb1zIZ3+ZzrqHwrDE/kv3Kcwr1hmNXKcL5qkQex77c4i06n
         ABRwR+SsfdBRyovAcyEdBAcvDmxO+TgOdfYaA4nmbe4aHzDnd+YjC1wUDsA+Qro+bIzt
         Wk7JXr+SK+6H8XkMGpPcTkVsr4OKOwsONwmb/mUcux6+57UEgFsFEHEMz5RJTlTaA3Fm
         npidh136wn4I9mEvRqVTxVdfQKsrQrWAQuf5AYP7aRqqHwmUdHA/0BrrFQyLnFyu2b0J
         GdLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998306; x=1797603106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SXcygfNV+uhq8XFRngfMO23rlu5MMHY0ue7sTsCqzOc=;
        b=ZmAsxMG9LkX+hb0Zx2mcRshiQsyDZv4Ulm1SX1TbGbEyjTUp7L4G9ndaSoUw4Y9iRa
         QUsDg+775ttBVbHddfXxJpR9nzy8ESjIYqME+7XAF8zoLRiL6ScDr5I17wx6ofP2Lb5P
         Ao4IVyyAG4afKWPsmH93lqVL6WKSw6curSq/YHDcTEp97xG1WSeCt3CZPYB2A5tz67Yd
         hjLeGB5PmN1/poQalEtCHOIpOa4S/WtjnIkyatWgCWyEEeIyTdmUa+jXRCdy7upmRAri
         aTu0OkukYgiAoSXl1Uj84vRUxX1BDIK/pHPrFzvv5KYexmFl6nrvKUfr7pRH5zUycVCT
         GWeg==
X-Forwarded-Encrypted: i=1; AL+hErGmwpJ2uhrk1+AavI3f/Gfr5Adn7lCSvoy6NDipGsUuiIaFHZKEobccjEAV2MiIcwkRDKxxYqw1Ww==@vger.kernel.org
X-Gm-Message-State: APuU4Z9hY/TXAZ+flYn5gjaETAPLQOKwigub6Ok+RmonntX9Nn6Z90fO
	BLZTcfT737rzsjh0N6TN4lojp4Aim01ulGPDQ6MFkiPfdMPxhVUCzc3YIKft9sZhm68=
X-Gm-Gg: AZFdTZfvC8FUdpBeyJL1qRvzxkPScQa8STp6N9SyFwo/IVRH3z+R4Nuq4QmF80/GhiG
	84huoaA1MK3Hz+9vyFM329pf30XWy7TY6BRkZoNz8t6BhlnpB3EHfkiqRnrJG3NXlw8ExFwMRS1
	Kizhu9L9aTROaMs2/wAe+8IRzM3gL1vmMRMAn1y2Kb6rzAEWopCxdcLaXCbhcTEiJ/+NQCYh7Lb
	MGsSb/ingujp7U1RPUp5en0Lk4QheK/z/fQZVi6pXYFA5vgaUn3uhXmqkSECG7X2iGvZ4IL7Wjp
	6YffRfqhqk3GkUqHkbasuLOIwjCEe7gcto6DAY9t+8eL321cGE7xp6fQ5IaOAxHgcwz2GxMZ96M
	+Zf3UUd5nftcB2THP+z3l3KtUw6QRvnjGpEXXDimj3qWhinWszN6zrSwu/K0deSU362cJ73Rl8b
	s0s091eNl1CwJ3CGEsVFf9aAq3XueKIcdMsGWqulWL9ONigqsVHPSO5XXiWsOO341KLdhjKYPOM
	cMSisZ9tkZX+bDTM+rx1T2fCeTMTvJRt3sZs05GFw4softHrnEmRchme93hM3WCtqaHyizMqY+k
	tHnzzV8aoMljJLHOdWrp4XCuRoOyEnK9Mpo8vrZ4eFB6GoA=
X-Received: by 2002:a05:600c:3490:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bc27a49b61mr58447845e9.31.1796998306001;
        Fri, 11 Dec 2026 06:11:46 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:45 -0800 (PST)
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
Subject: [PATCH 14/20 v4] sched/core: Add rq flag to tick parameters
Date: Fri, 11 Dec 2026 15:11:12 +0100
Message-ID: <20261211141119.1442608-15-vincent.guittot@linaro.org>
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

In order to force migration in tick, we need to unlock the rq

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/core.c      | 6 +++---
 kernel/sched/deadline.c  | 2 +-
 kernel/sched/ext/ext.c   | 2 +-
 kernel/sched/fair.c      | 2 +-
 kernel/sched/idle.c      | 2 +-
 kernel/sched/rt.c        | 2 +-
 kernel/sched/sched.h     | 2 +-
 kernel/sched/stop_task.c | 2 +-
 8 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4277091f62e0..eb4c35839065 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -951,7 +951,7 @@ static enum hrtimer_restart hrtick(struct hrtimer *timer)
 
 	rq_lock(rq, &rf);
 	update_rq_clock(rq);
-	rq->donor->sched_class->task_tick(rq, rq->donor, 1);
+	rq->donor->sched_class->task_tick(rq, rq->donor, &rf, 1);
 	rq_unlock(rq, &rf);
 
 	return HRTIMER_NORESTART;
@@ -5891,7 +5891,7 @@ void sched_tick(void)
 	if (dynamic_preempt_lazy() && tif_test_bit(TIF_NEED_RESCHED_LAZY))
 		resched_curr(rq);
 
-	donor->sched_class->task_tick(rq, donor, 0);
+	donor->sched_class->task_tick(rq, donor, &rf, 0);
 	if (sched_feat(LATENCY_WARN))
 		resched_latency = cpu_resched_latency(rq);
 	calc_global_load_tick(rq);
@@ -5987,7 +5987,7 @@ static void sched_tick_remote(struct work_struct *work)
 				u64 delta = rq_clock_task(rq) - curr->se.exec_start;
 				WARN_ON_ONCE(delta > (u64)NSEC_PER_SEC * 30);
 			}
-			curr->sched_class->task_tick(rq, curr, 0);
+			curr->sched_class->task_tick(rq, curr, NULL, 0);
 
 			calc_load_nohz_remote(rq);
 		}
diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 33fea0ce25dc..eaa489c1a271 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3020,7 +3020,7 @@ static void put_prev_task_dl(struct rq *rq, struct task_struct *p, struct task_s
  * and everything must be accessed through the @rq and @curr passed in
  * parameters.
  */
-static void task_tick_dl(struct rq *rq, struct task_struct *p, int hrtick)
+static void task_tick_dl(struct rq *rq, struct task_struct *p, struct rq_flags *rf, int hrtick)
 {
 	update_curr_dl(rq);
 
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index 81018f6fa45c..59ef22a740d2 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4582,7 +4582,7 @@ void scx_tick(struct rq *rq)
 	update_other_load_avgs(rq);
 }
 
-static void task_tick_scx(struct rq *rq, struct task_struct *donor, int hrtick)
+static void task_tick_scx(struct rq *rq, struct task_struct *donor, struct rq_flags *rf, int hrtick)
 {
 	struct scx_sched *sch = scx_task_sched(donor);
 
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 94f43faefee6..312594284855 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -15730,7 +15730,7 @@ static inline void task_tick_core(struct rq *rq, struct task_struct *curr) {}
  * and everything must be accessed through the @rq and @curr passed in
  * parameters.
  */
-static void task_tick_fair(struct rq *rq, struct task_struct *curr, int hrtick)
+static void task_tick_fair(struct rq *rq, struct task_struct *curr, struct rq_flags *rf, int hrtick)
 {
 	struct sched_entity *se = &curr->se;
 
diff --git a/kernel/sched/idle.c b/kernel/sched/idle.c
index 451b4846219d..ba06edb2d5c3 100644
--- a/kernel/sched/idle.c
+++ b/kernel/sched/idle.c
@@ -542,7 +542,7 @@ dequeue_task_idle(struct rq *rq, struct task_struct *p, int flags)
  * and everything must be accessed through the @rq and @curr passed in
  * parameters.
  */
-static void task_tick_idle(struct rq *rq, struct task_struct *curr, int hrtick)
+static void task_tick_idle(struct rq *rq, struct task_struct *curr, struct rq_flags *rf, int hrtick)
 {
 	update_curr_idle(rq);
 }
diff --git a/kernel/sched/rt.c b/kernel/sched/rt.c
index 81a71aa5f094..093a4d4652e0 100644
--- a/kernel/sched/rt.c
+++ b/kernel/sched/rt.c
@@ -2551,7 +2551,7 @@ static inline void watchdog(struct rq *rq, struct task_struct *p) { }
  * and everything must be accessed through the @rq and @curr passed in
  * parameters.
  */
-static void task_tick_rt(struct rq *rq, struct task_struct *p, int hrtick)
+static void task_tick_rt(struct rq *rq, struct task_struct *p, struct rq_flags *rf, int hrtick)
 {
 	struct sched_rt_entity *rt_se = &p->rt;
 
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 9258443864de..f70fe1a85825 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -2826,7 +2826,7 @@ struct sched_class {
 	 * sched_tick: rq->lock
 	 * sched_tick_remote: rq->lock
 	 */
-	void (*task_tick)(struct rq *rq, struct task_struct *p, int hrtick);
+	void (*task_tick)(struct rq *rq, struct task_struct *p, struct rq_flags *rf, int hrtick);
 	/*
 	 * sched_cgroup_fork: p->pi_lock
 	 */
diff --git a/kernel/sched/stop_task.c b/kernel/sched/stop_task.c
index 1e0109ec36b3..3d99b23afd89 100644
--- a/kernel/sched/stop_task.c
+++ b/kernel/sched/stop_task.c
@@ -74,7 +74,7 @@ static void put_prev_task_stop(struct rq *rq, struct task_struct *prev, struct t
  * and everything must be accessed through the @rq and @curr passed in
  * parameters.
  */
-static void task_tick_stop(struct rq *rq, struct task_struct *curr, int queued)
+static void task_tick_stop(struct rq *rq, struct task_struct *curr, struct rq_flags *rf, int queued)
 {
 }
 
-- 
2.53.0

