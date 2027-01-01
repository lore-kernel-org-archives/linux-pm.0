Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807159;
	b=EX8GZbbx+iXKg7g0qDbU5O5vI4tFM1WAlDjqHECYZ93cdq49wRQVry9bv8EWDB3E0S/0
	 +Rkg5A6sx74R04wOafztKjCmQ6Ys2zLHOhvOdoEHO+F7jCUaKnRVAnIrb3O9nQP6bLzWj
	 EVtnpJ0rkMcPcghD73uFJZMu7/IuW5z3acmwynCNpJ4dBBtvP1zedxSZCFddpxXy3fsNe
	 9iy9BWj3EZWMAsa79IoOxqjmV5i+vt982zE8Qac6hHXO2H9yte4vMxzpbekJ4UsOQiKx5
	 DaniDBfD9zR6iHmlNXz9biLTEOM1U5pclbGE94u4QSjsrlD/2ARfuHlQIWPsc7cVh+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=0ZK+IlszHrzCauCpwLVrzaBF9XV3IHG/vDI787jpPf4=;
	b=vPixEfsML8lG/JYD47HVuva6BHFpcEGRppylL0EpSDqT5Ovb/vkNWPyxq9dvkLBqp2uY
	 f78MXeM+RPU1S+g4P5CN6nHLebw9mxRKYf0oXq46Ud7QiXATF3Kw/ttXjns7QlbQGRsVb
	 LJvrivtjETG1GBTeHlO44Lqg1+yXW5CF8Q8/+Zh8X/ja96zfXatOsyaeLAnt2tF9UWNij
	 3dCEZvskgVdMzoDe9M2G9nk2SgEk54VpHRiYwBP+ETBV4cQfCUtzBF5k2pgEQF76/B3wP
	 UtrKLZ0u9+YoOWQHsD8V/PaalKZyzrr3PZVh4x0jK9DexyHZlVjNMW0m9HyvqP/s06A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LGQ3jSFG;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803D7606A683
	for <linux-pm@vger.kernel.org>; Fri,  1 Jan 2027 12:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 803D7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LGQ3jSFG
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bf39370c4cso4557935e9.2
        for <linux-pm@vger.kernel.org>; Fri, 01 Jan 2027 04:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798807158; x=1799411958; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0ZK+IlszHrzCauCpwLVrzaBF9XV3IHG/vDI787jpPf4=;
        b=LGQ3jSFGMzJTiKrTWZpJI8/nABpQ9pdriRfjSh/P6PVGnm7ESMUKfdyOqS/5muftw7
         uS9dQG4n9V6YvXoBcmvCOW5HHWzUtyN6E93rckerSRJRdcPdMsIoR1nItthMbFgec+PG
         YvLuSC8FMt4LkMh9f670JX0JiWrMeKYGIIbGSk6k+481aE+El+ugM8jM2ohC/mDsK8BP
         n6GqyDBBUDtlfYioFxi9J8WMS55ogiSvhFwzcFS55JW3OwRAKJLk+XKlx0SPAzETe4Rx
         41BK9oOE1RP5IWEQlpJib5OBajqp25nSN3JnvasvCJgrEcLUaU4ySQ/yE3ke8aUvlYFr
         gCbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798807158; x=1799411958;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ZK+IlszHrzCauCpwLVrzaBF9XV3IHG/vDI787jpPf4=;
        b=zBOTX2yflC1IqtXi/HjO/ri3SwQbjtZd1X4yLSPkra8GTS4H3BARxlICewJwdWVLMM
         nGwHwHVNihh5yG77njbmF7GTS4dSZccOXgGR+L3wLNUyV983PxLTQJUDJhO/iFOBACYZ
         xgFAPUh+17eNj96SCcFT1o1SewWeiCSzfNY7pVkq4k943EGZNDgZGwX2ZsaJYMrRFf9j
         Po4RsF8uppFpzwnNDPmOZMmmYzDJBcRodlOlTomoEcnBmAB/wF2Am6SwQ7KTWkNSJEUY
         /jPR4PRbssn8JoXk059GSH90vy75yllZ5M+Th1967KZTBuGCB3i05lubuo5A4J7EkIRq
         nJQQ==
