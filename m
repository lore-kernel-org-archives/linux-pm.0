Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796110619;
	b=0EHTIl2cuNFsG+9a5Ub7wKc5XTSSjM/BfyXhqFEtKItQ2p6rMbzryJ1ktQiPuLw64mJt
	 VhOyjAPPOtGjW1UO3/vxGbLADmxk+HyTXx86jyVZ/pLHZCnXjQiBvKkeejzx9QjxzEquy
	 7uCgfaxDp4WfyxElKgPeipkjrwKjuBWJsB6ZTwWlFqOKewoFQUNDAoJx2fdFeI9d/8ouc
	 IL4MGUZDEKpnwb/AuEgAZ1r8TWQTG60OUqeCix1HXiAIQ3twWImv+Ib3mNevQjzCh8cz0
	 /XaROGvDiyob3qzVXs9YdwIJ3/WqoEN0eMyPspCJMB7dvcPkkXDhYan0UApkW7SQ+7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jmnSKmt8DrEgMJ7drTOPqfM9lFHPlB+bL/lEA7A+8Qk=;
	b=a+N3ZkVJhA3JnOXrQ/MuTC8+vuwETi5LvQqRqzjqX+xCiV/2QmLb3O6jTWAkF3ZOgM0S
	 jv33rFgZZ7oRb2GGgdrOWAM8o5k3vhNA78qIhAgFIhzWiNd2WWH0fZcYkI9P/6qsNMvjQ
	 5HHTYSTd7JyIn5/8o4/VzgzKg9cQJmCX1IGLmcxfk5Tk+eTB1xAkBdyXcW+Tk9UB8csm1
	 3qGt3sh6VSJsE/FFpCk9cN3l2+5LnA1Bxc3ZqNVr4q4bSk53xWQjaW5kzqMS9AgUoZFQI
	 SPeHvhY50XQxto58w5RtSHY/3CgVlMZV4tY9YHcFcur4hbmnBxi/RVkn1Pg3FEYn7qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="wehQ+Ho/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB5B606A31A
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 07:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDB5B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wehQ+Ho/
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8a52db5f9so13732222a12.3
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 23:36:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796110617; cv=none;
        d=google.com; s=arc-20260327;
        b=i+iBsFx2NrVImkpf6nNGFeQBO+mB0bid6xfOK8M66nSyND9E2HUdvsGWKZWtgSwOTY
         arrjLkgsEcroA4KOpQh4ZoQHTOqeNT5UoO5yA8Yg7RHqMoZ55i397JmYM0DmI1cLSPuH
         n2UoUJrVq/+2NjntVObl/tPjG/I2q8VT8aueEcY7G3hDy0ipKFjECtZQJjcpjsqQQ2T0
         C2CWuBb5JWN/knSNFgsvpEGuQy52jX4Znk80HAsou+P5QukJVcT37ReKZUHb3zofN6no
         NMW5psdQ8Vwyq8LWiRw9G87UPdVTSvQDlIqV2nhOUkqbg4EHhpVC5Xwx4oTFDs+zctQm
         QnHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jmnSKmt8DrEgMJ7drTOPqfM9lFHPlB+bL/lEA7A+8Qk=;
        fh=zGN6xOwfPCxaG1A94mEuc60XatDOLcxdg9fTps6a75g=;
        b=AMFVSicHIHEB+7FKJ5Zmdvy9ljPKlgJiyqccR57lwoNNxK3aOXiqXF5nE+BADbxOxa
         g8ukmxbTcYrFIyasSM6KCQ8heFKj83p+tumILVMxMIayTDswqd7Bxxxw+NpIs9u1/ICp
         JGYnobyb5o0zBWq/shS30zkQ8lMge3wtKEudrTiG9JQ98g+kUVzGojypoNmrTXzkblR/
         bYl6UMZbhbSOBugC0SoxGAUj7W1V4XnzTN2REKGPkygeu7vcQKCy39zfi6VqznL3Kr/t
         JES2z11nQaldLFFjO7aOJVUcMUxtuM9uswGBpnwv7pp8yhc1iaD1cEh6FkEUx3TvOdLe
         J6DQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796110617; x=1796715417; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jmnSKmt8DrEgMJ7drTOPqfM9lFHPlB+bL/lEA7A+8Qk=;
        b=wehQ+Ho/oHzqTXSXsm/2sKp/zeR5rfFPciKZvxFVlt2rUhcD2yr1ikfxWS1d9G87zH
         v89cAHQW4uG8rBhVDFq7fQihqa7oAWz5u5GK1gjotHGVGDh2nhMxQLbfjHs3faPVrNUA
         2q+tCpZfdC0TBBtR9I5wncfAJF9MsCW5mBztVC11tkInBgyHJm2bWt+KecfhlVODMFgW
         6MGEn1jAHMH8eE3x673ol10jN5ueylhxrCDMmcMZdzGphQsU+N3+qfhJNXqxxx/zabgG
         sMhQhZ7CTVp7UVo4wkQbVtMaM1/L0+Hpy5MT073gaZI7pKC3Vt5ovlwkmA3SLoqsY5Wc
         Y3VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110617; x=1796715417;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jmnSKmt8DrEgMJ7drTOPqfM9lFHPlB+bL/lEA7A+8Qk=;
        b=n5AGyRw6Ef7IeS05Ar7HtW7n8dZhGmFNG0JmUWF/ut0gcxFacIuv59JMMYtnVsuUY1
         vNMBqUCz9AurClhtDd+ORPtDhELu4/h1CypDf/Mj7ry8Bw2BLuJKWxZnf6v8wDEvrChL
         v1WBhVsn1Y+TbMTC7SujHkw7QJ4CC6csHXggLl9Tp6v3e/r0ijU3OpHxPYjfWHJeY+SO
         CEGSJ3q+T1OV0HQfA0K8jk7+vDnrxqWYBfRfP5ST00LdtFi46cnalMYhakUX24w2nfjQ
         GKvCCxU911VWg9GG3RhM8+fh5k0oEQY8x4dbIUziFxlE6FbsgKIHW0eztovut5BJ8J/c
         S7jA==
