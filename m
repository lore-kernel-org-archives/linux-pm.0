Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797592461;
	b=aSMGLwS6enT1UIa3PyPKk1jo0Gu9MyF9ORHJOzwDe8c3eWIwwddQtVtL3neXunc+EelW
	 YZjW2PvmeWlGpUexXS9yI0+217yPCOHu1/Lq30Xi9kRPpvPnrdMlbU2yF9nGz2Yk4/WyH
	 PY4Gnxq+h97TYexB/d03ao3C4Gm8ASODW91RoticqTuClBIP3PkREsB9BnF3fKNKOv3Ge
	 IblJMzzj7BggcHxaqoyKckE8mcNBHdPAh3AtrhgnXdmNfuctWBCTW5eM5pgFtT/Ft1qZ1
	 OAiTJha7ZWDv+TYTDSay7o4aGCDe7Qw15ikFBppYTOcuGdKxWXU0DvGQkKBq+qLkobQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=W6hDXFUV/Q4i9JUsmo45r0XTjqR7yGndPcQEgkY7trw=;
	b=DJNGiuhzTuKSarj8/rjRVaceHlKJ1rAlyi20q6bRN3nn4V23pn1Hl3X12vl20M2FocOY
	 kSf4UsFrWJRtSPGfzcIQvs+xZ6oqXTAL4wPaU6gEx2VHEKpjJEUch7eTFGNvHs1AV47Sb
	 iLjx3wpH7fxm9q7Af7OTnKmQfkMiu+dojcWM8Qw2no1x2jlwudW6+XyBrdwZy7eBViiIP
	 OUEmzb6uXVAd9AyRtRKJzoaK6us9lbAj5SkjdPZ1eJdwfyh1NeVT1V8ROQJkl3yqiFGZF
	 zAOU4XMzyWb8ZMFUB7exVIXtHMa7vF1S3dUxhUXcqtJbumolu85hrrnx85ANrhFSEVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xKHkuTk5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBAB606A32D
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 11:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FBAB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xKHkuTk5
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so2074266a12.2
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 03:14:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797592460; cv=none;
        d=google.com; s=arc-20260327;
        b=bHmYQMLyi34uvCbyZ3yXlu7aUr9c2jOrNlE8Guhp02Q8SGDPp1gFkQTM/fAmwcC/Q0
         UB2dW7eh1IM6MNaMEssNyfctlAswZstSw5V0WJq5Cidt1SVI4Wx6kXhdmV+fRP30aay3
         UsNKWePv9IcAgGLDHVryrYzxA7sYZGOwWUN0oXgfC/8ah94MlrYomESnbXkbSvsjaQDC
         xc8UVA5Bw72c3BzueJkBS1ktbk5M3DkBBiGUsi7qzHYID96E7g0PvHTrZ/oMgbIaCiAR
         i/sP6iqZA7dML6H5MxBH6rdSTUoHAhbilbKGnsir3dJ5fghM7ZahlMgHwSJxX6qWmD/1
         EJ6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=W6hDXFUV/Q4i9JUsmo45r0XTjqR7yGndPcQEgkY7trw=;
        fh=Ok9rcMpxPsDqwNYRIJ7nH2G6zxni4Jk0RSWhP7cQd0Q=;
        b=scU9FPzSrV6oEGbtt/VqMUWDBQQaHajTKiEZMrPxF/89vfvfXpON8exXDTMmNxHtky
         GdohOD6uB5uE/GpMDu7R2XYC51rvNds8L8i3AkPufTJ0TK1tesHRduFWzllhZbMHGqjR
         5plDywFiaWGT6fi7YHbsxXsqh5MvS4qADnOBT+Mp01pteE2qS0DHMvAnyhciJwFaYBwA
         +0ZyOOAB9TGS5UhHON7w8+S3Zlo2ERvQnd9fiV4TyOesqubc4j5+AgBEKU89Wf2VLpqX
         SzH5wDV++SPJumGbI4Eu4BZWWDmw/bXSXTg1R6+czXBLMac0ys6zwFjDx20z/tgIyqem
         NRig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797592460; x=1798197260; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6hDXFUV/Q4i9JUsmo45r0XTjqR7yGndPcQEgkY7trw=;
        b=xKHkuTk5gWU8Mw2v44N9Icgymr02oWV3pnucQPSrQRnaPOFsQiLi7G9u1jW58iH2fr
         RRVs3m3z+Dt9aXn4xJvI7i8yucVegxRu0Yyym9XTV8OwAe6HbpNx6xzWIEPM8Fj5lE0R
         Q1+0AU9WXuieJ9Z7DUKpGXRMb1HywEwbaQHe07rBD+Q7bz7wAoudFDcJC5egXC0QOVjf
         RBDflx4UQVW1t2CRYgs44V/ZSc0fu/UjdQamyCFTNF2S6w8DQZDxaFVMzi/Sjjd36Dub
         M1MofXYU/lMQueMPi62V6BNo99vTRcr2WLiBXIFx8VC4wrQBRfgfBlqg1iOm6NGPd9qb
         Ou9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592460; x=1798197260;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W6hDXFUV/Q4i9JUsmo45r0XTjqR7yGndPcQEgkY7trw=;
        b=t2JFdYvlNOzo/wZrTknUgRLa1yGLMUJ/0KjJHpQs3gYpVXws2I2X4DH9Na2UEHljNd
         ZYeyGQDf+t27jL615hn3NSEiqLWbUuG1V+uK+K4Jp2z2lvxAmTlmbwT05B1Q5cvfmAEm
         to2hY53i+CTzoAyU6qHrAWMgnx6VQwrFo6oCLvVHDSL3Y8thMuCDmnkBEKEAWJtj0Asu
         6IAIp2gqK46JyWKYzHSd7EsZqA+qi4feLcaGGVWKFjcxn28Ky97u0rTWWg744SBzP8o4
         8eyzFk1VX/RVqigLex+dccUk+QmPIUjTzGtNDvthONeDkxQK4lqNrfv5QbyVI+4ZmNHv
         UBXA==
