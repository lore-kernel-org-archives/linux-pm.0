Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797513865;
	b=EZBTttqpiZo2G99f5uUJYWcjMBrHMWJrTaoCQObkwbxJTjOsynNn0ueg52FxWL2sV2E/
	 R0PtAxZVqfzGWzLyKf7Dw26iSLKap4qr5wa9zaLU3LxVhrKQscAACKYpI2lqcmUcF3Q+8
	 pFkxMJP1SIBhJpem6Q85vaOGp2ShYiyuqTCR732kQMd+tP0Nf4J7txlws+5dcx9BgZBaX
	 An4Gmm52nM0bIZ6micxL0jTdZJKL9Oe1ezkQRXM32ceXgoY9zcC34VUOUCTCzM0AQDJiZ
	 ZN85UJ7TwKRmwwluyb2uEfQwB0gT8/2wm1gJvrYVvQJGbP6wAkgKsQBtwqzyiLiZtyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=w9ihZ6dBFuFclR9ILQ7Jpf6ynlIGqfD55+vrDlepv7o=;
	b=pmnzL4ICu2Z1DBxP0mqksjYV6o3s5mkzPhFtXHBi6RW2AZDe//q4n9jWJXJJXV6aKA3z
	 Dl8IkosEsQ4iQK1vJ4vr27fa6Icc9z1P4thi+FYHM01Rr99B0XmqFfG7MWZbohS//8Y6w
	 t7CHmFM31bvggVrJBe6Np/OknCamZdg/H+Oo05My+79Cg3HYUhmQaJGam8XfLYzBffcz2
	 bfbI1+I+WLAsEJXOtiWP5nWERT78VLnT0dxy7kFNAPcBvHXKm5tv7v4YYnCvaeEcSo4nE
	 te0PvuDuvt7/9vsc7EUDjaYCZpqukbMttPrId252DV+1QykKrcnXsG9EJ1bmv3ie8Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cbHswNRx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528AE606A323
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 13:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 528AE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cbHswNRx
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso1130552a12.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 05:24:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797513864; cv=none;
        d=google.com; s=arc-20260327;
        b=l5T96betvIo/T5VT26Nnx6HMx1QgS98gSN/ni/eEW0mjOeoqAJ+fWg+zY0f8AVjX4S
         mACVaY45LCTxmgbgR1PkJiFTOipeXxm/04sib7R2kcQfZHb05UESoFM9KtOrB4TqXwXf
         +Eq7O77r47W1E6YkCA4cUfHi/pyIwCv0dO1lShTELoTe+y5d/ChkBbCjjSSCtaUN9vbw
         bXk0TcB1lVNMsvgXXkQNCH5VwRn6Jy0nWQ0LaJbAuFwE+wVmSIXTXPv/9sS00CFSKIrb
         Upj3aPFyr09L8SUYkpXMYV/7Xfhy8QCyA15VPDj/9Kdh9CueK8TpvzPHXY4xAvYwLHik
         ElXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=w9ihZ6dBFuFclR9ILQ7Jpf6ynlIGqfD55+vrDlepv7o=;
        fh=oPdQZi4zNW8w9HpHJ0LsMKZApvjFcSAlC0bixd2b3cE=;
        b=eyIYsblC2hZkQ3XW1dzxhy1Ly1MkR8dz5+8nearb23jSMi106L9IRCliPK96tGvU2s
         lgid1qXGPUXeU/Ae70yJxF7Gi2DQjxagl8USb/Z9Yt8/79wO5P970Up0wNSXaZwlDzRN
         XnuXlFDrbMJO5ZUypnx2f/or9e3XKiZh/1JTBb2EJggswDQHVExiOGp9yQVHH0qWr4YF
         KRVtRIrcIQgTS4dJufhRfVJK2+CuKS9cuWFWaWWEz8JWy54OsLv864kPHDrN4ec9o2IM
         EVLva5haSe7bu6dOmyAL4Vsow3Xo+aStNEBVQYWAUI8H+9MI0iXMYn2eFXKpZzZMnmIC
         WoBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797513864; x=1798118664; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9ihZ6dBFuFclR9ILQ7Jpf6ynlIGqfD55+vrDlepv7o=;
        b=cbHswNRxLE7O6+3F8+EeyeGf3frl6zKSzmvQXGT3WnzT/8j4JhwiyeATbn0gyrO1gQ
         bb0d0s4bRXzCC8oc6ublZ82yJoyPlrmHkiaPCmJURHqf0IBLi68PJ/LW/DuaPM5mSGNy
         /29ED7wE1XgVBgfoIvjoDnI2nc6YiXBCeexz3Mr4lVvkJYxZHV8kFpW0zjYIQ6Lc8+YG
         TSXKPZ8CJmgpxv/CdgC7O/1Qp5peeA6jV1RjXVEj7hx/BAJ+A+gwN7thZT+ZJWJodvxX
         7IiFLXyC3wuPva9EwvyYR3GkGsLuq3R5NcWSokbdXskQ4j7NEA74HRwhATGsyAQtCwup
         d+Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513864; x=1798118664;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w9ihZ6dBFuFclR9ILQ7Jpf6ynlIGqfD55+vrDlepv7o=;
        b=R1LOBta0apd1ed1LOuRfi9D8w5p9MkrTpYPgicBqdgpi2EJoIpnoytS45QpLw4zBLA
         IfozEW4YHygccxbYsgRlTwFun7PBXIB+4KMmVSjP7YFkfAMY32p7akyMwjTiKZAeDXS6
         QK8afRi/pq1m9QbkJhazFN7SKrY0DUhTjdLK4rebWmt/ZTOckLtmuLTRkenLTyQ7nsYD
         eTdKdBO+0V8U0ojR3NDyv/5tX2+lekhRbo3nnV4XNjFJoBN22O07QoW5p+mNUMQez3oc
         kmV63DHK0Mdld2gL4dbpToTbEiuFgkQFHF5c2sAnZb+gFb/bXDZRTYETfzUrcLEe7oDh
         bmNw==
