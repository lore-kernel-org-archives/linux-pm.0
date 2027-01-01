Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798495;
	b=Yx6QrKFOtxCn/j/e2IBvFzNpzZjxGPQn5nj2XPJAT/mirtcYOyGW6eY7/FBx9ThC1hhq
	 ozZwi1dJ+j5lE1+gCLnAsXwga6G3eEdPTGO6Yw60Q6109e3g4WRBTqadN2DR6LhXcTfTU
	 fyVyByqz4AHoJkZRYuTsF4Y7Oj059FTcydKhnMlb2JS2DoN/XqWHqnYd4dObzdrpEBTwe
	 F2qBb0V2u9bKaCieEWf83Dvi0y8N5G5HQqhMD/ptKBt/hNSAT/f16mZtMQjju12U2U8Nu
	 w+C2IZbW/VhB5sTxXgeKxVdjA+y9hfPJ4oTYyLd6V8C4GM4Js0emhKkkyEWdFq7kF3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=buqZt/nodEHrgRPB14rr8ilquFbRgdtNjvrE6oYAM8g=;
	b=CuPsVUGyZyQBJWB53dE8BXDSkvWn3n0D6BwZT/jcBQk518OleIAI/t6Wf3cm8Ev9aBUU
	 CNYyaFIsaVzjBzQVXI1FxUZI8zkAzynl/+7xLtu7R/6TwSRyGbi6tmmHt+FDLtTJpQijm
	 3TWXg3uk3yQdbspDF94GBA18EWA0i3bvqt3O0kv3wHW1GPj2ZZxnAY2ZWPfpxhZDzUEoR
	 8w48qO9E5tEqUY8bYwBPKELe5TiOxvwshXW7Q9pXwjwNSt5DCNmN7MAmldrDeGH41hrAG
	 DTiop2CwC44t2YSlUPMiP5ulrEpHDUebajKwP5XFVGK6s8e/rGsK2zOjCXfEmvLlksw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSxZVedn;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F78606A686
	for <linux-pm@vger.kernel.org>; Fri,  1 Jan 2027 10:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F78606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSxZVedn
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efdb556955so4356780f8f.3
        for <linux-pm@vger.kernel.org>; Fri, 01 Jan 2027 02:14:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798798493; x=1799403293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=buqZt/nodEHrgRPB14rr8ilquFbRgdtNjvrE6oYAM8g=;
        b=GSxZVednWIDle5xuht+ACVUlFZlrFM/R0Lk17NOFAAxHT3MAhzmyLB1NtO2dauY2WR
         CZC/F8sBSJFUdUaNHNO+90CvIN9AFrY5Mdv00SsS5ZeVxJUrwVwhdqHF2P1scKSG3Zg/
         /9xQ0Yn/5o9q/R4Urg4sGhei9zduzxrkk3zEKw8y3tskMANTrUREWnbh3KZh6tUtbXYv
         DLxMbzbLCOjfW/PrxCiMvyMJJ8Li3cK8sWFl1nu7J1d1Y00UKGM0C5883qRQ+fadWPoI
         iKtuSAWAqXOdFagX6bbwEGqQiSI6k7PEuoriE09HJw6k6/iZbMscpyH2ebQjaMqB4N5p
         7gbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798798493; x=1799403293;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=buqZt/nodEHrgRPB14rr8ilquFbRgdtNjvrE6oYAM8g=;
        b=mb/dFVOPSDTS+IyB0S/QcJ6DY9YKQN0/1TJD6RsLOJEhBeYABQKZ02oj20f1kBH22D
         Xvqnm7Veltv6dQcQGyhzhqyurhOFJ5LCMDczZZamvzxRIMGTrcTUoVGUq+poqCdtQz8h
         5ja9xXQeihpwWnuWik7CNUqcCTUfkoprQN7SeT1Sd+ZUYfPVZ0GtaXnIOgo4UiHpb9Tt
         IEYcvM0dKbL5OLBobj+pexbXuaLDTVwSzMnzHNZOjM5DOzAESAF21BQ3ikigudZ1GqrW
         LAF7lvkMRJ1K16oPxMaePE0z7LnIwZIVpCW+24EIbTvzn+dK5prbIQvQrue5Ycgkkxg+
         envw==
X-Forwarded-Encrypted: i=1; AL+hErFQdQmvNqnqX0r0cG8DEEwdGatCMXC2hCGZ3jZbLShLojGbY7wYJl+Dk4J/EZ++ho0djuZUbFHnyg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4rKMKayAF8GQjgFs85uqGVkdHRVb1vNCr0esT9uMpAtQlvU7Q
	/FXBWW3GKwcXfwduXomc52YhCQ/d/nQypoYWYqVSmVxWgbyMduNInjae
