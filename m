Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342799;
	b=IVClH8x9Xlvu95ZKa9/JBFUPipp3OBycMUurrtlCFMv9q/DvHOa7+IYxT9E5/gnpc/0E
	 PK92xBrFExM7GrbcuCwZtaeennBFDb4Dk9XxY559K1mnTDumFfffldXpSaWNdmPNCub9y
	 KP8A4nPwHukOBTULrhtUemf88G3HqudJBEUjcg0tTNQzbq5ZjNLY8OdQsnl5xXQp2Xgb4
	 LuCsFReeDxlj9u/4U3Chs6itP8Mg15Bmy4qGpBTzteBvyK8IFJegLB/kJdV2HT01LJcIB
	 /7UOl/WG5rZDmZCIbEN8dlqDO5GOD/UpbPbY2dO2I/pxRHWE9iB4L0SUdc3k+jqMgmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=1kYUAWnshClPpdNfI9myyRnyqqr+707mceoz33VflcE=;
	b=zayQsjXBF3zHnLmY3UlbZL8PN2lZz9y8D9GET24T2dFLKyOhgqO0rY4cB7dXuJeuv2iB
	 NNmUo088y9yrD/K5JmjvaANuxI1GtGa+kvohRazd9hDkAgcxq/3qYpeB87UvmA5+EbPya
	 fqxWN3boiTAAReHyzSYl49VOiOq4tVL7oaFl+FdGT629NmliHQReLZteFPBtbT2VblbXO
	 uUv5uYKnnxNVObgnETLA6LI4+uzyqR44MOgQWygiEvHbNguojYF8KE2RLTZTVKnpaXSF/
	 Lbf2ugfvS+muU0h8STvvM/YNJh4bcDeIW79nYdTKC9DV8Z1b8WcFVbKrvvgh8tAg5nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KnDec/n5";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB675606A331
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 13:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB675606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KnDec/n5
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49d611f6938so43468f8f.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 05:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797342797; x=1797947597; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1kYUAWnshClPpdNfI9myyRnyqqr+707mceoz33VflcE=;
        b=KnDec/n5Ln2sKVuiJMh4lm6kvSLLYx5XjalQSffmCkEzlq4SKaN+UYbb4mgQ0dlRfN
         TbuRJYD7PV0QsvaCtxh377g/2fuHiO9V0xdpNqd5mjz/STdI6kjEhsfzMZ7C6/MbYcmy
         c0ZEI81tBRGs5Tu9/9fPazxK3awrvC+Ehyqw1yfbwIzpMxNcD+cdux3ZNMi3mdlXmehb
         3fs/VWzzpIs3asIKRMGjNAnPkbrOgU+03IALLBxjHpLk9ZwEgLTxWBnBak/vUDuuSldC
         T9WI60H8NIW391tBkP3IQdKen0bPhk3w9EroALwaK9W/Uw4lWIE5T4CFbFg7fc/taEau
         x6vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342797; x=1797947597;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1kYUAWnshClPpdNfI9myyRnyqqr+707mceoz33VflcE=;
        b=sz2vKgZT1PfUCSqWzVXSksGtyr233JAJHW6wtJ/btXBcPCRCiJPxIVA7ROWp67Gbj/
         s3sinVlLCUuJWaZX3dp+gpMR1NFbxMkahcENv07ImGKsklhJUh4lIqXo28+c/QVgypak
         kUfmoqCAGl4bDc1u01mG/XV03tZYlaNYUHqqSYHLhd9zsYidaNU+xvHys8J8ykN/oxPm
         5qlMPkPetiRPWH0T9YiHa8/iCEdXsutUDlZoOUdKeTgrB+0vYpMMojrpv6tbPrskjLVt
         1eMzjWVWNUhF3hgsD9Ml04SAUdiVLb4i9f4dkWGAkuFM0IeOND49WVZUOJKXmsJkMStb
         MRNg==
X-Forwarded-Encrypted: i=1; AL+hErHOC+gFOZbRapFjy6aGqEEx6tomdKWapuIbb+ZKQWPmcEs9eAONxPUD2vqdUYcBg0TObA1QMYCPHg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFYHfXxcVN2i2tjTzH//hD/lP+bOqOo4a7C89eX9fd+COGpfcmF
	Cb3NrPjMJENrg4R+DzEFZjJ6QgFlB4Tk2HRWXBdpMVdlJY0BX6VyS6Xi
