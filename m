Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797322134;
	b=Wkm95zVjbadcHR/2E8orZysRSM/lT8GZXNJw7AsN+im7TQg7JfIfa118KnQWqBVK82Mq
	 EOMjT79GQKPeBGaj+H15n0ktBP4gj3izb6zljSbFKocNecBml6SsZDMRwpbtNTdRs5FbK
	 1lF0M+lWmuEoeptR5ta3aJMHc0eH5Y+YibTNcLrzMGpktHHHcaj8hrTCLN1tn0YhUzEE8
	 pEmCzgwRzP1/9Ya7NHpwKYKGBB1Z6WN4T14dZq+3rjkEUnZFF97juvACzQ7qO+Ay+IF+4
	 +SuofJmsUtOi1WvkDdF8URnU2przxgkRL7QgK8R5WPus+J0kdIcWiV6gWYffO35QgAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PCqVdpZlX8HiF6zrUhqVIPt7wP37KvwLkxi5es116vM=;
	b=Dkr2qkyFhCCJJc/JLcjKYVnGpYghTLH20OADyENrNQ4VXKf2s/ixy6c5g0jMrOfecoZP
	 V5K2msE+/eNTv43sbelwEv6gxKESduFDsHGTuRPuf3fSS2n9fRvmunJ08R2P6JQ0aowbO
	 nv82tJQrso9JY27RUcIDVAJ1dfvRpZnxXPjIIsy3sTDANLsl2rPCtArqDYO5EQjWOaojx
	 6NeU0HJWEg+Juhm4w0U8Z7XtvqzbqfhImNUWzu/0ewJkpVKbVaOWa7InxDn23wk5CNjca
	 T7itrJGPIPgLX6bkVJVPg1uBIw/sR0vgP7LFq1gtrmfRxM4d8/3mA/6CzGfVLJNcbhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iO4kIdZR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF4B606A31F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iO4kIdZR
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c7627eda34so436675a12.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 00:08:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797322133; cv=none;
        d=google.com; s=arc-20260327;
        b=VHZKBrI2xqJStwRN+D0+fOFLP97H54n68kKCGMUtj26/9vBeUb6MZF4hOHMJkuYUWs
         2Y739zngRptzYUhXy/nymaQJP/x9ZO1ezH4Kgby552VFx2zc883ri4wuCNqGbLrJ9icM
         2AEURWvbWpwDPOU9Cj7HDBEeHm3SSc34Z+BCSAYDtIpp/nXunkUD/LhzdHm283QG+vk0
         BtQIdDK1BQ3lxj/3d7mqQwUc4qg1Ux5raCF0GXxt0lyRrzc/79WMhOtoDRhY6KhA1FpH
         Qc7Xj6zjbYAFaGd/4mr4rjoKU2owiOVSQgIHYLrYAQ4s+h56V8Ftjg3Q8sT/aTofatYA
         wK/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PCqVdpZlX8HiF6zrUhqVIPt7wP37KvwLkxi5es116vM=;
        fh=A6Fe5YyCFsZrWgUeHPyrQh+UmPIy68GG9Qu94do2rlw=;
        b=c211ZrZoSFS6qsdwLXsdhsWwymcazvMNcNKWIUnzhW+zvkdjQiVytXhoNdj5jsL71f
         ICqxfCAOeQb6vCU6sdOKwF5KEvfNommVJI2BhQGYUfeE7Hqi8Ng0SA/UwLVEFJxC5a0q
         7iVHuRLzV8eHvWUFWjkhgGcQbG0sKNa8i2FP7oA4qYODW/hXQhrFqtakZCQyAg/4Y4Z8
         I9KZDhQRXiUhP+iBzyVeKrBYsGDtYK9Ug6RssPozl1kz7pUg7de7rJr5nJRGRBWD2azL
         /NeyX1BNMBBvM5Csh5kStDKQaQHbQr3P1tdVRVpozqpdGQ84tx7IzjlEA3YHT9tFJMG3
         jfow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797322133; x=1797926933; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PCqVdpZlX8HiF6zrUhqVIPt7wP37KvwLkxi5es116vM=;
        b=iO4kIdZRo66cd0qqjNmo/DxvfWGf4h103i9Cv3OzeeDCGRdFKz56SJCQnrPMytL5Yz
         BMbv/PIrcb4fiu4zFYJCP4IMQh8Laugs8+MC+OyEfXtDS3zHp9IH6EnQ1DnI5btSrnV2
         ebM8GpH4traKBRrcKcNa511X7Hm6iI5I1D7zl84FBsiqUrnpFHMrWGqJnBCIB5ZgPHba
         8KiSNYJk95bevRrvzEq+QU5v9cNO3ysUPwWfiB0cKOeU+25wj1Wm18vyNMjEsdu3G8MX
         PgEVFAZrXgGYy5jJvjIzL1jlNRhn7CoI4Dc/fGoqbWZfkNt5cESxPkI6wAAPDghxmiuX
         PS4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322133; x=1797926933;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PCqVdpZlX8HiF6zrUhqVIPt7wP37KvwLkxi5es116vM=;
        b=VX4zuOfodFIBiTK29hMalYJorC1fRDpcKpJkX5Ma6GvNV/ycMomWgNJPdnB7J3ywaq
         sI4wg937fPX0SeZchKb7LcY1Kn6tYu/mfJM5QpJBDRhqTrHsNbn+VLdvMvnGptzTVJLB
         rGLDXWaTYBeKm6uFPSNs5pq/a5kopF2aMhQHZJpKnpf9WawIKRX8mU7vXotsktLNj8w9
         BwreTpibHnB8Q4nIkg+K9BGVoTO3WJIPxjE4nPjJek99xvRB07YZA1SF89Bn6wFg3fkW
         7sFXSx7d5ylxcd1h2R7XcxsKISnYpNU3z4VVmTjE5ktU3Qig42BJe+pFAcZuUab8RFt2
         OU2g==