X-Forwarded-Encrypted: i=1; AL+hErG3+sFeu0zOBLeKQhEgCWQlmVy+QPchKcnvGCoL40KRTtSmooOM+FBpZx/zTbWBrqK1GrfSZ3yu8w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBZ+zIIS9Egw9oepJcRcM5m5IOq+9RRGeos3PRtZ3NUKYPIbul
	BOVj3G9o5+TnjoGg3emy217FAThRiLGNcHrR89mVXCPwMogAwCmf0uMBQPlg+mzCC8qxmauxFex
	bFY0iLiI1zmbVYEprNEOfSEVw0rVEu3+/jspTCm1KlQ==
X-Gm-Gg: AZFdTZdvImV0UqcUlspBFQtm6PJWaZJA8zPdTwwcPxh7c2F4BG9pp2uyxC/laBv8To3
	Qg8ZZeLi6C9qb0sggJIiC4WdO4L8er/o3F92Tnnigp6QtBC6bQeTuH8lrbWPcYLxMFV/BwLnCXM
	/wkDfukC+W+DRT3X2YEtJ8YyBrjdNq46Vlrd+au9tu8Ba6vS3yjYlYPyguTH1ueFeXUczJa/JxT
	Y7rjO0rnNyouYSe/M4KmD37WQmiwoO/JGUiAm4Hv2WBpgFDR2R4W4Lw2HvLzLkeeTiMoJ/YoQfq
	sszGxvU6m/7L2WERKJ3Jek414KpBOxhvFzIEa47exVon01cRw7Z9W4wbZPAsd9EEv0ZwbVRbeOK
	Y5Ac6HGpIZngn0cqDGHxZxdTIakG6WbFLYgof5hqsZhsoHxcMem0OOs7IXX16L7n1UaVXG4rVWF
	x/5VxWCzAe7AjgUg==
X-Received: by 2002:a05:6402:13c7:b0:6c7:6604:5673 with SMTP id
 4fb4d7f45d1cf-6cb34d8fd1amr1157206a12.7.1797513863573; Thu, 17 Dec 2026
 05:24:23 -0800 (PST)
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
 <20261211141119.1442608-8-vincent.guittot@linaro.org> <f35ec225-0db4-4380-b873-64d6b47ed46d@open-hieco.net>
 <CAKfTPtCwCzeqzBiH+Z_i2LMV=Nh9UA7i1TM6eNp01gSwXEONNQ@mail.gmail.com> <7bba667d-6323-4488-ab18-966b35a0f2a9@open-hieco.net>
