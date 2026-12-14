Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259473;
	b=4j0osyHswyWva/c0aOM3jadnkP46YLjzn0jyZhUBkZspVcaE2e/VFi711vBHKv00cxxy
	 TobfnFIPyOrlw/zg3DIeRBiSKvHJbIbHVfR0X4fjFDhqXPgCHl8spkuUzYCScb9o7MvTq
	 vhj3P0opz6lhRA1PQ0yC3ojYM0ytHBGyBQfOH1UjddcTyD5toX31wZJ+Tc97SQVknH4c3
	 4FUSLDZ19ze+iPwrM/0HT2Iqj1IjOEu4fUqm0FoFJWN48zdrzyzuPH4hAgq9WnFg45eU9
	 AsM1e0sxiIURXsj0z7PzbOM3KzQwAxbUjK5L2DXNi6q7sKgsZXSx0D4glVPHUld8dLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FQwJFCHykX5i1mt+zkYfj14+GlD6ZsD3M/36/G46Veo=;
	b=m3mxyrIUF97b9YThAOUOtT2NqRqe6GTgUj/7mM+FAaSk8qBRE5iaEbMBTuSKKBo9LXhJ
	 gYko+BFsltrTIw+gzJ1owx/LIUOkzJqWd/E6FUZ3LtF4mu0qv5TkS354JMyOMdEg5kEvn
	 Gz1fq/HU7nT1t1gYt7pprsIEThFbLCk2LxZHJad8yt7Iz5E3TdkwyBe7dZ4txKx2OPA0O
	 /1Tq4BCCy018aIE1kZ4EvQqTfbgBxDch1ZSa2iVNUFsvuxCQKg9YJzfxdxBO9cR7H0g3r
	 /r5lNV18g68CdZ3+ewdupgFJvolxkFtIV6fpqD7AflGF5fBeWxsPllpGSW+lLv2OAdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OzpnDfpd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14088606A334
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 14:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14088606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OzpnDfpd
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso3912211a12.3
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 06:44:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259471; cv=none;
        d=google.com; s=arc-20260327;
        b=kkZxK/UEUx3yAo1SayZI98io98bSm0x6p9lrjhknu2K/mlCJ5b09K/9A9E38iiU+ea
         tA9Gd8WYK6uxaEfE4E1sk+HYoYDMbP/gFnzkmvmcnn8OP6h+ukx9V34L1DfzmldIvKlU
         PaOHy9Ih2wEw9FXxBdv1PiZGD+2sgZuML8+NrgwDWOCO3qu2yCaWXZZK5/ujUzbYzBjj
         10Af6tOziZoKAKgAKXVsgM5W/4TXuK+WDGM+yW2RQmHr/00Pq8lHx0CyxSxQIGtxbGwg
         vVyYrMLpwr/cv8oLoeSAvdC52TdLk8L+36ILV27WYFTRb6uAqzPow5AeO45KxD4oYmGr
         YEdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FQwJFCHykX5i1mt+zkYfj14+GlD6ZsD3M/36/G46Veo=;
        fh=ifS4+iiN2qQAE6/VGoLj+tFbosxvR324e4tgYLN5jPs=;
        b=gAvIqPnv9QGYFe6+cSYnB/i3psyoxaHCJeRtJOhnYdsy2JRmPWI499XdYx21UF/ai4
         hJVVspwT/s6RKkwU7/P5VvpWxx7j4/DDgaaxvfgnvFLyxBDWX9YKLRwXLM8dqnGGIZPk
         DUgmYIXueMNc1jvevPXiaZ5HEgoB+DA8WQvc1IP8mco1lZiAWjiLL4eHx1c4HA3r0bL+
         6uWShv9ODwGc5P9isZdTZYb8AlU7yjjFI1wQUnL7LnBRMxYe87oXpJwOQqFzeDqx049A
         UoTZn1o6E2di+EVksoibGVSrN3vBSuFC/b/cXPPfedBn6dY0ezPZi4oeRwKrxETovjrV
         Q0rA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797259471; x=1797864271; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQwJFCHykX5i1mt+zkYfj14+GlD6ZsD3M/36/G46Veo=;
        b=OzpnDfpd2k3GR+pydIaps+EuhvMhrtjmyh2ervr2nCfSiCbIeKbyGNEiu3a6nX8oi1
         p9bxrayTbJlPqV2Pil+CmMd4+VyDSzHV4iRKyAHz9UQ+wFQHYsWXn1D7CUNbhcBd5Yn+
         FEDgakLjGjk8RQKWQvicYHgGaKBJLJEgU3FVBhOCzkPdckml8Kf09764GsZH31VJYLh9
         x1jNfGMOt12TcFkMZ+OiLilZ1ES2HqIfLbCW2PCNtoHBfrCb1ypvf/NMNzLFR86Vl7yo
         XE6Y9U5xGCh10XPTljV3Ov2Y2ZXtF8g/ItxMBZyXMw9K6jvJyHZacpSkP2eYcbRRZSnl
         MfVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259471; x=1797864271;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FQwJFCHykX5i1mt+zkYfj14+GlD6ZsD3M/36/G46Veo=;
        b=mDxGnYYeg9I7dL5Cwnlxps5jsK4UslVGuD4qVowEYRjLCpVehUDMg+kHbKE3hdckrA
         +Dg6WZdSEGz2AJGayVbJCjPBDn7l72C91i2ThMiwDMO7+5gLH5Kt/gUBJ8PyTfWvZNkE
         lWVq+jcvrLgn2z7sDUisHBFqb64KBHZBxvg020OQR7p7jNRPq0oKlNl6fvYXmU3vTTJN
         NdnEeRpmhk/2o8wjlUAKkammGdLolwuSuUQjaix/5Tu6dMWj0jv1z+8Rgf1AZu4iz4Hl
         NJmf+4p0qZUuPhkTNXlq4SymTQcjjDzesdFSw9XAoo52zJRtzc3lrSiwqChJE1YznZng
         Uapg==