X-Forwarded-Encrypted: i=1; AL+hErH6b/IFBGcF2QcxtN58B7WOlfJNPNIV9Tl3EMK9F7FnYa8grYxKD2ifPttVfMd/f3/nLwAQdvaRnQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHNXngABZm0hG5Af1RoZ2rYRLPaeTkmxY3vY/vdkBQmcpQYMoMY
	ZpdZJ4kSnw3+HrqXsTYam/Q0mkeU0K45hG2bJT8AUbZbP/CzYFJJX6HyBFRYEave3Y/r4Xu90Rz
	/ZVEBCSryQMNTVW615HxNcL1vODz0IqZB13URjVN9Tg==
X-Gm-Gg: AZFdTZduXMdzEwPneJdMz6KA13ZVvYECrbQDxJny1bjkw2oRSpaNSd3EBfzbWeBx+NL
	Xg2irhILiiVglTalcpULmAQglcXp3y6k5q9JJ6Jst3yo8uMnok1NYIqLu5gfyNvR5dH9RY7Ovao
	EAVYOyHOEAMHNnnbRb6ZkID6e2CUA5xVRe68Bv6Ma8g2rShWzMdicBZXjH8wFhtyjUyeymL0L/5
	G2CJLwCTbLt3VRX5pKSMuq9SD9HmvK+G6eS/RHivr6ibndmvXh+wDYcyEYb9HH+GAmGSsU+GCCP
	FOrZdj6eTHccVw6SRnZ57F0USxfYVjpY8wR74e+x40rqWZb1S+59P7eO4mnJysLMrMxw7qd4W71
	+48HLhjfUAX0V2snlGnfV5rL1P1xSXbInGms90ILW+k+AqljVFuMZ6AQjV5VYO3AvD8nFg5LAK4
	G5LK2BnYTnq284Z+8=
X-Received: by 2002:a05:6402:c6d3:10b0:6c5:93f7:418 with SMTP id
 4fb4d7f45d1cf-6c7f9ec0c6fmr432464a12.12.1797322132623; Tue, 15 Dec 2026
 00:08:52 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org> <ayAUZrRcVaOU1I3L@scheduler.schedules>
 <179731929377.1744988.9621805405919453119@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <179731929377.1744988.9621805405919453119@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 09:08:40 +0100
X-Gm-Features: Aa3M54pTKPGM7tATFks_jamC2rk_aTVxLQfAES5ibpkkI69WK8fICGHgIUtL8Xo
Message-ID: <CAKfTPtA_uxpTfm_F8rrhBL-yypKOukyyCU_OMWm0U60MtkvRNw@mail.gmail.com>
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
To: zhidao su <soolaugust@gmail.com>
Cc: Kayra Cizmeci <kayracizmeci@gmail.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Peter Zijlstra <peterz@infradead.org>, mingo@redhat.com, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, linux-kernel@vger.kernel.org, 
	lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, 
	tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 08:21, zhidao su <soolaugust@gmail.com> wrote:
>
> > +             /*
> > +              * Do not clear lag in clear_entity_local_lag() for
> > +              * an unthrottled task. It was throttled so it was
> > +              * waiting for CPU even when the CPU was idle.
> > +              */
> > +             p->se.vlag_seq = rq->cfs.idle_seq;
>
> Setting vlag_seq in tg_unthrottle_up() fixes the cross-CPU counter
> comparison, but it misses the rq->curr == rq->idle path added by patch 5.
> clear_entity_local_lag() tests rq->curr == rq->idle before it looks at
> vlag_seq, so if the throttled cfs_rq is the only fair workload on the CPU
> and the CPU reached idle while throttled, the unthrottled task still
> loses its lag. I tried this in a single-vCPU QEMU guest with cpu.max:
> the unthrottled task is enqueued with rq->curr == rq->idle and its vlag
> is still zeroed despite vlag_seq == idle_seq. If unthrottle should
> preserve lag as Prateek suggested, either the idle shortcut has to
> exempt this enqueue path, or clear_entity_local_lag() should know the
> task was throttled rather than sleeping (e.g. pass a flag / check
> p->throttled before tg_unthrottle_up clears it).
>
> For idle_seq itself, Tim's two cases suggest !rq->nr_running in
> __dequeue_task() is an incomplete proxy: it bumps on transient sole-task
> dequeue (sched_setattr/nice) and misses a fair task sleeping while RT/DL
> runs, where the CPU only goes idle when RT/DL leaves. Advancing the
> sequence when the fair class actually fails to pick a task would cover
> both, though the forced-idle case Sashiko pointed out (rq->curr ==
> rq->idle with fair tasks still queued) needs excluding.
>
> One thing I'm not sure about: was idle_seq tied to dequeue rather than
> the idle/pick transition to avoid a specific race, or is it just where
> the counter was easiest to bump?

It was the easiest and also fix the case when there are scx tasks
waiting to run. In this case, it's "idle" from a CFS PoV even though
we don't run idle task. But that's might be acceptable to inc the
idle_seq when setting idle task as the runnign one
