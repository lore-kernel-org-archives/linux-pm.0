Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797322065;
	b=N28jO/3WtBHGhlWG3QFiEL60ED7wYzFBAscv65Qs7vUqV3N0CbPyGR6VCVcVs2JB5rXX
	 Be3u5LxGXTHy4RFZjNVdGkF66fc1VyoPzMWBzdtdD4xIxzC9Ki08YRQF+pAhcXQYkMJQW
	 GcVK7sa8CFeYx/tiL3AD0OxlyVsGMgAgwzK2TiI58QQYUWssIrw/G4oslRuFAhzdKO8pf
	 egLj1cFVa/4zzZbOSV1/gmK4gXLqxsdeOdZq1BuiQts++S3sGY9I64/89WGlcKCyX0jpE
	 d1NGKbNm+VagwWGqcqV0K9OLY+rIL07qbdzOIeyUDViwAkW+7CEYYAN1Iy71pOBq5qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8HAd0THGs8emrWwJHi5ilsY0YiKJzTgE4aEBsa4G2uA=;
	b=mE1RwNu9wSyTKsdaHKeQ41qsnk/4qzeYOyooWTj6KMjuTtBrKS1wBZw/rNOwXoN87rZ7
	 wqz0KNZ+N/w7XtLTbo2lB5gwNIcQ3gLYSZ4PVZVnXCBDTOCY5fm7s9y2DIsYuj9CfaBTf
	 TLimwCGJm/aXiUFBP3PZE4mk9UZHuDstTyv51TnIEjbzQsNaY0PVW9O/j44YezOtp1a5I
	 63DrnMM86ijZktSUbumbuw4ALLluCo7jhTLcFsns0Uuvpx6oB9dUuO+vVzCBzyfK/8KJh
	 6WsvXOVitkax9k5f5BkFIzWTD7etQn6Uib5nbfmXf33gyqC9ecHNiPb+u7ZAoojDbvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jO0hisFQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 912BB606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 912BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jO0hisFQ
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c36a47e20fso778926a12.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 00:07:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797322063; cv=none;
        d=google.com; s=arc-20260327;
        b=QjK76hg+HzKh1V/w//5tHR3S5bV00VkNUE/M2NhhHutNfLWlAj3ns6UQDnr47/EqND
         Ay1bpO0MClK83Ym/AdHJPeB4G3Is2GY2/FXaCXS0YiGun29dKucORZaHDRtd6nLl9Fhy
         2FiZ8sFpzhVPaNUk5kxH2PaN11YAvQUIx4H4ktTipitSWtRnScZrxwVNjGVybfoPlCH5
         1yzHJw2ZPV7lbV5IOs+U6TsTh6gZNDetp4bYF9ZxT/YcRuzucOlIBnqz1wB6hgXRBHyE
         PH338edYxTK9tEQzNiV84x9adpyCC0tsR+GMp2FGzKKMxjg7Le/JxswjcjhUhC/kcOrm
         xb2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8HAd0THGs8emrWwJHi5ilsY0YiKJzTgE4aEBsa4G2uA=;
        fh=jY1jluUVXleh7rR8sUwaPgnykuTTXjHxPiCPDVouyQ8=;
        b=Drh8vRPjAMibOOH5RjYol8IQInoLuR+TwDIFwAKbyeTfFMeJpSKllbJ+UCAhM8+nZ+
         HF7zVjek5BXCEPCVDuX2R5DAQhVeTalmEQvo7Os4tQu5aKUdYmcPXF0shHk5zypuqsr/
         GYbAX85EqGW6mQ104YVQQ8yTQTWbLGWyTB8iWoy4MxnhK2e/Q/qz8lipjsqVV0qODWe6
         pL6hmNc4ppQPnbZJ7u7IlfvqUqnXC6grnEvyk+v7Ty4Ppkn/t3Q+ZIjWRkS2tmbEeFKd
         eJBk+vOtIAzou+8RFGMs4DY+48D13zPL+oqaASPb/PO/XjsUGj33hs4B/rc9IdOLNcJL
         8wHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797322063; x=1797926863; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HAd0THGs8emrWwJHi5ilsY0YiKJzTgE4aEBsa4G2uA=;
        b=jO0hisFQTkC0Of+qVmbrBJEEfy70js1MteR9LgpwWDCLAHn2VCBeqqw0iPopvlTimq
         o5/GcpQePadr/wAdEQtiVsTDkI6q/MCcfbtuFT6VRZFyMR3BJWieXMDIi5ly2UT5ZwoT
         39YRGj0SALdTtazItR5lmTK10grTxgyF9+arh57Eqfsvn2bNkh0SsGXcni+ULuP7li6B
         FKnoaPTq9HUxChIah/REryo9Z4Flv3OMSel3qEG5FvUQCNATWpi3/E3JtOXbFMsBFafZ
         YB/zhybOAt2JvDSpq1irIRzTxim6XnW2yiZp26UzxRtWgfxv7QWZP+mUUaN0s2IF7Tuc
         avIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322063; x=1797926863;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8HAd0THGs8emrWwJHi5ilsY0YiKJzTgE4aEBsa4G2uA=;
        b=apCy+90cyFoXf45pT+UPX7mVUS5vagMM0B6wurktIhHcv/3W8NMFzcpA+EbyC7xZCZ
         zBqBMwl9RSMFiGG79pZVijDoc7L9nkiq6DZCJ96+lJps2GASO7y80AeNR7MBgyMSEcSD
         0Mi6i2GFAbRW/axsX64ryUkr/XrOY0StBXHdz8ek1Q5lSfg3vVm84x1DDtHW42Scl7pG
         rRtD/CvucWNWnJGWHq+8yjhpnpntuMmdfcARfVmQPOa3PKMWnSTg6cVMYau2r7/D7XJf
         xHuh07voK14yheJ7KhpxeLYYSemz555PD5EkX0sFKrF45LtiYuUUyQ62ly8nSCaYqvbJ
         IodA==
