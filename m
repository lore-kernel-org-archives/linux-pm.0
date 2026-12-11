Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998317;
	b=lcFaqV6PD7unIIcT/TzwtED41QYciLlbCZiSnNMnnzMHy/Lwiarl6j8jsxZjl2tCzOMh
	 jK5S4K70LfAhsbVGYdAcytD0ya/0iQlfTeo8PZsrE36SuK5/7qi01G/UvUJEf70zFhDE3
	 3UZBkbtFD2yX1xkGFCc6HiONjBjhNnVlAh2HWcEQ8BkREu/m89i7rsyfX8LVINzYOJqlq
	 vUzBHIntgJyPrOObfL2GFCnTGzk3C2mkJyBQQdDz47DjnSXrN2l7zDdE9A6p8JMpgrFQM
	 7/T+JKGcIT2+H+yLqi/Gjjjdil6+QX9aGfRnakEVDPEIKdBlAMYXCsDdKCJARp8mgNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fr8L1WhA3meJGxw/zsMHjG/BYEscwXGUp2JUjmOx8Gk=;
	b=KcC4L0pNUYh6HveDKbvQ7e/E0t0uRI5OxgaWzlMLTwly9+YdcD0KLnNTM6j4TPW9f80J
	 jdwXlCuZWSCW7SjOduNnjjDckCc+9nKCgXoVGRLi535CrephWttQoLJx/1rwo2Fswyfhc
	 +5Fq/eC+ZOnLncproWD+GRAbnES1/hDXOP8nik1Z5drtYUxeYJJ7uIwYq1C6D7nred70m
	 zHXR0TCvQOkvgPnu0noLr70mra1iZQiByDu1id65PoPDgMCENNRzjnrdG5gBrwR7gmYJX
	 LuGZqrIiwYML+NKIDg9cQJwkbrH8RtL3fB3cAVPH28rO1h3EBrBcaSypFMdU6Km+fqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=D1fvyMSE;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3012606A33E
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3012606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=D1fvyMSE
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-491971ac844so734254f8f.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796998315; x=1797603115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fr8L1WhA3meJGxw/zsMHjG/BYEscwXGUp2JUjmOx8Gk=;
        b=D1fvyMSEvKeoq9bJkFTT+SeEXG7fGZkHL/817LoUlXYTnCA5wFJ3Buc+SidfLWO+mx
         kdX+xqLDd4RyLiJZsBhBMVbI4IjAvA51F9cBuHvluSMe1Hys4sYX4ecYmHDudgyCExcg
         8DmkEMnPUh4UTmt3rQGfWWCeOIq0eqlu6i5Ss06vW6oro2jMh0mawb12oEGlXdRUSH6B
         A+71FI+7RFu+BKcQ1MCpC+WtOlb5hHTSwv7cvV0h19A0a1klP7fRRca37To6l7kT7WBz
         AP7BQtgChJ/I2FaskE5Faq/CmtH5ULsC/73gsfficA3DqkIdNwxg0t/fEr0A7ERsIAqx
         OAHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998315; x=1797603115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fr8L1WhA3meJGxw/zsMHjG/BYEscwXGUp2JUjmOx8Gk=;
        b=AUFy8LoKKkySXtNTPbuF/BvdHSqlpr6eOoxFNvWzkrZThMVF34M4z2Ja4ECzAJgGsm
         DqLzq8lrtBBcpSuSvwU/keflzOWpLqrz841lY7SwgBBM5b6gACV56lmHXU98dXGSv03T
         5voM30vNXwKcHOsUXcdX1IpbhT82knvFN0+5ui/sSlk2IyLUtMlkBhqoY0iCxGdzOJQA
         IjLOmKFjqsvCMNvtG4ghfumy4CSfPNzoMGWYAjXcqngZdLEfE14NevI+qPMFY0SbYHK9
         FRfIkF8Z8bCHdDxtfScAv3tyq+M+u9QsaqewbqCOP+OhTZvYEdszGnZ+zXCJBciZVwfz
         DlwQ==
