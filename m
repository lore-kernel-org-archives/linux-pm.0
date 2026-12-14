Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797258766;
	b=lX9afHgXa1G56CdNsj72ULU5wgxd+8gXWO5k8L3kkcJ1OAjO/vdaSm5T6UhBzbcjtQgr
	 3HDtpYIJ3zOXNi+h1Vfrd5JF50iws9yLlRB/qXJpA6pZgJbS+b8nWBGZEsu135TUs/OgT
	 1UNBFCtMYaCMnF8GlM923/f8h9aT+rWWGgnxv4bCg8pOj2rFU7T1f+VXvP0pcjMBqaiaw
	 mxu5RdSa0Vdz/LOy55ShTDI4TCGQFRgVjYc6xmT09ah4YxsGgo+lCJJRvoY7oj/v7nhL6
	 1ubRVHf3vCrokelCWwMXkr5cwxoqFlY1ydDAa8IU+FLkLoQZGbjB7D1O8+BH/sERjGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=j5l7hsuBEO95vQCkenf8BmGXw/jniX2CJuYQffy4FKI=;
	b=JwRlrnvrxMfC1KkXze/8DrleUYnbvEUP+XP2UaJFxuadUjxqi2nuQvtknxglZzGLgyA+
	 SNvF4I484ErA0KW4mWDG3lR/o+8gzA29qhNdl400JraDMz5nhSwifYhOcE8Nzdxei2nMV
	 fLvJmeGfFc2wTUhxgMvUuhnFLtw08jY2492z2jYAH6AAPX43dbrrMMGEMn9gStEQK8YsR
	 zf6TCLt02EgiaksSbKGyjnIrlMRmPiOuJyIOvFFeGme6oY0t6zdk1cLgK05bhomon+Cb8
	 U2P96/WuSfud/PeF3je6CJhtwnxu+o9K8xc6bJjPvvvO1pygAmwW0tVIy2JE/RIVWBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=W1I1mNiT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC17606A329
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 14:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC17606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=W1I1mNiT
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so3543438a12.0
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 06:32:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797258764; cv=none;
        d=google.com; s=arc-20260327;
        b=kkX+SyL91nMYRYILgWnqTthi0Fa3D6vXXBS5iUCYMtqccUb3PfFESWDjyByh16iwvp
         KdyPfk/ZJ0Q8diKgZIHb/0EdPNvtzYIJ2mgZ3INTn1HQeZKzSCZA7d+Nzjw2Nve/oj49
         eJ77Hfv1KS9QWQlQXEfuT3WXDCCxAs15TuG76H8r2tAeu6EotWELM9rzGmOSC94NRWFQ
         P9spQSO2ycPW5Sd6jst03uioLO6vnMRlM42R7hu6Q4eHF5LZTYe7L5GlQN6iqJZEkteq
         I3mySmZN0kAnArVn/IOAigCPNeBWIIrmPU4WAxP0YbPlnzDeiZdCtKXtkSzWTwLWl0OF
         6cwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=j5l7hsuBEO95vQCkenf8BmGXw/jniX2CJuYQffy4FKI=;
        fh=eewW+YxbgSQ5YRHsf8JmWTPMXSoGiA9BXxvrw02RnEM=;
        b=kUHeuaPKPlsShSjQ1sQVoHv/lm15KynBG7IciVfcdIFvq09Ery1kCjjouUPdsKAhM0
         CTjjF0oc6gCJVkc/SiZtSr6Y7kGvF+lnewH1aTOtk0dsoODawrEB6CBAsu9ZmRpM9Lr1
         sD+7qLvN4d9uuAMP1cDpsjqUeU+nrMZVMOsSwdDX7onjYhHwON12nuKemPnDxw5rHh37
         bmozjT9Xmn3+lJKAjB1i6kVHSDzdAXmYVBs28QV6mNfHMl9nADSTjFVs5cOQS4fu2iSO
         X5+kR3KgLGyROqRpUpPDH698HPfqlzPOVh25Sgc/Fzv/lAMYAaOA7OdPNKBIc4bldC5a
         A9kQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797258764; x=1797863564; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j5l7hsuBEO95vQCkenf8BmGXw/jniX2CJuYQffy4FKI=;
        b=W1I1mNiTwaw8mMkts+4ObaFDLUMyVuDkw7EGrjCJ4JB7Ox9W7FPjlaohzkMzVBDBDo
         GxwMSWOa03Hg71vofRJTyQ7HM+dHN9ds3bcG/fH/lL3Mn1SDdm4AN/Kq/oXLaE8x+dCU
         niBWw4OaZL6kQohnV60ZBFIXWM3q9alISvhaaMrXJiZQruJfzgf+g3j6FWDp9P0Y23AS
         mMLnonEjebm04odZkq3zgQPVY4zAf8P8Yqwm43JVIr693oW7K94P/XQSKk75ul4MwDnX
         /StyM63DmIzlWkeIYs3RS/5E4cp4hZOUmQkzN3/ZSwqJ4tSuIxe3NLPEtda0MTDop/WG
         hGHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258764; x=1797863564;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j5l7hsuBEO95vQCkenf8BmGXw/jniX2CJuYQffy4FKI=;
        b=WYSAAjMni1UTPWNvwOZ7yCjcVg7qtD6s3yihN3aUh2zRO+mATYyxSul+7Wf7yHlNVD
         K78Q2GWOAtTtdMrkXflJZ5lSkGePQDN+L/URaUSadlpNmW3ms6uF56MCxWzVmRVVsw28
         gmB1lCMFAevXoBmfji0KoZmskRsP7NAiBpOjsSDOcz3O/Bmma7V9QDN4vXetSQz3Q3PB
         LeK45EIuMJ1q23/YYm/Kp6TTypHga1cDoTy+yhRiyCaE8PjYEv0tFSjvjPccNCr4v1A2
         LI5BEryCz1o8Ti820mBkHPgE+AWCWj9/KhREp+iqvi5sgi5IpKUb4ZfNbyPmETPuqse6
         Aysg==
