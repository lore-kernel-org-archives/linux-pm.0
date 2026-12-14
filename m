Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259455;
	b=wLjpNCqUtbDV0DqtD/DMLT+A8/bYWiw3o/fZRiKTB+vKTP/2xW77uF2U3IVjF+m4dTHz
	 KOf4oU4fjSRgA/ZnYOLdMgqmAdQlycUWcTALD71Gz4K6nK60zvqZy/YPB8e2IWYEWeJLz
	 GkFCn2mILuQD/Svr5yOwAXWp017cXpBHClMGKUmBP1HVMuYGnxQrrlNtqT9d5ThlGbeT/
	 0OEami6ej3R9mopL3rI4HowWJLEU15onUnBBq0EBO9NgJBEw67Rz6lkj84GECNdvPfyk1
	 ggpQK/NkPkrmbwr9k7TKmA85gn7n12ouVDiySwTpQj8upzkHNfcUxIMkm53epm27bLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OlOna1raaW9TeAL4ey687wq4FiXfykX1XyOzpdicjns=;
	b=JR3gHO0bwaSshpMMdZXDOsTEvnSvZGNvoF3zIBOo4j1COBzm13HxmSnBEq59hY0HAd9n
	 d1PB7pcuShhb7kVlrnHziye9W0+RHgCWc3ZL6SGZ6GX0UelluuiPEFU3++mTuAA9XdfIf
	 SZhtIZok6bQs9KwcLxzp82BOKpd5K20lwMiYbmDVj92T+D7lyrAoz68VZflwoVvu7LB7w
	 5n9hG/jC+my9A3rV2t7jLOP6J6ge2Pf7g3T4NPzcTe8PR6orZF2ZtWzfI0coTEfAv6SBg
	 pxlKRADSuzAUEFqHlNERICusGzacPzsFbfxAyNElOj0Xib540XkvbCg3lE0VVgFS75Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kixBl62H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F69606A682
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 14:44:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06F69606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kixBl62H
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so3665308a12.1
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 06:44:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797259453; cv=none;
        d=google.com; s=arc-20260327;
        b=AC4onD524yfLPMIk+237YZNsYJZ8rTx6UOHw1hkTw+uW9dgJbILzeP5p2vnSrHm9V2
         rHAsh+BDVOPgmkPvUlWfyu2jvk6vTKWDXkTQlBqpDxabY0vUG+lFjG3vaTf8v10Y3gJk
         SO1Wfnq696XrjKu+a9WGV3fGJxZ+gzSCPgAz07iAS6nQ9P4fVDmryb6xzDJwJp9d8cYP
         SCBjT4qaHc69Kedkwu+mLe7mUtHuI116b78SzspzNVqK1cVaQJQJ+UosPY2Src2Dlf/6
         A4bWCNRz35GvNNoovH3vDjdUN7dOEjidmo8kaORqNBYCIgpoBESYbuwSsLTyirZ2TBW6
         4noA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OlOna1raaW9TeAL4ey687wq4FiXfykX1XyOzpdicjns=;
        fh=1uJCPv3R93ysGfxphDGeffRhb7JAWLmAY4v8K5sRIZU=;
        b=qF5jj9HZMRhLesccr9iJE/rVOaIs0BjG/j3LwT1aTEU+WQ0ciLaIqsUXFnoetHzNFh
         mqbKTC45SOhyoU3q434tBjTlswuThwNSPSDWz4HG8bbxtlCoieM+Wq51TqqaMu0ewCO6
         3q8VCXJs6Np8eU2Cl3hkS4F1MGJ6Cb6z4kPRqB5+VTYad5GY0JZ73AFOWQNzfkyqgEuR
         iWmPosOPWOv9uboTHTKbIwpUhMGaFlbkY1nuqYBaHc1jEblShUrk4zeBfqb659yn/gLd
         JFyIeN5Z2HpYOXsPlwRYng/1kKmyAArKwuIwsD7VZP5LAcmIkZd162bKD69ycLMa89hq
         55Gg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797259453; x=1797864253; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OlOna1raaW9TeAL4ey687wq4FiXfykX1XyOzpdicjns=;
        b=kixBl62HA312TkxU2d4fTfj2IY5Fh1XOo0jgZGONPyO7h2oQfpP4FqMbdmgu5FyEPG
         qPn/pq6UYvkY2A8BUhmtkyzdQRGG8LyS09gDGxybm4ZV+vF4AjHh3zGXnqWdhQA/XZk3
         fQXL/zMUUDxi1CmF1K/GeogHiBivooUMJcHr2qgc5Ed0xKji8FyqbWS7R1rPhg3oIVH3
         aN1UABkXynx2DIq3fpSRAJNqcJobLpumXCit4vI2TriPRG7EXcB05GHNu3UUBxL57XUm
         8w+8HM/6QX4MHjSDWJmeR9cobePI1llJdzJAtx7AvI2GRHlAaPNVYFJDYUEQhkYCDlcS
         Ftrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259453; x=1797864253;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OlOna1raaW9TeAL4ey687wq4FiXfykX1XyOzpdicjns=;
        b=QTev+nUNYsystjWEJF4xZTCMrsD5SoOe/4NRxdsdJsgLXRL+7dxiYHIJ56kCgV5/p0
         w7UldrIa5MYRHDy3kKHaHt0J5AYCq0ERvRBZXPuKyGXpMGWNpbwdlEo9AQqLUIQhfYEX
         TesFalROwr7J6injbdw4VCxSA1JKZGofoMXptvC/nRTzuaEWl7fqFGWUEzARiqxf3BRk
         LziGP7A+FBMw9OGCf2Mzv06m3Dab51AAmzfuZJxcLAnokHLPGVyMQJJ3x+g/J08uYYXe
         +g6bmaBeACChvzvzFhssMc70Z106t68otj6VkpcNNs3DO1COUCjO8ICXDkORj9iLJOk8
         jwuA==
