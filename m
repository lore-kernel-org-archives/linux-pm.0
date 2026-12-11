Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998295;
	b=g7XlYnavws9kXSxoV0zX89If44JG9rCZRfmVfxGEm+bVHv3jKHwyZRHyUqCvevV953Mm
	 V/RGuuj84Oa5/kFrTNduZi613rHIwQH93ZZ37bNGFDM4K0sNc2pL8U8Fv9VKOdY4WmkzJ
	 QMuRSTtXznDSQziWCnpLukHPcjO0upFx6bEbZYs/cSjn8FGITMmlwCveVrcCywL3DLh2I
	 r0zAjjcUYRPA0Yb1SdA49vngNpUggqrvERoBci1nRkSLOTqwxft7sQZQYaK0Qm7mn6K5i
	 Ug+0GFt6Sl5TChgYjS90B9sLrewDTlMWYKaRhr37lgdRj9SGbW7C1QqjAolbq1P8RBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3Ob9tiNblT84qfFD4TaxFNsFzy0mFLJ6kUP8ZlW8I2Q=;
	b=Iw2LqVH87Xs2NYRtyzhdVixPU/5RFaLsyGNpktTmHBPf44n8qrU8e7rIZci7L8rMlXQD
	 XjqeXW5HgbOqIpzdZX8+M1k5w74KW9Q9nlJ1AiJeydZ+x3tIKACPCO4tCIfvdo1p0vJcq
	 N0ZIw47A3ubsU23gkVeNwLYyrxKcJp0YFHD3D+HGQzrr12SJd4o9gJDDR74g/Gzdtx54c
	 01+DE3o8NQzes9L8UgePm5OvHMCpYSp+h+nTrjf0QInFoq2gSWxI6f8zTjQgGsavMhWXM
	 7Ttjj51xPUGqq0n83vNFNc89cSGrS6825IJMynOcDOJiJwowgaDhy9fwxM158nn8AZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KcK9O+nd;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64870606A697
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64870606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KcK9O+nd
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a9be758734so457621f8f.1
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998294; x=1797603094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Ob9tiNblT84qfFD4TaxFNsFzy0mFLJ6kUP8ZlW8I2Q=;
        b=KcK9O+ndHoZZwSKG+bY5TeC8zrjenEYKOoKeP/yQBIa5HzWdYR6lM5/aA/4HZLfbPu
         GRPYoBZIz2s4S69jVszaoNVj8TyXKDhXJMGOi5ire5PHcwEXgso9IPYzPTEwMRtYdOAf
         Xu8OoLBJkgrMuXw3c/hBF3zT/cO5LJ/uKiJFDn7YIMHtw1fzTaz6LAnMgbh+qZYa3xqA
         ozYQYCN/WXixI5ksNV7QRlSJ0b2Gb6nUCYKFu9rfjCT1A8dfd01qvIPF03n7Hg/yemPk
         IuTHogoWl3OQRK4Ycqdv75cwiEsz7MSLgHKCkCYbrlgUxIytrrZPHTyqXlTpaODNoQ+2
         zvWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998294; x=1797603094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Ob9tiNblT84qfFD4TaxFNsFzy0mFLJ6kUP8ZlW8I2Q=;
        b=YZPV5FgQ31eDbkP8Yerc7bHHMIaFyb3AidXt9I+LjZC3H8+FhXRopMDYaY7KtANI8W
         PVG3M3Sh7GxIN4WxqS4kfo9/XKeBFnkXaXSKSeZ7W3plFJP3/gACsW8z2bWPLPZbJCCN
         iujmHs2eGoi+S1o+vbr0KCXlJ+8gjp4UwcQafDqZsT/QIbX4+32V/yKAFq90SiBerBs5
         BImM7t1sIEd53wKyppx/2E8SFtFawTjm6urMYcRw8uhbcyxPvONMRDe0tV2/ugyP+VVO
         k/xLupIOA2aln8xL0nNV+G+W1nAH0u/PpxSTyckEO9D5bcMUhVUdcBoQz2lm2V9TwiQN
         f52A==
X-Forwarded-Encrypted: i=1; AL+hErEkdOajnXQaK2m8Sn4Nb/L1PcsdRs/PY+pZ12eCrYCKdCPrH9FMlGtuQwSFNPvzB2BhAC0JI+yaAA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFeQ7Cc+5ffqfufjskvwKCwiOOh5qkGmA6BSD1Suh7gnBBTLIg+
	QCyVjoig0Y5UvK0zVVfqThYDimq0gzA83Ra0ion4VzrkjRPRrK/kOTAlbw614+Iibn4=
