Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796109382;
	b=LfXjJLZMPXQhycLZ6L9Li3ZFB+Ad7xJauwHENSVkj6tahDMAFPhwBzCCN+w74SYlpuX4
	 xUBCf1QrpZ8ndPbU26LdaO1I8Y/e6ZWPspFeWOn4baZ6MDi6/90MgJVfJzLIJ3cvFiuhQ
	 YAlVSX9Tmwj0WnF1gGfu1SziFLaetu6VGTPP5kJc2r+v80xjztfgRRLAuAj4V4o8Kqmp/
	 nKJWtYriXRREY81DvFTUnIWlEIbFH0oeqMNfqC73K9zizu52OXkU3/GrT/uYpPPFVzMgt
	 iB3tYtKkTWF6X+AkykpBOzJll+BClxgEhMyNoLK7H2bUKlCuzAvwAFjhsC43RVBCUGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=G5YWGIXK/wz8gxVnUjJpzmFCCgNkcidO0ofA4FElqUk=;
	b=rR31dCpXdM0SWu3F5zUinOHqOaungBcDmLP1Xq6PY9JLk6xXprAHTNTN+0Jtl2r5i7ta
	 uquyhw08ZklNiD3ngsXYeILVTJzwOJQOCrXED6L5gNMyELe9aoeJkS4+F3qC4JlBFmeER
	 u0OHq6BvXUO/Kh84QYbwTL1kqAlUhGlOUduUvuw76SnG1D8Ir0L5FM5DeGxQm6eZZmzl7
	 qENk1LJb5tDjHWoOvhjH1HyWDECaQGNS7a5ea+jBpkqOpXJ3UAmTroEvhZ+L/rwsb9pEY
	 et/bcDCsSds1dvxypScmagEamgWYk/vxYy6RM+pJ+tSglmv+Ffysillirhpn2R2T4ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t0zWcgpv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C677606A691
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 07:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C677606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t0zWcgpv
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so7195336a12.1
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 23:16:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796109377; cv=none;
        d=google.com; s=arc-20260327;
        b=g1/deUO/6z1CwBbseeLjaHa6HkCFCrkmR8pfaT/kQF7aXWw5q3aJujJsMVFRt//mVF
         /XNDp0QzBGeegAZNvdEXRdjiOT9uw5m5g95dMPa3w/EguUdlcv0qoXW/aH9+xFxXcTAQ
         /hh01bfC8WaHGLEWoB3Z4QoNrGq1sJ6dEy5K2tXPuZoFUor+27MvZJn2AQGm8uncF71O
         mL9GiLSk7AeTmnTlFitY/qeBCj94zlDyWOkeIdOFGS83OcLQZZpyXMcrtrCuv7uo/lK/
         4HjMitdWyUc/H14onP55uRNLIqPt6vRMAUbhHL0ZEOe6RYRSfXxG+u9bHHEb3aUY7ZsA
         YCNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=G5YWGIXK/wz8gxVnUjJpzmFCCgNkcidO0ofA4FElqUk=;
        fh=eTtYPJy9uiV70C8Cv+/CBqF+/QzIq4PdKK+fFNeOjMQ=;
        b=boqenmhR0tSNPBNtjzojp7KbJORmoGTbWJr823ga6d6vp3mHj80xAaCM3TxjhYFuOr
         /NhLyrEBli3Lcdi9vM3kYGHHcEwUcKZjOZxuZj1Vt+AHiPKTWHFRVlrPYoVsL1P+WOIC
         aL39WIvxjcFTxIFI1jN448JE07kG7pd1kbR8sxy4L/JXWT93/rLzsCCHAnGFiOJQ7xDi
         FdX0J8hG4xA+wKpfjK9p/KT7garzQMIDZepL6T7jvkk+XZToR2ch9bcEaX0og4wYOdz0
         Nv8JgLPBjuHuAd+RZ2EyheVcVgGjFCb2Clmh7aC9QOijSYRhH6FTE0EAVvvcKUbFyM20
         55wQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796109377; x=1796714177; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5YWGIXK/wz8gxVnUjJpzmFCCgNkcidO0ofA4FElqUk=;
        b=t0zWcgpvKVDuSCrucCuQVgDBeaxkJOI4EVGwfVxs3qaW+/KNmUxseoi6m9kpkNP/AP
         y2VXDQ9w/smTiHqgmIL/0cUPtOKDzcP1/g+y6yIsS3H00MIfAmqCtYZwsH1sfOFZw1cn
         UBFIWNHosXWGXJwjPUN6kZ6X0X8zK3jVwTYFl3E+Gf9ujAwGa23VcCkneEzP5LYvL9I2
         cILv/xs0aOkO/yOvfiHneJwKkhIptC0IBLtkCWSE3czWiB/QqTA8dL3G9PmxJewucR8N
         1wdaOPYmCQjDC0rHk3LLKzyN/qKYDqmUZoJSCaPa8nYw8NCUuj4kZ8TDRUAfQSHpuTs5
         2/wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109377; x=1796714177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G5YWGIXK/wz8gxVnUjJpzmFCCgNkcidO0ofA4FElqUk=;
        b=qGwHHSp0uNDQlzFAWZNrh1eyIKphmATreohh/XpNcV+r6CF87Up0m4w0jP2bdvP6RM
         DVDBYXQaxNLFvcb4pgKpGc6anMerCX+k4mJqs5/9cLzxVr3utrYMooD0qro4jgHcngOw
         cSPQ+rBWBbf43yRD7/q3tDTP7+ysXXUZUIqOuZZXR735z6UQQVll6t+9HiRqPftj7Ywd
         gUpQyZEtxWlMU7DUTYXW6ba5VQXRrPbU07E/7S9RvgE0f3zvQ3uSLEAlZrULMfFTnSIA
         Ya169kZsIfRc62Bl5vF37pD1a1+QVgUqwmcwcs8CJA1yT9s+X6piNjBM7zXUTo2fpGhF
         Oz6A==