In-Reply-To: <7bba667d-6323-4488-ab18-966b35a0f2a9@open-hieco.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Thu, 17 Dec 2026 14:24:11 +0100
X-Gm-Features: Aa3M54pYkpDHTlhqnd36pCTAASLa82EwsvmvIKagkuBecaby22qreTVVJFaKvl4
Message-ID: <CAKfTPtCg05XiyHrmRWq5RYJcmrO9Q3hYjBTYfYvmm7rJUH46BQ@mail.gmail.com>
Subject: Re: [PATCH 07/20 v4] sched/eevdf: Add min slice check when selecting CPU
To: Li kunyu <likunyu@open-hieco.net>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 at 11:27, Li kunyu <likunyu@open-hieco.net> wrote:
>
>
>
> On 12/17/2026 5:56 PM, Vincent Guittot wrote:
> > On Thu, 17 Dec 2026 at 09:22, Li kunyu <likunyu@open-hieco.net> wrote:
> >>
> >> Hi Vincent,
> >>
> >> On 12/11/2026 10:11 PM, Vincent Guittot wrote:
> >>> @@ -9096,14 +9119,14 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
> >>>
> >>>       for_each_cpu_wrap(cpu, cpus, target + 1) {
> >>>               if (has_idle_core) {
> >>> -                     i = select_idle_core(p, cpu, cpus, &idle_cpu);
> >>> +                     i = select_idle_core(p, cpu, cpus, &idle_cpu, &slice_cpu);
> >>>                       if ((unsigned int)i < nr_cpumask_bits)
> >>>                               return i;
> >>>
> >>>               } else {
> >>>                       if (--nr <= 0)
> >>> -                             return -1;
> >>> -                     idle_cpu = __select_idle_cpu(cpu, p);
> >>> +                             goto abort_idle_cpu;
> >>> +                     idle_cpu = __select_idle_cpu(cpu, p, &slice_cpu);
> >>>                       if ((unsigned int)idle_cpu < nr_cpumask_bits)
> >>>                               break;
> >>>               }
> >>> @@ -9112,6 +9135,10 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
> >>>       if (has_idle_core)
> >>>               set_idle_cores(target, false);
> >>>
> >>> +abort_idle_cpu:
> >>
> >> I'd like to share my view. When we cannot select an idle CPU, we could try using
> >> idle CPUs in the nohz mask of the LLC scheduling domain. The code is as follows:
> >
> > Accessing nohz.idle_cpus_mask is cureently costly (in particular on
> > large/numa system) that's why we don't update it at each and every
> > exit idle and why we don't use it here. Some proposals have tried to
> > split it per Numa node/LLC to reduce the overhead of accessing it. If
> > it were cheap, we would use it instead of looping through all CPUs in
> > the domain.
>
> Thank you for your reply. Next, I will check whether any patches have been
> proposed to split nohz.idle_cpus_mask by LLC scheduling domain. If feasible, I
> will implement this part in a follow-up patch.

This would be a starting point:
https://lore.kernel.org/all/20261001192849.74788-1-kprateek.nayak@amd.com/

>
> > Your proposal below add one more for_each loop which we don't want
> >
> >>
> >> +#ifdef CONFIG_NO_HZ_COMMON
> >> +       if (idle_cpu == -1) {
> >> +               int nohz_idle_cpu = 0;
> >> +               struct sched_domain *sd = highest_flag_domain(target, SD_SHARE_LLC);
> >> +               struct cpumask *nohz_cpumask;
> >> +               if (sd)
> >> +                       nohz_cpumask = sched_domain_span(sd);
> >> +               else
> >> +                       nohz_cpumask = nohz.idle_cpus_mask;
> >> +
> >> +               /* Look for idle CPUs within the LLC sched domain. */
> >> +               for_each_cpu_and(nohz_idle_cpu, nohz.idle_cpus_mask, nohz_cpumask) {
> >> +                       if (!available_idle_cpu(nohz_idle_cpu))
> >> +                               continue;
> >> +
> >> +                       if (!cpumask_test_cpu(nohz_idle_cpu, p->cpus_ptr))
> >> +                               continue;
> >> +
> >> +                       idle_cpu = nohz_idle_cpu;
> >> +                       break;
> >> +               }
> >> +       }
> >> +#endif /* CONFIG_NO_HZ_COMMON */
> >>
> >> As mentioned above, if the code performs one final idle CPU lookup in
> >> select_idle_cpu when NOHZ is supported, do you think this final attempt is
> >> necessary?
> >>
> >>> +     if (idle_cpu == -1 && !choose_sched_slice_rq(cpu_rq(target), p) && slice_cpu != -1)
> >>> +             *best = slice_cpu;
> >>> +
> >>>       return idle_cpu;
> >>>  }
> >>>
> >>
> >> --
> >> thanks,
> >> kunyu
> >>
>
> --
> thanks,
> kunyu
>
