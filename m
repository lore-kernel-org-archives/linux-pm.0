Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340628;
	b=u1SWrkvADpnbDtV1Sc3DO5JbGhehcDdMFKSFvWJF20AfQ2KoUoQxdkw1iEkrJb0AhRQI
	 hRDKXaLu0GILlfpR04h3JQGaFZzEvf9wFsykk48fQEKt4emeXzipgDFmzeHeJVuubyaXX
	 NMTys7fzTAaURl0Ryz03plVBE2BOYuRH+jhh4APpE8/Vkij1GzxpG5E/si6TLWDcedb79
	 OLbKmL2i/qwj6pVGIkdiJgP9lgbaZzrkADStbqGsBst0VDNv8TTtWRfPaPaGGHUhg2xU/
	 OyK/2Ti16zXZp/bQ8eB9KJuskDjfo1c3cw62EXZQ0NKTpc3n/40taqi5X6Pv5C6YSHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+/6Xhc2c/Z4TiCloDVMterLRTcoOS1lviuxqAt8fJOA=;
	b=qb1SLqgd6rRuV22W/quD0qR0nVdzNfn707vFcPFD5lB3nKJ26C3UuRziOYFJAt1unKZs
	 OF27tRfZjgbyO4lJ5mc/jbfGkXH21U4HhdPz4ijKNFh92Yu7q+NsM8G/cc09Q0Tl8dIHN
	 zaHpWZMijVPrs+GA2AKlmvVDnj7JIR1Shdyb5j/B2c+fuqBhVVjAT2SjWhRJ0yz6aeVJd
	 krYieBYflZdIcFk+Oi1U7utoLdCJk7oH9VKDOaj6xIg4Sl7vlfY/+Pln7Gh7joJqfjKgm
	 PbiNspmx5gidugkrpUB6E3DrFh9HXxzJk4IFC+ICGBW1OOje6Y09UcqbBVh5JHkE1qQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="CaGl/gyZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A333606A332
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A333606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CaGl/gyZ
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso712222a12.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 05:17:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340625; cv=none;
        d=google.com; s=arc-20260327;
        b=Z+a0egRzww8NdC6mcVg/LyJhFK8tk9TZnHH8S6FwiBf70MEAHmcOxqZXegMMfF8HUb
         scHlPMPp0VoLILRnJNdZY24BcGQi3F1uOJLwlginmyOGOov6ziCteO4qie2J4Tm+1vMs
         Z+t1Cti3z55rhfnXsA7je5ojRkthvQSBmenrOh3sp9LSxa9s+OWUnUQrich3G77wlpRC
         EZUSPW0RLABmAa8AhY+K0wQISglu+PpNrkLnxSPC7mTIhUkJeXR9vp5k6VVX3CNRx2F9
         gSvFDgD7yWfxXjvaCGzbLyyBXRGqRBII/40aA/M/7jYlaVT8F5eOhUwWonewGd+2uqQm
         N7Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+/6Xhc2c/Z4TiCloDVMterLRTcoOS1lviuxqAt8fJOA=;
        fh=lAQo4mr6Y+rPfqedcBPHgBrV4dKzMqHfqObcNQEXYy4=;
        b=oYsByXWQ3XZP0dtEzUVU67wTLY+VmqcqveaFuoNl3ROqcvOfuNtWG4ZB7cfwIBZzaQ
         s5mQ6ydXEGPgB/6qCC5Def+JWpEOR+d5/NtVEgrsFotRJCQTAsumCvm7EpsdS37xdCTW
         aIWr8aj25BOnUiyqN5yNgg8GzF/QQRkiV+Vcs/5ClXUuaE9a+x/6QfRneNsMUgElGtC4
         PJyvgEGXqrArc1IcazPTbPy2RlGkTJTGWZu54gdXmZ93AwF13iyVZ0CjQ6eI7VMQ3Bve
         XAOVmGrbSUfWHGUhPDl3fkWQX/6Zyuqr23XDGIKwC303jF0XmFJ1JrYHb+EiFnW40nHS
         AVQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340625; x=1797945425; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/6Xhc2c/Z4TiCloDVMterLRTcoOS1lviuxqAt8fJOA=;
        b=CaGl/gyZxTfZwp50PYNyxf5n6925KOnVrlu3djRrwBs5gDG4zfpsOa4kO/anvWPu0z
         fXsEr04gGDS6a9f5yce24REc55xNB3z36WfcRznZrVRj8AHCQpK3Ytfa6m0cdaQXI11o
         A5ggKO9jIZqWzgO1AA95hv5+amkXoqX9qmRvAnYFFKoOY2pSmTaLdmkkZ6h9L1neyBnZ
         9T9dgg/ohwFOG1wFJouuBgZIu+dQu5I8+az4qlHmDfnLgzxJBxqeztm2VY6bkYBtYQ54
         IvAd96QlqBT88MUpBwPtgPqU7rys2d3Yjz2h5E/AJlSKLbMiJnb+fIq8SL38wPnyiWsp
         4XbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340625; x=1797945425;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+/6Xhc2c/Z4TiCloDVMterLRTcoOS1lviuxqAt8fJOA=;
        b=hQKdpYa+Rrdp8N5LFJLQKPN60okUS0d6rwvgthvyLjl3AFLmVcpB03D8v5FUrrvKqo
         iBxP5kYD0ey/H4ywHDNA1b2FK5YNULppdiQtoiqaHs8B5SDdkloWrK5uOAcfaWh+2OFZ
         fIjn9SmG90zVMyfyowrFricfZ8JGnMjOnE7gXQLhNK01bVEHoQXrYSGPBmAhizKxlNSG
         AW0zQjw2bB2RizA82f5+7ljUFfyQfAtHmBzvrk9Hrc6p0wm4c41qwNWcN+neIYEa9mJz
         HzljCCoakwEcQWqOk45VNQroCmiNjC5Rf/BVG10iF5/8Tkx4DWln1OGWOAbg5xJ6OQTa
         nSsg==
