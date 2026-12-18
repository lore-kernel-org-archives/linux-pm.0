Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797603811;
	b=16WbSGEixeEFx2fu8VUVm717jUIYvbd/QrHq9X5tjD/nBurk9rOH19THRfk94WTvVoH9
	 ZdA4QYNHJriWKAxF4SZuLAYS/rspj8d448rUUiSzFj3Gywl2QgHQspCN/aaDP0ks7IdcL
	 s1mWQZtKaTfkdk2SvK0vw4QyNCe6g9XSp3JIRCcox4vc49Me7NhycF+VaXhnAfmZ+n8Mq
	 YgeZvIsBrDILe9wm3C9iur7HbfX11nfJivKg1ChSzdVX4OevRXSb9rTFOAqJr0cPyx8va
	 KCixMFxPybGCJ0IqNDszAweWb7SMO5cUw4kANkGm/+665TcUUBA3RlsrhOIDggN/RkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1ywNoeIlI+LXuYofzP4FCnARuyK1CSsoLGJ86fXy2W8=;
	b=RuJwanEluW07Iu/uJF0FnBXGq6DkpjwcZ5L8FRXor8Sae8tC/XlPiE41cgBH4JxET/m7
	 p4xclODW7w68qIQ/GuQlX5kmp1qpa+1C0uKR5L6QyQDxzGFocMZRH5MbPhEgZ+GcoO3t0
	 uQzp+rb0LhVnTqLyUouXS7FuL1x3UN98Mrm5Wn7IGLLfeRAsJJT82YXFiOPVHz/XvD4cD
	 GYj1HkvvKvHleh5ypnn8KDX8xfcBFGmc1wSlkKGvuaC//XVrvhY25QCVxcHG2KhqUFASW
	 U+ESE6U7GaIPYBYGiDjTEyCdTME3AomGHzoTW4GfMIOPk9GzJUg8/oG1LqM61PBa4WQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lRTDpm56;
	arc=fail smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DDE606A32D
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59DDE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lRTDpm56
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so2229855a12.2
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 06:23:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797603810; cv=none;
        d=google.com; s=arc-20260327;
        b=frQSl2ESUzcyzntsQtW9IwV7EKeSPzatq5rMXOy2C8pl72/RhL/5xvJh/DWDDFH+8i
         dqVJAL2/pJJbV0rnrfr4kSrtNzZYx3BgW2S9I3X0slJbN0rx4fkt1HTJB8sifUB+RnFf
         4ArFKTXzNjQp7zj/mfCf28sdPY+zeGTn2OAg0ye/fEGFjBZcdnDfT2YqY8I6wBtvF+DB
         CLXURx8RC6co8wqkglj+zXIGXigydYxwPuT2ho8Z1WZOE/CUYUIsWYvdanMpVI/7wRI4
         DvkjxGKJ39ocQHS0rA5RX+aNvcm00sRGo8Gcsnb7RQk9m8jCWjFQGTAXfmn5MrbajZxe
         W1/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1ywNoeIlI+LXuYofzP4FCnARuyK1CSsoLGJ86fXy2W8=;
        fh=6UqnXhTXY+d59tHyXbkfydH61htV6+9oNHQ3KtBLI10=;
        b=fvnTElFCPlopUOxsLJQz4Fa26A9B/K87xhlPS2Qe/VHHOcSw2VoWtVTw2d4qjM4pQr
         uLIqh+fgC77hdQe1uq8RXsVHVEqIjq+GoBNHNP4s3uIOvYxbVcvtd4EiCOUCMGm8cPZu
         pHfu39gZv4sIs6poJUe12S31AgA6K3kgGopeC1JcquSouPppIOleITzpujN4PrFvDN/U
         fFT4asQc68zHrD5VjMKI/qgE25AZy0ISwQoSRgHaRz87jKgTFP9H7XmLe0tlcwkvY4y3
         blLgQQtxV6iwoq0cBWJg8aMuyt7lMrXSFYxxAmhNCDxLNAiAll6btxgIjFjjikiXF/eg
         tKQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797603810; x=1798208610; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ywNoeIlI+LXuYofzP4FCnARuyK1CSsoLGJ86fXy2W8=;
        b=lRTDpm5672K16XyulzBaRbXm+Uhjvh+/nvY8pR/qIWK6RYY1CnnLvXmU05hYDIzEkB
         raeD2BZa8HQC6NvPwO8/TmoPC0YeRM8OJHP5ePTCX0Bmvtrb7yfYmWWf+tBFTEq/WsSu
         lRj+7tFYOWwaXBQjlRFKS+YnOU3U7ORnYfXZzpYHeCQwcZ+HzPF6OUSatYd4C6f/iupM
         kKiA9lUGFVrmh27Bj/MI04nx8J8JUYHigoIur5EA7vqO0par2B8ajZd17UNgzwaHdLQ/
         d8GCPJ+pOncvtTjxuMjnC6FLf6l5Mbk+4LrkU26kzye0zrBRJ+pU8E0BrmwhyPEusFUg
         NGLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603810; x=1798208610;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1ywNoeIlI+LXuYofzP4FCnARuyK1CSsoLGJ86fXy2W8=;
        b=QCv6hw6qMrdpvnYj87kO4LaGYDG93UVHnRrddZ7ZXA6ajumPHmAc2k+WvYGjZYL9jo
         L1Lq6ZIC3/r9rGqM/S3PJCEFCh+b5mya92s2ueWvbyZKjPN8ON8GW1JlmoLrIuAK+Rc3
         G1YsF5ONxsMhXl8H8T7X5ys+gU4b0kZpdsx0GOzeVLGqnMFusN4tgLXJKZb3ZOFdO2Dt
         arEXY+4hFKclOOohtot5ycy7sZ8GrZIOX7mvQjrp82Wig0L/Yb9uTMi+jyIStnCx6P7W
         23GCe2QRX99KtHNT6bfIRHwux8uKerpsS90ei5t+/A40dKwKua3SkbPebfF2srQ51Ole
         G4Ww==
