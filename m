Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282051;
	b=CTCyQgKYBMkYBFh2x66PpUvwIvqxvj9wD7EVbgulKuD9r+SbxglL0frYEfD/An0T9S+0
	 1c82ecnKaoo8t9jmGiO6BwpctHscXolCY8WuQLsWvww4wN1xMZtFwj21pLVywWrj8asRv
	 jSoPVm4WxsSa4d1UTepRFR6RF3zgfBY0v3QvTqZcTfZKi4ANafmSwfdxp42Fs3gT4cA63
	 Zm5I+nPWR3qsZQIwfhXBBGtveReeWvX5EMY6o1CDez5VPGhiA3MUAi3tMAiQhPdXdRkaI
	 R3zK9kSG0UkWVPc/tlRI9AZrh/TveUD+p+PWJ7/k1tmeLfp7j8bGkAZD6CvmysK9HDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=VlyihQVBrNQpKdWMe3W5UQZbnHNavMognqKCMzyzcZQ=;
	b=qiDtDdOyZx0fsgAGALIhT9a/P7mra7dhU+2tjAk4mPXLXOLbUaxFFLm1rU4gCZC9L86s
	 Z6rg6U1d0AU6lLgzRSJ6WoQ8SEPH+WyUP1Lsm627MsgsDy59MLQHPn3B/GG5RWgEkQZ6b
	 TDq49obWuAf+YarRV40Y1fOuS3DK49XpMNTh2nEJVRyARa5Qz8nDAzlErSgQQj0DC43ea
	 nHbjKaINDuUtfmmwa2qx4KWzBVb/OUOZiQT0XnUwjjxAhU/uuHm2RTKj30TLdBqMD7CXn
	 rQZvBjNHnVmKYs27jxnb+DmHcPQbiiVktcK/2epFf6mUpEqEaWoYRR/UrtipK/+dgPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JiUx9q0A;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E38B606A680
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 21:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E38B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JiUx9q0A
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd87fca09dso111205e9.0
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 13:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797282049; x=1797886849; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VlyihQVBrNQpKdWMe3W5UQZbnHNavMognqKCMzyzcZQ=;
        b=JiUx9q0AwbPl7pvkyD9x3gJT6Gt1oF3ASKqZGcZd8lXJlCQFkOZfQvDturqfRVLpCz
         UdjmYbqp5u4GxJlSfQ+0pjiTezC3UAextlXjvqzXCYiFMW7vdqJ1B7id+1Ah/V+Dzc9K
         HRJCeI6mUC66AD3FnPySTcb4Wimdm2Os/KIDwAzZpqUr3l7jX1QVS5Qf2HGoHh8wRSFS
         yW0wNH8NqRF67hgA2728nKU38ugx078cdvYCiu7/b2eGePpSKNEFqIVdCL/hjPicau6x
         jliXA3aaww41Y2wkDyh3HSW7jR7LFRX3nRD4GxrR76ujyzGOc6Q0LkAOwxU9gW2gFySj
         dJOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282049; x=1797886849;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VlyihQVBrNQpKdWMe3W5UQZbnHNavMognqKCMzyzcZQ=;
        b=ksr7afz2qJbfwvbxHhPMHkhN1A0hDdbecxmXvD9bjwdpvfKotL2jKUHMM63L479Ws0
         Ba+GAe/ZkDANtxSZ9uHYF7lXscnSQxIOS5DWSbtZW/beSdFKKnjHqZ7xFjQiOakNtJlq
         dXYyo6YmSTcwKxkxfcRQsHGWndtuLVv5plXcAZq6AHT6rmBWB3JwvjaM56KfOv/LkQHK
         qjRRg8ufu97pU2kFc2YquSAtdk4KEyfqZ/G3wfw0pzmx0aos3qdHTTfNvrAj3OKfqPN1
         fkFDoLUzuAJXJxA5kS3HxbzclAPzRtpLiqbnIhPZ4T0rEeC7bymb5PlerL3D0szM7NSI
         Daig==
X-Forwarded-Encrypted: i=1; AL+hErHsIV+dlREij6xNUc5a686bZNK6j1N4g0buxpmSRU7TQOvkFonhuhN+crnxa6H5WRx9g2NwdLicwg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+UJPmTCqP3XnDcb8QuMMeHYwjD/tBGY8rlYmxH/JiOe8fhpbO7
	8pvmGU6XjpDBHXzALCDk5LtwDbzy2m0kkq/Dq/fnUUP9PXf0krAWpY2w
