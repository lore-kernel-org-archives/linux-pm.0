Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709835;
	b=4r0IuvUfQ3LSl7lQF/iHwPl7ZFXvQ5xegoIIlbfwNxWofamJBrZekasWspYIVeJn2hWk
	 cJq2WnLCk5k0YGmyG5RpDOlYW4U4GxLZ0HHUbIEV03jIaJb9xbLiDTqYGS4M3eyco76yY
	 rzp+FOXrPCqTg8N790yrk0fawqpZ62XsOSsOdj2UlMFVbbaQ/dsHyeiva46SIEP0BNpIj
	 UR+J5vmpkSo+7oKF+LJratSRcn6z0LW1MZaM6EzTf6g87fYdrFVYpz4VmO0vUgAXQVxTR
	 Cf7zpEqKZ8PoOr9MLKv6vfasK4y+7ffY0qUzK6az0Do26v5Qbkpfse5uwbvo9lc4VcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=bVbKkP2pcna1W3HgqCSc6BF7r5nDeGwrJWB/2a9ofL0=;
	b=3gWI1PVmVJzHOhOUo9rix/NKKJwuMhwcbY+DvbpX6TYXjZOz5cqykr+8GXmmZTY4Y6LQ
	 kXpZYYO5kwrJ3FOaJmbGfzmYu9gvxutPLhE99qqmmVsimsasUxzOxTefrNh+mkRHD6l8p
	 io1Be8Lig1U8dl1qZjqEF9KkSNAidMxJF69ClHICu6JECuBN92hvnUMt4OzLrQyBwK1iF
	 S0rO+kk0Xdc9r1wpU4fbMo1dAdNY25BZVAQJKUsZ/Sr6X6S8rCF+Snh5PeuonhtRphzoq
	 cdWGurT/1jW2qLmWdqhhGqSpWac3w4gf8U3a+gzfP/ioKH/pKHNtW7REvi7tSyEqxNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eYO0vxKD;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7900C606A333
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 19:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7900C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eYO0vxKD
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3869f03af6aso1961359eec.1
        for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 11:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797709833; x=1798314633; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bVbKkP2pcna1W3HgqCSc6BF7r5nDeGwrJWB/2a9ofL0=;
        b=eYO0vxKDCAITci52l/vMa7ImvnzPua7OfJSoVERrgw+blMgpvm/ky53mWUzPV3cXXm
         ZbnRsXE9id9IF9cOwE/9s05DOknnQuovqzK2X5osYwKG+a9g4uUBv8L+rLi8t1UkbMGS
         qli/MnPv6ghI1OZKe0isIB7zKizCznqGzQ3yo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797709833; x=1798314633;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bVbKkP2pcna1W3HgqCSc6BF7r5nDeGwrJWB/2a9ofL0=;
        b=BgMNqzh/5zSk8xmg0TnlZqEDBqWf66s3PMAh2jHsNF+ttg0mGlU/R5JLjen4qnw87P
         0uoYijzq4QjoF2XBOr+1SlKPOXbTso8j0e4P+UaIpn5ZO6UjGSlQwwSIhK9rO2ZO1Dpc
         /5WdlyOBZm9mt/BeDcVEUf6bmLk6qGSL05Qi+M17ersJd/f4LflqDu61FmN0Vd+etFAG
         kaPJkDd79xacahXdWhJZO0T12Q0skqbCiuM8vUVu7vlI8+XsVEfEt4nP/aVF11f/oDRN
         xy3XpYD6BXH5zgR/kkaYm5+aKa+6LLmlz5pKkkafX4ZlRvsmR8ITSBcy1CD9RO28yaph
         xH/A==
X-Forwarded-Encrypted: i=1; AL+hErGwIRm9IU3l2wxvgCNXPqnm6Hmx/db4IxWQSBpi4rhgOfA+tSUEqF5r/t6YNC73DjCh966bKXAd7Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHgKHfNSpHvvWJxIvX262GbPf0eB0lnN6BlRQn6S5ojU4jeRBkp
	SF3Gk3JSlIs2Fz/Knkz50iCME2QGuzPEtZXTAul4plWCFJKpDwaIm2pt+0SVl84wsw==