X-Forwarded-Encrypted: i=1; AL+hErHhL/fo7fXjqMk8af8uASlVutpDAVdWv0b/5cd/a9S2PGqzD8qXruI5bXfMUC0/2FR/rzZNkrsdxQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8/fMzVOrlqeCTSqx0+4cqBOZUqN+WM9rzXI1Kc9moSG1wXPxIH
	3J62El9fVHz3Dyc/ruRUnXQLhQ4wAYsk4VKTfGmoqN+zMX2jWgE37WihhTTbmRIsv428se5ifFc
	c1S+TLkdFUnlX0lL/yiGI6WzikGuCSCs1ZVYplauE3FfrQ29DhaXFsY4=
X-Gm-Gg: AZFdTZdyFo57dU7toH5VHuUKFeOjx4vB9NUX+FCdEkQqkmi6pnlq/wdlp4Qn3fkxWRw
	iJBQkAKFfCzp7QWUjzUrbFR3TnrwUINN9k2AcVH4U4uH82hQ44lxlcP1SJtqA10z9yHarjoFcX8
	nYNRN3xjBr8o0ihiP9tOWT/1pT81Bu2oxtC8S0R28PAmB3aVi9vZx8v2qj01ZfxUDyxKESQirKA
	GkJGQtoBLLYeneiYGzAihog063HGyUqHL0oOA9izKMZYQTfq0sdHHUK0BlpziN6wPvUp4ZqF5Oh
	5AAW1wZyAQeHRmXmQvfmdNhBFZy4YSEmpUPToXLYQY483jaERuD7oEDhi88UNwFZvnEVz/8xkYv
	/KcKOjNKrnOZLPVaW1lzUdkbHnJBeudJqIWhlDTmhcsxKjVUP28G9q/MG26fXKRy4ywIp
X-Received: by 2002:a05:6402:2807:b0:6bb:791:1784 with SMTP id
 4fb4d7f45d1cf-6bb07912394mr17141691a12.4.1796110616905; Mon, 30 Nov 2026
 23:36:56 -0800 (PST)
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
 <CAKfTPtBE3uiLoAzES4gzZgDJCo=FBZo9redznNhdzJ7M9U7YUQ@mail.gmail.com>
In-Reply-To: <CAKfTPtBE3uiLoAzES4gzZgDJCo=FBZo9redznNhdzJ7M9U7YUQ@mail.gmail.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 1 Dec 2026 08:36:44 +0100
X-Gm-Features: Aa3M54orSVmSfDz8N3Jb4922qi6omwaTEK18sd4IVclJsrCoIWnvhFQ72_2Inhc
Message-ID: <CAKfTPtC+QULO3yD3vvzvk57cyD-DVw=A+F3WdUt-FJaFgmrC9Q@mail.gmail.com>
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

