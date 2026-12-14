Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797258829;
	b=mZ/euVPIm2nRJMiRMS7NTaqwRUhVrkIwmzEhiPQWr5r315bK0LJnzkeAJSBIbYveoZuX
	 rDhOvEiFF332ZmBz0Qtuf88IUS2Skxb035gRiY8bCzemtE4JYq221IGEHovLbc+MR4+8x
	 Hb7+Ag1XdueqKzNtVek2dGNleYF8y7rjAnD7+6njcXoYEAPcULb7elgnu6Jtsjkb6Y9Hf
	 Dhq9QqtYnu1fNmqLH9pKDa2R5ZLc9Pszud4vzhLZUr1uFwEoo4houDeO5vTFwB7woY5IY
	 GrLHZP+Vs9FIK4nnlO0WcPfrrjFeC6WznkPLVy5vyBV4o7Cn1/EqvrISpu3fA0nc51g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Z2sZk2uaz0RlZZl62gklf1QLOziu9qTy6TDGBDX4xp0=;
	b=DENHRi/hzIBk6U2roGAW7hqZGPWtMWC2TZNkex+XVlAeNgNm92ZIK+Y3pB0FHpU14MFV
	 qXg/RT7gS4ZaStG3T7RpH16MmROEwQeMQ1wGK8ZO+GA785TPaD9Pk5veMA0ZGxCeJyR8G
	 NgLyHeG5yPwV9Fbllb6iJ1UMc/nPEqcem5Iathmo2R48rTwvWh0Ji1kGUPGU2noAj36j4
	 cu1YCKMSI72punMc73kjyPq1EH4HP4IRAOijn8YuMwQex5it1nKfA8liq/YqeCEfjJ/HJ
	 J/I4ub5d978+UtrwSsVGlsFEDP3vdnDiSLZZwqMqmYEPbT4TMTUlqSX1DE9Yia4/yZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jnwkDlOI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF772606A31D
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 14:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF772606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jnwkDlOI
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso3778324a12.3
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 06:33:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797258827; cv=none;
        d=google.com; s=arc-20260327;
        b=TGTg6KtaIUf0XawuigRIBJmqSy99m73QGB/ehYW6+KvZeAwg47kieTA0ecP2JiJhiB
         HC1b0ZLwXNMz7fOdQ+HiitsFiXfzeXrZEQs0utdKciBvcHizC82Tta2WO7eElnbZZ7lf
         JREh1jvihRBGj5SSjSCe1SCD/vGP49I5mJ86qCyc8iLlLig14DzeO2jctbf7+JqT7fVh
         iVdxso56DYwc5iqZkrA8ppbBnmLwfm/l5dP2DpAND8sBIVHEova0ZCMRJ7+wU9RXSaUu
         4PUaHPAUgqafU80kDQIsp3z6QyIv5nFzZslj35baXIoxXxzruNyH8kf0eqlCNKeETc4Z
         E9Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z2sZk2uaz0RlZZl62gklf1QLOziu9qTy6TDGBDX4xp0=;
        fh=z2YD/q9MgmPK2zcoGofnS36gbdbtNYz54bP/AnVggN4=;
        b=ME8EN/CW89weodryix4A3rSbLygmsiNQEwucOu0ga21gOcsLcvws4f0GCGv/KC8dr1
         aolih6QC/WaiRvZx4K+y+HXC8l9KEpLXRMq/ufNuHtIw3y8WkrEwDTB1EuhpkKpe6Ndi
         A53f+XJ1oh9qhnnnpZJ0GzcrizQA28lNz93OCb2aNWeF0A5Jj64VRAgaluzcbJgQ4zWl
         SiCj9tmWGDffKbSf9U0HfILrlc+le529q282lYKHMbR5LJiTtMI4P9ixnWupvoaNBmHt
         DMgfhvvxYkTad8Y4TmtfRtSHFrz7OqlCswB3qXiVBzBcuCyVGsYG1+xDaXxilxT2W3ct
         iQkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797258827; x=1797863627; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2sZk2uaz0RlZZl62gklf1QLOziu9qTy6TDGBDX4xp0=;
        b=jnwkDlOIuAJl0pm9bgR9v4LcbseahdT3A7nzv1MmFmiWWnNQUAhjGU2+yGf+LZnGG1
         ph220ezvxqz1GQOxzjRcGkhqxvZ/C+uHgj7yN9wtRfywFxzej+LQYAQMoIQJhhmZYEih
         HrwRBlTSfDs2cfZ47zaHtUA97AfTK9wyfV/puKNv+VGebcglOQkqQ1pfYWyaujjp4DBm
         Z8LS4ASBLQsWldIMIKkrbgaayf0ka1aJUeWd2DL5ENqpeF0wwRmzsKfPpsuLqrY6nIbp
         bNBJgTAok+BWSUuqRlwdOpNwcywrnsYW2GeQY/fYe7XHdWs4YirxsNOPQkBRdvxRGqnc
         +WLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258827; x=1797863627;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z2sZk2uaz0RlZZl62gklf1QLOziu9qTy6TDGBDX4xp0=;
        b=YGu+bupyLKxEy9ILdeMYbMhAC9NPn0hZB8//7jsFUq5tp3ttuNLqkLb/mLw0WvFj63
         mRPdIVnx6z3d7fjjZgAMZQBfVpZqucOOVN/1cbwHSq2N6XccvpekG/UEpLv28/hUVQs5
         Sa2UpB78kvQdOGMvqhbuN8vNze6m4qAmDxJqCrS0GHEClY2tvA4L3z+K3esCUYMAtQQ/
         pOhBsR+lDz0Vil4ud3LzVA3qabqlpaE7IZs3s91WrQ3cuEzsLIsfxRsdZ6IHOuRS6Ebw
         i/VNy5d+0dGLBI0aE2gRmt6NKe9VfyMM+Is3UFiUfsRVAnwo9q2H/m0kjEvrDXW74Mb2
         ZVCQ==
