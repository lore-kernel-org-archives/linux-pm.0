Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461867;
	b=eF0vZSaj/hKIIucHM0N2e0Rn1fjDSJzV0QBHoC4A1SE/ulQmUstqa6Aly35D5hzgLGEB
	 R5guWnr2wZE5TrBVG25H1L6wJbRX6g8kcNRNI2xJAvpf6guD+rDRNiL9MllFYI91MrEXR
	 zrjkoyrHfX69fuaN3iWYitwd3j/EERKnfJiBu4v/W2ljgFewsGBZeDaezyfq5PoxcVk7X
	 7w4tMcpMXpJDsyIcndBZy6llJcnmweRX+cpuQBtfd415i8Mw6uBFMGdPoeD6TWqHOHSL9
	 seiW2pZQ7cWXy+++EWu0w4GxWY5pcDgeB4cwCB/Q5iirGdusfidb03qN9RNSlaXpxqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=CaK6/oM6qyxIORWKxIaVL6sVdVP5Tx850SuLWZuC2jQ=;
	b=r0Xf5NpzxiCXs+b8lIFOv7+5temNYWtpI2e+NV6j0Frz6JuG5+sLjpeaw9iDoRy4v7Lv
	 Tinyb+GNZKiIVQW9tLsSvfR5YOQC9g0LAoFdVnTmWi4M38Ld9Kne/bXTqtXCUyq1WNZs7
	 zgPrTomCyaKmZUt/IenuErNOHm11Zo3SvMvsuVgPWzUjHwbvd7/qoXed5p/9woeGquXeL
	 Xo+OYAlAr0dWTXQTaG8HXJHISwrhZUPvssTR50uaG0Va/JronMF1PG/YYAMM6Ll29GoK1
	 EFLtKZNFammF9TfuIZqJqH1B17d+aJDZxpn8Hikuzcxzvdn9TDkm4jV3oTqyIqR+L6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4GRCUvt;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A00606A31D
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 22:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4GRCUvt
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbe5374f4fso188385e9.1
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 14:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797461866; x=1798066666; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CaK6/oM6qyxIORWKxIaVL6sVdVP5Tx850SuLWZuC2jQ=;
        b=U4GRCUvtPK59j5yzZcGHiBjwCMgyPRL4aB/U6Vgqnb29EqGWCP4XkXnpuZPU1gb1Mq
         d+tfd0uvheH79xTdInCLrKlHIoal1OpNCo26xdSQ17d4ZHINhZ8cEBEUBdUW5pfRzWrO
         ke4Ej+TQxS05SwC6WjyzrKI2H1NI2ZzXYBY93AN3wNFLOuSO79hniRa1sS7IvRpbII8t
         Riqn1cj614Ffq9YCFS9/yZgNTazSDiaBSMSI5XgfXjQlVi3ChP8DOVusF9Fh1QqiLRyR
         rd3TlHnC3BrjamiR0L7m9bI/U1g6Q+6evE92gisRdQpYfBmJaBx1XL0UFHTcMI4GygYx
         zjgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797461866; x=1798066666;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CaK6/oM6qyxIORWKxIaVL6sVdVP5Tx850SuLWZuC2jQ=;
        b=IKVNrABxiuaPAe3jKQWE/VeDWBkiq3dVMt1U6fFunASZ7wLuplr1HiQMEW8uNlev9a
         RHkZ7f+NpEYWOsnEZtT7MvvOMJFWVObCJMO07thFRKZP83qBfYHeDYNDLpUprspajJNL
         5uVit6Hi6fyoNRY+9SNKYOzGbf7mnpE1Mjf0UIqpeYdyrhzjLCJkvgGU/J5hyZ9ZD8aj
         t6z/JchGo6mofWTTmqrP0sUIBCKC7Ff9elrWL2Ki/u1TZgu7WeilEg/VA56Cgx4FAoJn
         8kFsNsIj3mKUICMYzJpTew4bzJFLyKRDMc85zhZAFlEjzCGa6ptPRwOAu3VdGHfgClMJ
         oVtg==
