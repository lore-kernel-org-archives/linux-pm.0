Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797501389;
	b=MqjcIRYtQZJdl/huJlwG8yuoslmHdftHuccdx0njPQSdJf9TZ9iD3WdIAAwgeEfY3yth
	 u5VMQSeppAq+gxgx7lKwnzyTyVSHhlaVywd+CdkYvWBTvz40D2kgIGQ0ZCMvDqZmH80kL
	 B9v7MTxJKFedaNTzUTVAi1zeKQED7nDXhpIR+kjxi3xWYzhFArOZ4DdEaa7QyleB/JuwB
	 vN8UGXoYNwQzqyTgO/mAQL98ehN84uCdvBb6VzFfRmztuWjLUu7AY5ojs70W/zLXLx0UM
	 EFXqY/XOwwUadDH28583YcSxlNQ9OdUAkSIATXPIfJ0fC5Q1WOy+MRKG7ZSAgkgfmVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qbZTc3GRqXoBAHlBwpS6qQpwFDM6RGuoP0ASsDr6/B0=;
	b=UBPbq3p6wI0hVZOKtoLzlvL7uoA+P/4kL/nBArhdUWj27p4xpvnkCK0atzkHR2GVMyKk
	 DBa9i7lpTShgnULaU5RYHRCcFgh7RTzMvBzqQOcI+xs+g7qQum+juCSFoSyP40LOWmc17
	 9JnlpdKubVp5NnHhKZmjhavMa6q/t8ovSAcfFhQs7Wz4MkSW5WVAJojBckiNUyozH1kF9
	 Yo3v8/JQ+1cZY2h1byn+jT73f+DEnphu/44LFYL3uTyXWInCcZDNpZAy/KphmK/W9uVNN
	 pY9JWPvh8YWf42hmWgpxD5sRdTP+F6eUBq/dcgaor336F05BeZZiSnePw49RaqfN4KQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="rFMR/Qu6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 595E5606A31D
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 09:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 595E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rFMR/Qu6
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso835485a12.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 01:56:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797501388; cv=none;
        d=google.com; s=arc-20260327;
        b=BTw/v975TvvbGqK67P9NlQc/Pwtg8MNcZwtVpEeyah9qpmKT/91Wsehs47AIPGAQuc
         mCav4MFIyk3S2kyDqJOHwqxQu8ohVjSw8LkNrr+cFQ03bOYbCRHy+F00PCvN+TN1VMgw
         T9V0QQn3xLtUmSv4XpAW2c3N92blGSIYWV3HF6lVdE6IFSrszRQKMSUC5k7kBoV7CKvu
         QSNmEZIDOPfqnbUMdFyV0hdxIxdyp0bcU1NqfelL3nB/fScxuOYDbVRd5Bm0wJ+OFYVL
         kLj4rfnNm5II+uewKjjAEOBiKCGRF0d3ELvUP9SY2e0fbM/f+KTaLM/l0bPVynX5SdDG
         2eOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qbZTc3GRqXoBAHlBwpS6qQpwFDM6RGuoP0ASsDr6/B0=;
        fh=xJEWFIRkgk70tKWUJco324qGQjD4aD14WYdus4Ck4UA=;
        b=VwpyYZxS9XQ3SJYjjYUhi26iiwOBrJcnmNb3rlCoH9IpNw5cr6OsvbblNaTW15ED2/
         wtaG0jAC852kJrLprhf0K9X7MTwMl8QNXXzNCcU1mXOuM4ljPGIkbSIFMiuNlkV+kp1s
         5WjD8q1B8EOr/Cb2OY0H3I8mWTh7t1uhVdyhbf4z7eo7FEfZH4oJhQctskijTAirj0w8
         Lmr0fJP4b2noKTg6C7Nf9T+WYkQe0tKOPd8iCi2o0UEMWvMnRlWMMtflfkW0Bk+M3+Rw
         OeNPQtAYFvvmHWlKDdtjKRJ+u0W3c7vIdHZunaZstfRqy/HKbQY+UfPQUt4ClBMZiP+8
         uQbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797501388; x=1798106188; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qbZTc3GRqXoBAHlBwpS6qQpwFDM6RGuoP0ASsDr6/B0=;
        b=rFMR/Qu6tU1ek183Gx7jqzhUCEuFs5RvU2xQRR8rt+Mc0PPB/KdYYLssR1IbGFGZtI
         ogbvoMymMsm3tSwS9bpyzJWIC8IDPKhr7aW87s2yDoyB8OlfD5YwQiLep+mUuO6w96vz
         G/SuLOUUbSk98eTwL1F9NcGTtZaGVdTGVnKXF21d4VeGLldEN0ds4VDwGfyAxCDNQoQC
         nnKw7pywnn1zTRe6HyrTYZ50gF5Z2GtiFXN5VcJj66ywLEY9ZnzrvU7y2V1T3O4TgWxn
         32MIm5cYNpPKtguR6WR0evLhtGE3wYx7tC/WEEatwNfusaXV0kz+UuS2TP5hMplroRWr
         LTtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501388; x=1798106188;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qbZTc3GRqXoBAHlBwpS6qQpwFDM6RGuoP0ASsDr6/B0=;
        b=QuVXcAvKgKWRD4I+Kq/15X2xu8l0vwtuUE3nrJY1BH+X+PLJC7FAx5wz5TYRyQZ2/S
         g0ye75hQFn/FzvpKOxFO5uT1CQpIm03TIrXgeLn2vYFc4kgUZoMw4DfE7vQ3aVC/oLHr
         PqHgGFapP7ue4TGGUvLIWVIPKSrh0vkz/I4UeFctz7Luk+979j9G9E/v0ba8k+5Fz+Kb
         EO0bpeH1/x76MYestxZHs1pMmI+qEEHFttkCvGbJTy0qySg+teSpwcStABzZp3o8rWN3
         TlOHqLn7pia43TEi/SLgdUkNdDSIR8fmfgKE5C+kWpRyio2/wKSHyLyM5fkr0oM9sKC1
         qpxw==