X-Forwarded-Encrypted: i=1; AL+hErFLFknD5aWKRU5YSueWAD0w35kuB0sWKc7Q+vZsVEggANOcW3gIXK7RLQqNSsuLuTbwJ6o4/TWaMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFlj3MTlmwGaH4Xhq1er/S5xbh4iS0fEpAPKsVhGzWiNwzlFPbN
	iGQ/Rg7Z8gCWA2lSHVpQsPIytq5KdclTOmsRrWNXV2MVo1OvXi/qaDeAbJuldG6LgDo4WPwZaCp
	CBUtdNfckWA5tQaU20xVuDEM9StO1xhwbDzEx+rBtQw==
X-Gm-Gg: AZFdTZf2tNJ2Hnp2IQAsCJ8hNFRzWcOHLlBtiYFFeY1VpqMQKvwHOffVZdj7oP/Ab4H
	33+k1NXm7/iskK4zHlOULIkgipJBoAKU4OSbbL3AS/b6mWVG+EeROOPDVWKLC3m7YMNVy2DXTpK
	eWIv798OT81oQDdr73JmqPVImFXMS9COQ3XUSKGZ6i6MMBoQTGVxf3ceqVwwAteYiwLIs5KdHC0
	7FCYe5UyAjp92rFq9k+y9cKmT/Z0+IlByLSVSP3ZM2Epl9zEfjMRs3JebD+l7l5HB7XuubXjH4Q
	r7vge21w0HqdVizHyKkQyPbvSOkaGovBI19wQgqKUi2cpKpQqcjGkIh3MDiFQsaS10N5t/nlUdh
	380//qBRID6L6MNJDFZ6tDPvVXr6hg4ph/H9QtmIO9rDEBoCsUK1KEmdMJCXYHcLNLkQkjlEg/M
	6/sXxyiI7NX9iXC28=
X-Received: by 2002:a05:6402:a6c4:20b0:6bc:ba10:5130 with SMTP id
 4fb4d7f45d1cf-6c36d401179mr2532642a12.39.1797259471476; Mon, 14 Dec 2026
 06:44:31 -0800 (PST)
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
 <20261211141119.1442608-2-vincent.guittot@linaro.org> <ax1iOMho4R5xnBeW@scheduler.schedules>
 <ax66W5CFWDkNcVSA@scheduler.schedules>
