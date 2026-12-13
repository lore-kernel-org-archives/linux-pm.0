Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177944;
	b=lXW7MPoNJcFXAgJf8JF+miecSBgMKSn7q78Q2N3aRIVB087MPl+/rZBeMUb+s6J7S5XJ
	 1OMBiiVNdOKw6JVpYpJaiC2bcCG4JN3rexbmko0LmwrFc8f/uQGElAp4NrsmfbmlrX3tw
	 Gb6PauBArqsPG978Hq+2oQa9/scXjSC25f6hjvSFD2bhU2R4EOw2+mu9/UNNFyMVH41OD
	 6yVw1i/1bYqRHL+kSQS8S6AV69/jifLe1/v9uWY23sG/WW+pv+I+6iUhTL7eNQlAZcPHz
	 tw3K9YcckK4vn4TZyK3VNjxcNPlHe0tVfdbOUhHOVbFt9QKC8QfzYS0Ye51fU9veCtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YYwXqmpj84/B8IkFyVLTVe14s4gvg90Ivmuzuu/M40Y=;
	b=iatmP0DoOiVxiFKjdcEcfP76A99x9umTmT63hhBh5CB6UzZcnB4LHiMwguWamhaTAm3H
	 XRJFQhHM89RJl7Ba2kV5zqQxVuTMTh6t9p7yPmrWGqhO94WAgVk6TYtAbl1kkj1mG6c5T
	 n3YD+jYuJTQsG+JtSW7OzCwlRGQ2RGsA1KSIj7rJZaUo1gabNq1aUcHsTDaQjZ6QV1293
	 LYiJ5I1XQ67xQF4KX8/buxecmcAEeS5QZI89Sa5A2GD323IdLn2JsWOovlGHoLL3CWZcx
	 9E7k5Do8GlVJOOWtomC1To6h8oVlv4QASKpf9EejbanxkqfZn4/MAUfA84tPaxnQb2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b016N//1";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536AE606A31D
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 16:05:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 536AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b016N//1
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a3ac4ac65bso274386f8f.2
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 08:05:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177942; x=1797782742; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YYwXqmpj84/B8IkFyVLTVe14s4gvg90Ivmuzuu/M40Y=;
        b=b016N//1+ZpgL1kQYBxvVlbZEm5uOIJKoI0elQefLv31wZt1OeFkrWcPdNLSxaQRhT
         4QosZJSH//Z2q/qoszhiK3CkrN34iVfAxRCVsxTg0Trk+kkHAF/em7MY8hxPWKDcuPQ2
         iccSz6paFHOuwRmyKusSv9jwmP5Nc0lUgpVMx+7ytUDAacKI6j2WfJxxPD2DCGbNjOD9
         L2mf1CaDCpNFpqqcIA7+NPfZoj4Fk7Q+6Uu0QCbfJabinQPoybdGMH88tIreUoaL4luG
         CIHbl/GNbgdEouIwEMIhTUy5dxJgLMLkAHLbSlULoT7UmVC5l4Nd+WMzAdvNwVKCsHir
         EQBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177942; x=1797782742;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YYwXqmpj84/B8IkFyVLTVe14s4gvg90Ivmuzuu/M40Y=;
        b=tpmFlW0CvsXdN4EUiy5c/0FViU7gRTZ9dCuXsdfHQ7ovtlumK3+oo8xt0iuf43z6v3
         K5l7DU5Bgpv6b9ovkaUEhKzrdIxrgo9jKiD0gbIZaOP9YT7LzEYwBvJOISoGOWST2Hhj
         VeeL91mGcBcccfwdR61isiBP766zCtEzvQYgmFdYE6IkuXmGAvGTwzh8YxeM9kM9krcl
         WAu2gsB+B0bfEg2j7x/7x2DOSHz1WfmBVOE9VgjPOx0umUbkr6FM2onkxlirKcVGa4ZT
         nEdCURluSWsXOs9Cep/9gaDUFpbvtc4KpUsRjOljw0DiCwfSL288WoeCHloWpR2BJwc2
         Tf3g==
X-Forwarded-Encrypted: i=1; AL+hErEtSJoCGDW/4zsyrgoRWaPkh1Yfw1GjRyLv4OShwEvkHyCHZcSAKKwmsu+JqkE4FMHdTgCi1RqKPA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGUviBt9rDAQAmBHMar9HKSTpb1QzP7dmjy88fkqf73Q73VhNBh
	P/3x+3mWSxtS5huECW8/QPpDYYWpZFannHDe34AKEIkRvV+ue9HgWuGn
