Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341771;
	b=GWnytUI5q7AH5oeRayhedxR+d8fZOIpqCfb2VrgpJo6FqXUlrgVCl75wEScCRISH2feM
	 blESKUatgbq5kNOzF1dfg6S2visCZEWUvYeyetxrUgjojU7onYb5Tmp60jUgRBTqDYmue
	 r7noupRJwmfAA4h5PkiKGEtv7fZHCgHdn11BJGmDvGMKhLC3g4wE71kOCRrw8gHGpc8/F
	 Str8sKy3v8/3UM2Xsv32bFQtdLzu8gENZjggHpZwiFwaCGyTOtosas0efeZb/5YNwo2Xp
	 qqZ32za6laGV3rzrk8QJXNFew/ul9hwLq+vhLg8hAI/Ex9O50Urpph7dEesIzR0KiEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=KgcwscjvSBm8+ZJzyQukJDoS4Yu5NENWsiawx08mOcA=;
	b=QG5ex7kyahGuTNLZ5v2FjF6EFlgSWOejTiZFrNzvXxBrFvlm7q4CJYwxANL7iONi3KFD
	 AEjxHbqZD8odDUqO/PIXGsN8umBEJe+Tv2WJXVcB8uau0Lx1AalMWh85cOwYG2KN8kTFO
	 MAUWEK0mX7FuMU9xuQzI0er1DoCVxclxVVzGD87ivulFtlx1wZlMVVrRgOmdaB1zA8+5O
	 oEqd5SlevGdMESJIT7AjcNMLg7L343IgCy0Fv7IG4VMGYrssN5Hunw/E4dZfGbCIbGk5y
	 SSWUIOjvv+AdUF55fxLPGldKn66LLAqZ9yv4tcfe+dhkpDUqFBXK3lTFKtNMLA1BzIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tBxGxcXv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100C4606A321
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 13:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 100C4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tBxGxcXv
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso1936596a12.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 05:36:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341769; cv=none;
        d=google.com; s=arc-20260327;
        b=VmEVBLbdQMxUxq3ZB9IF8CJE22irWmFGrPNM5m9ki042xz1ehDF6XLRJax+zE62HU1
         aZUph3slbQ4qcbKws8+sb3zknxkxHMi6XuqvrVSmpdNymDCpU4yCbjf4iq7GsZVz6sgO
         +4hYmAxNzCvU5/vWLNp20/CrhA+g4byXBJQVKTMA3gQN5+m8QwIFhhG9tzFnrUV7fLYL
         /f4QLChTRnsWyoTAN+BdyZn/mkXkhb8nX1670Fi8S66/ZB3YBasz5nj+UTIvWrB7GnGX
         /0Qjo5EN1kQGoxQzsWZet8gGNkF7w+yuNvfWU2RHUUHA9Gqqfz1UAEYxfG2uisVt6aF4
         BU3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KgcwscjvSBm8+ZJzyQukJDoS4Yu5NENWsiawx08mOcA=;
        fh=SvdHiy52ZNEUQx7U+GmPUU04HyGJSUOuZolszYyKgws=;
        b=sIjLNSVASq/kPbJBDzOmdcsFWtxDcrzD8RWPaWyvv0Sf7JfO+PfEgOT47V9biGaekT
         8ZzM66teGsa4XwVQnY1tstZDI9fNHj/ECP0fdTHjHdf4GWIKi8FVNpsk3y0tRqoGEfD3
         qmMR5OTD/TAlKxuvmcIrJ872xvyWGkzNIddGZJJCG4wt0EeSg2pvaTZLTro0koyCf2n1
         CyuXrTMWDN6swFDM80UMO8H5HEvkbMFE55Qx9Rv9qo5izVnwV7jDGwMyp2Fcqj3wIrFs
         VfAVTeQrCL1B3EWGpvK27OY5+N5tWK1NxbHtAclanetIHEhpHXwPGRBzcX4QrEiEvnxY
         JKYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797341769; x=1797946569; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KgcwscjvSBm8+ZJzyQukJDoS4Yu5NENWsiawx08mOcA=;
        b=tBxGxcXvRFplS1wxS6DwSVahQ7iDOihq+q5hp7beENNfX0QNF2IpwWXR0sRWOzjw5a
         nohvnFVmrrdriIwclV7frLm5ezNMwYg/79BzELfpEzIOLO8dq3loZGPxM08Mvn7Hngd3
         ZwWihiFl5+IKlKIg7JcHBbIgczIAlWTyOx3mvlehdrRghHNbi+pQg0h4gklypRoqkNd2
         Uls8ekAEjoR0wyF8Xrso9UuW7NFPLWpCM0+MguilKlq8aNDwYDlua79Gu7jCHw2nR/3Z
         FBZcwNJNHupLXTx+1dwE/BpwL7FZx4ppM5QpGZbbd7GkuASEEWYonmXlhwU63cokMrn0
         tjSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341769; x=1797946569;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KgcwscjvSBm8+ZJzyQukJDoS4Yu5NENWsiawx08mOcA=;
        b=LwU8G7C01MEULsYVUxjaYZLH1y6Ubb9omrxkrf6vReiPeP6OXZYWgrokcdKEG4neiY
         H5ASwJ0nYRRB4GTQe2eBBgzAdNNtygs74La1bGRznSylyPUMdPwZ31EJA4ga306iYfLv
         OoVI6I3JhD+iRWVLcefVp2iOEcWrpWVxkEVPrTahBvTKiL0AvxzWomWYGPfqcBIehev6
         yRo9GobsMHkuTaU6T119kVbtOv/tLCZkzvL52gW/+S1cYg3obfo9zLGWMYLjuvcdB8mt
         eqTGb14zElSbCvbse50zrV5L1Zzh6ZGF3mlkFNpqOxNH2aWkDyNiujnHH/3j+jNwvOUK
         BSJw==