X-Gm-Gg: AZFdTZeotPHRvdRboEdv8uvZykvLRP04cwgKtzhcZY8NqToJKMiDpSIMUPhzqJvQwN9
	F1ioWnEgXmkvVsaEW/Fv5ILof1SZItFg1pggtJkeLoeBdVn64ygyyIJ2NXpuKjxuAFoMAZRhKwT
	9PxTvW/KnlXL/sIi4cKROORJ0DaYnZAVMqdUC/ARUK5XWDGgUU+h5ZvTsw8EPrdq+HEu+uhhh25
	aO9ZBuQH5FagFptQfdYFEMi/3OEVskiK7T8ZIe3BKmkz5ITs5zK22LRITLQ2UvuCTBj0wE7wxSs
	9xg7gs18eEZHTdvpE5+n/2FTUf7asvncX7rHVZef8RTaZBn8R5v7qOR2S/f9K76o5qspzvkuFdY
	mpnlxIYwdwrrGG1UXx2bwqBHDKtAACWkr07YY17QEqdJWnOnqz3zy4ZP4Lu7cK+Ee+Ov2y/kvlv
	PKT+s4fkP0DEYXLi6kvxH1ETLXSClD9gRIMyuSHtdouZQCFQlYWXzib/6Fjz0e2WUt6+qirxMHz
	P8C7uxXRs63CF1al07gyLTWyfgBuxUfeRLLLzu7BIR+dbKgtKLFNOZPwGKtN0fWycHRotB9S63m
	Zga+bQFzwZ3cFBa0gQb05MrDk+e8jyfTh73oF5tjGngQUerCOADzPcXsqtepRSWLjCUXysxx9DW
	AhbHL434Lyc1TKw==
X-Received: by 2002:a05:7301:1630:b0:38a:a7b2:5ee5 with SMTP id 5a478bee46e88-38aa7b2627bmr968060eec.6.1797709833321;
        Sat, 19 Dec 2026 11:50:33 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:16ba:6dd6:508d:3e02])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a9a3375b8sm8619671eec.11.2026.12.19.11.50.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 11:50:32 -0800 (PST)
Date: Sat, 19 Dec 2026 11:50:30 -0800
From: Brian Norris <briannorris@chromium.org>
To: Quan Sun <m202672221@hust.edu.cn>
Cc: srini@kernel.org, lgirdwood@gmail.com, broonie@kernel.org,
	perex@perex.cz, tiwai@suse.com, linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
	rafael@kernel.org, ulfh@kernel.org, dianders@chromium.org,
	stable@vger.kernel.org, Lei Guo <M202572300@hust.edu.cn>
Subject: Re: [PATCH v2] ASoC: codecs: wsa884x: Avoid dev_get_regmap() in
 runtime PM callbacks
Message-ID: <aybgBs8rC_Ipd5I4@google.com>
References: <20261219045602.2833991-1-m202672221@hust.edu.cn>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219045602.2833991-1-m202672221@hust.edu.cn>

On Sat, Dec 19, 2026 at 12:56:02PM +0800, Quan Sun wrote:
> From: Brian Norris <briannorris@chromium.org>
> 
> Unbinding an idle WSA884x can cause a NULL pointer dereference in
> regcache_cache_only(). The devm action registered by
> devm_pm_runtime_enable() can trigger runtime suspend when it turns
> off autosuspend. By then devres_release_all() has detached the devres
> entries, so dev_get_regmap() returns NULL even though the regmap is
> still alive.
> 
> A pending autosuspend can also run after the entries are detached
> but before the action disables runtime PM.
> 
> Use the regmap saved in the driver data in both runtime PM callbacks.
> Probe creates the managed regmap before enabling runtime PM, so devres
> disables runtime PM before freeing the regmap. The driver core clears
> the driver data only after devres_release_all() returns.
> 
> Fixes: 54c121eaeed8 ("ASoC: codecs: wsa884x: disable runtime PM on unbind")
> Cc: stable@vger.kernel.org
> Reported-by: Lei Guo <M202572300@hust.edu.cn>
> Link: https://lore.kernel.org/r/ayQuizILj9b0Az7j@google.com
> Signed-off-by: Brian Norris <briannorris@chromium.org>
> Signed-off-by: Quan Sun <m202672221@hust.edu.cn>

Seems good to me.

> ---
> Changes in v2:
> - Fix the WSA884x driver using Brian Norris's patch. Reordering the
>   PM core calls in v1 left a window for a pending autosuspend.
> - Update the Fixes tag to identify the managed PM conversion.
> 
> v1: https://lore.kernel.org/r/20261217144228.3203975-1-m202672221@hust.edu.cn
> 
>  sound/soc/codecs/wsa884x.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)

Perhaps I wasn't clear, but there are many other drivers with this same
problematic pattern. I think it would make sense to patch them all while
we notice the problem.

My searches show:

sound/soc/codecs/rt9123.c
sound/soc/codecs/rtq9124.c
sound/soc/codecs/rtq9128.c
sound/soc/codecs/wsa881x.c
sound/soc/codecs/wsa883x.c
sound/soc/codecs/wsa884x.c (current patch)

I also think many other dev_get_regmap() users outside of probe() may
have similar problems in non-runtime-PM contexts, as the use of devm_*
may hide the fact that such code runs in the wrong (post-.remove())
context. But I'm not planning on auditing all of those for you.

Brian
