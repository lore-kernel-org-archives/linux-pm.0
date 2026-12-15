Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341314;
	b=oN/WjJmpNOuAmaN+Tm0ngzZcoxEVt2210ol2FXX9E8sSrrj2R2JabqyV57mSu+DUERpD
	 qSTg+xf/1Jcn8YA42jELbLEGrRWE0olxDtiZ15LH1h6AUFpwTMuVp2LypfGp6BzL0GXlM
	 QIROl0d4xIqIRXJmeGkMpkuSPrmmjM+lX/1Ll9gKbZjYYyIPnUCigBw7E6pQWigjMC3ky
	 eeGCqVnglhLuyXvvorNlahkHpbz9zL5chIGJRom/S/lQQKZaoK90gU0wqv8q6jTVxkE4M
	 o+k56a5rricj+Sq0lE5UAuI6O3I2KfcCjBx1lZEWXYeOesUT6gcmqLJgXFuxIvj8HoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ZcF+Tsk4ch+OViUwhKRwGjufyzn34/O6QD13SgDKFHc=;
	b=nWNsq47DdPBWXs/WRXLpBWw5GgL9hYTbCdqIhXnaNSxZl6hUsVJzKg5q36aZZ9TywD1M
	 XwB90SRf08abh+lVd4qNIPDVllGIF0Qac8zw12U8iMUqLj3+7DMebmCY1FAHDarmw3+Qv
	 6fxHcBwk2aLdbED30nnXQ/gyHJXgZbggEsUGThHch58YOA9EkaWfFbUr8v5SJ9H6siY5m
	 H02E8vCR+ynpu7QPPRuqFPttZdhxo3tYWLC1YEZV2KY3IyA5t2eTjyTaMuDTiEVr3g3VZ
	 8QvBd5hFfwYStbEuveBp/JGYZ+c/ByA0rqG+wy3w5//3dFkvCb+GUvN6nP7+0pqssuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bxYh5ycY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269C7606A6A9
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 13:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269C7606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bxYh5ycY
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c413d329b5so942326a12.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 05:28:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341311; cv=none;
        d=google.com; s=arc-20260327;
        b=QoU0BCBT4m07dnLe96fChzCWZlVv3ieYaQZIOoznMKIsZR/xFBBSISbHY4t+GyH/a+
         rqCrT4SOD3v6d7NrRHvKT8wiCv/DMBNI+jrFiPQEeoikqtoxJwJuiJBzOjrVczPS4xR+
         TqOa//wo3ebu1fOoCZ/86Tckr+YFTktynqNI1uLAFh8iPy/ab1ljGxgPF1DsIPL3qbyy
         lr3pt5gmQHIuSwE+XhP5UrEvM05dxPth4iIchGORCVFkqTxkaVZ5XluEwRtDv/WvK0Wd
         qd3rf/woi7p5GplB9UDC3iiQxnbPkslVx41c+f1cGbb7nInGYN+RYZKCXH8bB97usDqX
         7oig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ZcF+Tsk4ch+OViUwhKRwGjufyzn34/O6QD13SgDKFHc=;
        fh=yZhjodcNZSvQwYYnra/MwW8vpTxOCXqbgefDlyg8Vgs=;
        b=mLTb0MZSxu832Brb4mgQU5THS+6IGOTDVH2qObXD81HqYBhCoJHIOlUmDwLaSrh7GD
         6DwD5SdM2tcVnZODVHlS9wZTnZp4XiuJ+6Paj7P80an53bN1EoYqVlMwJ507CioGgQyn
         dCW4eA9DAVRYJKJMKNAq3ZnIunv9KrtSEreOAWTXe2CeBNd04pUrFhkKCjVoVgPdZeWA
         GNnFA9FNCJ+bfHqHXSm3dT7F5MhRWJ+qGbQiZcKzS65xKygEvKkGBjZ+V46Mp1touK+Y
         7k9xyC9FxTEknVEqHNNTsHVWTT1CZK1deltTDOxpFEoHf7zOhuAOIuvLGZISbEY13bsV
         ieuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797341311; x=1797946111; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZcF+Tsk4ch+OViUwhKRwGjufyzn34/O6QD13SgDKFHc=;
        b=bxYh5ycYMVXqBMdEi1qZrBlQDwpHfvrf+vE4WFimAw/C2lC5C8liwb9KQAuRb4AfNg
         ClcVVps9hliH0h0742nTAq14ZlMPKH0DgF3IBaGztP6mMWc+m2dOcD0l784i3LLeh4Td
         V4cGid1aF8NkD/R4xrBcXXjfks/jWi5qADShOb/MMhfzG3y0F28AgLYaiDtTzCWHcMwG
         O5ezrO5gPPgncvytrEkNIpF/Zx5VryhmhbGgoCpc9UiGrqqOCQWxmAXGhjTfRmNl14s+
         rd1AONscmGMgDIZV6p3JNJXUxcVsVu0l8+z4x4/TGZ/1SK9qJVi5NQ8chgaq9Qqu2IwI
         +CIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341311; x=1797946111;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZcF+Tsk4ch+OViUwhKRwGjufyzn34/O6QD13SgDKFHc=;
        b=vDJkQGBOJ7KN/6Rb66oZUu30ClsAGXF+42AJgSjcSbjcq3bp2BMG/Hu6vb+KnCV8vv
         H6z+/3sq92WSjctJ3ksGXdcl/JZUutlWnnlt0a/NRBsFLHx5qgV5u6YeTqiGluq5G7cl
         pmC09VWUN8lLsPPQOUvMXXMkF5RG0XDQBrzYy1XaBeUc5IiK7jj+5krzVLm19POPO5NS
         VybKU30hs1RRBCrDhwiZ+ASX6X8cxB7N7D8F9HAW+ytz94R57QJ26mRLBL4sYWQ5Nc82
         BqTM+QZn1bm8qjU+Gd3hst+5VIT4XAXHcsloEY1E4yc1+cnj1izhibrC/2+99Fwyw5ir
         TSng==