X-Forwarded-Encrypted: i=1; AL+hErF079bZXrFSWja23kvRyMIapGCoBCJ/kjuiIUY/diNsyVrWNdwhw1DVym49sMtG4qmyUkfIgy/qZQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG66geRc3YgS8G3BhAdWEhbqhyIRU70/vUM6EC2T+6F0zBRhngR
	mZs0/6Dl+2v4D0OZWkhn6R9mRUUXuqrxyW6wYAx+pOcBlEjKWmrjOAKU/s9BjhtBff4=
X-Gm-Gg: AZFdTZdoluPo9obNQbXddimJUzqRYPipaWYGLcQ99IkJOdtvW6cK+ccY+f9Jm3lc10a
	jECJ8L/14dG2q+oD/kvFnFlC0N93B1uwVmHa+7pvLONYAFbApTxgXnBe4kvoUuM/H3D9eLL8ZdH
	3v9zLdN4K1LvdoNNbavObxX+rc6F7AaTPcpEKa5qMCqpMhAflioJeeJkbW1Kj+zgFfNMDvy5xRA
	LMoNBm69bKabzPHN0ZQhSd0RpktpuK9cUa5ZEIUhsqdNDYcfqJuwCbtZTvH4MjE36Fo/gV7mDSU
	Tm2oDKZO5eZETgq/XrWbgKgd3oD3h4vAkVGVKB2Zicjtn8GG7LPdw+QeVwk50XPRL8uW5NO3miO
	6yQm1gEMvLX21Us+JmZLreGW0Glkvaow0A6yhDgAILRnSRwJZxFnrIIUMyAmroc8hz3c9QiY1VP
	76OQM/mQv8LjLDDBhbynkBqD+pJzDdKvXYWuw5LJ/BbFI63yFdHFhBy+6s8+hcz5+bPhnvOfSCx
	nhrTgDEq6ZqgfvpsKLiI1ymNu1kC9rHUIVUwPkQwn2CsWpjDJ+X8Hrog931qlunsk1euv6hHUoy
	jRxfMmuQ/05RTzzxX4MhafbeyJcq96Y=
X-Received: by 2002:a5d:488e:0:b0:4e1:7006:35d1 with SMTP id ffacd0b85a97d-4e33fac9f50mr3177607f8f.53.1796998315218;
        Fri, 11 Dec 2026 06:11:55 -0800 (PST)
Received: from vingu-cube.home ([2a01:e0a:11f4:3020:cfab:4b3d:a47c:18de])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342af5fd1sm6160443f8f.49.2026.12.11.06.11.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:54 -0800 (PST)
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
Subject: [PATCH 20/20 v4] sched/fair: Take slice into account in EAS
Date: Fri, 11 Dec 2026 15:11:18 +0100
Message-ID: <20261211141119.1442608-21-vincent.guittot@linaro.org>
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

When the cost is the same, take into account the slice of a task when
selecting a CPU to favor the one where it will run first.

Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
---
 kernel/sched/fair.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index a2992dd75fef..2f9cbc2005d9 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -9931,13 +9931,22 @@ static bool update_best_cpu(struct energy_cpu_stat *target,
 			    int prev, struct sched_domain *sd,
 			    struct task_struct *p)
 {
+	unsigned long task_slice = p->se.slice;
 	bool target_idle = choose_idle_cpu(target->cpu, p);
 	bool min_idle = choose_idle_cpu(min->cpu, p);
+	bool target_first, min_first;
 
 	/*  Select the one which is idle */
 	if (target_idle != min_idle)
 		return target_idle;
 
+	target_first = task_slice < get_rq_min_slice(cpu_rq(target->cpu));
+	min_first = task_slice < get_rq_min_slice(cpu_rq(min->cpu));
+
+	/*  Select the one where you can run first */
+	if (target_first != min_first)
+		return target_first;
+
 	/* Favor previous CPU */
 	if (target->cpu == prev)
 		return true;
-- 
2.53.0

