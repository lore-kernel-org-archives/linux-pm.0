Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998305;
	b=s+hIsCJwkKmRBHv95zT8iefXmrfAHgdhbrUZqq7feETvl28NJYuefGsTGLFgg8WNCGZF
	 +ynapaCG5H21pNdFYRGNgMeKWoWM+0h4288D/U/rAJ9oBNzPkbxxJheZejkG2xzc3RTSo
	 Jtgurcd3lZS4eYUASKhJQl02oITQgyPii4uqKPQhzu4RJ5S5WWxfWJssVoRtp/jLhoAcR
	 S0iGghNAKcSf0GLzD29CA6S2zLlOtcwO5MhU2znHLbWOwNuI+ylf1Iv/OZB8IRoBQpADn
	 LkF9utULUSQdulWS4RMz6G9v+oiMX80GfabfHdd03aX5gCOeSGtpiDBr6mElJffyrtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zyZHVpnRliAOSO3nflFI8g8otG5e3Fhwkh0giHGVv5c=;
	b=gmo+XPect5CY0cZzx1ufLpovRMSmNJBHwVQ+dKcuThF2YXVHgosbSAr5KddCGShgmt1p
	 6d/rzfG9LPqtI4ggxW4p3G3FbCbtxu+/lLF/xyvhYPzY+1gm5Dgrhrh3P24E/Apjs8tVM
	 MRuzmWSj7YXFMQHRBO7j/8GOtEHqYUW/IMZm9yMWyFQTW21Ak+sVlksIk9tQ2ARpAqbNk
	 JjTb8bLdgyGi9m7ajTehMsdziTpAANs4cIWaKcPwYrza1Y3soAPYxH83d88WQbngGN53D
	 ueQARkKh7z5kdJ/QISVNqFyRMWKzcHz1d5kP0uPGtahweZVe2uoxwH7DzRDO9xqpslQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FYRaYyvm;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40F360A5BC1
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B40F360A5BC1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FYRaYyvm
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso753318f8f.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998303; x=1797603103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zyZHVpnRliAOSO3nflFI8g8otG5e3Fhwkh0giHGVv5c=;
        b=FYRaYyvm/fsBq61F/P/aMeBg5GZytUv5FPyYFWgVo0BqWbOmssa0VLMhfPd01ZeJNm
         7nWO2wA5fsrxvdE4oJSbwYz9FG+NVQrZMv2jJaK9BNhzS1dH0wZwDANiD24rLoow4Yzm
         cs5nsL1b8vEKOug+prd1+UD/MW4OymJ7f+qrf0ZPcQkWbaASFReWaWMU+6l8wVBLHkEc
         efM7Ovb8/SgyemiZHcSIEpaGcgl156o455/cpNi4PUROneRtI2XodwPxHtzPrUOf0auD
         fPNFLtATKwDtoJ56KSAmexZkMmwRSRdVAAvBmKSsmMhjEzwhYaJH+eR2Oijlr/S8Luil
         nQKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998303; x=1797603103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zyZHVpnRliAOSO3nflFI8g8otG5e3Fhwkh0giHGVv5c=;
        b=OTdNUvs/YiAXsr5GK+IY0eiKzqCtVpLQ3Lvj3mXnZWdYsIkOWyI5eNBnbVWwUQSoP3
         BGIPWktCl7bEnmILu0DNnafJSeswroYBQW2Ld2b/qylfSrM59Ug2uge9NDGZnkMVKOhE
         GtFUJFRP1y5AJwsnRHdgsrL+GBnolyuly9d+ciwLF0oFfxjEeS6BCJQLIP0FmgC+G7+A
         krzUAkRNyFf+hxX1qfVIUz8UYxc6dC534WlZDiI3yYGvOE2VR4iVZrhBZX5fTPrUB/ri
         F6RJQ6FnVwHwDjg0XbupI3swCub8I01CmxFOyduTJetvlMESXo7srnFMG3kFAEXRgA9U
         Aa+A==
X-Forwarded-Encrypted: i=1; AL+hErE06W+lO05g8LpZLj4j8gAW+a2iBvxXevy+wOQoQri4D0PShVIdmc9+5G49+wUDFiZrILcchzE1Kg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHlwCtgcefDJauYAYPDo+7Gf3tk2hYcv5pOvPLTs9GxOutdDFMh
	Z3XEeLwJqRZOqkhC/ckJWYCyhYWbJZycpX3uINJJ0HgM+oU93RrYYc6EtuxUqHyO8/4=