X-Forwarded-Encrypted: i=1; AL+hErFTJWdZl6GOidvtIQt8QA6IzN96k8d4LWXP5bV27A/+TSits5iv3MnF8P8vq+12j/R665oOZqtLUQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEDu0OrMZ1nwh4+B9tc0Qvf1+wAn3sYoPfOKd1yW1poOR78Nv1Y
	oZ1NI9ZV9yhzUcHz7IHpZ2df91WoZJCu1xhfjdqv+wPLuE/OOiQ+SHjHjf+D3N7QoExQYdg/uK2
	M6XglK1vYis6hWTE3pN0Ckvl4Z8iy2W8tV3VWlEOHcM7fisbbwzMO
X-Gm-Gg: AZFdTZflG4ymY5TdxuaQtsY+z2JFnX11AT8vOV7Wz0FGhIq5NZVNb1qlBIDlZwl5lj8
	X4fQR40KNhYabEUgUAGxEGa2SJ5ExfXF0vQkzcqNSgw/0W0c+/sP6TR1NyyZLCY8vWtAxmV1Tot
	y0uXEEk6dClq2WG1kRdkmbTFKrZTzlGxXLAPdNKp1p01PsF4nvXywKX6sHILnWcCNZ6CncUxFgx
	3QCTFw/KebZmL7vL+xS9MZVG/6HizXNiHjuyLCKIbws/XkMF4wVs/gNKm8eQjuDb0deLFQ2ysan
	0Qqy5fXvmLwzHJ8stMCu4G+dbfBFatr8Gjvv39nIRy1yp6FQXaz7NKMuC4mNRP/RF7qK7s+2+Hi
	URgzkBdEU4HiQQYRxPCQSk/mTuPcbrYCZRCUSYWvKxybcfOc4ssP1IDHCG0aPDJckukI0bgj7J3
	xYdWFvQ5z6C/0+yA==
X-Received: by 2002:a05:6402:460f:20b0:6ba:b1fd:6e6e with SMTP id
 4fb4d7f45d1cf-6c7fa5c3843mr1289415a12.31.1797341311277; Tue, 15 Dec 2026
 05:28:31 -0800 (PST)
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
 <20261211141119.1442608-16-vincent.guittot@linaro.org> <20261215113227.GK1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215113227.GK1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:28:18 +0100
X-Gm-Features: Aa3M54oVt9fUSOtg3e7hb8QLMzeiVvkikqMslRxYTicz4WfOIlUWsp0WU0_rer4
Message-ID: <CAKfTPtAA=uYfHDGc9PUNWUZ_wVoFA+t56vFG-esdn90EiNOO9Q@mail.gmail.com>
Subject: Re: [PATCH 15/20 v4] sched/fair: Add force push task mechanism for fair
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

On Tue, 15 Dec 2026 at 12:32, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:13PM +0100, Vincent Guittot wrote:
> > When a task is alone on the CPU, it stays on CPU and can't be pushed to
> > a better CPU. In this special case, we use the tick to check and push
> > the running task on a better CPU.
> >
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > ---
> >  kernel/sched/fair.c | 77 +++++++++++++++++++++++++++++++++++++++++++--
> >  1 file changed, 75 insertions(+), 2 deletions(-)
> >
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 312594284855..9599645b8cb5 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -10284,6 +10284,77 @@ static inline void fair_queue_push_tasks(struct rq *rq)
> >       queue_balance_callback(rq, &per_cpu(fair_push_head, rq->cpu), fair_push_tasks);
> >  }
> >
> > +static int active_load_balance_cpu_stop(void *data);
> > +
> > +/*
> > + * See if the alone task running on the CPU should migrate on a better than
> > + * the local one.
> > + */
>
> > +     /*
> > +      * ->active_balance synchronizes accesses to
> > +      * ->active_balance_work.  Once set, it's cleared
> > +      * only after active load balance is finished.
> > +      */
> > +     if (!rq->active_balance) {
> > +             rq->active_balance = 1;
> > +             rq->push_cpu = new_cpu;
> > +     } else {
> > +             return false;
> > +     }
> > +
> > +     preempt_disable();
> > +     rq_unpin_lock(rq, rf);
> > +     raw_spin_rq_unlock(rq);
> > +     stop_one_cpu_nowait(cpu,
> > +                         active_load_balance_cpu_stop, rq,
> > +                         &rq->active_balance_work);
> > +     preempt_enable();
> > +     raw_spin_rq_lock(rq);
> > +     rq_repin_lock(rq, rf);
> > +
> > +     return true;
> > +}
>
> This; you're doing active balance. But we already have active balance.
> Why do it again?

We don't wan to wait for periodic load balance
