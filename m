Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998294;
	b=XcbJ5J6Bv/J59S8Z5DpJS+gTaEM/F4Rl+BXC3bgkDfV+qtyZUW6csFtq9mn7dR8UFLww
	 jKgPR/pbZzMxOmWU/7orfo1+m6sHHdGX8oF9IpwOP2TbrOVKVuKxIWB4sOcJhESbaDxF8
	 TZy+/NmTevPhiG3oGYN5NbNbLpOOO4plqqchRAQHMFMfDX9PpacZAcQLzhDT2jPwmmWqX
	 0kze5AB6UiDLIHHdLkW/tNLXdJqJ3sTf5rJUOZ5xw8ibn8IruCy5LRixXMFottEiGTcp+
	 eC4Gy8qmwjXY8PgbRnDUSH6vc0ui3ym+//wtD6yx1XMyVS/cgx1lQ+9YuwwRnEGuG9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GnbCz2cnY8XAAVRvMT5RPXqqYxVozTR0MoNIdxYL7tQ=;
	b=aCcfxEEpZcHTQcvs7HrxaoWUNXfUkTMwfmbfKlxkGZJp3Cbtl9wIkLX9rQAoL4eb8YVA
	 m4AeS8+jWdKoXN0W6yUp5103nqEduF7JzvNWOUqLM6ALxONdmoMzLbk0bUMXHXqIYx5TE
	 Jux+ykRhwykDVhKa0vnsya1KNJ+64UY9hZfTpz/r7hPDQzAn2cS3FdlX9ZVbmLOg/Iwmn
	 +KyQq+rWCWamvpgMPx4OZeDQB8WVGaGQFbTY+aDsx92RzHcKIvvwsHpi076JkfdM9cl5k
	 mgmcHSDRVh1dBzqM/Q+SjRMNkb/uw0vjLZkRoncp+RtWOU0vX05tg6x4PpMSaDxVbsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tc5IyFsB;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F08DB606A688
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F08DB606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Tc5IyFsB
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-492f0a1b685so492681f8f.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998292; x=1797603092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GnbCz2cnY8XAAVRvMT5RPXqqYxVozTR0MoNIdxYL7tQ=;
        b=Tc5IyFsBFAdhFwiRS/gXtoXF2rkeymMUit+TPzxvTap/+sv07ywfRZMRuUWZfoo2DF
         +2wCbCWM6s4d48k3wV8s7tEOEO5brJPm6urJ/OyQHMlPz6UaFZxZz7yOX9JE0OhxNgZQ
         A22fdGGdbQPEji2nzWZWWV5RkhUZck35AynMvbmws90yAh7v0yqtKyea/YRfswyUI5tc
         drMhmv/yImwEVvNxhInJtsgTeuZu9lhsMm7N9+JkcvtHG/wTgUkmNHSwLN36g3oR3/aJ
         ZUy4z43LXENzhVsJIQaYU8uBLKhisuOQ6DszCLy+RNEv+bLQT0nW958h557H1vaNdxgZ
         po9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998292; x=1797603092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GnbCz2cnY8XAAVRvMT5RPXqqYxVozTR0MoNIdxYL7tQ=;
        b=nFMHt6U6Ab3iqdKNevNoN0fdJk6yGVT6lGKYbV9t/ct7vVtJNbk42RWTNN2xbOuzgq
         rZ3dAyFpx8IAYHyCZ4p2pBgC5YuVwA30tANWUBKX2tHn/wgGmks2O4UTC0xymLu1TzAY
         jwHj+zttYoGXOJkH9ymRNSuSB3jdh3J5w3c6WWCr1LNFyLr3Juy1FjcQumJ3wNMjTQ0o
         X8e/n0AlyevjcDHYxVi8k5tDNC9nxNc9DsVyP76w/rLIo/kDbXIV8YAtsEqhP6y2jkPJ
         8dmLQe2bUO8bDeKp9aUAPwY4qatzyAhM6J0JsNl/HVA13RXjFFeiAx2diB+4UTAmbVS+
         Hifw==
