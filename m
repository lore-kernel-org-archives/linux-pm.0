Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797088950;
	b=GxFLHfKECBXa8y5htTEn31K4bi3NWygKGpQEVlSQvEzBqRurkMHQ9hUnV0tsK3U1EFDR
	 96vcikReeu8tTLxorv4KiplpVk6PMGTwq9l/muMgK9q0CRL3LuGDzC3zj0TzCdkUyFj2r
	 2As7ij5h4GoOwA45832PyoQIjMIFnFkzSlmfxwsOk0c+AE4GcjAwSgNN4UFTj4vuWHQpI
	 g2LGGHzvbBkHMJMbsNL30RMrh8D+U+3qb2ONAdVR5uGD+KydiBvmb0CrFj5feKco3tTPv
	 LaMi00AURzgWXkP+uONBqn9xc4ELJsb0hb3LhDkFLO/IquulDLkZYnM7HxeJsUWxmvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=x9AEZ08B82KhdawTF8TbeCpVd8fIhglTGEXF3ykikkU=;
	b=Vv1zHgkLEfcceRtG2hpx3cO3/8E9ldsUzr3gAGYYvysHk8pOb+Xt8dQLKBx8QH25f2LD
	 sEGnseQI7rYkpEc/ABa/iXGxNx8KkualgTqwZdnrNE5dEl1hNMODA69p9wqRpu9i7p0cE
	 m0N5YiYolRVeopEl2902bznZ/PRTDvn4JXqKXqt5u9FnCTyVKaLelqU3TdHEIAlmTFlAE
	 TxW2e5i9KtKJ+aNHx9Heu9jVE1yic9LXcfo4QGyG13/hFHVR4MvjyX0B6gVO3RCIEK5su
	 c8dFS6Z7qdw79pu1VEXv5qbbVSkkkraeAu7oSTWXmyI9v/r5i2BiwOUx8soD5wQSSZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JJt/w6IW";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE378606A327
	for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 15:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE378606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJt/w6IW
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbe5374f4fso1334565e9.1
        for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 07:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088948; x=1797693748; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x9AEZ08B82KhdawTF8TbeCpVd8fIhglTGEXF3ykikkU=;
        b=JJt/w6IW4fxNu6R+dErHjCJrBGdwfULTYUyUhUXf9XelSWekgA2tktvVlgTj4Xbt+H
         Oxfh93B2gX2qZckT/ELpqEsUN1ghYHK/yF3qwR/ucfQD54UEI6tUvhWp0hSnJneoLHIV
         pzmOIfTUoWIaV0krj5P6ryr2jpa0DGvcTw1fszwFvtyI12SD7L3+aSIrVCRke9B2wyI5
         Ti3J7XO2T8RGEXIsSHCDhHpSyaSsNFaB0yiJjJE5qgDJ5zvMSRdT7+r7dl3R4bygP7E+
         dUsdmr242B744pQ6lEe9+R/bPF6r3E3HMR9eZ+TWTP33kqvcd7ojdfhHqfCmksc4Gl2w
         q8Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088948; x=1797693748;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9AEZ08B82KhdawTF8TbeCpVd8fIhglTGEXF3ykikkU=;
        b=TpgfYkNEs/h51dCgOeQTDjO48RWxs4I5OAAIfEdfFHqbYzg1XZuu9L+qp6q3lXrxd9
         G6NyxddRUYBVNbvLWJ3i/f3GHo9I7rfPHZys4f2MyNkFWquOCGQCTsz6DEFkOJSXej0K
         MUQp4w5yP1AX2/UM+D6pKe8DpyBh8F1O1JlcwLbgGY0X882tXzxgxUbqccBranMZtJrX
         ZW4He2u6Nf8JwrmA91UNfCFKGZCWcNt0+snzhss2v9alR3ZeJqaS1PiGqgkzUsbygOfL
         V45rWu+E9cgKt/HMz2q/pAhE3NFLdyCsSWOSaNr0LRcwjMjVNYaR4hip0Nv7TzPuZHkV
         Cozg==
X-Forwarded-Encrypted: i=1; AL+hErFMHq3aXPomiY7BKeIo92XqHvcTfVs0iLALqQ/mcwzIp2sv0AbtuXHDLz14Oj0ygQ+2ZVxmBZu2Lw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/svyQSV6tlTJnlTTdsNeML9Y6DDjLCkFsm3IHVPg1YlrxCz+4k
	F3cQjQDcdCXZe6nazNbCh4+fZv7gNbgV6PoAcgd+nLb3J36gZRl4ES5A
