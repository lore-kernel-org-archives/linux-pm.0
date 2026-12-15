Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340561;
	b=FLhpRWczexC1pBs1JBzqPFIq4pXymaQcqU4AEwR/bX7slqj+Yup0F1DA4dKOUT95hv70
	 Y9Kx4hfySL0wMwz9yYQRi+X9Mqc5MM031rSY4R0xAx8VhVGtZDE0SdLpwYGSbYRvKK6Ep
	 xnVPbmt+oEKngAj7BeUELVznzhM9fcwaL+eDjYAWss7evMWPoxtzh+ZXbAODM1zNxLXYO
	 WboLLfPtT3UPNTvWubTYb8I978Uo+wvP+Fmd1S1OrgCVpO997wJoR64AteelbyQn/npHp
	 SUxTswTCtYwyM1KV3DWGxO56auqpWfdOPzQQnwH6ZWj85+WGLqNVH1d+GLY5MRx5OlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gyFokhe5fZAn3Bf9tL9E5+aty67bSOfJa0pBgw056GM=;
	b=Ju2TgQQaMsWR31kVh/uzBfxWNjdbPy8fLL1Kzllw8WvjTqMPUmEBLSjrv7beS2P3Ba3K
	 1LSKoyh5iJJW670Pm8CSXhgOpSxgoYNAaSkIC/lvValp8gr9J/HYyC1FRKz1om1ygajjR
	 JuCLNbYfHCfPrL9JHFycMVsivyu0ubDF6oacT3rwxIQrGQGwfbW59OxDn5Gu/CnXpCT0H
	 1QG6lwCRKw9QcmGdChUw8XeeE27s9Akftjh2e2Wyt37N1LeA7yQ3Hgkp6liaQhikOEsn7
	 N/2HUjzfeMW05S36x+SuFfNiMDM5sJwXXRUHf7r/OTNOPn4nr03I+4KdKrZ1s/79lig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TSsscwz5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0A0606A31F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 13:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C0A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TSsscwz5
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so782101a12.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 05:16:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340559; cv=none;
        d=google.com; s=arc-20260327;
        b=N0sHSsp71AycIF9psY2ASG6Xzi3uK0BH/lDJ7TVkXek7X6w6M1C2X5Jx4/QIpRj2dA
         mESjVA2Fj1fXi2wLCHZiPt2J165Ov5bjFVLJUKoFbyGXfc5n3nSUmNl5+1g4fnYcAQYB
         ipiy5Tgh0hZEpuF3z1EF8JsFyUdXx/SyybXYjyKtJPDyhJHVcP/Xvgb1I2AGTuXIqFr9
         sccKUmw6tG3ARySLmTF+RizOp97g9iLa+dDhucEYrOEsN2i5CG4zYkGObvc5tTxqK/Rn
         115tGfYj2OAMGORA6WEwwJShCzNdNwnAuet8dt+ew0lTj+uerr1eiRlBeBUckLeQW4sZ
         M5JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gyFokhe5fZAn3Bf9tL9E5+aty67bSOfJa0pBgw056GM=;
        fh=chw82aW2+9184ElIhGwlK9rdbIA1F3XDVflVQvQzZnc=;
        b=IzXC1Cm1Zj49u2SOEmprPO+4y1Smcj6wUOl2LRm1ljkPVXqyIdKjkXbsMBernVtZ4a
         xfuaQbqBuie9qGiSXlOezNDQ6M2VPZOlc9/zDxMD6OECq2i/p3qO9vvAiLjW4AyuWhLg
         xHe7987ai0XCq0RDvcEHv9DOazb6yTkKBBcZHpzgmBNn2dv1VIVXlZlJrTGquPpEDAaF
         K6SrGSuXs8mtwha8ubdsHPpLOsP3Js0uzf9ZwFqdxznxXoNl+0lmakqxElXHb4WDAlO+
         FRKBTwGqzDSXTAKhr1uO25EBMbv8amfstjJhRI6IMzQ+ywVTcXFHtXokiS7vtVN5M3px
         3w4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340559; x=1797945359; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gyFokhe5fZAn3Bf9tL9E5+aty67bSOfJa0pBgw056GM=;
        b=TSsscwz5vRD8m7mc1tHyF6sgZoOjqYd9xExMKkrh7M2cdfd+Gg6dDUqNNWOjcnd37R
         9kwqbf60J6f7xxlqSDTbH6XHY891i1KCOHa6O4RriM6mBrMacPtkWSj7MlCzEhfjKrZT
         piUYd5Vmb+Pw0raFVp0YK6uOtAIJsHcHwWiBNNMWr4AtuhOFQGk6VoXeBaVIzJ9nQ/6/
         G1hovXOw+l062JsByORimBLqSsUKckbkEM07wkNo+sj2ZUWmLHLks44Zf6ugogRpWH6b
         b4pm0f6wIv+HXT+4Shu6rNd2qeMXAVwUwQ2ziuQYGMQc//Yo5iDyV0pnHBQM0L9kGnYm
         qAeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340559; x=1797945359;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gyFokhe5fZAn3Bf9tL9E5+aty67bSOfJa0pBgw056GM=;
        b=G+LpIqa+fmAE2TSUBbRuY/0g7HSVK61TbT0nby5sb+wx1rCrytWH7vBrPx+gvj5I9O
         7sQ9BT1Jft6ezVJ0NpMEJMrwv7vFxRQSxm+5uxe8ymqwSVeHYD62RoUfE6lNYxFvJ/bt
         9MPfav/8vMXy5KKO8LlumiXWu3KHdiud/AaEbkzkPZtL+145kt3jD+sA88LNH67gpIUG
         UOkYgI+IQCCTkJIemw1GAj578ZalCsOqNch1ELcgZrHX29pOxHin4JqFVj1dBuUxaKPt
         1Vlju/IVjmBRoMvUNpg/vgKWT5pfAwggRo680zutfdHV+dmX4Er2YZGPuOnP4HmFuUXS
         XGFA==