X-Forwarded-Encrypted: i=1; AL+hErHJvk3Avx+QMt5l9mlyvlvvDySp6rD/uqcVR9JZFSQpzj6N79qW9qHOWY7JwtlEcJhgekrM+Y+XiQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFH9fTISBn45up/+SUEFj+UNWgMuB38LIAv2MrTUzzGbUnYEoIO
	y9ntDz1/inFJaqNqCkX2R05pxwCyVIBxi+6hHqwtfHLhR/UIq4ivBrbj
X-Gm-Gg: AZFdTZfLVrNSjyLbm4BmPcfy0MPDuRt7ViQljhOKeeMiwA1fgTXjgY/z531l4Z6pfcf
	uJf/WdVEUGMLQszmyz+BSgg0euLQmidfTaIgCd1HHLtbY/IBPeAMq9usIU4F6tG+89XcwLjdRlm
	VYZizgKN9ePIuS73koY05kw454fZBg4rj6uK7IoMAmdMZTc5ey+jKRZGe2+wAypMo2SjjrD9pwF
	IzAvCwwu8HqNLLEefhbMETM87nh2aJPWAwtLcugS/IhCiW6BNSlvrIG1Q2wz2wxf/vnUA0vcqlb
	6yEgNLHeQ/p7j5/usTLzzBRXA27n0FSkXnZeAJlFguGwru7HrAnd9d4nSWqWPVsjqp+gfNRtA+O
	mIQI1e8NGoL/1+kLAL//tyNCPXOUmGLaDfQPWPeYYvQ50ohHAi0WMdck8NMFh3LkV2IzJKzVGPQ
	QQYNQcLT6yU+0EBPNmpmZ1FusPmVP1KHEiqyKMFHZIWTj84i9jFytv77jgGOfjTYMbaa7Lch6uQ
	s0DmST3BBwAcTRh+ZcD5arcQjNrUSdksI9RaXxewHzoV/Y2jKzo3vsaM+hIQXqfbSHTzPub7Bg1
	3PGroe0PMB+P0+bI6lBe+pLmZ00I1WGab5WKMW2Dn532M282o94foMu+aKI7iCyfyu+Kr7wJIWk
	Wng==
X-Received: by 2002:a05:600c:c096:b0:4bd:9169:cfd4 with SMTP id 5b1f17b1804b1-4bd92bfdae0mr63997265e9.0.1797461865615;
        Wed, 16 Dec 2026 14:57:45 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm192422875e9.15.2026.12.16.14.57.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:57:45 -0800 (PST)
Date: Thu, 17 Dec 2026 01:57:41 +0300
From: Kayra Cizmeci <kayracizmeci@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: zhidao su <soolaugust@gmail.com>, 
	Peter Zijlstra <peterz@infradead.org>, Tim Chen <tim.c.chen@linux.intel.com>, mingo@redhat.com, 
	juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
	bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, 
	tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Message-ID: <ayKdfqM1CY_RKCeT@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org>
 <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com>
 <20261215103723.GA1925483@noisy.programming.kicks-ass.net>
 <179733908188.2077884.4981915008191500893@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
 <ayFGYs8LuRNTorAg@scheduler.schedules>
 <179734668668.2168950.11576230504418038432@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
 <ayKY7iNsNdyvJZuC@vingu-cube>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayKY7iNsNdyvJZuC@vingu-cube>

