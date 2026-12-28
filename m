Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455622;
	b=omGSu0c+uA8W3zHmLXu+/fPM7vNx9zj7t9MUgEcDMTJV31Qhoz6JGu+K/gY4i66pzBo4
	 cvFUxk2ru/N4Uw5b2nXfZ49JZJ+WE1weaWQTd20WxIql3cseDeSukTr1w9wTRcwrNMctC
	 QxiWVWk9mSmsuiWU5U4N6A1SrAA23v3OBA/ZdyyTLENwGihGXqw9QIB7fkJTdBfJvwnTY
	 SxYP3VvPt4H3/1eU1Zk1NFmLlIV56Os3j/yzmaOpU1obIOdunUj30go66JYfeycmyk+/Y
	 kWW/PTWDhYngggqHteE69iC/t/UbVM0fUxgOQoWLNymin7D9nT9Jkd7vCepfCXb0ZOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=B3RAMJZoV5gUnvGDAd5Xg4REmDE+75AEcLHEowqCdbc=;
	b=j3XrLLn6LrclNsVKwm9nSCT8CC+FbWaSw+IABltr6UMtWbufLIApkXDPLTT63r/G43DK
	 LQCkLMR3t6vGuLNXmvXVA6De9Ug5R1Fom0xMPb9ceVigRFcf0YoO9x9KmphJ3rE9OIFwa
	 HBJnlOLJAhmkR5jO4Kd/GcpaNLv2xxPe9Xf5b7K4y4nEJ2HPkC7mymXXTxVqWe3elfNi2
	 cHynIcNECElgSOrCb8MBdVep4JYDrmTnxIxrDbouHppdyQ32VinxEoLwzGdWfKy89DRIN
	 5nB2tfW35T3FidOxK/j665zfht4K2Ar7YqVKLDYziQ+9lbNGXwWvYBU3Og/hhI8z3zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s6e+/A/W";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0200606A683
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 11:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0200606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s6e+/A/W
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso3510675e9.0
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 03:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798455620; x=1799060420; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B3RAMJZoV5gUnvGDAd5Xg4REmDE+75AEcLHEowqCdbc=;
        b=s6e+/A/We4hWr24ZqQve/BOLTJYx5ySgaxrxS7lAUCaLz4IyTz+IhZWIfyepYv3Mlf
         dDxoZplLYzRwIstugM8Ki/QB2RWd1YbIi4VF5rDCKkGH00XvIUofYFbYsxNdPzCch6vX
         jLQrdxroziaHxf0jtx5DTR3YuqI/RBVKYBw1kuhQx5MLOXxZ/eVkYZkmOVp9SnOQNvQn
         //w0++OomFploRhlKieOyZucC2N5JzG3Dk9shABioGWUa5eAmSDfwcAADHrP9azAamo2
         QJi34tdxVBgXGBAgmQ6apwS3/HuyAB5CaJ7NTSjrovu2Dq0IdxpgfFZ+nB0vaj+wVvKc
         cCHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455620; x=1799060420;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B3RAMJZoV5gUnvGDAd5Xg4REmDE+75AEcLHEowqCdbc=;
        b=hmNnscZxbsFaoKCZnW4moZq5tz5Iao9c0WzZ8HowwkEEB3De0ERsE0ojSkNWmvbMVY
         PjfQ7MJGN+DiIKS5F+n8+GF0MOSE53FQu+OhvH2ykJvAmVS+sTJGvWwu2rFWnoal40Nm
         OFNTARlGhiONfCY8i0gzIrSloiUtt6F4Vwt4U58lhm21AUXoM5w/HAd5VuDbwLmrUlqI
         w3rZP0kXQjzw16FRFJ9hzpvwyKI+RFUZAGwcLBG+RDWW7niKA5cvFZv119rtC3eWdNjU
         XyyHQztur9GGk5LdlZWEoVr94ESXkUuL81IS2lxyE3yPp6vUAVTS4qRg0GwWNRqmNqid
         O4aQ==
X-Forwarded-Encrypted: i=1; AL+hErGr/M2tIRSDn2FTD0kkG+lJnRP963CzqxDa5FY6ApA/fzZXH7AAQvR1dw2i1GAbj2kgQTxhL6bTeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGpap8ioeaPyonjgpnab3pNsRNMZNjxoz+bHFOn4VmkZ0zKbhAx
	8qYFcJP+rDU2loMYjZvep7+YXdPzgafEI3RhUWFmAupCrn3veriT3HZ4LC8Q4imf