X-Forwarded-Encrypted: i=1; AL+hErE+v3oJ+9E+DP97OxL1umEt7kPVnKWT+YK4UD0rM9CUHK0uWyW2egnvs+lUSQ35R7vh0jqG3nEA8g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGXZ83WvkHDPrbkEmVQFbekYWxOy4D/0VWekU9In8W/7csipsvU
	DjG+LPnEP/f5U7tRoDu22WgPvskKwEM1laPm3x2ylrTDLy1mjt9/YmgJIfU37bg8oC6u2w/dLbp
	MTBZ8p3Ql4TBK8W+n9MVMg+S/3r+Qs3b2CIA3utMc1Q==
X-Gm-Gg: AZFdTZdRq3AL82E0v7/v+KrbPAB9la+wR5qkBemxVjzeWtUKecELzUPbZbUzkEp08CU
	7y2MlBagn3FzZGiEjGkVfsE/p664WSTLWDgHFZeheFv8Zz2hefL3Lyf1rLeYEZF9dtWM5f2csc6
	j7T8sJZBuKJ/tclhTi05j65YbFiYrRVsbNd8BirYmOhy+k/iGDMMuqiqfi7lc5OwFGWcAj5uUsn
	WUgo3f7w3CZek4CDrgPo0JBI47krxcm43JcjswST6m4volCLSr/atJoi9b8HlNtAaNjvLlENUgV
	PbVsUdaDS4Oikl/UZxrcjNui7R9wlzoeOhMgH29AwkiopDfsYItBL1DTTW3eQxcyxiMa4D3xNvO
	4vHZ0NBBJUXCcwyVCeFtiHJZL7BE6sl7NUt6mBjpEQ+75LFzn5eHcemRhqc16gTE0mwBxlJWtah
	HH
X-Received: by 2002:a05:6402:cd94:20b0:6ba:5993:cec5 with SMTP id
 4fb4d7f45d1cf-6c7fa5c4967mr1002900a12.35.1797340558175; Tue, 15 Dec 2026
 05:15:58 -0800 (PST)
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
 <20261211141119.1442608-12-vincent.guittot@linaro.org> <20261215112231.GD1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215112231.GD1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:15:46 +0100
X-Gm-Features: Aa3M54rVMzMTCbxJRVZQr2lhpY6mqNbbFBWmciRs8-2irB-adZsUr6eOjE3G6L0
Message-ID: <CAKfTPtDc-OG8whvyGx75e-DNO9k7uwaLQrWpVSoLV2SWPSr=Bw@mail.gmail.com>
Subject: Re: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
To: Peter Zijlstra <peterz@infradead.org>
Cc: mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, 
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, 
	tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 12:22, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:09PM +0100, Vincent Guittot wrote:
>
> > +/*
> > + * See if the non running fair tasks on this rq can be sent on other CPUs
> > + * that fits better with their profile.
> > + */
> > +static void fair_push_task(struct rq *rq, struct task_struct *next_task)
> > +     __must_hold(__rq_lockp(rq))
> > +{
> > +     int prev_cpu, new_cpu;
> > +     struct rq_flags rf;
> > +     struct rq *cur_rq;
> > +
> > +     /* We might release rq lock */
> > +     get_task_struct(next_task);
> > +
> > +     prev_cpu = rq->cpu;
> > +
> > +     /*
> > +      * We need to release rq lock and take both task and rq w/o
> > +      * triggering a deadlock.
> > +      */
> > +     raw_spin_rq_unlock(rq);
>
> Why exactly is this? Is this because of select_task_rq() doing
> lockdep_assert_held(&p->pi_lock) ?

Yes

>
> That is more an encoding of sufficient (for the usage sites of the time)
> rather than the full requirement. As the comment alludes to, what we
> want is ->cpus_ptr to be stable. And that is when 'p->pi_lock ||
> rq->lock'. Lockdep just sucks at expressing that.

Ok, I will update

>
>         lockdep_assert(lockdep_is_held(&p->pi_lock) ||
>                        lockdep_is_held(__rq_lockp(rq)));
>
> As we have in set_task_cpu(). We could make a nice helper of that I
> suppose.
>
> > +
> > +     cur_rq = task_rq_lock(next_task, &rf);
> > +
> > +     /* Task already migrated */
> > +     if (cur_rq->cpu != prev_cpu)
> > +             goto skip_push;
> > +
> > +     new_cpu = select_task_rq_fair(next_task, prev_cpu, 0);
> > +
> > +     /* Task doesn't need to migrate */
> > +     if (new_cpu == prev_cpu)
> > +             goto skip_push;
> > +
> > +     update_rq_clock(cur_rq);
> > +     cur_rq = move_queued_task(cur_rq, &rf, next_task, new_cpu);
> > +
> > +skip_push:
> > +     task_rq_unlock(cur_rq, next_task, &rf);
> > +
> > +     /* Restore rq state */
> > +     raw_spin_rq_lock(rq);
> > +     put_task_struct(next_task);
> > +}