On Wed, Dec 16, 2026 at 02:58:06PM +0100, Vincent Guittot wrote:
> Le mardi 15 déc. 2026 à 22:58:06 (+0800), zhidao su a écrit :
> > > FWIW, looking at DEQUEUE_SAVE alone is not enough as Prateek said
> > > earlier in one of the versions. Class changes use it too. And in that
> > > case we need to really increase it.
> > 
> > Agreed, DEQUEUE_SAVE alone is too broad. I re-tested with the condition
> > 
> >   if (!rq->nr_running && (!(flags & DEQUEUE_SAVE) ||
> >                           (flags & DEQUEUE_CLASS)))
> > 
> > on the v4 series:
> > 
> > - setpriority() on the only runnable task (flags=0xa, DEQUEUE_SAVE|
> >   DEQUEUE_NOCLOCK): no idle_seq bump; the sleeping pr/ttyS0 task kept
> >   vlag=19612 (seq=0, idle_seq=0) across its wakeups.
> > - a fair->RT class change via sched_setscheduler() (flags=0x4e,
> >   includes DEQUEUE_CLASS): idle_seq bumped, then sleeping tasks lost
> >   their lag via reason=seq, as expected for a real class leave.
> > 
> > I also checked the other DEQUEUE_SAVE users: a cgroup group move
> > (flags=0xe, DEQUEUE_SAVE|DEQUEUE_MOVE|DEQUEUE_NOCLOCK) did not bump
> > idle_seq; affinity migration and CPU hotplug use the same initial
> > DEQUEUE_SAVE, and the actual move uses DEQUEUE_NOCLOCK, where the
> > migration stopper keeps rq->nr_running > 0, so no bump happened either
> > way (a pre-existing limitation, not caused by this condition).
> > 
> > I might be missing another flag or path that should count as the fair
> > queue going idle (DEQUEUE_MOVE, hotplug?), but "skip DEQUEUE_SAVE
> > unless DEQUEUE_CLASS" seems to separate the two cases. Is that the
> > right direction, or is there a better way to tell a transient same-task
> > dequeue from a class-leave dequeue?
> 
> After some tests and more thought, I came to the below which:
> - use a ENQUEUE_THROTTLE flag to skip clear_entity_loacl_lag including patch 5

Yup. I had something like that in mind. We already have
DEQUEUE_THROTTLE, now it has a brother.

> - move back to cfs_rq->h_nr_queued because as Peter said, lag is about fair
>   tasks competition
> - used with !(flasg & DEQUEUE_SAVE) || flags & DEQUEUE_CLASS to not increase
>   idle_seq during sched_change except when switching to another class
> 
> lag of throttled task are somewhat maintained. I say somewhat because the last
> task to be throttled will have a null lag when it is also the last enqueued
> task and lag of others throttled task are not forzen but computed when 
> dequeued. This mainly means that the 1st task to be dequeued has its *real* lag
> whereas others' lag are computed without the already dequeued tasks

Hm..

Let's say we have TA, TB and TC. That is by order their vruntimes are:
5, 8, 2. And their weights are the same. Now the V equals to 5.
So the lags are again, in order 0, -3, and 3.

Well if we dequeue them by this order TA's lag stays 0, TB's lag stays
-3. But TC's lag is 0. We will take the weight as 1 for all of the
tasks.

So if we look to here and stop this looks like nonsense. But I think
it's not. So we'll not.

So now, because we add the newly added tasks to the front of the list we
have a list like:

  TC<->TB<->TA

Where TC is the first task.

Now tg_unthrottle_up() uses this list (NOTE: Kind of not, but kind of yes too)

Then we start calling enqueue_task_fair() for them.

So TC enters with the lag of 0. So it's vruntime is 0. Then TB comes.
It's first computed lag is -6, but after we put it in place V equals to
3 and lag of TB is -3. Then TA comes, and it's lag just stays 0.

So now the real lags are:

TA = 0, TB = -3 and TC = 3. It is the same as above.

So, am I missing something? Which is a good possibility, I'm writing
this in 1 AM.

BTW, I'll test this all later. I would like to do right now but,
my eyeballs are about to fall off. So I thought I'll just send this part for
now.


Thanks!

Kayra