X-Gm-Gg: AZFdTZf3Hu3Et6VjI6zQU1/asxU2boGnQKojlTO2/7YeLbhEk4DwaEvJADwuKKYKHYj
	TCQ3gDJkW3OdvrA64E0GOAmnqRMz3VErfg4DjIQtgFob12yRTsZmkDOOnlw43cHxodUzfg9M3gM
	nI9vX4HlCha3UwFhM8BjuR8MKSFmnEY/rJ0fv29Zbdd7b5Ve+iDc15LNtEfgCvLwP7Wbjs2TErj
	rcANBOKTv3ZRWlClErXPRGVA8ZgxvmrxIPOPzF+A8ePREseBrtLJi+ESd40/C72Mgum3ah/9FzR
	H1GGrjYSnQCb9648RnW6E8iPIhOFy8vang8cV1a8M0doHwsndFCme83W1yo4ij2DUZ0yXddR2E6
	uL5Iqe8EhTr23zxDLqrMaMXDZQJsXP0wpbbKagIZSGAFH0Z55KQX6Sh4H7EQuJ+dng3IYzPjvoi
	ch8ho67MTEHGdJR49tXasjsrv2Wil0MHpeZucDmOvUABV6/+8PdocvVeo6W3kIRz9sJz9ezjHlt
	XIChxWjzZ6vwN0UFV0aPIHQfvV3NzgiFgRM4g5c9QsLDYLaZt1H+yLQDn+H57C1NXfqEagJsyD0
	K1YJcDnB4juyKo+nZjymqSYwrXvDcwzCahYfppWil5NUSCh1am8g661JFsjUd7FNG13k6UnACpC
	OcBNPMExZJ2CiwuUjFMips3Y=
X-Received: by 2002:a05:600c:5397:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bc318500f5mr55879665e9.0.1797088947974;
        Sat, 12 Dec 2026 07:22:27 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc33bf8e65sm44969445e9.9.2026.12.12.07.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:22:26 -0800 (PST)
Date: Sat, 12 Dec 2026 18:22:22 +0300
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
Message-ID: <ax1iOMho4R5xnBeW@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-2-vincent.guittot@linaro.org>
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
In-Reply-To: <20261211141119.1442608-2-vincent.guittot@linaro.org>

Hi Vincent,

On Fri, Dec 11, 2026 at 03:10:59PM +0100, Vincent Guittot wrote:
> Make sure that se->exec_start is always cleared when task migrates even
> when migrating on a throttled cfs.
> 
> Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>


Well this needs a Fixes tag, no?

I already told this at the old version, here:
https://lore.kernel.org/all/awAajVOu5t80Z0QM@scheduler.schedules/


> ---
>  kernel/sched/fair.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index ea90e0c3d0ce..f36aa3f31ddf 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -6589,10 +6589,6 @@ enqueue_entity(struct cfs_rq *cfs_rq, struct sched_entity *se, int flags)
>  
>  	account_entity_enqueue(cfs_rq, se);
>  
> -	/* Entity has migrated, no longer consider this task hot */
> -	if (flags & ENQUEUE_MIGRATED)
> -		se->exec_start = 0;
> -
>  	check_schedstat_required();
>  	update_stats_enqueue_fair(cfs_rq, se, flags);
>  	se->on_rq = 1;
> @@ -8248,6 +8244,10 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
>  	unsigned long weight;
>  	bool curr;
>  
> +	/* Always clear exec_start when task migrated even for throttled one */
> +	if (flags & ENQUEUE_MIGRATED)
> +		se->exec_start = 0;
> +
>  	if (task_is_throttled(p) && enqueue_throttled_task(p))
>  		return;
>  
> -- 
> 2.53.0
> 

Yeah. Well something like this happens:

We have TA on CPU0 that is restricted to only CPU0 and CPU1. And we have
TB in CPU1. They are in the same cgroup.

Both TA and TB get throttled and then we pin TA to CPU1. So now TA is
throtteld, and it's going to CPU1 which is again, throttled for it's
cgroup.

So we enter the fast path in enqueue_task_fair() and leave without
resetting exec_start.

So later when TA gets unthrottled and unpinned we have a window. From
the point that it got unthrottled to the point that it gets picked again
and works.

And if in that window, we try to migrate TA task_hot() could read the
old and wrong exec_start for TA, resulting in bad 'n wrong results for
it.

I was normally going to test this, but I have a fever. So, I'll just
trust my reading skills. And test later if I can...

Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>


Thanks,

Kayra
