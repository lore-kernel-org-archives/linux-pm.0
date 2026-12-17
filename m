Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492286;
	b=H+xYcJwC8gMQ/ufAyS2+7TCD4JMG1gqCalpY1dkEJ/b6cyCDWNb6ON6zl5KIjP73LNt+
	 Wp7MQw+SbrwRmK23y49Vb+t9V+OMcfp5TG2Csm3X0UL4Xzc999cVQt7ShOaWOaspHJPNE
	 8gOq4U15LxwUyYSgnq00UZBxNw3rRHxGgcKKEzlyi88tlEiVKjRDys4j7m8Rtq65fQNsF
	 T9AaMWC7L/YxeCazX4WCoMJXQ7LvmL87wYaG3zb6GDGnm/GLk0nUBJTyldGt6z0+i6Ni1
	 sl+2tlWxhlNKLqCte18wBxVtZqL/mquGbENahEkH7KiuvjsPDR0dWSbQeeuaGImYVYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=76HMrYcrZpAfV5Jw8nKTyqxv1iwIqc+6mH9hfuwExYA=;
	b=OXDoqVMfaFPnynIB+LAFDTJUreFtQmTg6QZiZsZtpb6OeNug0QS0ImgJsy550vAlkHrz
	 uM7s/EOD3KIcflYmLES0FOOSnRrEjQM0C4ZCxsvu58iKjdmdNAc8cTedfyR1QETRZJLx6
	 JV+sRke+WeqKjTaiUVl6pIVB035kdCTqoDL7q+yjEH7Xm/HhRJA+BswK6sYwD+mKpvVKY
	 sjBizoi93DhEucIpgyWLFZM+tGygRhCnMq5ytgWEB37kOD6f7EIZo6GfJXOdSgv92gZij
	 mN+TbkpC2CvPrLcbQYW2ZyGQLmIQLRSdImgC2VYquSiZ7GKu2jlv3+lg7gT2WKCxXNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u11bxzvH;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B75DE606A31D
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 07:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B75DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u11bxzvH
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0464dd6b6so2738545ad.1
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 23:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797492285; x=1798097085; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=76HMrYcrZpAfV5Jw8nKTyqxv1iwIqc+6mH9hfuwExYA=;
        b=u11bxzvH0qkAEQSv9FrNfYytkPddu/KnwnAoMidFI9wkW8Pg9SmcTIdM2Y8TI6wfCE
         aCk6Qn+6B3R5K8NfIczrddRAcrSRMtKgkjn7keLSxrQcdjFPrJsiPPZElbHegTVFJ6wc
         Sj6YIJmPZGf1SaK4KfNnZq8uLP7ng3/0eeL68KYzRex/Sq/WZqSRVpkcBmiOQ0ediZqM
         TVnkt5aXgODnajsPOBNxNq87WH/UKlZwrkqgG6pNG2mvdXQEfVpcyowJN7jdITEBkCQ8
         gZTszDW1U/ZtWI18P3sk4V130sMT2VThmdCuG7+B3/7Wqj0kzm3qnhx/f0JSEqj4gobU
         MyzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492285; x=1798097085;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=76HMrYcrZpAfV5Jw8nKTyqxv1iwIqc+6mH9hfuwExYA=;
        b=M5JeVMjHMxOjSDENQPk1BKCCrDJ8KyHEvCzrGRyKW/mLfkieGyDIC86ySF2zVw0g/I
         hjbmEvLUOEKPcKA8GtJ4Xl65gnwcVG9xrlXKgRoUsGsWKGGdAD29s6xZdjig1tIstKcN
         Zgotfbx2+bD2vFJGjJaloEPpjXPxn/ZZgsCRF8Ybm47D+krHZoh/emEmF2k1x2ibtmqr
         fcQWOv4frf0xeq1xsOVBNscmEJp/UKp2qhjtdHGbFMBIPbbjSO7FfydAiedZKJ0mYOgB
         5WPa8tmTxHQMALdomeYwyBFovpGbz4UDBBGWNJ/eK/f9YP5xqBNQugwkIqTlwdZeBFiz
         eo0Q==
X-Forwarded-Encrypted: i=1; AL+hErGneCEHJsUye7/dK98LHu5gSwGXKAhb1RaLuclg+Uhji6ymgpotAaVeQUySYMYTpCas9eRzs1BVeg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5O8YAbj/ShbNkvw9YhCn4AWJmXYWLidopTGNUu5R5S6biVvhn
	SosD6nxub/9Uh54ij5EFhyQVA1NvLUm2v+9YdBKeCDLHQWKZKVs6A94fFUp65a5/AVU1xcYRRTQ
	/RnSplZk=
