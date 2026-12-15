Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343542;
	b=S9LjzRTRPVo7JfecQiC1EliShUaIb81nL7apIMP1QFZ9X4O/dniD518Kzt/tyykqa5mM
	 wvzMbaIK0iWS0wU7/r8pN96xl9GG6JjM9ubVkepxsO8EpuZcCr3UPKPJIM5+QDp6i44I2
	 2JE1PeLoxHcY0MlINbnyol2AQXWAgXZw8AOL4foZlcr/mnxjXameNayGdmilc5w87T4pc
	 +zrE4TuY0nGCyfaYH1ODHH3nT05WgDFt/xTjpDh3PdTlrc06u3IjxvjTmZ0sZ1JS2SNsn
	 //16M5HvoWQgg6XPDPYApHJdKiFotg+GP2N0N4ijZpvDZ+XYvdYJgLsRXFM/pAhqHrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PW/L3chJm6ix82aRJkMx/YQaSY1Gah5v/L+wN0FaQZQ=;
	b=t3m/9RunwlPzo/n+20P4lsw8MTaalRZaQp6nY07WC7v4VTkvOtTCddBfzd5NZaCttM38
	 vC+HbPfMadKX0eWp/p3lz6yQm6CjIMHkCHYFd9IqqYWTPttw0zIiZUV++XyTUlFH3Qnex
	 WbCTk1omNnM6gBnLtHDP/cRezaEeb20ZzRTf40/adcPuGNI0EX8Y7C2lz8UOVv7djis9r
	 7wA6zK6F5+ocCu7WQYcH8v61VtOpcWs1Clf71MMvKRRpmbn5oyh22+XcGJKCn+INaRa7v
	 PvOnNvcJp9hYbE/ozhtxSDgVrD4WZov/q8QzxDc+WTXGvaaaYTHrG9YQtIR3hdSW0Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AxEJvCcZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B59606A31F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AxEJvCcZ
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso866071a12.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 06:05:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343540; cv=none;
        d=google.com; s=arc-20260327;
        b=QPM3VfSaYKZXBo4RilkNhWXinen8at2tEG87pMLRM3SRLfCWRUXBC49pvbKzwgQUvh
         BmvMzpNkClPjNJt6F8ctwl5WwWDthSChbB2YIKNGbbPVG2NW3c4cuX+LIh2phAiWs68L
         k19zqtaa7Muy8kiWfzsSJATOEVbV8z1/qD0iW1fTrL7nRWZCA/FbGKNmYh2tFyrA0vHV
         zUQ2FBaaS06hxJn0/eMj506QzTed6kgtFPjNdeygVdFvDYvUjoRz5jFE+iVcsdJL0HUh
         lJH+1BBcf8aljAqC0iDGf/+KDTVsFeteAzwGZoPlCS5ZDEe1CvWkdXK/RRXlR3VVkhE/
         Xaxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PW/L3chJm6ix82aRJkMx/YQaSY1Gah5v/L+wN0FaQZQ=;
        fh=pQdBa5JJA+tCXeHcfgsA7z4KE3JltllLxn57hwxfG8o=;
        b=joOk0woOdgpEckU/Qhml96Iuz9D7pol5y5+V3f6e8bFQuvq0nA78l4Gat8M4awxc5P
         rESTYRJakwuhFHUaPqIGsFxww9y3AYuiumNqnOSIeblCWJ8nSCytN79qtNXDvZQ2joSV
         /2mGWZswfA8BwWeP8LenPAFZQJCSu67+1fmsvIcOpPPdlfykMWiX0b/89v58YQ7Brn5a
         zfP2/YBkSYYjO8+ZxhEPb4mQImhbUwPQkVOrCRJh/fjtXhXdvDH3hU6zCb1BRNHxBpo0
         ZOW5Rx7ey+ZOCf1qO+ZTtXvrp+s6D3ontuVe8ACdl3EidmBHvQ6FHEydP3wGzL1AeC74
         ZvfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797343540; x=1797948340; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PW/L3chJm6ix82aRJkMx/YQaSY1Gah5v/L+wN0FaQZQ=;
        b=AxEJvCcZWIUEi8Uqy7IYO48oN36PQNKOZaojhDKAnqS6FpFHCBLb8c09X2cpPu/mih
         OCTsiWpHhkPvCqygfrC1Ia0+qxgOphWNj25437SbxBlN5Kl2Ip988IK+SaurWnhztIAh
         4XfDIsC8txfoaAetFXNAD9z/L+58qT7myT18Ve/HCJzMQvd4WdH177/lcoG1VUg8nnyq
         TDzJx4LJR6JAtWTAxCyfwjTmuwmp2d1GbPn69q2CM6B8dmZp0mn1Z+VSQiKhZuQwgBQK
         2we29E5jyLCsGdat62J5dZrMvkRAYnf/syOW5rZcHgyY5M2RY/PIKa+gbm/X4+hEW1E+
         JDAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343540; x=1797948340;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PW/L3chJm6ix82aRJkMx/YQaSY1Gah5v/L+wN0FaQZQ=;
        b=jLrrs+Q6AqdPkTfKshcSbxq4/q1fwDR53HVd2BSSiNcoAc4ZIe6Tn9pMLR/grnwHq4
         QWMI/Q1NG3N5mMwYtnirmm4KujytjWVXUFBSasQi8lbv9ygVBCpfAsATFIvit8g3qXgM
         ghwtrMzbYjzSnTzmMLLZhwkpGI+CE96HOTucjPVxAMXT7mtXgIFlFa5N3Ei0GB55aHyB
         IbNbsk6cKQFlaAtOCAFH7R8LZ2R2ANLJs+PxcESgNHogsL7PCz3YLl4Gzv3Y9gMb1BMQ
         XgvijvBgqGGlahdnOV8W31mzOA85C4esOxMA7jRezoaoRHkmASbkO+7iFx1QaRbt16ms
         T3nw==