X-Gm-Gg: AZFdTZeu/tuavv7CuMgxADPdt6AgATOC8zMZlYO8ontl8OznLeikYMINOK93kZf99s0
	z652HtxQhwYJXOMiXJGsFLwZ1JkCTalnHY396YgGl7vvQ+1oWw1X45SpFP4xkhx3xv2DbUI81QH
	gb9lwrdk4RridKiYaN36gilyD5aX8xTJEYJ9MmqKWohJCrFN2vKnhEs0f7NdqBWqM60CHh3kVkd
	sIdM1nWV55ZQjxhkClGHt4QWhoOgqIe/zLamB+LlpVZcrxPB1eXEnphDAgB0CQn0KOMsb9h9oem
	VVcEWB+His6ze8STqCzaoOLK23Nj7QrS6b7yDnCRbQVzcas5w0Tn5gIGkPqN0oc4pw12lxB0TUg
	H9hsf/MCpNlaq9KD2ci4hMEwwQ5eKBsHAT63755rpoyutYZof3drbPtDzG026gvcsh1klWw1h/O
	Ai/4VJ9VPYlRr4eeAWjWUoODBiWkMVSaOTfxtasBYCVe2sz4szoIxxxV8QzQztNNpc6Q/DaDJMP
	h8gpPEmb57AjBHPGJXtQ1V9Fh6xmi4+mhyEhGcdo9Bae/ifZxE5tRj8eeCH98keKg8NiIa9Tf6j
	73oCrYRs62MmeXnPHd8DkN32822TABn+e6MsB2qquG0+KIWyzKAiOM9MLKiYmE14e4wrDTMPMzb
	05w==
X-Received: by 2002:a05:600c:5397:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bc318500f5mr162273605e9.0.1797282048737;
        Mon, 14 Dec 2026 13:00:48 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8972966asm20624255e9.6.2026.12.14.13.00.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:00:48 -0800 (PST)
Date: Tue, 15 Dec 2026 00:00:44 +0300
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
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Message-ID: <ayAUZrRcVaOU1I3L@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org>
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
In-Reply-To: <20261211141119.1442608-4-vincent.guittot@linaro.org>

Hi Vincent,

On Fri, Dec 11, 2026 at 03:11:01PM +0100, Vincent Guittot wrote:

[snip..]

> @@ -8258,7 +8280,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
>  	}
>  
>  	/* Wakeup of delayed tasks must be handled above. */
> -	WARN_ON_ONCE(!task_new && se->sched_delayed);
> +	WARN_ON_ONCE(task_wake && se->sched_delayed);
>  
>  	/*
>  	 * If in_iowait is set, the code below may not trigger any cpufreq
> @@ -8268,6 +8290,9 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
>  	if (p->in_iowait)
>  		cpufreq_update_util(rq, SCHED_CPUFREQ_IOWAIT);
>  
> +	if (task_wake)
> +		clear_entity_local_lag(cfs_rq, p, flags);


nit: Wouldn't this be better as clear_task_local_lag()?
I would be ashamed of myself if I didn't tell you this nit.

[snip..]

Now. I already covered a similar case on 1/20. Here, it is the same
case:

We have 2 tasks in our cgroup TA and TB. TA is on CPU0 while TB is on
CPU1. Then they get throttled and TA gets pinned to CPU1 so it early
returns in enqueue_task_fair() when it migrates. So
this clear_entity_local_lag() thingie does not work.

Then both TA and TB get unthrottled in CPU1, we
call enqueue_task_fair() but this time there is no migration flag. So
clear_entity_local_lag() just look at the vlag_seq value of TA from CPU0,
and compares it to the idle_seq value of CPU1. And that is a bug.

If I'm not missing anything tho.

I thought I found this first until I looked at Sashiko's review and
well got pretty annoyed. Ugh.

Prateek had a similar issue with this throttling stuff too.
About when every task on a cfs_rq gets throttled, we count that as the
cfs_rq going idle.

So I had some solutions in mind for both of them.

The one that I chose is to reset the tasks vlag_seq in tg_unthrottle_up()
so that we don't reset the lag of the unthrottled task for the time that
it was throttled. This fixes both issues in the same time.

So maybe we could do something like so:

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index b9394d6e270c..4a74b8de6fe6 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -7236,6 +7236,12 @@ static int tg_unthrottle_up(struct task_group *tg, void *data)
 
 		list_del_init(&p->throttle_node);
 		p->throttled = false;
+		/*
+		 * Do not clear lag in clear_entity_local_lag() for
+		 * an unthrottled task. It was throttled so it was
+		 * waiting for CPU even when the CPU was idle.
+		 */
+		p->se.vlag_seq = rq->cfs.idle_seq;
 		enqueue_task_fair(rq, p, ENQUEUE_WAKEUP);
 	}


So I decided to run some tests. This review is getting too long. Hope ya
didn't get bored reading :-).

I'll again use the same thing that I used on 1/20 for migrating TA. But
this time I'll watch idle_seq and vlag_seq.

Well yeah the bug happens. The fix seems to work. Although I didn't
prove it. I could run more tests tho.

What y'all think about this? (Prateek, Vincent)

Now I'm gonna sleep. I'm probably going to worry about 90% of the things that I
wrote when I wake up.


Cheers,

Kayra