In-Reply-To: <ax66W5CFWDkNcVSA@scheduler.schedules>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 15:44:18 +0100
X-Gm-Features: Aa3M54o-slcGhgrNywKgOMbcrv4ZkV4Bcymt8LYDZMe545DeX9PBuG1Vk36e9Pc
Message-ID: <CAKfTPtACNNpmqH0fyJ-rC7Hqk1QqqhDOUWNRdWfX5e3-b=TfSg@mail.gmail.com>
Subject: Re: [PATCH 01/20 v4] sched/fair: Always clear se->exec_start when migrated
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

On Sun, 13 Dec 2026 at 17:05, Kayra Cizmeci <kayracizmeci@gmail.com> wrote:
>
> On Sat, Dec 12, 2026 at 06:22:22PM +0300, Kayra Cizmeci wrote:
> > Hi Vincent,
> >
> > On Fri, Dec 11, 2026 at 03:10:59PM +0100, Vincent Guittot wrote:
> > > Make sure that se->exec_start is always cleared when task migrates even
> > > when migrating on a throttled cfs.
> > >
> > > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> >
> >
> > Well this needs a Fixes tag, no?
> >
> > I already told this at the old version, here:
> > https://lore.kernel.org/all/awAajVOu5t80Z0QM@scheduler.schedules/
> >
> >
> > > ---
> > >  kernel/sched/fair.c | 8 ++++----
> > >  1 file changed, 4 insertions(+), 4 deletions(-)
> > >
> > > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > > index ea90e0c3d0ce..f36aa3f31ddf 100644
> > > --- a/kernel/sched/fair.c
> > > +++ b/kernel/sched/fair.c
> > > @@ -6589,10 +6589,6 @@ enqueue_entity(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
> > >
> > >     account_entity_enqueue(cfs_rq, se);
> > >
> > > -   /* Entity has migrated, no longer consider this task hot */
> > > -   if (flags & ENQUEUE_MIGRATED)
> > > -           se->exec_start = 0;
> > > -
> > >     check_schedstat_required();
> > >     update_stats_enqueue_fair(cfs_rq, se, flags);
> > >     se->on_rq = 1;
> > > @@ -8248,6 +8244,10 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> > >     unsigned long weight;
> > >     bool curr;
> > >
> > > +   /* Always clear exec_start when task migrated even for throttled one */
> > > +   if (flags & ENQUEUE_MIGRATED)
> > > +           se->exec_start = 0;
> > > +
> > >     if (task_is_throttled(p) && enqueue_throttled_task(p))
> > >             return;
> > >
> > > --
> > > 2.53.0
> > >
> >
> > Yeah. Well something like this happens:
> >
> > We have TA on CPU0 that is restricted to only CPU0 and CPU1. And we have
> > TB in CPU1. They are in the same cgroup.
> >
> > Both TA and TB get throttled and then we pin TA to CPU1. So now TA is
> > throtteld, and it's going to CPU1 which is again, throttled for it's
> > cgroup.
> >
> > So we enter the fast path in enqueue_task_fair() and leave without
> > resetting exec_start.
> >
> > So later when TA gets unthrottled and unpinned we have a window. From
> > the point that it got unthrottled to the point that it gets picked again
> > and works.
> >
> > And if in that window, we try to migrate TA task_hot() could read the
> > old and wrong exec_start for TA, resulting in bad 'n wrong results for
> > it.
> >
> > I was normally going to test this, but I have a fever. So, I'll just
> > trust my reading skills. And test later if I can...
> >
> > Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> >
> >
>
>
> Yeah well, my fever finally went down today. So
> I ran the tests for the above scenario. To make it happen more often,
> I changed TB's class to RT after TA moves to its CPU.
> So that TA doesn't work. And exec_start stays untouched
> *most* of the time.
>
> I added 2 traces. One of them to the end of task_hot() and the other
> one in the early return at enqueue_task_fair().
>
> So. In my base TA's exec_start never got reset or overwritten. To the point
> from enqueue_task_fair() to task_hot()'s end. In any of my runs.
>
> While with the patch, well. It got reset.
>
>
> Tested-by: Kayra Cizmeci <kayracizmeci@gmail.com>

Thanks for the test

>
>
> Thanks,
>
> Kayra