X-Forwarded-Encrypted: i=1; AL+hErE7A2ET1HMJqNz/VawPuA+5oX2cy1BY6KgzlJ9aWx4Z+SWXS8aLEsdHKVziGMCGD/iY0tojUrIRvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uESF61L9wfXFqnX8YfwwBPbRzmNLK+Z1o4icaLC+57AwsLIGBUp
	pbCX5NpT4V4IktdMvI576MtqnJoRQrcDdEMz1T6I61U3X6xVbu0O+Neu
X-Gm-Gg: AZFdTZfOtMp0tp8G4HW1Lhu0YpJzW2PvRa9ai4JMOs1KF1RPGKkq+e1O9sLjA7bnOTw
	Il2NiO8NKc5ZBxsMvioJpnZzsa2WHnLMfImfuQyIdpwDa2rBEtlWMlvwMdZeCR+OQ5xNwHW56Qm
	NDvPo8tbG+ASMNNut4L3GJ5KeYMmMEjnlGKZGJYB3JKcIO/4uVPeFcDHKw4VMB5sCapYEUJYMIT
	pB17aqNw9VsztEZMYMP982xmbZ+evegawVzssNt1TMpbtRn1ko6J0mUP7NXE/oSzP3j+AIstl4V
	YwVbp0rrXPSA5B5zYgxm15fjlqzvgD+4OL51OHNSzrabvBujDx7PiKiHSU9Ty79clTOZhav+Dpa
	/y47X+7gQYsJAn7YBhdY/dRVYKB7pddYnNt2VBiyK2XxsW6ASp4HxVjtpvLtOx0l5KuDHmMYWPt
	X0oX0/F8GKFwcFtYDvpQFGsfsrHI4nJuFxjPo8yzuveVk88mxF2DUgtEyF4K0Aw/nJ3WbWSwRsg
	qzEv6AL8IQQa1+NCjcvWV72w0CGiuRm5Dy8O4jf2BjhqzYUWDo0WpR2gZhlFnglNC94H0r04kpG
	1706r5FEqPwF/iXZcxKQs9Y1Ap8uBEBWK2oGvY+QR5UPOVIbx8vBaQ+ZSnlk65qVZHYC+bbs4no
	=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr370814745e9.1.1798807157646;
        Fri, 01 Jan 2027 04:39:17 -0800 (PST)