X-Forwarded-Encrypted: i=1; AL+hErHIzLcHeEwBofKKA6QsBmdf3cRiAOMu4/TEeWTYNkEPDNbn89/m+2bnCn7P6K6EJPYRgjN3ODZCUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEYrh37Gw2oI+xAcX3MZ7cj6eveetxlP2cTqRzRliYjHufsHcHQ
	hu3WecFgpgJWgmn6/AiSsRXrNw4jZaWlrEjcUYYJy5lMROa3sWAYn6oYcUw3tWA+sBvLBOvAxPM
	jkfnyIiXab03XOWDVf63nGGLZJGR1C1ItpH3+dIHhLw==
X-Gm-Gg: AZFdTZd31PqpGQohACsYCEPJ4bsQ0XpLMJDrtPEgHz5O6Z6KNvgtzxisob88IGPLU/H
	FTzixtgtpqN1xbFwPWoE5F1Kra68x2NLYnEIzy/OIBouBydZWScWmjzfEs+TbcN9YLLkxCqh+ff
	5UmPQQBFvYNpFy5yub8DPjS/z16H9Km4NNnSJ3JN7oFSbgwvK030+3B/ztD+7Vbu5GTcEVP5Mv4
	3ly7VbwI3xEma9+JkJEO4LI18WScnzG3ZDaIP9vAUrzMOBLKFexSnbTd8d9iYXCjN8DJR+F4jko
	UDLHaYH7iszrkPoKNZa5RVv1+DIAWTw2/zFFb9ioW26Bb7XylFMWhxt2B3ocYKhqsLAtf65A1i0
	kTVgQ2XN7l3IzEHobvMWFPX2j2mK7sExpZZRKzKNy2BeppGPw5UbQHTnugUd+4qPqWtFT56/CPs
	K8XTR/E8WKp1etCPvAd4vHvOcToHjSSZa2CbKv
X-Received: by 2002:a05:6402:c46:b0:6bc:4a26:9982 with SMTP id
 4fb4d7f45d1cf-6cb35b4d270mr3433654a12.37.1797603809409; Fri, 18 Dec 2026
 06:23:29 -0800 (PST)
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
 <CAKfTPtDTTvTr7Z=mesXO8fSYG1O-DHbEPTBNGw1o8qRCqT-ddg@mail.gmail.com> <20261218123337.1812695-2-soolaugust@gmail.com>
In-Reply-To: <20261218123337.1812695-2-soolaugust@gmail.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Fri, 18 Dec 2026 15:23:17 +0100
X-Gm-Features: Aa3M54q3uY_nin7lOgF4H3u7wQVfOk7C1PpIeVU6WE5EpDo1LTo_uaoFBCg83Os
Message-ID: <CAKfTPtAayVEUXGjTJ4bHjm3JNpjjkEO8U=jLjFsk7=XJqxeQUw@mail.gmail.com>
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

On Fri, 18 Dec 2026 at 13:33, zhidao su (Xiaomi) <soolaugust@gmail.com> wrote:
>
> On Fri, Dec 18, 2026 at 12:14:07PM +0100, Vincent Guittot wrote:
> > For the core case, we have the following ordering:
> > 1- Fully idle core that fully fits
> > 2- Busy CPU that fully fits with other CPUs of the core idle, i. e.
> > single CPU mode and no reduced compute capacity because of other CPUs
> > runnig on the core
> > 3- Fully idle core that doesn't fit uclamp
> > 4- Fully idle core that doesn't fit at all
>
> Agreed. Matches the enum: ASYM_BUSY_FITS is -6, ASYM_IDLE_UCLAMP_MISFIT
> is -5, ASYM_IDLE_COMPLETE_MISFIT is -4.
>
> > All idle thread cases come after all idle core cases including misfit
> > cores which come after Busy CPUs with other CPUs of the core idle.
>
> The comment in select_idle_capacity() still says the opposite:
>
>         /* "This ensures that an idle core is always given priority over (partially) busy core." */
>
> is_core_idle() only checks siblings, so a busy CPU with an idle
> sibling gets preferred_core true: ASYM_BUSY_THREAD_FITS (-2) becomes -6
> and outranks the misfit idle-core ranks at -5 and -4. Maybe the
> comment should be updated to match?

yes, I will fix the comment