X-Forwarded-Encrypted: i=1; AL+hErFw+YOmnutR9BBkBIou5bUgiN+PZNZanypjVVxuUbVfGoJ3FtFV1Yy1xRu4Xn43cbU+rJkp8a/Fqg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ+pVjRlWbb22mT0LjnV706iYKhYjnsHUmeQeDJELFHBTrr0Vw
	K0692GgdrYW9f8tls8VFHxP5lGv4b2UXko7uwEmG7AS/3xezez9Bglk0fn8qPprQ8TZCqMGEYWu
	zWqS3kUmOECgEcKPrYKWZlmvEjMF+8dZIEZPuA/CJlw==
X-Gm-Gg: AZFdTZcwDTROcj42YQfHuIrF503leyg/R5Sh2cFSS4eJJxJVKEhkn+az7Iwf4hsoF90
	qsQdexMMhZKZ7M1uUtjvvbMgs3IUiW6yqu7AtvWDPxNPQ+nEdlQLGU9FRUAoEjN/ZwNxg2hRBWp
	nvx4YCPa4kqBSxWZjM5/ErmX4vIbihjB+JCxW8mY67eEhbVMbB2t2rhmX7GDVH/t84cYn7eOX6d
	I1MqYcht40xyuyMu4N0Kz7C+sSngACjl1IS7387G+9HkNWeb5gnwYvsttAhKKryucObv0DwCnvP
	ykeUM+VgSu0eCOpPY1e6r41TeV8F7ylCHYcvMgCVYu8irrgH39rogyWYzmYB9vcS7k+GY8vzAfR
	gh+i/7xBWj7m9ANhKPJa8Xkl9ILvqBBO7QVRjr9dK64rwyRVEC0E6z0Rb52KD0e6jHLRqpLTexe
	Vo571wpXln50CHcL4=
X-Received: by 2002:a05:6402:90a:b0:6c7:7391:74c3 with SMTP id
 4fb4d7f45d1cf-6c773917578mr60228a12.19.1797258764068; Mon, 14 Dec 2026
 06:32:44 -0800 (PST)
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
 <20261211141119.1442608-4-vincent.guittot@linaro.org> <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com>
