Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346697;
	b=nFteJNPCoeH0BLbvFcXp0aA1zknER60i5HK7mS4Fjb4P1SJGADIrbE1T9bkAqiY1Cl8v
	 D6EadQuldta5PIY3iNkoknbPHmU7F4vL3ba8Q8F6LgR04IJdXBDaRK4J0mx3I0WQ8tgY6
	 tRiMhSurp7qNbJYfrxG9ayHGYlPQk86pgvLGXOsZEFlV3Ejay+QayTOh5xyFGagKsDgEe
	 PjRY9gUtCcg+cDNepFNO7eRVPh9noSIbORrCVPwRLjWq/q6Ks+EvG6PDxR3XPHfmGUG/e
	 qVMBdt4g7e3yX1ZfhQ4aifRs7vtFII5bPNTXXO5ivevWH902jb8OOBQEXweS9xB+DEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=kkX0l254CFC54HXv4GcMbll85+MpxOH0iyB4oIJV9hE=;
	b=X+5WZf/ELcxIwzK6KJyURAhBRUlOEUMCGjQPncyDt565nkj6p977pITwE+lTOtsBRBmo
	 k9KmtRBr7ZyaArnmO7myIoN1zQEbHPVWFeYtBJ+W+7bqexl/ALfwz1x6ZfSPRJRoJfKMW
	 9BD7L18ly3SzNMJYb14BiDwKRlMNRJMFYGswJgKtQjfzhbWWeUQy9D+I2SK9G0qK0FU9c
	 FNfWvJY1vKfztRDk4UwNU20IkFDq4I2+1j8LVt/P6fWZTXJdyRSZ8kZK8R2+WtnN8tvR+
	 RzFgs0ilSK5gJo9rgu9W2tFNADJ4CtKzs5CO06jsTaaY2GkbqIUg0pQ0xDGHilUHygg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EC0Z3pby;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D06C606A321
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D06C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EC0Z3pby
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so433360a12.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 06:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797346696; x=1797951496; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kkX0l254CFC54HXv4GcMbll85+MpxOH0iyB4oIJV9hE=;
        b=EC0Z3pbyp0Ca5toiSoXSTHd7MTafg5HIMb6LodbgM7+KxZN0FE8shECFi2/B5CvyHf
         65Cxa8xodOOl/P2ELuL3K+MWK6iKkPf44bTTOr2njOVVtZxUtCxY7C4qPZ7ly+Ztlxi4
         h+kBupsHqVFHg7Jq9AIUvnV9PkSszPY+VVVEVLCaUhwvFB3muPFcnJF4xT8UTXShYPPy
         MNM8fZhi7ZJEkyNxhF7+QpwqN9RhQ91V8QmLCvbB3yuQubtesv8ZN570B3NagCMpoiCR
         2rZ6HWKcVOkjPosTULu+IOVCVT6etet9XxUxeDNGLnN4Kv8hiNzoJN/QV4xkG6vL2DKA
         d6Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346696; x=1797951496;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkX0l254CFC54HXv4GcMbll85+MpxOH0iyB4oIJV9hE=;
        b=KjOXBlQu2d3eCkh1GsSiN0jgO4aCsTpS28RO1EeI+GHr8LXP5e68sLWXUczpzm31zV
         jhOgZoY2hax2NfmAgI0Uzy44Q45m6LBZBK+k2ehXBFNTJYBL4ZANcd6jvlQT/T4RyF1o
         nnx54/Rw+mdMn9Uq9hOJJrTzalcdrVIporSRuUcg/N0sYu0OqMRQ60UjDPtNgyTTOWfo
         FoKvI+YPrDt1NMfco95tlJxQJ0hBMcd7NoYTiR7uuPZffEOI+IgQH3ODDZBYwNVRwMXy
         6zKzNKTsfIYLBQAbw6RogCD9KJy3xrnOewLm8/K7xhdutoiL4Oap1tUAZZPMMD9pgTpF
         Gcyw==
X-Forwarded-Encrypted: i=1; AL+hErGH53utNIbvP/d70abGgvZvFkclAnwEGYTUsWQA9sq/08Cswx4iBsJbIpo0F9ZbVGTokxJdVqwKzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHzK4ra3WRxDodavdAbXJaVWou/QVBQ4ehVcRR2w3agcqDeBaxT
	HwYTu1ejMYOshr9efBu9K6d7UcHqOg+V5Vrve4vPpaOODNvAe7uvq+8M