X-Gm-Gg: AZFdTZcxGur4+Di3FNFfhI75ExAjd0wC5TH50y9X7qMi0BkpdOiqrcSshz48s/P+r4O
	W9bM3j0Je43MtrYc4JJad0LlIIn0/7ESLVCp+HcGgLeyjfYp8ncDPyLmhEVmCCX5ydIiuaOYlpW
	VV+ZlVxhHFl/y05CO7K2ISEz3HCJFCA2XZ/Iu2854u9ik05kHkROUIh+eoSboePrIDUob98OJm3
	s4aZW8ohb3xf0erVn/qJzBwZlYC6f7INWob9IAaCj7/tCM5tLY5EGDuPD+y5FNrvbIfY+6hcs2c
	4KP/7dcPDJ27zEFEZuUJ2FWfOM0qRtEP7/ouqGQhObEi+EqzSBD2z9LeAkJuw3K2yZZtK8/Bfzw
	WQrCTXa6WIIlwLeCdUXeZMJjtB5Sd7hEqctgmVhW325qJXvdoO5fpU6O0G1I1CoMBabeIKu9ZNU
	ZwNS8ppYNI8c6XD8+v8NFEBYYlYJQZrcn8Ed573Vhe2ezJRggFngiqq87qrofwq6YNGUTplU2nM
	aZaFZDvMjsPowSyYWCd2VMQmQqObiqC057HTbxC/6OKFqUW4sS/Wb7wa5ZcmaFd/aAPzMQojzX5
	tTIroj0HKbxOhf6MXnqGJkqpfmBkg4QkrDoCWdRp/97r8lakzgr01ayo/6fnF41FkCTXSo0xBS4
	t5+kw9OVjkHAsox1a3qCkyYqcGNZuHA0=
X-Received: by 2002:a05:6000:2dc6:b0:4f1:6f75:1490 with SMTP id ffacd0b85a97d-4f16f75269cmr20459968f8f.28.1798798493116;
        Fri, 01 Jan 2027 02:14:53 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm60917276f8f.51.2027.01.01.02.14.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:14:52 -0800 (PST)
Date: Fri, 1 Jan 2027 10:14:51 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Kayra Cizmeci <kayracizmeci@gmail.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com,
 peterz@infradead.org, juri.lelli@redhat.com, dietmar.eggemann@arm.com,
 rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
 vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org,
 lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org,
 tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com,
 sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com,
 pierre.gondois@arm.com, sshegde@linux.ibm.com, tim.c.chen@linux.intel.com,
 elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
Message-ID: <20270101101451.7674fc35@pumpkin>
In-Reply-To: <azayLaKWcRtLXs_N@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
	<20261211141119.1442608-12-vincent.guittot@linaro.org>
	<20261228110012.7959bf81@pumpkin>
	<azayLaKWcRtLXs_N@scheduler.schedules>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 1 Jan 2027 00:33:09 +0300
Kayra Cizmeci <kayracizmeci@gmail.com> wrote:

> Hello David,
> 
> On Mon, Dec 28, 2026 at 11:00:12AM +0000, David Laight wrote:
> > On Fri, 11 Dec 2026 15:11:09 +0100
> > Vincent Guittot <vincent.guittot@linaro.org> wrote:
> >   
> > > Add a push task mechanism that enables fair scheduler to push runnable
> > > tasks on a better CPU instead of waiting for a CPU to periodically check
> > > the system load balance and pull some tasks. Because the Push mechanism
> > > applies to the task instead of the CPU, it allows us to account for task
> > > specificities.
> > > 
> > > Also EAS relies on wakeup events to efficiently place tasks on the system,
> > > but there are cases where a task no longer has wakeup events or at too
> > > low a pace. In such situations, we can take advantage of the task being
> > > put back in the enqueued list to check if it should be pushed to another
> > > CPU.
> > > 
> > > EAS will be one user but other features like short slice task migration or
> > > filling idle CPUs can also take advantage of it.  
> > ...  
> > > +#define SCHED_NR_PUSH_BREAK 8
> > > +
> > > +static void fair_push_tasks(struct rq *rq)
> > > +{
> > > +	struct list_head *tasks = &rq->cfs_tasks;
> > > +	struct sched_entity *se;
> > > +	struct task_struct *p;  
> > 
> > I'm sure you can think of a better variable name than 'p'.  
> 
> Nah, I'd say 'p' is alright :-).

Hmm p for process?

> >   
> > > +	int max_loop = min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH_BREAK);  
> > 
> > Why min_t()? a plain min() should be fine.
> > But I'm not even sure h_nr_queued is even a relevant bound.
> > It seems to be related to the number of items in the rb tree from code like:
> > 		cfs_rq->h_nr_queued--;
> > 		if (!curr)
> > 			__dequeue_entity(cfs_rq, se);
> > which seems unrelated to the cfs_tasks list the code is processing.  
> 
> Right, cfs_tasks is the list of the tasks in the cfs_rq and
> h_nr_queued is the number of tasks in the cfs_rq. So they *are*
> related. This is all correct if my brain didn't melt while not reading
> code for 1.5 weeks tho...

My brain is hurting from reading this code again.

cfs_rq->nr_queued counts items linked on cfs_tasks through group_node
by account_entity_{en|de}dueue()
But includes non-tasks so can be high.

cfs_rq->h_nr_queued counts items added to a rb list by
__{en|de}dequeue_entity()
Again the counting doesn't exactly match the number of
items in the rb tree. 

> > I guess the intent is to avoid processing a task twice.
> > 
> >   
> > > +
> > > +	while (!list_empty(tasks)) {  
> > 
> > This entire function seems to rely on the list being locked.
> > Since no one else can change the list isn't it enough to only do
> > this check once outside the loop?  
> 
> Hmm. Well look here, fair_push_task():
> 
> 	deactivate_task(rq, next_task, 0);
> 	set_task_cpu(next_task, new_cpu);
> 	raw_spin_rq_unlock(rq);
> 
> 
> We unlock the lock first before taking the other rq's lock below.
> So in that period another CPU could get the rq's lock that we just
> unlocked and could remove another task from the list. It can't remove
> the task we are looking at tho.
> 
> So AFAICT someone else could change the list, no?

Unlocking way down the call stack is a recipe for disaster :-)

David

> 
> [snip..]
> 
> Happy new year everyone. I entered the new year while reviewing
> so it's an honour.
> 
> 
> Cheers,
> 
> Kayra