X-Forwarded-Encrypted: i=1; AL+hErFmqAWcA/fIn0kwZRQ5Bqsu8jY6iY47o3Hw0kXatXchasz6CSou4baWHCGsIniGEz5i9dejCQhIeQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEm07QoRJ9cVN2H0SmiiDdGlKe28BVjauHOsIZzTyAOiAnlKGY
	DbEZ+fFICAU61e+0H057TjaPTIcoVYwX62Q+3C9PzWtByLmZ4WheUfmjKmhdNyWS1uE2AYO+3CY
	GgwPYBJT6w/ftmi+qlsqv42S+i5ABtv4KuOVSq+hrJA==
X-Gm-Gg: AZFdTZditilvjX/1HOaBmB6PYSJ5vw49g0QAU2zYnaMruRJK2KaR8G6/iKEuLpSkC4F
	rsIuVAkGUoziaiLqXt7/uYMGjLjfE39bmzn2JXuO5atIMZ0wA0TidNaqBfD1eFQtBrUl3X53cn8
	Qz+1BL1AcEoHq7dswWPFQq/R2wHarv8gciVwnpcHph/zTMOa+6xUJwS2qyN+mPg+dmHj51fwSpc
	qvXuM5cNERER/xPMU1wODwKEe+Ns8CHnxX/Ua3f5THPY4ztt0QrH7YwsTd7R+WJwdkZv/nc0JuH
	2jA8nO0us0GhdHUv8nBwComdJenhUN4bYuBY8yCf1zCus/WfgKU4ILxrNhra4WEbGcFlJLywwXU
	XCDL76bEnezbnRn2U7dY1wQoV7mP1QgKSzMCW6EA12LHBJjGbHrlYxaUsdXUD10mivjz9Hyr8nc
	mGFN3yrcyy+VQ/mg==
X-Received: by 2002:a05:6402:1f88:b0:6c7:2194:ce60 with SMTP id
 4fb4d7f45d1cf-6c721a41141mr3134274a12.45.1797343540057; Tue, 15 Dec 2026
 06:05:40 -0800 (PST)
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
 <20261211141119.1442608-17-vincent.guittot@linaro.org> <20261215124419.GA2160990@noisy.programming.kicks-ass.net>
 <CAKfTPtB9xinMP+0EZEcKVDbt9m7u6Ge+q79Fvpi1pzcjs5OK7w@mail.gmail.com> <20261215135657.GC2160990@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215135657.GC2160990@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 15:05:27 +0100
X-Gm-Features: Aa3M54o_I0i5uLHRl3Z0VNXWUHVUSv3ZRwCqjd0_Fe6mdMLNtwg5xDg5t-q4FHc
Message-ID: <CAKfTPtAMO629GOrWFRoSKoBh41-qW6Bmh3nXaVo=B1Z5Q2Kmpw@mail.gmail.com>
Subject: Re: [PATCH 16/20 v4] sched/eevdf: Try to push misfit task on a better CPU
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

On Tue, 15 Dec 2026 at 14:57, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Tue, Dec 15, 2026 at 02:30:49PM +0100, Vincent Guittot wrote:
> > On Tue, 15 Dec 2026 at 13:44, Peter Zijlstra <peterz@infradead.org> wrote:
> > >
> > > On Fri, Dec 11, 2026 at 03:11:14PM +0100, Vincent Guittot wrote:
> > > > When a task is put back in the runnable list, we check if we should try to
> > > > push it on a better CPU, i.e. when fair is preempted by a higher class or
> > > > the task is preempted by another fair task.
> > > >
> > > > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > > > ---
> > > >  kernel/sched/fair.c | 17 +++++++++++++++++
> > > >  1 file changed, 17 insertions(+)
> > > >
> > > > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > > > index 9599645b8cb5..1272226c7c3e 100644
> > > > --- a/kernel/sched/fair.c
> > > > +++ b/kernel/sched/fair.c
> > > > @@ -10180,11 +10180,28 @@ static inline bool check_pushable_short_task(struct rq *rq, struct task_struct *
> > > >       return false;
> > > >  }
> > > >
> > > > +static inline bool check_pushable_misfit_task(struct rq *rq, struct task_struct *p)
> > > > +{
> > > > +     int cpu = cpu_of(rq);
> > > > +
> > > > +     if (!sched_asym_cpucap_active())
> > > > +             return false;
> > > > +
> > > > +     if (arch_scale_cpu_capacity(cpu) != p->max_allowed_capacity &&
> > > > +         !task_fits_cpu(p, cpu))
> > > > +             return true;
> > > > +
> > > > +     return false;
> > > > +}
> > >
> > > Ah, this is misfit stuff. But doesn't this wholly duplicate the the
> > > existing misfit thing?
> >
> > It's faster than the current misfit because it doesn't need to wait
> > for a periodic load balance and it prevents cpu from being set to
> > overutilized. We might even consider that the one in periodic load
> > balance would be not needed anymore but we are not yet there
>
> The only 'problem' is that we're building a new CONFIG_HZ dependency
> again. Because now people who run HZ=1000 will get more frequent
> balancing over those that run HZ=100 and we're back at that game.
>
> That is, I thought we wanted to remove things from the tick. We spoke
> about moving load-balance softirq trigger into a (hr)timer as well.

Qais raised this while we were discussing moving arm64 to HZ=1000 by default.