X-Forwarded-Encrypted: i=1; AL+hErGTEt8x1mWyDkBWXsPC77z9yImjmuUA4DKH2GPA1XLV9HXnZJ+d7QgK7M0+nQrQbfS8JbMwHzIJAw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFl9oA26r0bl3w++cXJyvR4fNYGnwL8yXI32lnsK2ptlqkSAZ+T
	3Vzxp/gGyRMutJeYGpuCuVF8oHWNKZZn3ty9Tla6lXKfdeFyjsvjkWJ6+USvhahQjJV5KoPEVU+
	vLth1T1mSNHvg4R4NY4e7uVDFQkLfTd8dF5++qFUarQ==
X-Gm-Gg: AZFdTZcGN55129QNdTiE715tEAJneUSaMCcLa74EicvEzMkksBi5mtpVG+vwifiyayP
	Eg3xFMSxe5riCapSTRUtKOtKg3GTn1njlOJuvrPcRY1O9TVIbdBNwGvBYlZVOcgqtYiWOjNejyZ
	voZyBx8TseCwGc5muadlKUOK88QQA3WPu6Xt9ZfWSOhVnCoEyiGCKyqf+pqe+Xxv3Jn3NuMQRmj
	zZ8Yqd5cZipUGyhC3czujduDREpXkSPdg7CZJBC03MOQ8HQQK3w7SWma/lgDOHG/Fb+hga3dezO
	LoFVMUXlL3M7DyvuT1RdvqtJvszr5vA6QOe2CHVaRpO3zVcabFXomZ+QJti6ENLHouNkOBXg6Px
	2aWZYKXKsCPcknyExv5+NeeCFRBNlEc8sMgYFIHrHhCirRYFYKzTeRE97pKcT0okKwUmfNqoIZH
	d7ZF8tbrSA+PiQLA==
X-Received: by 2002:a05:6402:84c:b0:6c5:dff7:4f2b with SMTP id
 4fb4d7f45d1cf-6c5dff75361mr4000084a12.11.1797340625266; Tue, 15 Dec 2026
 05:17:05 -0800 (PST)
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
 <20261211141119.1442608-14-vincent.guittot@linaro.org> <20261215112644.GF1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215112644.GF1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:16:53 +0100
X-Gm-Features: Aa3M54qicmsWtY9j3fdeU4zqGf7vsIonkrWfDRKPfGOxgOmFjZcOLo5ChtSQHpY
Message-ID: <CAKfTPtAZSt7LE3H_Es-0pVM6LhnUuKv3+shPBrv8LAm9n=VC3w@mail.gmail.com>
Subject: Re: [PATCH 13/20 v4] sched/eevdf: Try to push short slice task on a
 better CPU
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

On Tue, 15 Dec 2026 at 12:26, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:11PM +0100, Vincent Guittot wrote:
> > When a task is put back in the runnable list, we check if we should try to
> > push it on a better CPU, i.e. when fair is preempted by a higher class or
> > the task is preempted by another fair task.
> >
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > ---
> >  kernel/sched/fair.c | 20 ++++++++++++++++++++
> >  1 file changed, 20 insertions(+)
> >
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index cd29f0dc9be1..94f43faefee6 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -10163,8 +10163,28 @@ static inline bool  __check_pushable_fair_task(struct rq *rq, struct task_struct
> >       return true;
> >  }
> >
> > +static inline bool check_pushable_short_task(struct rq *rq, struct task_struct *p)
> > +{
> > +     struct sched_entity *pse = &p->se;
> > +     struct cfs_rq *cfs_rq = &rq->cfs;
> > +
> > +     if (cfs_rq->h_nr_runnable <= 1)
> > +             return false;
> > +
> > +     if (!entity_eligible(cfs_rq, pse))
> > +             return false;
> > +
> > +     if (pse->slice < cfs_rq_max_slice(cfs_rq))
> > +             return true;
> > +
> > +     return false;
> > +}
>
> nit:
>
>         return pse->slice < cfs_rq_max_slice(cfs_rq);

Yes

>
>