X-Forwarded-Encrypted: i=1; AL+hErF8mFEOfcS8n1eQPB4fjawDAA6B6NyFF6Fl/zorGCQxp9C4eLLZvYTOSF+hGZD5im64E1uChMk0Hg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEpSHt23N4qmCfwXoOYAlSeCWYJOFbAkhbIhsFFFwaxZNkbrCGV
	IYBRkt0K4r7tX0B9asoWBheVECMUrcGVCSEeNzA3ZJ6S79giVG9WEpbtI8IXH0yS4WtTNgiER7O
	Lpz9iZ87GLYHhYb5lsNLhZ0TSPkCRqJTqshiC09pAgg==
X-Gm-Gg: AZFdTZfn1LHpdBMAXUJu65YWSBI+PAOWxVQ7qMrY7vDksihjmVEYwY3FVYEHCqMUrrQ
	0djhJGIGQnI2zc5jJjkKFhjqweHFhs7fF/A2y7OcxKloQEQlB5alovy9lk5TckXWyDBco6q4mfn
	64eCjOfwp11/K3I/BwjFXpTkPd0eZsbF5SzZ9biP2v5tz3yU7wHIvC4ox/GKx3OSkl3JnehogQw
	yqERgWDfkbiBP5Rlq/P81FqYX8fUH+PsA6kadAgYm0R31hhf8SoK1K0VHhIc+yPXZ8dXDr7GsW6
	cLg9u0Hgmr2cMW9K9j707XSlMPXSUpsp2i1MwR+hgCYBoZ/OBUXkyUf1mS9MAtTxRRqtLVIRZW6
	y6O5JJ5t9KR1vfaHndbEi8tZXcXwhSXGEP6j6n+NRu3KtERKFIluZvorLmE/r80eHQ2HEQTq1X4
	oq317pWk2/HzOwFQ==
X-Received: by 2002:a05:6402:c6cd:20b0:6c7:cf16:faab with SMTP id
 4fb4d7f45d1cf-6c7cf16fdcdmr600498a12.11.1797322062933; Tue, 15 Dec 2026
 00:07:42 -0800 (PST)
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
In-Reply-To: <ayAUZrRcVaOU1I3L@scheduler.schedules>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 09:07:31 +0100
X-Gm-Features: Aa3M54rtgYTDk06bR1eDuSLSgm-jIsnCzEgmBwShN_STgTO2tQyJcZQR9pfsfIA
Message-ID: <CAKfTPtAosLFJCLF0PvhULyYiuk5SKM-zbn2uOXW+t7kaOeXjOw@mail.gmail.com>
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 22:00, Kayra Cizmeci <kayracizmeci@gmail.com> wrote:
>
> Hi Vincent,
>
> On Fri, Dec 11, 2026 at 03:11:01PM +0100, Vincent Guittot wrote:
>
> [snip..]
>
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
>
>
> nit: Wouldn't this be better as clear_task_local_lag()?

Yes, it was in my list of change but been lost while rebasing
> I would be ashamed of myself if I didn't tell you this nit.
>
> [snip..]
>
> Now. I already covered a similar case on 1/20. Here, it is the same
> case:
>
> We have 2 tasks in our cgroup TA and TB. TA is on CPU0 while TB is on
> CPU1. Then they get throttled and TA gets pinned to CPU1 so it early
> returns in enqueue_task_fair() when it migrates. So
> this clear_entity_local_lag() thingie does not work.
>
> Then both TA and TB get unthrottled in CPU1, we
> call enqueue_task_fair() but this time there is no migration flag. So
> clear_entity_local_lag() just look at the vlag_seq value of TA from CPU0,
> and compares it to the idle_seq value of CPU1. And that is a bug.
>
> If I'm not missing anything tho.
>
> I thought I found this first until I looked at Sashiko's review and
> well got pretty annoyed. Ugh.
>
> Prateek had a similar issue with this throttling stuff too.
> About when every task on a cfs_rq gets throttled, we count that as the
> cfs_rq going idle.
>
> So I had some solutions in mind for both of them.
>
> The one that I chose is to reset the tasks vlag_seq in tg_unthrottle_up()
> so that we don't reset the lag of the unthrottled task for the time that
> it was throttled. This fixes both issues in the same time.
>
> So maybe we could do something like so:
>
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index b9394d6e270c..4a74b8de6fe6 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -7236,6 +7236,12 @@ static int tg_unthrottle_up(struct task_group *tg, void *data)
>
>                 list_del_init(&p->throttle_node);
>                 p->throttled = false;
> +               /*
> +                * Do not clear lag in clear_entity_local_lag() for
> +                * an unthrottled task. It was throttled so it was
> +                * waiting for CPU even when the CPU was idle.
> +                */
> +               p->se.vlag_seq = rq->cfs.idle_seq;

Let me run more test but that's look reasonnable

>                 enqueue_task_fair(rq, p, ENQUEUE_WAKEUP);
>         }
>
>
> So I decided to run some tests. This review is getting too long. Hope ya
> didn't get bored reading :-).
>
> I'll again use the same thing that I used on 1/20 for migrating TA. But
> this time I'll watch idle_seq and vlag_seq.
>
> Well yeah the bug happens. The fix seems to work. Although I didn't
> prove it. I could run more tests tho.
>
> What y'all think about this? (Prateek, Vincent)
>
> Now I'm gonna sleep. I'm probably going to worry about 90% of the things that I
> wrote when I wake up.
>
>
> Cheers,
>
> Kayra
