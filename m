Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798599787;
	b=xGjDXImzEpOQLTtY3Hy7y7QWCHc8TLKuwIFd/NyHux8gk5qPjofw/ColcSi7dGTVsDGk
	 OpNSjSapoDavtxOuYf+mDI45bkUW9XhWigbf8IXUrpmhaCP98k/HznCAXNBHFAGo2/vj3
	 x+IQxFsSUSZiUla41Z3SI1GansdZb9rPRWYxexjUnvIxLQZCwmkL8qJi+xLHanwohcL5l
	 6c7qNwf/UEYwEYGUfltHckpiOpI2zhc1f088hL8g+/r+eoMivgZkwGhu7w34D3xlwMG/7
	 7hQRvTSw5YTPtPBcW3goBYF2qER86lqkmdkNVTpY+c+u0Pl9NjEdAYsdAVmy/s8DXWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798599787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
	b=sa4VWfX8yajfrbCgYdFT/RhZv/ST5n6aZsuVnMfaq2rL6kVkmA0vCp7kTDNeYX5wed1w
	 Z2aC8ShR7Go9zoll1xPteOZDRXwp+mLtrCLlUf+Y02wPXjuINIpj5Md10s90ibcs5BXCD
	 WNSHUk74gYYgySR8Ht9F9Y9Mi1VSM6VFVwOAU5qgF1f+yZRqx6w/Cv9kB08nOT2TdVSYz
	 yKK4Zr9WUTBADAa6LMRE0MudJxRGoptWvsOYUByp5mKUM2FKoD63/baWECwvjaWNPs1O+
	 wIcanHniWjrmL48UxC2ZhPRjtIuWun1OT8fyuKqV6SvrmRLugBpSd929kMkrx0fvwXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZ7YstJW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC818606A683
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 03:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC818606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZ7YstJW
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5a82078eb6so112715566b.2
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 19:03:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798599785; cv=none;
        d=google.com; s=arc-20260327;
        b=K/TmVDyhUiOxDYEOujApje9+MgCATyv8ttZ5ykxfsVnEBwmNr8dCF2EpurktQQIyU0
         3yVXsir/tLv4J0Kzhgh+lvI98d8wkI2wm6UdYc77yLUFOtwhLIre0/+dzR+5dlzNAZz1
         SUgzLsOojmeMtr2Rvz+W3M+F6z4L4dXhJxI1NbF1FcKHsfSIMr+kUNwpAiGGT4ZLB9f7
         VxMR5G55zfVWR1rsqmhfK4c/0fCI8KPf0P/3/kip+JgQZk9JCXAEZS1i0nZuY8GJ7tS7
         lDCs0D0lw4w8MXZHIWCO7UDnYtx9vSxDHVJ7KwaUIPn9bljFIrqEey+fBJBsZ+1BEE9B
         CVAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
        fh=36Yl432CPvH0XkFV3ek+OX2sOFZ2b970Sy6ZkXXCI6M=;
        b=DyPc82ALM4dj2K0mbQX+XL1vFPFcitOvNJXU4U28JmSHevtVsJIGIo+JXmS7Kz/c4s
         T8qkhRcSSSPwhIkNC+1YCy5rkKPPea7n2ey+83mr/czwRJyozvjBs9CF7zN3NwTjmlx5
         vyDwm0Tmjqtko2AqSHRrcV4iELIiewD+Tt0VzUKEI8eactFtWoCrFTpF+Ym+yY6i8hNr
         PMUvOAxGkKtRG3CKlwIh1bs2nfiaL6lXpBueZdxnkU4yw8HdUees3k1yxvHmnIAlSyqW
         6Fze1mKMAaF6X4rzEvhuRq5vY7JnZlYTweg9nGu+EpqFJgYaiulKNNZffQGZgTy9JkE2
         7f2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798599785; x=1799204585; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
        b=cZ7YstJWA8WNdB5rFe2SWjpspzHfcNvQPIR1Mm+bRcuSjPXtEcZSaYWg36VW6XUAvK
         HkUyyflH5T5gVG0X4K7niL5vGbDGUTEzyKUCt3YHpt3bYhb2Lgj15kexrF1n1L7Y/Y7m
         nJfVvuJSvvk1WivsLE/W2tccoqNTUqmOEvidITiac/nuiQTCV6v7EDSv5dHmHgo/XDm6
         O/hO/eBLzoHzBrOr/5GaH1DQ/XoW/TQzw8ium0H8JtA0mm+aIVQEzSY/3rUeZaJPRiC1
         NV0fovdGFaT8sQ8ilg4XhrQKSHPoc24fLbosGcfHKZpJY6hCp9rM3aiuOuB2rwmACrEs
         Veew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798599785; x=1799204585;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Zhezawv8KCdahPD3niqqYfgrpK0p6m/RpUeBPjmoUKI=;
        b=u7HqqV+jE1ictpo3vl0qn419NNOaUIyhXU7zRryd/yVgEZ7tdcg7diTqC8vInYblKD
         BU0IqEciMyXRCxfliI0MOF9rRSGac8afiuf7fnx+IeRtnEuRfCEzIcf8kncl7gF/gd/7
         xsvn6K1SOs5rkU+UeCog2tKCs3DBY/ZyHd0lB0yT1C/HWZWFn9QQfJXuNJ1TYhriqXCE
         2ps8pb5ArRbKr2Z8lKOLcwPddIklIrq5Jq7B0K8iEcHg6eev6GiRf3VCdn4+Cz/3Mv5v
         KvrXQo+pPmdNBQ9KpUXM6YaRq7uduJZTVRjpv7cNvS3i1kPtpYs92tLPGUOkqEtCFNQF
         O/Ow==