In-Reply-To: <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 15:32:32 +0100
X-Gm-Features: Aa3M54rZc9EyFSY3nTDbwD355WLlIJHcJoDe9a2NJL-neuBmrWLhgNlL7WXv1nQ
Message-ID: <CAKfTPtCJmLBqS+BJ06i760GGSCXdQRb8oMUQ=RBEENZe-7qRhw@mail.gmail.com>
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
To: Tim Chen <tim.c.chen@linux.intel.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, kayracizmeci@gmail.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 22:30, Tim Chen <tim.c.chen@linux.intel.com> wrote:
>
> On Fri, 2026-12-11 at 15:11 +0100, Vincent Guittot wrote:
> > When prev CPU entered idle while a task was sleeping, we assume that the
> > latter received enough running time and the lag can be cleared similarly to
> > what happens for a negative lag.
> > Track CPU's idle phase and save it when a task goes to sleep. Then check if
> > the local CPU entered idle while the task was sleeping when enqueuing the
> > waking task.
> > This only applies if the task didn't migrate at wakeup.
> >
> > Suggested-by: Peter Zijlstra (Intel) <peterz@infradead.org>
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > ---
> >  include/linux/sched.h |  1 +
> >  kernel/sched/fair.c   | 34 +++++++++++++++++++++++++++++++---
> >  kernel/sched/sched.h  |  1 +
> >  3 files changed, 33 insertions(+), 3 deletions(-)
> >
> > diff --git a/include/linux/sched.h b/include/linux/sched.h
> > index 4b592b2ad58e..db6ba89e4de8 100644
> > --- a/include/linux/sched.h
> > +++ b/include/linux/sched.h
> > @@ -593,6 +593,7 @@ struct sched_entity {
> >       u64                             vruntime;
> >       /* Approximated virtual lag: */
> >       s64                             vlag;
> > +     u32                             vlag_seq;
> >       /* 'Protected' deadline, to give out minimum quantums: */
> >       u64                             vprot;
> >       u64                             slice;
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 77f0e1ba141b..6a7c7f1ce772 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -909,10 +909,32 @@ bool update_entity_lag(struct cfs_rq *cfs_rq, struct sched_entity *se)
> >                       vlag = min(vlag, 0);
> >       }
> >       se->vlag = vlag;
> > +     se->vlag_seq = cfs_rq->idle_seq;
> >
> >       return avruntime - vlag != se->vruntime;
> >  }
> >
> > +static __always_inline
> > +void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
> > +{
> > +     struct sched_entity *se = &p->se;
> > +
> > +     WARN_ON_ONCE(se->on_rq);
> > +
> > +     if (unlikely(se->vlag == 0))
> > +             return;
> > +
> > +     /* Lag of migrating task is handled during migration */
> > +     if (flags & ENQUEUE_MIGRATED)
> > +             return;
> > +
> > +     /* CPU has been idle in between so the lag has been removed */
> > +     if (se->vlag_seq != cfs_rq->idle_seq) {
> > +             se->vlag = 0;
> > +             return;
> > +     }
> > +}
> > +
> >  /*
> >   * Entity is eligible once it received less service than it ought to have,
> >   * eg. lag >= 0.
> > @@ -8228,7 +8250,7 @@ static void
> >  enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> >  {
> >       int rq_h_nr_queued = rq->cfs.h_nr_queued;
> > -     int task_new = !(flags & ENQUEUE_WAKEUP);
> > +     int task_wake = flags & ENQUEUE_WAKEUP;
> >       struct sched_entity *se = &p->se;
> >       struct cfs_rq *cfs_rq = &rq->cfs;
> >       unsigned long weight;
> > @@ -8258,7 +8280,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> >       }
> >
> >       /* Wakeup of delayed tasks must be handled above. */
> > -     WARN_ON_ONCE(!task_new && se->sched_delayed);
> > +     WARN_ON_ONCE(task_wake && se->sched_delayed);
> >
> >       /*
> >        * If in_iowait is set, the code below may not trigger any cpufreq
> > @@ -8268,6 +8290,9 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> >       if (p->in_iowait)
> >               cpufreq_update_util(rq, SCHED_CPUFREQ_IOWAIT);
> >
> > +     if (task_wake)
> > +             clear_entity_local_lag(cfs_rq, p, flags);
> > +
> >       curr = (cfs_rq->curr == se);
> >       /*
> >        * This can actually happen with CFS_BANDWIDTH, a task can be throttled
> > @@ -8306,7 +8331,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> >        * into account, but that is not straightforward to implement,
> >        * and the following generally works well enough in practice.
> >        */
> > -     if (!task_new)
> > +     if (task_wake)
> >               check_update_overutilized_status(rq);
> >
> >       assert_list_leaf_cfs_rq(rq);
> > @@ -8412,6 +8437,9 @@ static bool __dequeue_task(struct rq *rq, struct task_struct *p, int flags)
> >
> >       sub_nr_running(rq, 1);
> >
> > +     if (!rq->nr_running)
> > +             WRITE_ONCE(cfs_rq->idle_seq, cfs_rq->idle_seq + 1);
>
> Hi Vincent,
>
> Two questions on when idle_seq is incremented.
>
> 1. The increment is only in the fair dequeue path. If the last fair
>    task sleeps while an RT or DL task is still on the rq, nr_running
>    is not zero here. When the RT or DL task leaves later, the CPU goes
>    idle but idle_seq does not change. A fair task that slept before
>    that keeps its lag. Is that intended? Doing the increment where the
>    CPU enters idle would cover all classes.

I moved back and forth on the condition between rq->nr_running and
cfs_rq->h_nr_queued

With cfs_rq->h_nr_queued, we inc idle_seq when a DL/RT task is still
running and the fair task migrates

>
> 2. v3 skipped the increment for DEQUEUE_SAVE. v4 does not. A
>    sched_setattr() or a nice change on the only task of the rq does a
>    dequeue and enqueue pair, so idle_seq changes though the CPU was
>    never idle. All sleeping tasks whose prev CPU is this one then lose
>    their lag at the next wakeup.

There was the case of switching to another class. Maybe I should put
the inc in idle class when we enters idle. Although with forced idle,
we can still inc cfs_rq->idle_seq whereas some task are pending


>
> Tim
>
>
> > +
> >       /* balance early to pull high priority tasks */
> >       if (unlikely(!was_sched_idle && sched_idle_rq(rq)))
> >               rq->next_balance = jiffies;
> > diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> > index c6337416d03d..7a44f208be4d 100644
> > --- a/kernel/sched/sched.h
> > +++ b/kernel/sched/sched.h
> > @@ -696,6 +696,7 @@ struct cfs_rq {
> >       u64                     sum_weight;
> >       u64                     zero_vruntime;
> >       unsigned int            sum_shift;
> > +     u32                     idle_seq;
> >
> >  #ifdef CONFIG_SCHED_CORE
> >       unsigned int            forceidle_seq;