X-Gm-Gg: AZFdTZcgf5ML1u79rRGZko/iWi339cpN16dh0vwi4PlIc+nkkkgFml2j1BFnSpaLC1+
	NnKBKXrW07CUqKjLC81BtdryXzOFzCP3GR/vH95LJIhJ6Fmio9O9SmMzOF5RZPZqWcZBwVhynGd
	fCJSEdt5Vm1XNkUgOAMaZgTwl5kQO+MQ9yxY1ZXxIEqpZmXOMsYYKyUMJ1fbm2ohROU7N+zPxig
	xt8oVVgKWf7dFXsB1+JbhczaR3yFYhy21uDBHZA/53MBREJe1Nx19ale3dsZOgCKbzDpvaCNWRI
	Gw9z/HRhyBRqnC+iKeS6E4VxnVPkOeWCwYqJdeho0lVE5O2bE7NGy89XSkVSSw1Hflk97D1Zxbc
	7yYwdJQwisTWH2bZvXzqAuXzJw5ypgU/IYI4kX1XW1sqMp0WCLVgb1HayDM6CKQRZ/I0GXtvPhu
	NkDYrQLNQ9+atA9ZRvrlkZ+m4hmmsS1kSfiQtNU36yHR4lhU88PFaWwOIKfT+JwM6k7x48R6M4v
	Egd7Lj6oiL32DJOXyyN+fPfi1rttOpj3tsoOKPoVH09iquMWQBNVOJRbXCBYBEq1pZn6rOn4y32
	vRgjfrcsiHj+Zrw1GHuN1DiL1l6QwL8CRFNwrv+cV84H9kc+H98uQCzbvfTxrNKqSEL0PGV9vIF
	1SAlThGmoisTUbIzFe8cgr7iyR/ypUoD3
X-Received: by 2002:a05:600c:37c3:b0:4bc:1bc8:d17b with SMTP id 5b1f17b1804b1-4bdcf8e856emr343137675e9.29.1798455618527;
        Mon, 28 Dec 2026 03:00:18 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm590609115e9.6.2026.12.28.03.00.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:00:18 -0800 (PST)
Date: Mon, 28 Dec 2026 11:00:12 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Vincent Guittot <vincent.guittot@linaro.org>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com,
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
 linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org,
 linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com,
 arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev,
 qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com,
 sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com,
 elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 11/20 v4] sched/fair: Add push task mechanism for fair
Message-ID: <20261228110012.7959bf81@pumpkin>
In-Reply-To: <20261211141119.1442608-12-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
	<20261211141119.1442608-12-vincent.guittot@linaro.org>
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

On Fri, 11 Dec 2026 15:11:09 +0100
Vincent Guittot <vincent.guittot@linaro.org> wrote:

> Add a push task mechanism that enables fair scheduler to push runnable
> tasks on a better CPU instead of waiting for a CPU to periodically check
> the system load balance and pull some tasks. Because the Push mechanism
> applies to the task instead of the CPU, it allows us to account for task
> specificities.
> 
> Also EAS relies on wakeup events to efficiently place tasks on the system,
> but there are cases where a task no longer has wakeup events or at too
> low a pace. In such situations, we can take advantage of the task being
> put back in the enqueued list to check if it should be pushed to another
> CPU.
> 
> EAS will be one user but other features like short slice task migration or
> filling idle CPUs can also take advantage of it.
...
> +#define SCHED_NR_PUSH_BREAK 8
> +
> +static void fair_push_tasks(struct rq *rq)
> +{
> +	struct list_head *tasks = &rq->cfs_tasks;
> +	struct sched_entity *se;
> +	struct task_struct *p;

I'm sure you can think of a better variable name than 'p'.

> +	int max_loop = min_t(unsigned int, rq->cfs.h_nr_queued, SCHED_NR_PUSH_BREAK);

Why min_t()? a plain min() should be fine.
But I'm not even sure h_nr_queued is even a relevant bound.
It seems to be related to the number of items in the rb tree from code like:
		cfs_rq->h_nr_queued--;
		if (!curr)
			__dequeue_entity(cfs_rq, se);
which seems unrelated to the cfs_tasks list the code is processing.

I guess the intent is to avoid processing a task twice.


> +
> +	while (!list_empty(tasks)) {

This entire function seems to rely on the list being locked.
Since no one else can change the list isn't it enough to only do
this check once outside the loop?

David

> +		if (--max_loop <= 0)
> +			return;
> +
> +		p = list_first_entry(tasks, struct task_struct, se.group_node);
> +
> +		se = &p->se;
> +		list_move_tail(&se->group_node, tasks);
> +
> +		if (!__check_pushable_fair_task(rq, p))
> +			continue;
> +
> +		if (!fair_check_pushable_task(rq, p))
> +			continue;
> +
> +		fair_push_task(rq, p);
> +	}
> +}