Received: from scheduler.schedules ([85.100.64.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb3sm118587545e9.1.2027.01.01.04.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:39:17 -0800 (PST)
Date: Fri, 1 Jan 2027 15:39:13 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>, mingo@redhat.com, 
	peterz@infradead.org, juri.lelli@redhat.com, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, 
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, 
	arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, 
	qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, 
	sshegde@linux.ibm.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
Message-ID: <azeBqIjZb9N1pz8U@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-12-vincent.guittot@linaro.org>
 <20261228110012.7959bf81@pumpkin>
 <azayLaKWcRtLXs_N@scheduler.schedules>
 <20270101101451.7674fc35@pumpkin>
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
In-Reply-To: <20270101101451.7674fc35@pumpkin>

On Fri, Jan 01, 2027 at 10:14:51AM +0000, David Laight wrote:
> On Fri, 1 Jan 2027 00:33:09 +0300
> Kayra Cizmeci <kayracizmeci@gmail.com> wrote:
> 
> > Hello David,
> > 
> > On Mon, Dec 28, 2026 at 11:00:12AM +0000, David Laight wrote:
> > > On Fri, 11 Dec 2026 15:11:09 +0100
> > > Vincent Guittot <vincent.guittot@linaro.org> wrote:
> > >   
> > > > Add a push task mechanism that enables fair scheduler to push runnable
> > > > tasks on a better CPU instead of waiting for a CPU to periodically check
> > > > the system load balance and pull some tasks. Because the Push mechanism
> > > > applies to the task instead of the CPU, it allows us to account for task
> > > > specificities.
> > > > 
> > > > Also EAS relies on wakeup events to efficiently place tasks on the system,
> > > > but there are cases where a task no longer has wakeup events or at too
> > > > low a pace. In such situations, we can take advantage of the task being
> > > > put back in the enqueued list to check if it should be pushed to another
> > > > CPU.
> > > > 
> > > > EAS will be one user but other features like short slice task migration or
> > > > filling idle CPUs can also take advantage of it.  
> > > ...  
> > > > +#define SCHED_NR_PUSH_BREAK 8
> > > > +
> > > > +static void fair_push_tasks(struct rq *rq)
> > > > +{
> > > > +	struct list_head *tasks = &rq->cfs_tasks;
> > > > +	struct sched_entity *se;
> > > > +	struct task_struct *p;  
> > > 
> > > I'm sure you can think of a better variable name than 'p'.  
> > 
> > Nah, I'd say 'p' is alright :-).
> 
> Hmm p for process?

Probably. Although, I can't read what Vincent wanted to mean with that. Maybe he
wanted to say Professional-Ultra-Mega-Multithreadful-Task or
something. Sadly we can't know. I hope he meant the second one tho.
> 
> > >   
> > > > +	int max_loop = min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH_BREAK);  
> > > 
> > > Why min_t()? a plain min() should be fine.
> > > But I'm not even sure h_nr_queued is even a relevant bound.
> > > It seems to be related to the number of items in the rb tree from code like:
> > > 		cfs_rq->h_nr_queued--;
> > > 		if (!curr)
> > > 			__dequeue_entity(cfs_rq, se);
> > > which seems unrelated to the cfs_tasks list the code is processing.  
> > 
> > Right, cfs_tasks is the list of the tasks in the cfs_rq and
> > h_nr_queued is the number of tasks in the cfs_rq. So they *are*
> > related. This is all correct if my brain didn't melt while not reading
> > code for 1.5 weeks tho...
> 
> My brain is hurting from reading this code again.
> 

:-(.

> cfs_rq->nr_queued counts items linked on cfs_tasks through group_node
> by account_entity_{en|de}dueue()
> But includes non-tasks so can be high.
> 
> cfs_rq->h_nr_queued counts items added to a rb list by
> __{en|de}dequeue_entity()
> Again the counting doesn't exactly match the number of
> items in the rb tree.

I mixed up __dequeue_task() and __dequeue_entity() while writing this.
Ugh.

Look at __dequeue_task() (Series Applied):

	dequeue_hierarchy(p, flags);
	account_task_dequeue(rq, p);

account_task_dequeue() removes the task from cfs_tasks list. While
dequeue_hierarchy() just goes around p's parents and lets them know
that p is gone by decreasing some really complicated counters one of
them being h_nr_queued.

So h_nr_queued stays equal with the number of tasks in the cfs_tasks list.
The same thing happens on the enqueue side too.

> 
> > > I guess the intent is to avoid processing a task twice.
> > > 
> > >   
> > > > +
> > > > +	while (!list_empty(tasks)) {  
> > > 
> > > This entire function seems to rely on the list being locked.
> > > Since no one else can change the list isn't it enough to only do
> > > this check once outside the loop?  
> > 
> > Hmm. Well look here, fair_push_task():
> > 
> > 	deactivate_task(rq, next_task, 0);
> > 	set_task_cpu(next_task, new_cpu);
> > 	raw_spin_rq_unlock(rq);
> > 
> > 
> > We unlock the lock first before taking the other rq's lock below.
> > So in that period another CPU could get the rq's lock that we just
> > unlocked and could remove another task from the list. It can't remove
> > the task we are looking at tho.
> > 
> > So AFAICT someone else could change the list, no?
> 
> Unlocking way down the call stack is a recipe for disaster :-)
> 

Well IDK about any of that. I don't have a brain big enough...


Cheers,

Kayra