X-Forwarded-Encrypted: i=1; AL+hErFkTGJHrIf56qSLfxPgmegdoOCDuJCPGoi0jZYFC1VgKhiWwm6RFpvxYgxn/hzoL83wi+CEdI3T8w==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0q6BqnlfoFjKoMciZtSOEuwDUiNLv8gcUuU2Yy/Cn8f9fPjWj
	BRdyQrOfi3iuDeTtyYgffC4CJ0CdKIdiA7wek2nWtMZGMFEB5Dsi1guNvGV/FEgGHvApWcGivHc
	GCkyM9MFowOpPh/T+jwx7prE67BlOmRF5iMpuhtNDHw==
X-Gm-Gg: AZFdTZd1vWMjoqAUmzpAGElZMDo2uGtY26rrmp/vty5jO7OEej3auXmCPkEWQ8/D8iX
	K2HDvs6p6onp/bv+ANQx/LVfA5Aa+B9WXKTjQ2r783fMApNr+tpt/YfwXt73ssv8XrbOWFIcOCS
	rQA168xW4/xEpCWnAXsYbgrgmr5TCPiNqELwVjUUnCYylizk7mmohEb5LObi9OHH/N0kjRiBUAD
	K1qyzyRGUso9Zy1YzBt8EDqSvuONyJBSc4Qx4A89YPqWd8rL0PScKWBB4qyLDxnOCpm/b6RoR5d
	gW+s5rdLO0i62CeCBs8Nk8TLda1R/a4Dhvce+R8bYFkq51CjihhvTWZYOt86orq7W/2RurbiwHa
	urd931if2UtZGI3OxJRRWPieeWylxt2d7RaBLwaJsaMfRKxGg5sZwgDRtcFsvwqwhmlOlpwG+m6
	J+rLZhSjY92Fb0BQ83on5zu98JHa3yiLOj3vg=