X-Forwarded-Encrypted: i=1; AL+hErEC+Cb7qSD16UUK9d9lCnzkpUAQGaW2yUVveBvtGUG2rmoBT/SdfGn3quZLI7/+lkZsqFjbip082w==@vger.kernel.org
X-Gm-Message-State: AB4q+uERxU/ptyqWsAOuVKsM4F4yqkfYZkoK1zvOIFK3Wn4ssWPXQ2CO
	wJVZYDlARp5aTJ8iBRNMfLVTNDWZZrmPYqW+Vcd9MzoZyhoaOkqs9QOyV81tRNC5Smht0OZfKBt
	rNwUN85oRmc23lA6bq5bOJPJfapeoidqSg6PnEYfyRg==
X-Gm-Gg: AZFdTZf2X2VtCKTvB9l/y//+MsL06EoCOKB1iYC4AWKG00M1pt4Vd5Kn22W2S4uW0Gp
	P2jhBUBtF6mzqv470R61ilpppbrpXivzgdmrXZjf7rR7XyNYvhukJfIhadM96ieH2Vk39JE5MqE
	k8FYeXMOI7xl66vOIaVA0IxrcjZAx1/usev+R+nksJeg/1IYYgIVHc735McHizJ5jg9Fy7/D9Vn
	fQ2keAWqvhww0rQ9IlWXZR/byi5AD8fKP2xFmNg+5lelKyQ7FyWEhbgAytrV5Pk6H32HWtttL9/
	DUjI4ThEbU1Z43k1yssoPeORYu8pEL+DgpjvM/mwDHaTxF4xe731PJxMkPV8sGFNuZfAyF4JiMS
	tNCpOO7PraqZriB7N/isGTl1uxWEVHBOvTqQU4QleMuJJ3N5wx0zY33MXeXmvZ8nZUmhH1g==
X-Received: by 2002:a05:6402:916:b0:6bb:7b26:d01a with SMTP id
 4fb4d7f45d1cf-6c5c9563ba7mr1692354a12.11.1797258827103; Mon, 14 Dec 2026
 06:33:47 -0800 (PST)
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
 <20261211141119.1442608-4-vincent.guittot@linaro.org> <77d48803-c571-40b9-a3b1-b6ba89356400@amd.com>
In-Reply-To: <77d48803-c571-40b9-a3b1-b6ba89356400@amd.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Mon, 14 Dec 2026 15:33:35 +0100
X-Gm-Features: Aa3M54q7dQ-Ulq_ZBEjdnTNv7C6FJ1VQL9GenHoolMjXa0dwl9AH3K_ugbpCRJ8
Message-ID: <CAKfTPtDYqfrrphVxGtvbwGkhXMOxPZjxRTuLGtrYEiHOf6B-1A@mail.gmail.com>
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
To: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, linux-kernel@vger.kernel.org, 
	lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, 
	tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, 
	tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 10:34, K Prateek Nayak <kprateek.nayak@amd.com> wrote:
>
> Hello Vincent,
>
> On 12/11/2026 7:41 PM, Vincent Guittot wrote:
> > +static __always_inline
> > +void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
> > +{
> > +     struct sched_entity *se = &p->se;
> > +
> > +     WARN_ON_ONCE(se->on_rq);
> > +
> > +     if (unlikely(se->vlag == 0))
> > +             return;
> > +
> > +     /* Lag of migrating task is handled during migration */
> > +     if (flags & ENQUEUE_MIGRATED)
> > +             return;
>
> I'm wondering if we should preserve lag for enqueue from
> tg_unthrottle_up() too since otherwise, a throttle event that leaves
> cfs_rq idle will always favor the same set of tasks - the ones with
> shorter deadline - after wakeup if we reset the lag everytime.
>
> This can lead to tasks with longer deadline never running since the
> cfs_rq is throttled before it can run, and on returning, the ones
> with shorter deadlines will be preferred again unless I'm missing
> something.

Fair enough

>
> > +     /* CPU has been idle in between so the lag has been removed */
> > +     if (se->vlag_seq != cfs_rq->idle_seq) {
> > +             se->vlag = 0;
> > +             return;
> > +     }
> > +}
>
> --
> Thanks and Regards,
> Prateek
>
