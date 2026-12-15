Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338899;
	b=ecuzCcQ6keMCSdWfUJv1timsxz+NjvN/QGQBuA/CdO2i+EtNqDa41bNozcha9Y0jZqfz
	 GRw/6EuA9vILgMXdel0E862FvJMyberUCt8hKNPQy6elZI+Ig33VoFvP5ex+KaEFA6w0g
	 4s4HZn8hhmLt0P7Z+jN5hoEWYslrwmyCfPMP3cL1K+KO6w/i+fysmGgTFiUn6SbW9NCvk
	 iV4LRhe7Wvoxm0BUSM7iZC9OlwSkAkERZhOCRTFl49OCNmOZFahI9aTMUJOUiHsSoZUMk
	 ZLQgqOc37J6Cn1To7K2YkPK+G2NiBVk9tCKE0kTfk/BjC8so1HIvw0/9rVttv757Gvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YQIzhdOHbOJaItqmLzvDwVi6HAr/b6j8Fe/cg4r9FaU=;
	b=f5D/gRurnMd2jVpN82NQ+YXNuvYRvlJ2bsybQQIDYFVhHcOn8Sp6sFmPkJUL1+68Pjog
	 RWn6X8vVDWRoLwjaBD1+X2i5QBsUpImv23+GthS9n669vkAWXiCVvgNpwPp69kqqfnme7
	 hyI90xXy6q+DtuU2xjgrxgmQEXLKejuiCg0e02SE/KIDlcpGl0kAKSO5UpFfMymNo1UO5
	 0LcJ+7H7MwBCEMBCFtO/kws+x1iqB/zFVAST6oDevT8tCamqwWPErMdqKMFqZmYuIFC42
	 wHjak+LzZk4SsXFoqattg21HIjzpw09BPjxKXTKy9Wnc+FFbGCp54dDr17mXuRYp6vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rsSBLH0O;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7EC606A322
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B7EC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rsSBLH0O
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48df3912dd2so55705f8f.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 04:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797338896; x=1797943696; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YQIzhdOHbOJaItqmLzvDwVi6HAr/b6j8Fe/cg4r9FaU=;
        b=rsSBLH0OLHMosStl6ZrfgErk28BK3G2+94VcTg8CTNUZFUPXn1U5MmkQiI7kEsBUIr
         VRUmXkngPhNUd4uYSYIpk4XMTd9+1O1NK0l45aZUrr2+34WgVIVfLo/yek/dlrv2z5IR
         /SBXHf6EEaNINK47M7dExbyg7eVQRYkSRpylYnknmA9ybF21UzNS+OY1B62vlsI/qpAL
         aTY6awPG6SM7W/jm4kt9EoefF6mwd4q09b4Lx4jZrG+wJ0zs0ggsvJ9Mqv01NCcuPMEa
         VovbjQXlkIGUM3WxbvcvsQogGjmNT1MyERtpxGj7IylBRDVImrIlNGRLkqqtRKGyG1hF
         KKcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338896; x=1797943696;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQIzhdOHbOJaItqmLzvDwVi6HAr/b6j8Fe/cg4r9FaU=;
        b=K1rMwJbg9tDGMnBaKRDdsesKOqqNGPvwE4EmSdoim3+ee5qLxwB6d+GGF0wGYIx0DB
         A44vJecLV4b1aJU0jOh22egc7+ab45WOQAfrFCh5rWs4veEsebQVaRxGkQ6FK/trn1nl
         MuplhtEy76A0N0YuYWPZRJvMklBHyLxS3eIaBZljXfl1sbnhw0WB/W/GsMFLKjWacKOI
         r2t1eCxhSy5mEQhcMg/fLjtL+I3SUNKpYizfugymRKNB+4b4xR0EYH9SGWecmWBD2Tdj
         QX9ALqZQmaB1GNZo4TM4DvjQCcp5MS2XpUawXLmlVmOMOCFaS2SlU6tGaNeqogWIvgY4
         +kHQ==
X-Forwarded-Encrypted: i=1; AL+hErGdLNbILriLHhSS7envwos+m5Zd/dhD4n4QHwdtoLYGkWdoB+J07Hhe8/QoHNEVKQByIwZ79a5grA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHiWXC+VamWTI9M6/Oo1PK2u8nv9IDuv9lVq/5g/a//fhH3xqd/
	5e5rmuWqPzQRk/QLdFYZFTQKV1GMqWT1VwkBgSZru+IxRiu8MB82XKNW
