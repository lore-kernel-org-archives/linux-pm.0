Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797340986;
	b=IH87VirEw6ECINTGHdtXDz5i3WVIbLbwjg2PoNzR0yUple61kmfHSq7mFy0vR3oKDuab
	 FlVEPofwD412ik/ovXSmM+1estyW1AXDqKXfljQ+9KfcKoQF9pqYWs4e/8lm/btjyHTwT
	 v/CSocJvA0Ls0m4x7kCSwTW3SQt0pM2ezNnESkYzdLaueybFbvavScrQfalnHuBnc03cy
	 GNYVWXpA3W6Lnm4W3ZS1eCopcF7wCRtlZciRuoxD4uyjgG2JAkEBIj5IKtSRqaIWaRveM
	 AzWaqO52L6HVTMh2SZ/nOKHHwO8S+maGue5s9oXR+JmzLZaHqCQY2qUVl5oi27yQqRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=L7mp1l30365YywVwH6FS0nbaIszAuud1fuBSM8tv34k=;
	b=L605lBs0Ksi3/kSO3vOiT1b7+5K1hP2YxseuJGBeAKK/6XCejlO02QMvFFviqptDGGZy
	 qxSupfsEhNDTpzvNSOhf29URdqq2bjG65FgFRPqfftmdj2yEiHO83VeTHR8XY4XulIvPf
	 exfoiNzuLAZtK/X4xW/KRsj8cy5Y07/SlEvWYvkzFH4e0VJJ03QkcEjxxKaFpSVF8Pse2
	 miUKy/6pmzqkhqXMiKCkXBXrY8NSJxZ7BoG4Ei+/IGNv3uBFqcBT+f7JbDT2bLM6RKOOQ
	 iBwvIt8VCpg6/pBLTFZSVkbvKpBFzGLxfzEqmvw7vLU83LhQA28xsD0c8I3YwAEeOIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g3n5cqjT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA548606A32F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 13:23:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA548606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g3n5cqjT
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c36a47e20fso1370180a12.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 05:23:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797340984; cv=none;
        d=google.com; s=arc-20260327;
        b=At9+uJtcvUqpHAyFZWJWyHG0MZy6d0MW3P25Lga023WPkvegRAZajumjlXCEynFkCc
         EQ1Z6/w69WzEo2Rn2gEILuWjsgKFAR4aRI8rYtkSuz5TQWobYwvFdJX2IwwJ7CNaXS96
         RF1dkQfHpiYvpUdGxKWrdQJ8kIow5lBRGujpzGrMIoS/cOnM133Sn8u43qafOcQ6VL5a
         pAh0MAfpFs2zw/YZD83+WQfhlnowjxOdnlZtRW02bqe8VXunkiFvHV4JmkVhRJf6XAWk
         4QVMYu4lPfdAROhB7H2kldy2y3aVlr1ZordKa9f+COYmrSddSC020+aNQQvs/2LKdoRp
         nGBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L7mp1l30365YywVwH6FS0nbaIszAuud1fuBSM8tv34k=;
        fh=FNdFhtB4bFrvZEQQHDE8vbegHoGSG0O3bwf7tYSlmT0=;
        b=YwRM08p5eR+XcAM5UrStvt/DrXdTCBhClD/jmGMwifx6kYuyZlhwsmlDMPrTqqaqlM
         hIc78/S79lzj3w9MXaBnaMbCk6S73jP+ZqMrwgD8jR0qQ5veVByQXdefjqXpA+WO4mpN
         7z3EO3Uce/7cpqwy2cc+sOxHtfiDqMYOqhSO4unzujEZzBzDazoEKqvcy17OezJw7+VJ
         9Bc7u3AOI67Z75OtqHo2OvQ0NH3Q5Dy33r1u6X2qIjSEJ0dx0IMTlrBIWcpsBs2Jl3uQ
         ZrkAxqSqehtULSQxdVcoThcm3nIZRD7Nm7LCL5er6JZ+HD22mj3jajCMxy10ImQCThaU
         4gYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340984; x=1797945784; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L7mp1l30365YywVwH6FS0nbaIszAuud1fuBSM8tv34k=;
        b=g3n5cqjTSl+g2VT7kChrpCbX8+kFuINO+rui7mDPYVox5pyehZTbBZHUPTkCN3vwPr
         20/OrWDNyNvAz7A/Ar9z8BeBdnsUYeRJJHzwe8BhsK8+f9HUECpx+RjtqaLDITe8SORk
         D+UxdUPjwaGEmyd7IgIGGy0O7v1eDuOPvCf4q2lNcanKe9gP13/Npt3LY19AnWLOG3He
         aKBBA1BAiObacV/hp87w8kc7Z3DDa5/TVYHlDaX7M+sB/xv23M69a+JW3ZJK8tAHgH+t
         T8P34zWpdpECow/l68MxckhuNI4kVQOmlCHhiyRubGOx4NmTQy2R0jk1T+TeZ/NOjuFZ
         ZjHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340984; x=1797945784;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L7mp1l30365YywVwH6FS0nbaIszAuud1fuBSM8tv34k=;
        b=lbqRDVc6UTkxWd2BWbncs+6UJKxpKKk6Ut6Drfu7/bYMvfh95pwELgKSujiO22c4Rr
         y569pwF3KL3SMrZNqxO7ii6B0yEt/YESe+CGd162bRGeDZFZXneEfs+f+FFOK59N6e7Z
         QOaD6lhqidAPomFQvg9M6zjXYLSuEWDReBURRM5+Bt5Xa0raNWAV5okxHv4EvFsuNG20
         V9SeSusVp1ZDF0ep3vEAX4KsB3dTXhppCoxQvfNO93BgJV6Nk29pjhkbgw5hsadq6Emf
         5NQPbUDuPUEtCyJXSJzpUzluJpesENrat+WxM+V+oldbxkPAmq8YSlxSZOM7PjjmA4d2
         eCjw==
