Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998306;
	b=HBQzlefTFtNcJ0JGFPlrA3luBQl1lP8IAdf4j433DKu5xe4CQQ6kcXG+B/1C12hQYl8L
	 ywVk4kwkHTwBjnnjFfVXLbZE0RkGQFCCgg/iLQWe5IcpZ4iQTVN/nIod8sWDOOYBmnbBY
	 QbmOqH8HJVhO5Ev95MAvmDyPMFUOVVKv6E8a6/2Y2GNki7sFXR4Gq72Ztti1GqRTgRCQZ
	 rJLkcc8K2DQdKo7/lk0EzR8jAI9mYyyqAU8ONgYmTFVa5RcrGOY2ZfWgahZN9gJvclARx
	 jv0z8xUy5ePrVFZ29hWOYaymtCpMbevp3hD7RiHMtCXXX4RlAcJkOC57utAHpmt0OLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QKyo7jft1QAzn5anFDWnuP3ziifYp8/oXZSKwYKaTEM=;
	b=Hx2tH65AapdwaWYjkLU3dgPvXGuC3vCaucZOy+AV9o6VzINK9TjiRxd5KJdXKdDvEIg8
	 w92EjQs39OSVIQo535PISXaJtYaPxvgdSQSsIC6fshuWnL+GpBhQSt4V748zAZoDbCe40
	 0O5D+wcaFoaVYiDfmWw7iQX4qOeOH6lKrULUNlL8FCuvs3kTaR7Xic0pd6EVtAQft7UB2
	 k602SYP9G1Udlyd9kP3Mh4nadWSP+tL0yRbOlr37O+qJ2+AMTnuN+UlEQHlC6gQ6qdopL
	 5oIrxhG0sWJD6G2UiyMggkyCuU2Z0PAYxkQ2fFgMLRh89HVpA+1OH3xrMe+GN38EQAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r9o6k83Y;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED4A60A261B
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ED4A60A261B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r9o6k83Y
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso753341f8f.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998305; x=1797603105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QKyo7jft1QAzn5anFDWnuP3ziifYp8/oXZSKwYKaTEM=;
        b=r9o6k83Y1eX85P2fd0fkkvIjmgaKvK48RETkCvJz5hyIQL7Rtgt4zipBNCdNouqjq8
         MemiJVQMifh4y4kOF/z9cyElkRH/FeL+YbXBu6/1TxoCdm7vlRaAGlmIZSpth2sRtgaJ
         cBshvFNjM+Mm2/FNzUAMCXD3sfsWSz8WJbvap7NWNoFJGr+qHeL8Uf5j15Hqh0HM8mSL
         hdNf/Ow+WPupouSBlW/9HC/PXrDLGBeyvrXk3KPlPPTcbBU7N41lUwwcPqCga3xsEyQ1
         H7p46RhwuscxG3Kp5dW5vki4qIHQXfkY4JY3mbQN2F5MtMzGcSy3+T8k2DXsfsv9PpcQ
         4jMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998305; x=1797603105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QKyo7jft1QAzn5anFDWnuP3ziifYp8/oXZSKwYKaTEM=;
        b=2lXLPcZ3JHq5/Df2wOFuqiknfoQVRY8s2WVaET725KRPAK8FKMdmVSB+sodYF7bfjP
         c9AaJFYspKiD+mi6YpCZQ97dBCv9jOw911Zj+MZp1JlaroA6bMZsncJis3alPeqrHkh5
         OcbtGgw+yAx9uC+5ML9GjVXcJMlL1ljr3UG83Zc8scvw67Md5dKztrQ/r+3XKdLby59u
         Fcy22vR5/2r6aFWGcFtFBibpWcpjfSR/84TvieX84XrbEhpf1FJvdK23GjgMwJ/ygIIr
         +hR27tLxIZeyeYurbxXpVrmJnCClSKqcAQQgs1hSl0sz5N7mwNfp6CqIxEjDh5AnTCyE
         1Nkg==