X-Gm-Gg: AZFdTZf5E+9dEhqJeBvYcj4w3Fhn7G9QP3oxZFo/eOilRSmtzoZECbGgrgHBrpG2JmO
	UELYKGzWaCKvG6/obWzjs3OWWOAisESB2DxK9LPeYu5EK53ZxQq+TkNvqD5bf1+JnxJuFzCeanl
	DeiypvAPVYzHdVwTV4HcjLQKdwYS1YKfaQQZ8QsuGHNUHlx2WLzGj1jC2Nv1TjDSZxeQ9kWxnK1
	28nFIhPZ/ib8hKAMfxTxRbuQpb1ZgNargU5maP2ZeWl0bQMy7cG0G2hvJyKbmNDj3j/kUwSQ7q8
	vqVhHnYn+0yPPl6xgSWkmwES6//4c4gvXnSyf92e3OZYK/e0BEC3ETmufFUdSUdYFfefLr0SGHv
	g6vjfUIcBfA0KrCWc/nZLxl3VEo3+1BMXCnr2hZLrgb8gnAI8gIiDVIRJgLiCqmJsf47vrzHDrB
	1WypX/iL1VpeAaGCkRPELcAh7i+i4X5/aUOSfon9jO/trgt0ArtxX77tYadILwbixrTDJCKgkHk
	CXyY+pjh06muyiinKxks0YDlLPZnAzF8+ibgVhW8E33QttYJ7Lhvef1lS3gWvX1nHRFpF5cPmlj
	tSsRTqdVAdvYpF+sRP9XYW4dfb2B20rWaNZM0sJdG4sh9dlePUiUYoliIDFJt9RgFmSKAN6UlFa
	wLEpXFDuqMmEXfNIlFm0sr6s=
X-Received: by 2002:a05:6000:3112:b0:48e:5d5e:c27b with SMTP id ffacd0b85a97d-4e3e4113360mr22846404f8f.6.1797338893947;
        Tue, 15 Dec 2026 04:48:13 -0800 (PST)
Received: from scheduler.schedules ([85.100.68.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95802edbbsm3787033f8f.0.2026.12.15.04.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:48:13 -0800 (PST)
Date: Tue, 15 Dec 2026 15:48:09 +0300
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
Message-ID: <ayExeq9UAtv8jdDf@scheduler.schedules>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-6-vincent.guittot@linaro.org>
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
In-Reply-To: <20261211141119.1442608-6-vincent.guittot@linaro.org>

On Fri, Dec 11, 2026 at 03:11:03PM +0100, Vincent Guittot wrote:
> When several tasks wake up simultaneously on an idle CPU but their prev
> CPUs were not idle, their final vlag will depend on the enqueue ordering
> as the first one will lose its lag but not the next ones.
> 
> Reset the lag during the enqueue if no fair task has already been picked
> and set as the running task.
> 
> As a typical example:
> - CPU0 is idle
> - TA with vlag 0ms and TB with vlag 5ms wake up on CPU0 simultaneously.
> 
> Depending which task grabs the lock 1st, the behavior will be different:
>  - If TA is enqueued 1st, TB will be enqueued with a positive lag and will
> be picked 1st.
>  - If TB is enqueued 1st, it will lose its positive vlag and both TA and
> TB will have 0 vlag when eevdf picks next task.
> 
> Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> ---
>  kernel/sched/fair.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
> 
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index b0bfa5d98760..be48bca84081 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -939,12 +939,21 @@ static __always_inline
>  void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
>  {
>  	struct sched_entity *se = &p->se;
> +	struct rq *rq;
>  
>  	WARN_ON_ONCE(se->on_rq);
>  
>  	if (unlikely(se->vlag == 0))
>  		return;
>  
> +	rq = rq_of(cfs_rq);
> +
> +	/* You can't claim any lag when waking on idle CPU */
> +	if (rq->curr == rq->idle) {
> +		se->vlag = 0;
> +		return;
> +	}


Shouldn't we do this when there is no fair task in the rq? Instead of
looking at this? Let's say we have only an RT task TB in CPU0 and TA is
waking up there.

In that case this is false, so we don't reset TA's lag. I think we
should, no?

Ugh. I'm going to lose my mind missing too many things in my reviews in a
row :-(.


Thanks,

Kayra