X-Gm-Gg: AZFdTZdIQe8YQpYATqRndVkRh4BCA/E6IDRhsgu3tUVlDkh9ZCpPJCwpRgMkHo4kdrY
	6ZAHAaE/x7lADRtEqJGbFdJLazVUYHfX+bS65HHNQ3g2pkRPoyi/WyS+FjpHQrmXxANEA3p5IbE
	BxRPkzOgOOeP3uYvSgSSeaVgIn7SUTeOO11uKAcCIk0VpoicbW5juI/znRL4TMht4zCnjbo15jk
	lUCPQF4190syoJ5jh02GZRvT9wVAqBKv4RBGIagqasVjVgONbKW4x3jpRDtN9Z8XqGokGzL8AgE
	syTPuPAvjEXI1dr+zRvVWjn1s7j8I/NDdpxXstXtNg014MCfL+NpsoO5clBGKEmsyYOJRpmrAt/
	VSqFuAEwPhan1N4GvHjifr5GrRCu05K6BJeJiYVDTEcG4UdpBwZtkLpEAfr6yrPjY7lJ7R0odie
	9HP+WIr3OEaawwSghtDTRH+GIT9yq73QRm/2wFvm92HxDs18YKwKGH+7/etTJLnoZETqqIKmD1D
	aetQ+AbnbZEOQKZIj2EBR9SPv9Unh97Dy5imYX2APoDID6715v/BjUP1MPLl+1TKgQajfk2RJLu
	T+GcPj0fSkzfBlvn6PGc5qc7OSGpp5ebKK+2IBWZXnt+MfEI3bwbfQCtvzNUMnsUEkpoRWr5km7
	b5w==
X-Received: by 2002:a05:6000:24c8:b0:4e0:37ef:334a with SMTP id ffacd0b85a97d-4e3e30bff91mr14871947f8f.3.1797177941492;
        Sun, 13 Dec 2026 08:05:41 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d64600dsm5119678f8f.56.2026.12.13.08.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:05:41 -0800 (PST)
Date: Sun, 13 Dec 2026 19:05:36 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, 
	lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, 
	elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 01/20 v4] sched/fair: Always clear se->exec_start when
 migrated
Message-ID: <ax66W5CFWDkNcVSA@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-2-vincent.guittot@linaro.org>
 <ax1iOMho4R5xnBeW@scheduler.schedules>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ax1iOMho4R5xnBeW@scheduler.schedules>

On Sat, Dec 12, 2026 at 06:22:22PM +0300, Kayra Cizmeci wrote:
> Hi Vincent,
> 
> On Fri, Dec 11, 2026 at 03:10:59PM +0100, Vincent Guittot wrote:
> > Make sure that se->exec_start is always cleared when task migrates even
> > when migrating on a throttled cfs.
> > 
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> 
> 
> Well this needs a Fixes tag, no?
> 
> I already told this at the old version, here:
> https://lore.kernel.org/all/awAajVOu5t80Z0QM@scheduler.schedules/
> 
> 
> > ---
> >  kernel/sched/fair.c | 8 ++++----
> >  1 file changed, 4 insertions(+), 4 deletions(-)
> > 
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index ea90e0c3d0ce..f36aa3f31ddf 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -6589,10 +6589,6 @@ enqueue_entity(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
> >  
> >  	account_entity_enqueue(cfs_rq, se);
> >  
> > -	/* Entity has migrated, no longer consider this task hot */
> > -	if (flags & ENQUEUE_MIGRATED)
> > -		se->exec_start = 0;
> > -
> >  	check_schedstat_required();
> >  	update_stats_enqueue_fair(cfs_rq, se, flags);
> >  	se->on_rq = 1;
> > @@ -8248,6 +8244,10 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> >  	unsigned long weight;
> >  	bool curr;
> >  
> > +	/* Always clear exec_start when task migrated even for throttled one */
> > +	if (flags & ENQUEUE_MIGRATED)
> > +		se->exec_start = 0;
> > +
> >  	if (task_is_throttled(p) && enqueue_throttled_task(p))
> >  		return;
> >  
> > -- 
> > 2.53.0
> > 
> 
> Yeah. Well something like this happens:
> 
> We have TA on CPU0 that is restricted to only CPU0 and CPU1. And we have
> TB in CPU1. They are in the same cgroup.
> 
> Both TA and TB get throttled and then we pin TA to CPU1. So now TA is
> throtteld, and it's going to CPU1 which is again, throttled for it's
> cgroup.
> 
> So we enter the fast path in enqueue_task_fair() and leave without
> resetting exec_start.
> 
> So later when TA gets unthrottled and unpinned we have a window. From
> the point that it got unthrottled to the point that it gets picked again
> and works.
> 
> And if in that window, we try to migrate TA task_hot() could read the
> old and wrong exec_start for TA, resulting in bad 'n wrong results for
> it.
> 
> I was normally going to test this, but I have a fever. So, I'll just
> trust my reading skills. And test later if I can...
> 
> Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> 
> 


Yeah well, my fever finally went down today. So
I ran the tests for the above scenario. To make it happen more often,
I changed TB's class to RT after TA moves to its CPU.
So that TA doesn't work. And exec_start stays untouched 
*most* of the time.

I added 2 traces. One of them to the end of task_hot() and the other
one in the early return at enqueue_task_fair().

So. In my base TA's exec_start never got reset or overwritten. To the point
from enqueue_task_fair() to task_hot()'s end. In any of my runs.

While with the patch, well. It got reset.


Tested-by: Kayra Cizmeci <kayracizmeci@gmail.com>


Thanks,

Kayra