X-Gm-Gg: AZFdTZfxkIxGMqREc/bY9qrS4miytrbBshYBMfq9rwpOTGEMq5X06UsdOt2RNz1xWeR
	DMAHntrR1Mw1txMHbBoUfxVxCc8j54U0zLkQi9fYZnLQ5s4T/fdFJ+VgwjDmAxTcTuVE3xL1QfV
	UkNDSnMFTEXDSNzIFCkOSYn+/0I/9f0bxGXmcJJGlZ5iRnHKTl9MyzgInm1TvrlVWBOxoPycz4k
	QyNkLwztiXWeDTbZ+mTZ3ZA3/q+ZN1w2aqaQbplOLAbefN9McJPY+ncn1E5wpXWM1Le1Yr67dDX
	tEeQX6MzQ79R6Sbfvxe9kRp0CAkI6VgW4dxDb4J3DN4wefhgJl7FfeePJMaqwJgQhh55VcIM70W
	vf2FZVmetm2j+QZY9Hyh3V4YsKdSx0l+PUffSxitoY+FEvfs/VbkH7TqVgGvo2anCKijkqYVEts
	EbOW+ukyRPRrWNfQEOZC4qp3jCIMhK8EvLttBksv5xURBoXVPNvbrWOQWrhz0y3so1MOOdi0OU9
	HDUWkRJcY8mX+4eexwvQsGSaoccsy1F2CzZDW//yxM9RPcHFciLmbnN+GeYDt2iM3s1dzWMlGlR
	rNvK/Aw3g1lL+tUU7qENBzaZA5AzkcmcwbssPvYatQ3WY6gYtK4=
X-Received: by 2002:a17:903:26cb:b0:2f1:af0a:5b94 with SMTP id d9443c01a7336-2f548feee6bmr10393915ad.22.1797492284728;
        Wed, 16 Dec 2026 23:24:44 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563b0sm65279115ad.29.2026.12.16.23.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:24:43 -0800 (PST)
Date: Thu, 17 Dec 2026 12:54:41 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Thierry Reding <thierry.reding@kernel.org>,
	Minwoo Choi <binast.c@proton.me>,
	Aaron Kling <webgeek1234@gmail.com>,
	Sumit Gupta <sumitg@nvidia.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	"linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>,
	"linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>
Subject: Re: [PATCH] cpufreq: tegra: Free policy-owned OPP frequency tables
Message-ID: <ayOOOVJ9QukUbunf@vireshk-B250M-D3H>
References: <gFOvpFb-l8qTvZqmVUkPX6lsRWmY5Lr8g0ioVe3IMK1wP4zIysTd1tCeg-wMdrVLZmHsRHWjj6pBNZ2T1zCBTwiDHP1BEl2tfq-b2-KkemA=@proton.me>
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
In-Reply-To: <gFOvpFb-l8qTvZqmVUkPX6lsRWmY5Lr8g0ioVe3IMK1wP4zIysTd1tCeg-wMdrVLZmHsRHWjj6pBNZ2T1zCBTwiDHP1BEl2tfq-b2-KkemA=@proton.me>

On 16-12-26, 14:07, Minwoo Choi wrote:
> Tegra186 and Tegra194 allocate a frequency table for the optional OPP and
> interconnect path. Policy exit leaves it allocated, while the alternative
> BPMP LUT belongs to the platform device.
> 
> Free only the policy-owned table on exit. Add the missing Tegra186 exit
> hook and release its static OPP table there. Also unwind the OPP table and
> any allocated frequency table when setup fails, and reject a LUT with no
> matching OPP entries.
> 
> An ARM64 QEMU KUnit test called the exit paths with synthetic policies.
> Tegra186 had no exit callback and Tegra194 freed no dynamic table before
> this change. Both now release policy-owned tables without freeing the
> BPMP-owned LUT. Actual Tegra BPMP hardware was not tested.
> 
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
> 
> Fixes: 85976d3774be ("cpufreq: tegra186: add OPP support and set bandwidth")
> Fixes: f41e1442ac5b ("cpufreq: tegra194: add OPP support and set bandwidth")
> 
> Signed-off-by: Minwoo Choi <binast.c@proton.me>
> ---
>  drivers/cpufreq/tegra186-cpufreq.c | 35 ++++++++++++++++++++++++++----
>  drivers/cpufreq/tegra194-cpufreq.c | 26 ++++++++++++++++++----
>  2 files changed, 53 insertions(+), 8 deletions(-)

I would wait for someone from Nvidia review this patch. Thanks.

-- 
viresh