X-Gm-Gg: AZFdTZfhNbbOrXne7EUBZnCRLiQWr8uoh8ZywExdJrNX5CVzdCbI0aXXWdhSB1uNneH
	WinsUesRIzomTeIWEn2atyTtj9w9yH0QZu1I+XkywXDtWy6uZKoNEPVaeN/X8sVhN+3ypzSqiUr
	vecrh9IzRHdHxe1WQGC28kC/iA4fpt0pXVxkA2ZIs6OQ7MYtMLuA9Osq909+IMLIxOmiEur4W17
	J26sWahbcVme3FCPVAWKzZUPpV0OtFa+o5hgEyVF08sVZra4SMo8Vf3h8RKzzukgWfBahf+RNft
	Gk6s48kKFBRnmHejWAt6R6/aU00SJfvxRW1k9dB38RXDM6mLWv3PLRAzagjxJJ7cphCR3KSevxG
	/Zg+fTNSlXDZraPmkJA/1nI4Ul+YxdbhjgM5tuQPTVAe9GszIze68nlZ9xdas8vcnzKd8skp+UO
	dhG8sW55RFC8bz1m7SYJ79ez4fhVphEGsO6FWV+8UucNFhY9QtPyKyDRnZ7g3gKRpL09meB6r64
	fmKanSxR6bBXRdHBInoNampOH08j50t/Qgzgq8uRZgVPigP1AzdwoFdyO+l5qEYGoSg32WJ/YoW
	eC/5Q4iAbe1F3bmUeGsdjdK9yXIc0erCUgr0aDyPQDd/qBCFCB57
X-Received: by 2002:a17:903:1a10:b0:2f3:eaae:72bd with SMTP id d9443c01a7336-2f5047b96damr19672725ad.60.1797346695842;
        Tue, 15 Dec 2026 06:58:15 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm22885835ad.7.2026.12.15.06.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:58:15 -0800 (PST)
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
From: zhidao su (Xiaomi) <soolaugust@gmail.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Tim Chen <tim.c.chen@linux.intel.com>, Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU has been idle
Date: Tue, 15 Dec 2026 22:58:06 +0800
Message-Id: <179734668668.2168950.11576230504418038432@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <ayFGYs8LuRNTorAg@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-4-vincent.guittot@linaro.org> <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com> <20261215103723.GA1925483@noisy.programming.kicks-ass.net> <179733908188.2077884.4981915008191500893@mi-HP-ProDesk-680-G6-PCI-Microtower-PC> <ayFGYs8LuRNTorAg@scheduler.schedules>

> FWIW, looking at DEQUEUE_SAVE alone is not enough as Prateek said
> earlier in one of the versions. Class changes use it too. And in that
> case we need to really increase it.

Agreed, DEQUEUE_SAVE alone is too broad. I re-tested with the condition

  if (!rq->nr_running && (!(flags & DEQUEUE_SAVE) ||
                          (flags & DEQUEUE_CLASS)))

on the v4 series:

- setpriority() on the only runnable task (flags=0xa, DEQUEUE_SAVE|
  DEQUEUE_NOCLOCK): no idle_seq bump; the sleeping pr/ttyS0 task kept
  vlag=19612 (seq=0, idle_seq=0) across its wakeups.
- a fair->RT class change via sched_setscheduler() (flags=0x4e,
  includes DEQUEUE_CLASS): idle_seq bumped, then sleeping tasks lost
  their lag via reason=seq, as expected for a real class leave.

I also checked the other DEQUEUE_SAVE users: a cgroup group move
(flags=0xe, DEQUEUE_SAVE|DEQUEUE_MOVE|DEQUEUE_NOCLOCK) did not bump
idle_seq; affinity migration and CPU hotplug use the same initial
DEQUEUE_SAVE, and the actual move uses DEQUEUE_NOCLOCK, where the
migration stopper keeps rq->nr_running > 0, so no bump happened either
way (a pre-existing limitation, not caused by this condition).

I might be missing another flag or path that should count as the fair
queue going idle (DEQUEUE_MOVE, hotplug?), but "skip DEQUEUE_SAVE
unless DEQUEUE_CLASS" seems to separate the two cases. Is that the
right direction, or is there a better way to tell a transient same-task
dequeue from a class-leave dequeue?