X-Forwarded-Encrypted: i=1; AL+hErGytmvX/aX9irybFEwQUjSHxcNRrZWO9jZ7hdJtVbQgHTzB7hLtsX5IciNtJZq1k3wUo48Ri/pcow==@vger.kernel.org
X-Gm-Message-State: APuU4Z+49nHfsxvFci62hrtqAKcxJoRIi8/ogzhd8PToPcyvAkA9MasO
	U8bIyr1WcRKk/XNCsxlhvTVz1fpyT/HhavMJ0UoH3qVZMebY5jDLX9UN0R5K4QCnYfeH6NdyMLr
	5vFHAtC3LcDAn6CSarTnEnZaC9E4XCqZionjw4Sfc/A==
X-Gm-Gg: AZFdTZfDw8SN/BPh6C/eesV+mnS23eB3RPRLhUMtXFNmf2QF9+9bK2ZVwvixbTR0M75
	IbN3FfsK77VollWzRomnfZFgfYWhh4s8wyVwmquqWcidytP5/55/gSESqiyTbJ29Rq/e513cB0n
	40CBOj/2kSvS9ccUQNtnBOCmWsrj2h5Ap5nGjAaX+GWL8NLWMSZQr/5Dqr36Ed7qUFFwpEkP5+Z
	WfzRAkW8JNJX5IcXgNwTTdJPNyHbMIEJJEwI80q0M6VTxsE57q15zbxYt53uo0yqiDrikQvMJps
	Dww9i0pHbbMq2qhHgMkrejuM/hH090NlcoPVq2qQk7g4hhmRuoPOF2RA9LYf+Ay8lcXGFyVRF9a
	/SM+Q5SEjbqvJadhOJSAwva1hgmZTjc8rcIguVPyerO+mJmQ3s4i5GRWk1fJLa+GAVxkCniEzJg
	5S8L6lqDGjsMAAbA==
X-Received: by 2002:a05:6402:1d4f:b0:6b7:dda4:f72c with SMTP id
 4fb4d7f45d1cf-6ba729046bamr20595028a12.44.1796109376608; Mon, 30 Nov 2026
 23:16:16 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129201053.80590-1-christian.loehle@arm.com>
 <80895dfb-a8d0-4ac5-af0d-8641ff8d3a93@oss.qualcomm.com> <a34edd1e-d6e2-4f10-85ad-a566c0b21e3d@amd.com>
In-Reply-To: <a34edd1e-d6e2-4f10-85ad-a566c0b21e3d@amd.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 1 Dec 2026 08:16:05 +0100
X-Gm-Features: Aa3M54oDKQIAohiDk9one4dhmAjiirNIG2ZERR63ok0a-Cw-ob4CSH8x2q88BGo
Message-ID: <CAKfTPtBE3uiLoAzES4gzZgDJCo=FBZo9redznNhdzJ7M9U7YUQ@mail.gmail.com>
Subject: Re: [PATCH] cpufreq: schedutil: Allow use on UP kernels
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
	Christian Loehle <christian.loehle@arm.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, mehmet.fide@gmail.com, linux-kernel@vger.kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	"open list:CPU FREQUENCY SCALING FRAMEWORK" <linux-pm@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 04:49, K Prateek Nayak <kprateek.nayak@amd.com> wrote:
>
> Hello Zhongqiu,
>
> On 11/30/2026 7:14 PM, Zhongqiu Han wrote:
> > Hi Christian,
> >
> > Thanks for the patch.
> >
> > On 11/30/2026 4:10 AM, Christian Loehle wrote:
> >> Schedutil was restricted to SMP when the scheduler did not provide
> >> utilization data on UP. Commit cac5cefbade9 ("sched/smp: Make SMP
> >> unconditional") enabled PELT accounting on UP, but schedutil's Kconfig
> >> restrictions remained.
> >
> > [Adding Rafael, Viresh and linux-pm]
> >
> > The Kconfig change looks fine, but one thing may be worth discussing:
> > on a single CPU rq->sd is NULL, so the blocked load update never runs
> > and rq->avg_rt/avg_dl don't decay until another RT/DL task runs.
> > Couldn't that leave the frequency stuck high? Should NULL-domain CPUs
> > decay these from the tick, like scx_tick() does?
>
> Yes, it does make sense to update the averages if we get a tick on a
> NULL domain CPU - isolated ones should not get a tick and the remote
> handlers should do the right thing for the regular nohz ones.
>
> Something like below perhaps:

Instead of spreading this here and there, we should better reuse what
is already available, i.e.: update blocked load during the periodic
tick and when entering idle.
we have sched_balance_trigger and sched_balance_newidle which return
early in UP case, we need to make sure that they will update blocked
load in case of UP

>
>   (Only build tested)
>
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 2d9d3d686261..16fffd6381e5 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -10386,6 +10386,15 @@ static void put_prev_task_fair(struct rq *rq, struct task_struct *prev, struct t
>         struct cfs_rq *cfs_rq = &rq->cfs;
>         struct sched_entity *nse = NULL;
>
> +       /*
> +        * Task from a different class will run next - if it is a higher
> +        * priority class, we'll need to decau its averages next or if
> +        * it is a lower priority class, blocked averages for fair needs
> +        * decaying. Notify there may be some blocked load to decay.
> +        */
> +       if (next && next->sched_class != &fair_sched_class)
> +               rq->has_blocked_load = 1;
> +
>  #ifdef CONFIG_FAIR_GROUP_SCHED
>         if (next && next->sched_class == &fair_sched_class)
>                 nse = &next->se;
> @@ -11548,18 +11557,18 @@ static inline void update_blocked_load_tick(struct rq *rq)
>         WRITE_ONCE(rq->last_blocked_load_update_tick, jiffies);
>  }
>
> -static inline void update_has_blocked_load_status(struct rq *rq, bool has_blocked_load)
> -{
> -       if (!has_blocked_load)
> -               rq->has_blocked_load = 0;
> -}
>  #else /* !CONFIG_NO_HZ_COMMON: */
>  static inline bool cfs_rq_has_blocked_load(struct cfs_rq *cfs_rq) { return false; }
>  static inline bool others_have_blocked(struct rq *rq) { return false; }
>  static inline void update_blocked_load_tick(struct rq *rq) {}
> -static inline void update_has_blocked_load_status(struct rq *rq, bool has_blocked_load) {}
>  #endif /* !CONFIG_NO_HZ_COMMON */
>
> +static inline void update_has_blocked_load_status(struct rq *rq, bool has_blocked_load)
> +{
> +       if (!has_blocked_load)
> +               rq->has_blocked_load = 0;
> +}
> +
>  static bool __update_blocked_others(struct rq *rq, bool *done)
>  {
>         bool updated;
> @@ -15073,8 +15082,11 @@ void sched_balance_trigger(struct rq *rq)
>          * Don't need to rebalance while attached to NULL domain or
>          * runqueue CPU is not active
>          */
> -       if (unlikely(on_null_domain(rq) || !cpu_active(cpu_of(rq))))
> +       if (unlikely(on_null_domain(rq) || !cpu_active(cpu_of(rq)))) {
> +               if (rq->has_blocked_load)
> +                       sched_balance_update_blocked_averages(cpu_of(rq));
>                 return;
> +       }
>
>         if (time_after_eq(jiffies, rq->next_balance))
>                 raise_softirq(SCHED_SOFTIRQ);
> diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> index 32f76551a0c5..dc2ead0b06cc 100644
> --- a/kernel/sched/sched.h
> +++ b/kernel/sched/sched.h
> @@ -1235,7 +1235,6 @@ struct rq {
>  #ifdef CONFIG_NO_HZ_COMMON
>         unsigned int            nohz_tick_stopped;
>         atomic_t                nohz_flags;
> -       unsigned int            has_blocked_load;
>         unsigned long           last_blocked_load_update_tick;
>         call_single_data_t      nohz_csd;
>  #endif /* CONFIG_NO_HZ_COMMON */
> @@ -1337,6 +1336,7 @@ struct rq {
>
>         struct list_head cfs_tasks;
>
> +       unsigned int            has_blocked_load;
>         struct sched_avg        avg_rt;
>         struct sched_avg        avg_dl;
>  #ifdef CONFIG_HAVE_SCHED_AVG_IRQ
> ---
>
> I think the setting rq->has_blocked_load in put_prev_task_fair() is safe
> for SMP too since this is only checked from nohz handler for the
> nohz_idle_cpus - nohz CPU would have populate this anyway when going
> idle from nohz_balance_enter_idle().
>
> If the load was decayed fully and a short running task (short enough to
> not accumulate any PELT segments) runs, the rq->has_blocked_load
> indicator would be set spuriously and get corrected soon at next nohz
> balance trigger. On null domain CPUs, only the tick care about it.
>
> Thoughts?
>
> --
> Thanks and Regards,
> Prateek
>