X-Forwarded-Encrypted: i=1; AL+hErGDbK9OATt8WkMep/w4UAMxJkeqOcAa719iJGqkuLNRANE+jH8ACROfoiPjl9xlaYFPVd5ggY66/A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtpI/WvvlKhImtW3fcZcLGqBegIqerqBd2vjAhnus4vE4Yw9Ak
	vgPOZKrIH/kuzRYe8IoXwhH370LToibvJQf3V3kczP+Jvoz5IPaRlatkuq9fe3QYRUE=
X-Gm-Gg: AZFdTZc//FkeOcTDWoU5Q9FCzHhwMgp/wV/nrerqhREohHmtV+80T+O046lqsT7Q+YM
	P6vDKa+pI9PclMudPZjpWJQLbQKjQ1QKOJpAMp9j/y4cRc4LihOA1vxJnVmT+bzCzXIGKybvBLy
	T+vegrBLxfAELsrgRxZKwBpY0Jnd7au2tNQMzAj+5RRvx//AEgE9B0Ms/utn5VtS+z/yBLnbDbC
	jiCzWvstSoEeduvS1V2HKy8GjJv1wKEWCPW5Thqmjw2lxJY74EgZ4RYMhA0/9ADv4ckCcZtpvSM
	+/Yb6aFLemp8XSj8kB/CPiVsrQYEOJ9oabCNeKOTCkutD/bZfPXaF71yd7zWiiozxdXSNnDf7Os
	72hyreIgnB7/4uNsx3DL6RqSgxKOTTPTOjopj9Wul8WelZMExyic90RTm4VEHISdLaF5/b+cMNk
	J/urqpTd+r1mXBa8JpcPnxLshuk3r4pt8StGCxCxqT7W4rpVUwIfwQmGccVlRiiDmkaEgeHwgny
	arRYB9bBv4Bm4z+F9Pc2cGF0MK0Payr7mK6sacRTe+ZQtknp9Pt6uyMcM9pK6h7iO3Bf4UaP1aP
	K2vebEs2EVCaaHKeA8mylYQdOFKlLHbg/UUp3o3yfv69bA==
X-Received: by 2002:a05:6000:290d:b0:4a7:b8ab:df75 with SMTP id ffacd0b85a97d-4e33e0d3352mr4396059f8f.44.1796998292286;
        Fri, 11 Dec 2026 06:11:32 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:31 -0800 (PST)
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
Subject: [PATCH 05/20 v4] sched/eevdf: Reset lag when waking up on idle cpu
Date: Fri, 11 Dec 2026 15:11:03 +0100
Message-ID: <20261211141119.1442608-6-vincent.guittot@linaro.org>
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

When several tasks wake up simultaneously on an idle CPU but their prev
CPUs were not idle, their final vlag will depend on the enqueue ordering
as the first one will lose its lag but not the next ones.

Reset the lag during the enqueue if no fair task has already been picked
and set as the running task.

As a typical example:
- CPU0 is idle
- TA with vlag 0ms and TB with vlag 5ms wake up on CPU0 simultaneously.

Depending which task grabs the lock 1st, the behavior will be different:
 - If TA is enqueued 1st, TB will be enqueued with a positive lag and will
be picked 1st.
 - If TB is enqueued 1st, it will lose its positive vlag and both TA and
TB will have 0 vlag when eevdf picks next task.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
---
 kernel/sched/fair.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index b0bfa5d98760..be48bca84081 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -939,12 +939,21 @@ static __always_inline
 void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
 {
 	struct sched_entity *se = &p->se;
+	struct rq *rq;
 
 	WARN_ON_ONCE(se->on_rq);
 
 	if (unlikely(se->vlag == 0))
 		return;
 
+	rq = rq_of(cfs_rq);
+
+	/* You can't claim any lag when waking on idle CPU */
+	if (rq->curr == rq->idle) {
+		se->vlag = 0;
+		return;
+	}
+
 	/* Lag of migrating task is handled during migration */
 	if (flags & ENQUEUE_MIGRATED)
 		return;
-- 
2.53.0