On Tue, 1 Dec 2026 at 08:16, Vincent Guittot <vincent.guittot@linaro.org> wrote:
>
> On Tue, 1 Dec 2026 at 04:49, K Prateek Nayak <kprateek.nayak@amd.com> wrote:
> >
> > Hello Zhongqiu,
> >
> > On 11/30/2026 7:14 PM, Zhongqiu Han wrote:
> > > Hi Christian,
> > >
> > > Thanks for the patch.
> > >
> > > On 11/30/2026 4:10 AM, Christian Loehle wrote:
> > >> Schedutil was restricted to SMP when the scheduler did not provide
> > >> utilization data on UP. Commit cac5cefbade9 ("sched/smp: Make SMP
> > >> unconditional") enabled PELT accounting on UP, but schedutil's Kconfig
> > >> restrictions remained.
> > >
> > > [Adding Rafael, Viresh and linux-pm]
> > >
> > > The Kconfig change looks fine, but one thing may be worth discussing:
> > > on a single CPU rq->sd is NULL, so the blocked load update never runs
> > > and rq->avg_rt/avg_dl don't decay until another RT/DL task runs.
> > > Couldn't that leave the frequency stuck high? Should NULL-domain CPUs
> > > decay these from the tick, like scx_tick() does?
> >
> > Yes, it does make sense to update the averages if we get a tick on a
> > NULL domain CPU - isolated ones should not get a tick and the remote
> > handlers should do the right thing for the regular nohz ones.
> >
> > Something like below perhaps:
>
> Instead of spreading this here and there, we should better reuse what
> is already available, i.e.: update blocked load during the periodic
> tick and when entering idle.
> we have sched_balance_trigger and sched_balance_newidle which return
> early in UP case, we need to make sure that they will update blocked
> load in case of UP
>
> >
> >   (Only build tested)
> >
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 2d9d3d686261..16fffd6381e5 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -10386,6 +10386,15 @@ static void put_prev_task_fair(struct rq *rq, struct task_struct *prev, struct t
> >         struct cfs_rq *cfs_rq = &rq->cfs;
> >         struct sched_entity *nse = NULL;
> >
> > +       /*
> > +        * Task from a different class will run next - if it is a higher
> > +        * priority class, we'll need to decau its averages next or if
> > +        * it is a lower priority class, blocked averages for fair needs
> > +        * decaying. Notify there may be some blocked load to decay.
> > +        */
> > +       if (next && next->sched_class != &fair_sched_class)
> > +               rq->has_blocked_load = 1;

I was specifically mentioning this part
We update blocked load only when there is no toher task and not when
other class preempt us at the beg of sched_balance_newidle(). We
should call it when UP too

> > +
> >  #ifdef CONFIG_FAIR_GROUP_SCHED
> >         if (next && next->sched_class == &fair_sched_class)
> >                 nse = &next->se;
> > @@ -11548,18 +11557,18 @@ static inline void update_blocked_load_tick(struct rq *rq)
> >         WRITE_ONCE(rq->last_blocked_load_update_tick, jiffies);
> >  }
> >
> > -static inline void update_has_blocked_load_status(struct rq *rq, bool has_blocked_load)
> > -{
> > -       if (!has_blocked_load)
> > -               rq->has_blocked_load = 0;
> > -}
> >  #else /* !CONFIG_NO_HZ_COMMON: */
> >  static inline bool cfs_rq_has_blocked_load(struct cfs_rq *cfs_rq) { return false; }
> >  static inline bool others_have_blocked(struct rq *rq) { return false; }
> >  static inline void update_blocked_load_tick(struct rq *rq) {}
> > -static inline void update_has_blocked_load_status(struct rq *rq, bool has_blocked_load) {}
> >  #endif /* !CONFIG_NO_HZ_COMMON */
> >
> > +static inline void update_has_blocked_load_status(struct rq *rq, bool has_blocked_load)
> > +{
> > +       if (!has_blocked_load)
> > +               rq->has_blocked_load = 0;
> > +}
> > +
> >  static bool __update_blocked_others(struct rq *rq, bool *done)
> >  {
> >         bool updated;
> > @@ -15073,8 +15082,11 @@ void sched_balance_trigger(struct rq *rq)
> >          * Don't need to rebalance while attached to NULL domain or
> >          * runqueue CPU is not active
> >          */
> > -       if (unlikely(on_null_domain(rq) || !cpu_active(cpu_of(rq))))
> > +       if (unlikely(on_null_domain(rq) || !cpu_active(cpu_of(rq)))) {
> > +               if (rq->has_blocked_load)
> > +                       sched_balance_update_blocked_averages(cpu_of(rq));

Why not simply trigger the softirq ? We already have the periodic
update filtering in place

> >                 return;
> > +       }
> >
> >         if (time_after_eq(jiffies, rq->next_balance))
> >                 raise_softirq(SCHED_SOFTIRQ);
> > diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> > index 32f76551a0c5..dc2ead0b06cc 100644
> > --- a/kernel/sched/sched.h
> > +++ b/kernel/sched/sched.h
> > @@ -1235,7 +1235,6 @@ struct rq {
> >  #ifdef CONFIG_NO_HZ_COMMON
> >         unsigned int            nohz_tick_stopped;
> >         atomic_t                nohz_flags;
> > -       unsigned int            has_blocked_load;
> >         unsigned long           last_blocked_load_update_tick;
> >         call_single_data_t      nohz_csd;
> >  #endif /* CONFIG_NO_HZ_COMMON */
> > @@ -1337,6 +1336,7 @@ struct rq {
> >
> >         struct list_head cfs_tasks;
> >
> > +       unsigned int            has_blocked_load;
> >         struct sched_avg        avg_rt;
> >         struct sched_avg        avg_dl;
> >  #ifdef CONFIG_HAVE_SCHED_AVG_IRQ
> > ---
> >
> > I think the setting rq->has_blocked_load in put_prev_task_fair() is safe
> > for SMP too since this is only checked from nohz handler for the
> > nohz_idle_cpus - nohz CPU would have populate this anyway when going
> > idle from nohz_balance_enter_idle().
> >
> > If the load was decayed fully and a short running task (short enough to
> > not accumulate any PELT segments) runs, the rq->has_blocked_load
> > indicator would be set spuriously and get corrected soon at next nohz
> > balance trigger. On null domain CPUs, only the tick care about it.
> >
> > Thoughts?
> >
> > --
> > Thanks and Regards,
> > Prateek
> >