X-Gm-Gg: AZFdTZf5Vd8nUy3V1iLAfnOp+5Bm5tq2IXGtzoK6Q/8V2D4KYku1GydO4/VH+5NPJWy
	VyGzp4BHLecE67Mbjghai0v+d5qRQEdgX7JeEQY84ugTnfcaTghbN7F0GQ70UfWUuwy6F2I/qVT
	Yfka+0atCEWLAoSUvZ16z/E4D713vbPrTF9qPCJr26+kklw6wwAyJ3sDNmtVfkJ3cLqPxF2MMUQ
	H4n9yCdEgmbSLYRRa7rXJ2mZlFBgN7SRGgT/dWxTQfLgS8PYJGQNCh7eXvrFcHaU+jVfoCX53eo
	U6KVZWlb1ptXx5skeAKJth8VSdsJOgS5voGkuu5Wgxnz4gxumpAvSSel8oImUnoq/2WNBdks+zQ
	uK8KhaUgilwvseMNS7Y0st+czEWMpNmQ326CUP3LG7ATvEVE1grIRyXYl/+gAyjVFrtF5cd0wTH
	kzOK/rBekri8NXXmOjGr4fXw/vNo4IG+mziriVvL88sFvlhuLqsaXpVq4tG4hkyijyQHcIxy9Do
	TVI2NSDmu18AwU+8QbShciHBcwsz3gWY3Qz4/+Bi0fdUOcO0HcsBFkTOEDnYP0eLJtdQKWtTzh4
	+4X1zZHTQzxfuDOWCTyKCcPVNt1OJ832YIWL+q7opFPBuw==
X-Received: by 2002:a05:6000:3102:b0:4d0:6f3e:382b with SMTP id ffacd0b85a97d-4e336c307b2mr4920372f8f.0.1796998302713;
        Fri, 11 Dec 2026 06:11:42 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:41 -0800 (PST)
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
Subject: [PATCH 12/20 v4] sched/fair: Optimize push task mechanism for fair
Date: Fri, 11 Dec 2026 15:11:10 +0100
Message-ID: <20261211141119.1442608-13-vincent.guittot@linaro.org>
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

Instead of always unlocking local rq in order to lock both task and rq
in a safe order, just try to lock the task. If the task is already locked
by something else its state is probably changing and the conditions used
to add it in the pushable list are probably not true anymore so skipping
the push sequence seems like a good choice.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/core.c  |  4 ++--
 kernel/sched/fair.c  | 43 +++++++++++++++++++++++--------------------
 kernel/sched/sched.h |  3 ---
 3 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 17f53d4a377d..4277091f62e0 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -2617,8 +2617,8 @@ static inline bool is_cpu_allowed(struct task_struct *p, int cpu)
  *
  * Returns (locked) new rq. Old rq's lock is released.
  */
-struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
-			    struct task_struct *p, int new_cpu)
+static struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
+				   struct task_struct *p, int new_cpu)
 	__must_hold(__rq_lockp(rq))
 {
 	lockdep_assert_rq_held(rq);
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 3705712312dc..cd29f0dc9be1 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -10187,40 +10187,43 @@ static void fair_push_task(struct rq *rq, struct task_struct *next_task)
 {
 	int prev_cpu, new_cpu;
 	struct rq_flags rf;
-	struct rq *cur_rq;
-
-	/* We might release rq lock */
-	get_task_struct(next_task);
+	struct rq *new_rq;
 
 	prev_cpu = rq->cpu;
 
 	/*
-	 * We need to release rq lock and take both task and rq w/o
-	 * triggering a deadlock.
+	 * The safe lock ordering for task and rq is task 1st then rq but we
+	 * already get the rq so just try to get task too. If task is already
+	 * locked, it is waiting for the rq's lock and it is about to change
+	 * task state so skipping the push sequence in order to speed up the
+	 * release of the lock is the best choice.
 	 */
-	raw_spin_rq_unlock(rq);
-
-	cur_rq = task_rq_lock(next_task, &rf);
-
-	/* Task already migrated */
-	if (cur_rq->cpu != prev_cpu)
-		goto skip_push;
+	if (!raw_spin_trylock(&next_task->pi_lock))
+		return;
 
 	new_cpu = select_task_rq_fair(next_task, prev_cpu, 0);
 
 	/* Task doesn't need to migrate */
 	if (new_cpu == prev_cpu)
-		goto skip_push;
+		goto no_push;
+
+	new_rq = cpu_rq(new_cpu);
 
-	update_rq_clock(cur_rq);
-	cur_rq = move_queued_task(cur_rq, &rf, next_task, new_cpu);
+	deactivate_task(rq, next_task, 0);
+	set_task_cpu(next_task, new_cpu);
+	raw_spin_rq_unlock(rq);
 
-skip_push:
-	task_rq_unlock(cur_rq, next_task, &rf);
+	rq_lock(new_rq, &rf);
+	WARN_ON_ONCE(task_cpu(next_task) != new_cpu);
+	activate_task(new_rq, next_task, 0);
+	wakeup_preempt(new_rq, next_task, 0);
+	rq_unlock(new_rq, &rf);
 
-	/* Restore rq state */
+	/* Restore rq lock state */
 	raw_spin_rq_lock(rq);
-	put_task_struct(next_task);
+
+no_push:
+	raw_spin_unlock(&next_task->pi_lock);
 }
 
 #define SCHED_NR_PUSH_BREAK 8
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index a4b03fb2a57c..9258443864de 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -4331,9 +4331,6 @@ void move_queued_task_locked(struct rq *src_rq, struct rq *dst_rq, struct task_s
 	wakeup_preempt(dst_rq, task, 0);
 }
 
-struct rq *move_queued_task(struct rq *rq, struct rq_flags *rf,
-			    struct task_struct *p, int new_cpu);
-
 static inline
 bool task_is_pushable(struct rq *rq, struct task_struct *p, int cpu)
 {
-- 
2.53.0