X-Forwarded-Encrypted: i=1; AL+hErFZwhx8Z+iDdvHytLBOW1yNp0wal17kfDFzdZS4hprSc1DPvpGs1H8Uy5yl4O3lZtr0nsuxfLZ0fw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEAg35gXZURq8fTIH0rwSiWKjkSqYznPTdiY36wU9vINHdXt94Y
	JuxQosEq+Boy5Bwng404D9uu7vhjUK6K/NxCXZ17vs7vu89uMsuIoKBF3NputtWMYZAJNTsUgzT
	sgnJa
X-Gm-Gg: AZFdTZcgLLVxw7bVpWtzPGGmISDeZlVn0BdaO6d+XrMhVmMXWAarIZv4xqik8p1ioDJ
	T24cMQpl6M3ur/ubSz5lEBz9DVfF5WoyrAGdplYmYv8ghGBHx0oHzsjAUAko2Z5xFeCnaxdawqJ
	ehxvB3Spky/LhQKcKH1Z9EbvcKz3/nno5R9SrcmWIzksUWIuPhbFqv6Ut1aZnKgadU20/bujzEw
	Yq1ddiKMD+i+KreJJzmSQOpv6vC5EuAxau8DO6lEPFPPKJhFV/sSHZIX4/gBFdx6wvMWqBf0pew
	PzKQZ70JZllGsh5lVrY1pfKEjNLld1kqT06wJfwlF9ckiVfgM0OAmVblXFXEozS1bPx/yRAo+uX
	aM+NqhcjdvXrC14nxcjPEdy3M1GFKQzJvta7VMs6Rqldki1oifqDw5VKiuBnW2bOAXyvpIMikAr
	m6ZKAtLQDdiClkLM5FuESgFSF9ay0BzSbWnmdVk2Bj9z98bhX2Br+9UOIzbsiW2Mtd67+CqVYgv
	QB2wgbzBHi+jCR0GF59TwxJm6a0v1A1GdNe6qZGYMlo1lPB4o+Pnrg7QhpOplDc7FPy5JBLq3Ur
	FNSlQWeL24WOmJACALvXqapdzUwDBP1pxUK74Ms5jozL0qhC+RqqZ/LJo3aQe0m58w0=
X-Received: by 2002:a5d:6507:0:b0:4bc:5a78:9d9 with SMTP id ffacd0b85a97d-4e33ff9d072mr3581048f8f.55.1796998304802;
        Fri, 11 Dec 2026 06:11:44 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:43 -0800 (PST)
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
Subject: [PATCH 13/20 v4] sched/eevdf: Try to push short slice task on a better CPU
Date: Fri, 11 Dec 2026 15:11:11 +0100
Message-ID: <20261211141119.1442608-14-vincent.guittot@linaro.org>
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

When a task is put back in the runnable list, we check if we should try to
push it on a better CPU, i.e. when fair is preempted by a higher class or
the task is preempted by another fair task.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index cd29f0dc9be1..94f43faefee6 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -10163,8 +10163,28 @@ static inline bool  __check_pushable_fair_task(struct rq *rq, struct task_struct
 	return true;
 }
 
+static inline bool check_pushable_short_task(struct rq *rq, struct task_struct *p)
+{
+	struct sched_entity *pse = &p->se;
+	struct cfs_rq *cfs_rq = &rq->cfs;
+
+	if (cfs_rq->h_nr_runnable <= 1)
+		return false;
+
+	if (!entity_eligible(cfs_rq, pse))
+		return false;
+
+	if (pse->slice < cfs_rq_max_slice(cfs_rq))
+		return true;
+
+	return false;
+}
+
 static bool fair_check_pushable_task(struct rq *rq, struct task_struct *p)
 {
+	if (check_pushable_short_task(rq, p))
+		return true;
+
 	return false;
 }
 
-- 
2.53.0