X-Gm-Gg: AZFdTZcj5a62d9I8TwZE8RT4l0TbFFR+d+KJRbjIWNFU6yX5eJCOlbElcUgorcPytKD
	DqtBCJMYGLS9R7l/+ufYbAK01avCphOO729iS/6OSsNpEEvIoVn2TLpAE4ZRlxLx2NOk0KICM1c
	fuKvCvRbUvRQzrt3qbdNayYIGhhTw0v1cGtCxauJSzeR9dllhKjJnqWkQgEV68saPspWN1waQzN
	+wIX93QuB6LJX/PD/TyKibGCUJj5aAC/chIinIXGbPu16dywdXCUydwIJpjDSKM5ASOJ8YpG4wy
	qCRyubmr8Xy/CYr9LgFd75yE2959UIKQghTjlzCf4dC7VW17AmB6WwCCm3/XOeil5Wz+qbl9CKH
	W0VqfHsPy1GZZFa/61RyjqSqZVec1Ti7EYSmjfgr/f9oXbkrLW0IMbpDTKLo9oEfEjgAlLSGO33
	RrnSimBG3MnfTucGxrHmowLgbwX9DLqgg8NYN0gODSjOjjXsarX7iOw86Ynq0n5UBQAhSJn4Y/n
	E9PpPYFMEI7PLS1mQ9OEtvd/wy1cOFIfWRuuVM0ZlYt65/IEE2MS5jkvPUzSnPmwZAIY7QRkI/+
	2jnGOfpjkP13p6aiuwgxewBrh4UF7yNJdFfKQJI2bKAuh5FjDfv/eG2Pd7B4ts/op8MgKIT/cMn
	e4Q==
X-Received: by 2002:a05:6000:40c8:b0:48d:f4e6:7b2 with SMTP id ffacd0b85a97d-4e9242b43c1mr3706110f8f.3.1797342797172;
        Tue, 15 Dec 2026 05:53:17 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429a11sm4055628f8f.18.2026.12.15.05.53.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:53:16 -0800 (PST)
Date: Tue, 15 Dec 2026 16:53:13 +0300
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
Subject: Re: [PATCH 05/20 v4] sched/eevdf: Reset lag when waking up on idle
 cpu
Message-ID: <ayFCvPLyIojWh8wi@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-6-vincent.guittot@linaro.org>
 <ayExeq9UAtv8jdDf@scheduler.schedules>
 <CAKfTPtDtcNx2_teK9YWRk8E1j3w2KNjqNvU8iHDfoacYHeNg6A@mail.gmail.com>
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
In-Reply-To: <CAKfTPtDtcNx2_teK9YWRk8E1j3w2KNjqNvU8iHDfoacYHeNg6A@mail.gmail.com>

On Tue, Dec 15, 2026 at 02:35:57PM +0100, Vincent Guittot wrote:
> On Tue, 15 Dec 2026 at 13:48, Kayra Cizmeci <kayracizmeci@gmail.com> wrote:
> >
> > On Fri, Dec 11, 2026 at 03:11:03PM +0100, Vincent Guittot wrote:
> > > When several tasks wake up simultaneously on an idle CPU but their prev
> > > CPUs were not idle, their final vlag will depend on the enqueue ordering
> > > as the first one will lose its lag but not the next ones.
> > >
> > > Reset the lag during the enqueue if no fair task has already been picked
> > > and set as the running task.
> > >
> > > As a typical example:
> > > - CPU0 is idle
> > > - TA with vlag 0ms and TB with vlag 5ms wake up on CPU0 simultaneously.
> > >
> > > Depending which task grabs the lock 1st, the behavior will be different:
> > >  - If TA is enqueued 1st, TB will be enqueued with a positive lag and will
> > > be picked 1st.
> > >  - If TB is enqueued 1st, it will lose its positive vlag and both TA and
> > > TB will have 0 vlag when eevdf picks next task.
> > >
> > > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > > Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> > > ---
> > >  kernel/sched/fair.c | 9 +++++++++
> > >  1 file changed, 9 insertions(+)
> > >
> > > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > > index b0bfa5d98760..be48bca84081 100644
> > > --- a/kernel/sched/fair.c
> > > +++ b/kernel/sched/fair.c
> > > @@ -939,12 +939,21 @@ static __always_inline
> > >  void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
> > >  {
> > >       struct sched_entity *se = &p->se;
> > > +     struct rq *rq;
> > >
> > >       WARN_ON_ONCE(se->on_rq);
> > >
> > >       if (unlikely(se->vlag == 0))
> > >               return;
> > >
> > > +     rq = rq_of(cfs_rq);
> > > +
> > > +     /* You can't claim any lag when waking on idle CPU */
> > > +     if (rq->curr == rq->idle) {
> > > +             se->vlag = 0;
> > > +             return;
> > > +     }
> >
> >
> > Shouldn't we do this when there is no fair task in the rq? Instead of
> > looking at this? Let's say we have only an RT task TB in CPU0 and TA is
> > waking up there.
> >
> > In that case this is false, so we don't reset TA's lag. I think we
> > should, no?
> 
> This change is really useful when there are more than one task wakes
> up and is queued simultaneously. So for the 2nd fair taks being
> enqueued after 1st task wakeup and enqueue but before sched switch
> happens, there is a cfs task enqueued
> 

I didn't mean to really look if there is no fair task in the rq. If we
really look at that your case comes back. English is annoying.

Although, in any case I still find not resetting the lag in above case
wrong.


Thanks,

Kayra