X-Forwarded-Encrypted: i=1; AL+hErF+hl+IyQVQARyWj/vsXhyZnf2nUMq+/Uvn0giJjxZmOzNZ03r9PuV1PUHc4zdJGHfBLEQRoGPbmw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEXc5tVM3k2PEukY/ixkLcDVvAzuzTKm48L0GnuuGltdvOxK8aX
	5W40B5OWm+m9euRSC5Abr+k9Q8HVNlxQJsMpzwNbGzchDM03meciDoJrhHygZHh4099olhUDp87
	12KKjsQcoh3dB0M0mSXNAj2urkB43fgl+o+rUJG+u9Q==
X-Gm-Gg: AZFdTZeijvNsbIf6MOap19228Q05+o5AfoHRctw/MyRZuO9f9mx3cHcXAo/UudvS3lU
	5sa4LugcLgeC1hWfXB6KkpCwPGQg+6KMHdVQ3+qgveAueFx3963Y7MDc23ded20jN71gLExBTRq
	Uisxj/ZgWSPWDEX4YaI/uvR6lVILjs0yqhhfQJT1FHwfUY2aeOgFh3kfue3Tb8ZISKaRNjKxbS4
	JBn+TRL3GANPpx02OEMgvmX0b8Pim2CQsEuJtPpKDvl8LML0g+o/xqvSuwRyRpA1q6F3T/m4dAs
	cuPJBYxndLSdi02WQd7HFgMi5eckI58C0xluEGc5k38Hh2+IZ29vWgdyWOH5iKUBOTA5FsK6wde
	Y2vlg3HMQzr5y8V3L78mZCrVeurSq0uFyA9q+4kVljdIpFnot+tZMIzOMe7HIi3f7il4L486U9l
	TZxE348uGrU0Y2kQ==
X-Received: by 2002:a05:6402:1f15:b0:6b7:f00e:5e56 with SMTP id
 4fb4d7f45d1cf-6c7c5a0807emr1652119a12.1.1797340984217; Tue, 15 Dec 2026
 05:23:04 -0800 (PST)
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
 <20261211141119.1442608-16-vincent.guittot@linaro.org> <20261215112909.GI1925483@noisy.programming.kicks-ass.net>
In-Reply-To: <20261215112909.GI1925483@noisy.programming.kicks-ass.net>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Tue, 15 Dec 2026 14:22:51 +0100
X-Gm-Features: Aa3M54ruKGkwGrw-kyKgx9cMhnpwZ02MO90Xk_lXNa5VY9xp9cAnAeA6sJe9cJw
Message-ID: <CAKfTPtCZUDTY2-yE=hA_s=ouecNApfgSVP9NfkDx3qvWTmM99A@mail.gmail.com>
Subject: Re: [PATCH 15/20 v4] sched/fair: Add force push task mechanism for fair
To: Peter Zijlstra <peterz@infradead.org>
Cc: mingo@redhat.com, juri.lelli@redhat.com, dietmar.eggemann@arm.com, 
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
	kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, 
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, 
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, 
	sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, 
	pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, 
	tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 12:29, Peter Zijlstra <peterz@infradead.org> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:13PM +0100, Vincent Guittot wrote:
> > When a task is alone on the CPU, it stays on CPU and can't be pushed to
> > a better CPU. In this special case, we use the tick to check and push
> > the running task on a better CPU.
>
> If it is alone; what is a 'better' CPU?

A bigger CPU in case of EAS as an example. But we can image extending
it to cache awarness