X-Received: by 2002:a05:6402:42ca:b0:6ca:2927:b669 with SMTP id
 4fb4d7f45d1cf-6cb3633f757mr782902a12.43.1797501387706; Thu, 17 Dec 2026
 01:56:27 -0800 (PST)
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
In-Reply-To: <f35ec225-0db4-4380-b873-64d6b47ed46d@open-hieco.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Thu, 17 Dec 2026 10:56:16 +0100
X-Gm-Features: Aa3M54rf3nt_qDeRf81_VSjTOxp0wlV9xoyaO5ic7qydEasSA5wgu03_iHO8xi8
Message-ID: <CAKfTPtCwCzeqzBiH+Z_i2LMV=Nh9UA7i1TM6eNp01gSwXEONNQ@mail.gmail.com>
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

On Thu, 17 Dec 2026 at 09:22, Li kunyu <likunyu@open-hieco.net> wrote:
>
> Hi Vincent,
>
> On 12/11/2026 10:11 PM, Vincent Guittot wrote:
> > @@ -9096,14 +9119,14 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
> >
> >       for_each_cpu_wrap(cpu, cpus, target + 1) {
> >               if (has_idle_core) {
> > -                     i = select_idle_core(p, cpu, cpus, &idle_cpu);
> > +                     i = select_idle_core(p, cpu, cpus, &idle_cpu, &slice_cpu);
> >                       if ((unsigned int)i < nr_cpumask_bits)
> >                               return i;
> >
> >               } else {
> >                       if (--nr <= 0)
> > -                             return -1;
> > -                     idle_cpu = __select_idle_cpu(cpu, p);
> > +                             goto abort_idle_cpu;
> > +                     idle_cpu = __select_idle_cpu(cpu, p, &slice_cpu);
> >                       if ((unsigned int)idle_cpu < nr_cpumask_bits)
> >                               break;
> >               }
> > @@ -9112,6 +9135,10 @@ static int select_idle_cpu(struct task_struct *p, struct sched_domain *sd, bool
> >       if (has_idle_core)
> >               set_idle_cores(target, false);
> >
> > +abort_idle_cpu:
>
> I'd like to share my view. When we cannot select an idle CPU, we could try using
> idle CPUs in the nohz mask of the LLC scheduling domain. The code is as follows:

Accessing nohz.idle_cpus_mask is cureently costly (in particular on
large/numa system) that's why we don't update it at each and every
exit idle and why we don't use it here. Some proposals have tried to
split it per Numa node/LLC to reduce the overhead of accessing it. If
it were cheap, we would use it instead of looping through all CPUs in
the domain.

Your proposal below add one more for_each loop which we don't want

>
> +#ifdef CONFIG_NO_HZ_COMMON
> +       if (idle_cpu == -1) {
> +               int nohz_idle_cpu = 0;
> +               struct sched_domain *sd = highest_flag_domain(target, SD_SHARE_LLC);
> +               struct cpumask *nohz_cpumask;
> +               if (sd)
> +                       nohz_cpumask = sched_domain_span(sd);
> +               else
> +                       nohz_cpumask = nohz.idle_cpus_mask;
> +
> +               /* Look for idle CPUs within the LLC sched domain. */
> +               for_each_cpu_and(nohz_idle_cpu, nohz.idle_cpus_mask, nohz_cpumask) {
> +                       if (!available_idle_cpu(nohz_idle_cpu))
> +                               continue;
> +
> +                       if (!cpumask_test_cpu(nohz_idle_cpu, p->cpus_ptr))
> +                               continue;
> +
> +                       idle_cpu = nohz_idle_cpu;
> +                       break;
> +               }
> +       }
> +#endif /* CONFIG_NO_HZ_COMMON */
>
> As mentioned above, if the code performs one final idle CPU lookup in
> select_idle_cpu when NOHZ is supported, do you think this final attempt is
> necessary?
>
> > +     if (idle_cpu == -1 && !choose_sched_slice_rq(cpu_rq(target), p) && slice_cpu != -1)
> > +             *best = slice_cpu;
> > +
> >       return idle_cpu;
> >  }
> >
>
> --
> thanks,
> kunyu
>