X-Forwarded-Encrypted: i=1; AL+hErGHuNbVOM+HxiJ3L46OK9rvfuXF9sXUGCZCPGlqCCOKQN41dWoyi9Ejib6VKPVUl+uqnXy0alzPEQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGYV2K1hB68OxnL9X7yFJ1Zplb/VLWptidtIeGxCirScavIK+mZ
	Qs8GRhMoNbKIwuTnCZ07bwbM5d+6uBOXXu6o5eQDJwkQ81E4ePW8nHoLzWsV0mFx27A3rRoQRbL
	j5IlTZ+lTLhoYoMtRnRItyPp1gDaztImYKq+Ilf341A==
X-Gm-Gg: AZFdTZcnF/Kbi0Jaw1FGn+D8na6/4A0FCFD8yPTdC9z43d9xUq8+thXuL2wxEReiC5M
	4L3aV4Aa13MZ1b1Vxr/LbVkhFFyyLev+XMtNbk72zawyF5dhYBctoYmw4F3idADcWq0TPP6m9H8
	iGBwmPBcvxYcxGbsIMsDmGO+y49H889rGlKYe4cJ835KE7DNjr6/q7POyR4zBsKNQzR9uk0dJMo
	dCgMRd5V+dcaPtvmfhjLWshLahCoHf9zi4umH52VfmGftoOIJdSvBLVfzyN3gLdnxegr2WzQmaD
	JjxiK2hRt6kh0XSgMGnm4wKeUilrQ9vGNnEDRSzxRiIGVVlBuvWFbTc1Cb34rLdbeuvwh1Yvtqz
	JN2xfetdeOS0m93K4jRJfVafyVSBQHZ/n34vvlz8eo/oCyglYqcHt8VGx+A33bzymIMx1m3tglN
	FbbFh4bIozOjLBD1A=
X-Received: by 2002:a05:6402:3514:b0:6ba:3738:aa76 with SMTP id
 4fb4d7f45d1cf-6cb3576d1a2mr3048640a12.28.1797592459805; Fri, 18 Dec 2026
 03:14:19 -0800 (PST)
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
 <20261211141119.1442608-8-vincent.guittot@linaro.org> <20261217153818.762639-2-soolaugust@gmail.com>
In-Reply-To: <20261217153818.762639-2-soolaugust@gmail.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Fri, 18 Dec 2026 12:14:07 +0100
X-Gm-Features: Aa3M54ppd-F3yjcPJcgythkP8xdn1q_wWMj2j0V1f0o0xhBml0Ql8Y-rWVa6YOc
Message-ID: <CAKfTPtDTTvTr7Z=mesXO8fSYG1O-DHbEPTBNGw1o8qRCqT-ddg@mail.gmail.com>
Subject: Re: [PATCH 07/20 v4] sched/eevdf: Add min slice check when selecting CPU
To: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, qyousef@layalina.io, 
	christian.loehle@arm.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, 
	kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 at 16:38, zhidao su (Xiaomi) <soolaugust@gmail.com> wrote:
>
> On Fri, Dec 11, 2026 at 03:11:05PM +0100, Vincent Guittot wrote:
> > Add a new level for selecting CPU when select_task_rq_fair() fails to find
> > an idle CPU. This last level compares the min slice to select a CPU where
> > the task could run 1st.
>
> Looking at the new rank, the busy-CPU case is still rebased into the core
> tier:
>
>         } else if (fits > 0 && task_slice < get_rq_min_slice(cpu_rq(cpu))) {
>                 fits = ASYM_BUSY_THREAD_FITS;           /* -2 */
>         ...
>         if (preferred_core)
>                 fits += ASYM_IDLE_CORE_BIAS;            /* -4 -> ASYM_BUSY_FITS -6 */
>
> An idle sibling on the same partially-busy core ranks
> ASYM_IDLE_THREAD_FITS (-3): choose_idle_cpu() is true for it, fits > 0,
> and preferred_core is false because its sibling is busy.
>
> So with has_idle_cores set, a CPU that is busy running a longer slice can
> outrank its own idle SMT sibling (-6 < -3). The wakee then preempts the
> long-slice task while the sibling stays idle, which reads backwards next
> to the comment above the rebase ("an idle core is always given priority
> over (partially) busy core") and to the commit text that this level is
> used when no idle CPU was found.
>
> The case I can build is has_idle_cores set for the LLC domain while the
> fully idle core is outside the task's cpus_ptr (or does not fit), and the
> partially-busy core in the mask has a fitting CPU running a longer slice.
> There the idle sibling is never ranked best. I might be missing a guard
> that rules this out, but choose_idle_cpu() is the only gate and it is
> false for the busy CPU.
>
> Would keeping ASYM_BUSY_THREAD_FITS out of the rebase (thread tier, no
> BIAS) be closer to the intent? It would still beat ASYM_IDLE_THREAD_MISFIT
> but lose to a real idle CPU.

For the core case, we have the following ordering:
1- Fully idle core that fully fits
2- Busy CPU that fully fits with other CPUs of the core idle, i. e.
single CPU mode and no reduced compute capacity because of other CPUs
runnig on the core
3- Fully idle core that doesn't fit uclamp
4- Fully idle core that doesn't fit at all

All idle thread cases come after all idle core cases including misfit
cores which come after Busy CPUs with other CPUs of the core idle.
