Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998286;
	b=3p1F7MZ3rxAhXVnYfLymyApFBXN2LZgTbPkebqfomwC0pbYRjiot/1yG8DJAOV2LC0Ar
	 T8DimcE1El1rod3pVwiXxtEIhTuNPcfxBwekbxjKwFns64WDyVfVIAFXUJZOmJjOl8GHv
	 9RidZjtPl4HeR1RZUn7JO92Y8stvweQRWCczA3LtPR9EBMQS/JBKBLO+N9iE5tL2V6WUS
	 ufh1fxTHTLY2Hr8bdO2t1NKn+6NS3ETdJakfb9o7He00UcmB8e5xmudZ4Jmob3Mq7m8z1
	 ILWnfqSohuee1Q6+3o9CqgkvD25McAY3PJmhZIM9dTG1K5ZhIVZPv2kYnnrvm2USTWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Aaxaol3rd76qBTl863ZOznX0T2wdKJHEIbY7ULzm0SA=;
	b=AqsYmntmYCPc0aPeVzCjmXtTVUzC/kAjOixAEOvyZd1v+1xLFAvi9GWJLfzMuWm/15J3
	 9P7rTPu3+cFNBa38+z47YTrZiLJ/+vn2gbcQij3QKoV4L+M1gBL6AmrBLL1u/RBMeyzgZ
	 g+EglFv1RqpAfvNK8d9nKu4BPzQl8wnpKXPInsRb5rG+YdeIcRCZCQgbP3lHucfB1HL0K
	 /Vf7U6kFfytcRhq+bXmbdf2EQ45KzTjzQtzbFHPE+CkOBmprGuldkQcQn3yE6rvYKKWs0
	 bdjKyTes7rEEvzDyn7x/oKGXpx8QYnsULRt+W9VUTPOgaYz+X9f9NePnoudf917BZvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qDJpmKHZ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D924F606A338
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D924F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qDJpmKHZ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso6416895e9.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998284; x=1797603084; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Aaxaol3rd76qBTl863ZOznX0T2wdKJHEIbY7ULzm0SA=;
        b=qDJpmKHZlU7gtjg00oQpNkwwtOgK+UwmBfoV1Q+OZdVcx1DV72pO/F6tXYAljb/bcd
         QMpH6gHctkcpTOwULkLqTBKqI478Eq/UD4oG44YkDIPcLbpQ99tUTIsbUw1cRQH+Q3bw
         bZt7neVq/DXEz5splhQ4eVAvxYud8Pec+6y2KOU3OPk1dH4jDTMGu1InrAgU37rCnsf9
         6ZygxDYoW+bi9Aw8BDZhoCIhJp5r0w6YwHUloBke1EMiOeRWCEGiE4lmLdUn3iVkJmeS
         R8z4cnrRU1crxJA8vnFpCvBvAK50Y3gNCTuUHJHo+YwP0/Cv1GUaaX4LGtK+HgrpBZKP
         FfAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998284; x=1797603084;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Aaxaol3rd76qBTl863ZOznX0T2wdKJHEIbY7ULzm0SA=;
        b=yASq8htA+tX0cAZs2fRpOg8lfZtvu/BvJuynA/XcBjSc5ktxbiVyml6RGZKhCPZhee
         7ONCUKiWPkr+sNN2nkFkrR8wGWRH2iMFVEuCL0/F0rc+Tl9+2jtmbfOjWRe7y3V1Fria
         qZ9ptzJfAPA/8h0UZZldU9zUSiPTbCv+he4BvtI9Ca4DxEzOP4krtqnoHpovPOfa0R53
         W1lEg8odm/h02uc3kREUvv06EfgNx33msebxq0yhix2kIF/vWHLAf/rttut3i2ZNBT5j
         g76aM4ns8J6amZ4iyMQr/GDrsjD5HBghiNAKQqN1qwWW2IEYB0sDPDxibPmO1lrY6UOC
         azjQ==
X-Forwarded-Encrypted: i=1; AL+hErFRd5GcEto38qXxmgUD5xVRhwR0uf5Hs6ayEXtn4i5Mo+JFDlmha91wBqWxZWvVhfos4oWmFzx9nw==@vger.kernel.org
X-Gm-Message-State: APuU4Z9QkRNS09q524OZhUz6StquXvufHXq+NQGuFr8yBHqcFHWgdPuc
	aZKDZhU0H1RT0a3teNNTeenqK59gS2WfT2/OQ5O5DQAE7UM2f2iADeHBqgY23b84Rn4=
X-Gm-Gg: AZFdTZegbPVGd/Ixv5vJK6k6vdSnZcZ7Ofvb6JyV06YcbwYnHEpuRgkMWpjsWp0oo92
	nWywxvZCv3GkPooCQeSQfzZVeyNSmAKYxS02xI+seB8UXG4Rb5NDYV0+Oi3OZoXXh1W6g4NJr2r
	/o7DVNMbLfF2RMHfWrEdzG3FSEazQoOf4XaKwZS4EWm+f0fHFghcr9fA7rwhhjGn7f0/uLkVgue
	MzmhO3v0lOIw0m2cJ4NcFXpdQOMGfdD7rEsatRkOMw7i/GmgdnhGVmRz1O3zgeqarSXJLIP/h1n
	XG85SjzMQD4oC9uRoPx+Ugg0TjhrKr1w5jreFFyX2xEh9bODGvDZoKzbmjsUbA4ab7D8LXjuyFv
	bd4dPL7/1RT1OUaJFhZca+8taOtQskRujxsm/4tT4hWtrtqciMBSMkvsJeik0MxhiEYUaiwXBwC
	oVBrCQ5FKbkaXGKkQGHA45VrIfmlXSJ8BGtBxE/yIILsNCRwTypErAa+4Ufql62O9KAbhWCNlcg
	qXIlaTjX8ijPXdVdiVUI4DbgBpLG4Jz2KiIn47D6+Ehf4y3ijrE6DMrirJU166tCVjaWg6QGTAG
	Hcecx8G26bE/IrFuyfpz8JVhj+Cbc6vTOyLlYrYu8UTJHA==
X-Received: by 2002:a05:600c:860b:b0:4bc:2600:b6e6 with SMTP id 5b1f17b1804b1-4bc27ba7409mr50934885e9.31.1796998284174;
        Fri, 11 Dec 2026 06:11:24 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:23 -0800 (PST)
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
Subject: [PATCH 01/20 v4] sched/fair: Always clear se->exec_start when migrated
Date: Fri, 11 Dec 2026 15:10:59 +0100
Message-ID: <20261211141119.1442608-2-vincent.guittot@linaro.org>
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

Make sure that se->exec_start is always cleared when task migrates even
when migrating on a throttled cfs.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index ea90e0c3d0ce..f36aa3f31ddf 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -6589,10 +6589,6 @@ enqueue_entity(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
 
 	account_entity_enqueue(cfs_rq, se);
 
-	/* Entity has migrated, no longer consider this task hot */
-	if (flags & ENQUEUE_MIGRATED)
-		se->exec_start = 0;
-
 	check_schedstat_required();
 	update_stats_enqueue_fair(cfs_rq, se, flags);
 	se->on_rq = 1;
@@ -8248,6 +8244,10 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	unsigned long weight;
 	bool curr;
 
+	/* Always clear exec_start when task migrated even for throttled one */
+	if (flags & ENQUEUE_MIGRATED)
+		se->exec_start = 0;
+
 	if (task_is_throttled(p) && enqueue_throttled_task(p))
 		return;
 
-- 
2.53.0