X-Forwarded-Encrypted: i=1; AL+hErF7SqSm/WOEJfnkxoVhMZdlflQFN0g72CXHwN7R+nuUiaIwj4slcTP2EAPaJWpgolpj47I0THGbvg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5rYfUIAx9zSskloH85shU6Mmx+7SzRE7INArceHNIPtXzfTlT
	bvifU5IFZKxJjuG4+HwK/wMhm85zBoCFvJFqHr1ELSUVM/n97qCU4D2ef7NcQ4Uqiw/G3o2nmEP
	rkw2AUAAWewVqjvPaMCCbU7vvHq1/uZo=
X-Gm-Gg: AZFdTZdBI7WAAd84Jsqn6Kh7MFUP5mLlVcdwjHzUFSaS92pXfrwRbYmMqQ/KkOPTe7T
	mC+l9h7HiVGo8m9cYkOljYVW8ju4PSv7/zMWjKbfc3AnGqatcuqRh3ZbV1K27t37TBGjPsCy+51
	nDMa/KcJrI95GnDAraZwpfjju7AiBJCrDdnGRGMfzr2HYz2beVnV6xCmc9441OPHJ26ZJFlhCTl
	x6dn6HG2/X9RNSfCyM/jTd9/Pcmre43Ftq2cskvMrQnpt+/89Jun9GDTneiy8BxqrmEtqTp8+h/
	1Kmv/ukmsXTaVmw6a+rAqd8rp7Gjo4+ii1ynbYUs39zzNTdTRazrAPzlFNsMG/ktchfEMfhA0Ik
	s8BJN/Uycppk1+M97npUnWieuCqCuQ25hHlVeo9R53BeRaSnbvLdUeUIT1yNNLgMF/diaupn4iM
	wPHE8=
X-Received: by 2002:a05:6402:1e8f:b0:6d6:a9fb:d5d5 with SMTP id
 4fb4d7f45d1cf-6d6a9fbdb07mr8307827a12.45.1798599784780; Tue, 29 Dec 2026
 19:03:04 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179789462207.15228.13611865095687990943@gmail.com> <179856790261.2757898.15253633021806116856@geekplace.eu>
In-Reply-To: <179856790261.2757898.15253633021806116856@geekplace.eu>
From: =?UTF-8?B?0JDQu9C10LrRgdC10Lkg0JLQvtGA0L7QvdC+0LI=?= <alex0plays007@gmail.com>
Date: Wed, 30 Dec 2026 05:02:52 +0200
X-Gm-Features: Aa3M54pX6zYgcfDX3oaiV-rXdureYSJyMcsNJuqXSS4Lkt2K7yIwvyf4t-Wxwn4
Message-ID: <CADv=UDeLo3aiBtDhKi14evQ_BEcAVLbqxKH9Kgt3deKr2yUoJA@mail.gmail.com>
Subject: Re: [PATCH] PM: sleep: Fix deadlock on devices added after dpm_prepare()
To: Florian Schmaus <flo@geekplace.eu>
Cc: rafael@kernel.org, lenb@kernel.org, pavel@kernel.org, 
	gregkh@linuxfoundation.org, dakr@kernel.org, johan@kernel.org, 
	xujiakai24@mails.ucas.ac.cn, sashal@kernel.org, mdawid@gmail.com, 
	matthew.leach@collabora.com, Hugo Sales <hugo@hsal.es>, 
	Arun Iyengar <aiyengar1990@gmail.com>, linux-pm@vger.kernel.org, 
	driver-core@lists.linux.dev, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026, Florian Schmaus wrote:
> With your patch, 4 of 4 attempts succeeded.

Thank you for reproducing it and for the detailed review. Thanks to
Hugo as well for the testing and the first stack trace.

> submitting-patches.rst now asks for a tag for such commits as
> well, so please consider adding:
>
> Fixes: 41112a787f91 ("PM: hibernate: Freeze kernel threads after image preallocation")

Agreed. I will add it if a v2 is needed.

> An alternative would be to restore complete_all() in
> device_pm_sleep_init() and keep the no_pm check in dpm_wait().

I did not do that because I assumed it would bring back the PREEMPT_RT
warning. If that is not a real problem, I am fine with it too,
especially since it also covers the case Hugo described.

Rafael, I can send a v2 with the tag, or test the alternative on the
affected machine. Please let me know which one you prefer.

This reply was prepared with the help of an AI assistant (Claude Code).

Thanks,
Oleksii