X-Forwarded-Encrypted: i=1; AL+hErFTTpvY3GxnsrcbeZrR+uuoSf6O5khfLhqrwe7SEiyi4en9PUe0T9R5iW2EiydiBTyM8PW4b+2QzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEK8i/pR37+4XXXaiK/6rgLJ20LTwwvJtrT7QWu9wNGT4MzDiBJ
	P6h0AdLtuXZ8PXVVP4nvZ4QWYVU4lftKsODx5xcB3mEXGjsNb5H0+GqVNanp8zcvGTNZqivk2Dx
	G3g0TBXrzxdAVhVxJ/8bRh6wrp7zCVI1qKmkA/NK1fQ==
X-Gm-Gg: AZFdTZd0AFvzuTHC9MdIa9ClMn4TnIUqsjMcBul4/lDDDYbjE9qsb+mn6YkisW5hvPr
	6SviKAQxQpqo5HnvMQJS4WKpO5i68vtX/2qyYmvjnBV1xNJ/qssHek7kAPmG1ZcwzO1O08W97+t
	dF78itnFzqFKOLxongoJPxTmG3mRENPcxVlhy10OJ90u+tdcHCQ7em5oIS7vfbBxrJixflDzv/D
	+TXFTXykprlZvAc4ylsinqcaEr42PvK23uMwC2am4MmovVszZxXcBQa61iKn265PR5qeEaxJdZX
	q5nnmipktDJyiVCGWRQ3fZKlTyXJqgY1pyT+yFbW3jobJ/2XNplnOtAourwtbOxmD8ITIL6Xx3F
	3TTaJa/GauAv4vdpHIj6T5HvP/A2EzV11EYPar8xJblQw9hS4HS9GpQXT+DF+0+2gj5X3OOMSKA
	wbGmmwVj2Tpw43MA==
X-Received: by 2002:a05:6402:249e:b0:6b7:8b02:726e with SMTP id
 4fb4d7f45d1cf-6c7c9ef6ff9mr1711795a12.18.1797341769335; Tue, 15 Dec 2026
 05:36:09 -0800 (PST)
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
 <20261211141119.1442608-6-vincent.guittot@linaro.org> <ayExeq9UAtv8jdDf@scheduler.schedules>
In-Reply-To: <ayExeq9UAtv8jdDf@scheduler.schedules>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:35:57 +0100
X-Gm-Features: Aa3M54pF1-5ATgT41EY8np-CJN3QqscH8kfwDAjAHjtFmZnn6VR163ZcVA33ssU
Message-ID: <CAKfTPtDtcNx2_teK9YWRk8E1j3w2KNjqNvU8iHDfoacYHeNg6A@mail.gmail.com>
Subject: Re: [PATCH 05/20 v4] sched/eevdf: Reset lag when waking up on idle cpu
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

On Tue, 15 Dec 2026 at 13:48, Kayra Cizmeci <kayracizmeci@gmail.com> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:03PM +0100, Vincent Guittot wrote:
> > When several tasks wake up simultaneously on an idle CPU but their prev
> > CPUs were not idle, their final vlag will depend on the enqueue ordering
> > as the first one will lose its lag but not the next ones.
> >
> > Reset the lag during the enqueue if no fair task has already been picked
> > and set as the running task.
> >
> > As a typical example:
> > - CPU0 is idle
> > - TA with vlag 0ms and TB with vlag 5ms wake up on CPU0 simultaneously.
> >
> > Depending which task grabs the lock 1st, the behavior will be different:
> >  - If TA is enqueued 1st, TB will be enqueued with a positive lag and will
> > be picked 1st.
> >  - If TB is enqueued 1st, it will lose its positive vlag and both TA and
> > TB will have 0 vlag when eevdf picks next task.
> >
> > Signed-off-by: Vincent Guittot <vincent.guittot@linaro.org>
> > Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
> > ---
> >  kernel/sched/fair.c | 9 +++++++++
> >  1 file changed, 9 insertions(+)
> >
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index b0bfa5d98760..be48bca84081 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -939,12 +939,21 @@ static __always_inline
> >  void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
> >  {
> >       struct sched_entity *se = &p->se;
> > +     struct rq *rq;
> >
> >       WARN_ON_ONCE(se->on_rq);
> >
> >       if (unlikely(se->vlag == 0))
> >               return;
> >
> > +     rq = rq_of(cfs_rq);
> > +
> > +     /* You can't claim any lag when waking on idle CPU */
> > +     if (rq->curr == rq->idle) {
> > +             se->vlag = 0;
> > +             return;
> > +     }
>
>
> Shouldn't we do this when there is no fair task in the rq? Instead of
> looking at this? Let's say we have only an RT task TB in CPU0 and TA is
> waking up there.
>
> In that case this is false, so we don't reset TA's lag. I think we
> should, no?

This change is really useful when there are more than one task wakes
up and is queued simultaneously. So for the 2nd fair taks being
enqueued after 1st task wakeup and enqueue but before sched switch
happens, there is a cfs task enqueued

>
> Ugh. I'm going to lose my mind missing too many things in my reviews in a
> row :-(.
>
>
> Thanks,
>
> Kayra