X-Gm-Gg: AZFdTZdqNX4IwwKrBhmhW/EtxDUvL9ca8x1jSkL+0DjlF/Mc/64okZ9gstFxab9Q7tJ
	ZOejNVScfpSMg5PymBTIF0Ugf9NJm5KYv6tH4IHKq0BjlQcunlATti+77++S6TkTA5ktKlF1ybp
	A08Pjm5YDk+eb6aoOYiBbCrq0PRUsArOJQZ+zoSZNW3CNrEv06Bzjk5hhxM7bBUfAmKBoxQUcS5
	KjhtwaAKRFgDrwjKOxQ1YY0mNddT9IKpcUYl+meUWtJg1qlOJg/+qwKLFMUrpyC7095m9XPEiwi
	oL4qhuvb1YCQiG5gElUspQvb2X8aPFvvSqOnJmG0XiNgqA/6sLKUvMcRpsZyDIiJGcd34O2bxi+
	gVRjiCZ8gzjgzczhrdRRFBAzljt/YlmKVrcZDlWhoHpPLmw0CXV0O0elmECn9GuI4u+mhq4+VHQ
	k6JuT+vXMS2NPfWGF7KWUqe37gUBW/SVkXQ5TArcnyb2Ciluu6JhRgCHg+Hxsxtz8ad7IYNlK88
	+Tou5E8I8MQ38Ub5H1Yq4MTEDq0pRV9YDQbRn2AJD3FZldk/of0h7GZaFxNs02B4LKCczoSjSfG
	6g+aV5Ge/VT4IH48nBeAILk22ZySeyws4JVGy4cz8PLoiG4=
X-Received: by 2002:a05:6000:2212:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4e33dc028bbmr4460371f8f.45.1796998293685;
        Fri, 11 Dec 2026 06:11:33 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:33 -0800 (PST)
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
Subject: [PATCH 06/20 v4] sched/eevdf: Add per cpu cached min_slice
Date: Fri, 11 Dec 2026 15:11:04 +0100
Message-ID: <20261211141119.1442608-7-vincent.guittot@linaro.org>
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

In order to use min_slice during CPU selection, update a cached value when
needed after en/dequeuing a new task. This cached value includes current
task.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
---
 kernel/sched/core.c  |  1 +
 kernel/sched/fair.c  | 28 ++++++++++++++++++++++++++++
 kernel/sched/sched.h |  1 +
 3 files changed, 30 insertions(+)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4d6353082339..4277091f62e0 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -9115,6 +9115,7 @@ void __init sched_init(void)
 		RCU_INIT_POINTER(rq->sd, NULL);
 		RCU_INIT_POINTER(rq->rd, NULL);
 		rq->cpu_capacity = SCHED_CAPACITY_SCALE;
+		rq->min_slice = 0;
 		rq->balance_callback = &balance_push_callback;
 		rq->active_balance = 0;
 		rq->next_balance = jiffies;
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index be48bca84081..37c7e3492263 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1079,6 +1079,30 @@ RB_DECLARE_CALLBACKS(static, min_vruntime_cb,
 		     RB_AUG(slice, min_slice, min),
 		     RB_AUG(slice, max_slice, max));
 
+/*
+ * Entity's slice is in the range [100us:100ms].
+ */
+static unsigned long get_rq_min_slice(struct rq *rq)
+{
+	return READ_ONCE(rq->min_slice);
+}
+
+static void __update_rq_min_slice(struct rq *rq)
+{
+	unsigned long min = cfs_rq_min_slice(&rq->cfs);
+
+	/*
+	 * When there is no task enqueued, we check idleness instead of slice.
+	 * Reset min_slice so the rq will be selected because its idlenes and
+	 * not because of slice comparison.
+	 */
+	if (min == ULONG_MAX)
+		min = 0;
+
+	if (min != get_rq_min_slice(rq))
+		WRITE_ONCE(rq->min_slice, min);
+}
+
 /*
  * Enqueue an entity into the rb-tree:
  */
@@ -8341,6 +8365,8 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 		__enqueue_entity(cfs_rq, se);
 	}
 
+	__update_rq_min_slice(rq);
+
 	if (!rq_h_nr_queued && rq->cfs.h_nr_queued)
 		dl_server_start(&rq->fair_server);
 
@@ -8465,6 +8491,8 @@ static bool __dequeue_task(struct rq *rq, struct task_struct *p, int flags)
 	if (se != cfs_rq->curr)
 		__dequeue_entity(cfs_rq, se);
 
+	__update_rq_min_slice(rq);
+
 	sub_nr_running(rq, 1);
 
 	if (!rq->nr_running)
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 7a44f208be4d..9258443864de 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -1212,6 +1212,7 @@ struct rq {
 #endif
 	unsigned int		ttwu_pending;
 	unsigned long		cpu_capacity;
+	unsigned long		min_slice;
 #ifdef CONFIG_SCHED_PROXY_EXEC
 	struct task_struct __rcu	*donor;  /* Scheduling context */
 	struct task_struct __rcu	*curr;   /* Execution context */
-- 
2.53.0