X-Forwarded-Encrypted: i=1; AL+hErGBPnGwxVF3R7yTWfKQ5+gfCFexizoEMdm7HMVmNZRyxICOaQ4Wq+GljuBn1zb/5H/Qb8+dVHpVyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEovwcByz+LwUOFaz+5jeO91YQ1J66b212wibzbzWXenQE0FUxX
	2t1sYn6L3LPT36jRX/ZA3IUkH+8qeIpBiJbD3yyq84lBbyyr+RCT+MS9JW8rGDl7lsWQByjYbgV
	sgqeveJXUeoMSzMbDe7XbTFhvfXH7Qo4sQdByL0KuWg==
X-Gm-Gg: AZFdTZes8eMA+8nRTSGyRydBdNsdRYJnZbXsQZgCB81R3D1DlPsopahVKmugixwHONJ
	RXBlnxPz+C6amXgAXamnT3tRKIVKLDUhGkqx43r5zN9xAKssccrzMXmSktHssK18bI3IKbvS4Dg
	7XUxMRVBGyk2MJZAbDbAYpt8Y01wPfaYj77gxjOEux9Onh92j7yxwukMI6IlcHjdnQD/424h+bg
	StFz10fsZQ4elxN5DJwqz04xl9U7XgPSeUbS6fMjj4ADHl+67LFnWtm/Las96M3MZNruYnPwrrS
	BNtNPIVZK05h/4YeRmA48L5jD3C4Suaz1EJ9HCFqZEm223xuaEQ+aJN7lOFtKgrCu8EFHKg3NzU
	gpWWkA4ClZL6Nm5iqfDTU99IseR79clUT72ClxbtQvAlKXR8H5a46ZLZDz/bW/EbOzdiB4g==
X-Received: by 2002:a05:6402:ce51:20b0:6c0:d552:d02e with SMTP id
 4fb4d7f45d1cf-6c36ce31f56mr2682509a12.32.1797259453285; Mon, 14 Dec 2026
 06:44:13 -0800 (PST)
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
In-Reply-To: <ax1iOMho4R5xnBeW@scheduler.schedules>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 15:44:01 +0100
X-Gm-Features: Aa3M54prDqXru9BgOKpZodRfPTBC9ejllBD8cIeThF7gkKkbJGZJe-PuUz9XasY
Message-ID: <CAKfTPtAMswVyGjtJKSLUyNeDQgdpFYqKE1rmTY0bcev9X1v2mw@mail.gmail.com>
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

On Sat, 12 Dec 2026 at 16:22, Kayra Cizmeci <kayracizmeci@gmail.com> wrote:
>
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

Fair enough.
Fixes: e1fad12dcb66 ("sched/fair: Switch to task based throttle model")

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
> >       account_entity_enqueue(cfs_rq, se);
> >
> > -     /* Entity has migrated, no longer consider this task hot */
> > -     if (flags & ENQUEUE_MIGRATED)
> > -             se->exec_start = 0;
> > -
> >       check_schedstat_required();
> >       update_stats_enqueue_fair(cfs_rq, se, flags);
> >       se->on_rq = 1;
> > @@ -8248,6 +8244,10 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
> >       unsigned long weight;
> >       bool curr;
> >
> > +     /* Always clear exec_start when task migrated even for throttled one */
> > +     if (flags & ENQUEUE_MIGRATED)
> > +             se->exec_start = 0;
> > +
> >       if (task_is_throttled(p) && enqueue_throttled_task(p))
> >               return;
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
> Thanks,
>
> Kayra
