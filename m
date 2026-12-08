Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711343;
	b=kbnX7YIAVNTdSRhM/sSrLIQrqCxL7zIU0GOqq9m05v+BPtmaQSIgBv8oLcFZuMPyPAXp
	 ASkKwLHgKGDZ+cGgkODg2GRRjMxhYm5pqfHNEWLpBvBQTvUiMxZRHfhvILM5NCrYh77Uy
	 2cXOsuW1wZIuCBOZHhgMb/VNc86tAsbfolVQN43qZ5sJ46fxxuYtVAjNeJQfIyjAV2NMs
	 rOkcHe03gvZZQ2tdvzDvGiT5t9eZP01niHzTSyoBIbsEER6oA19x7fBGlHD1+uhuwqFag
	 V+55lF5t4QbrP9UUrY6KBcqkZavRcBChCK+OaGZACmFYPWT6zf8Crembruns/aSZdwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HYL/w6cuEAl4hEe+gtn3TdWQqmBre0g0nhndz2kikww=;
	b=T/0z//lXIKKrJpU8aADxjy2t3Pzwk3Fo99BsDul/5CaJ+jr50q3nTBlZvbpXNxig7c4l
	 AXhtHqfkVITEXS+nNHj/VDZiG5hfGo5At0Y3fmVfzJHxc7bvLjZz+z7ihMiQJFINza58i
	 9i/UECQXnqqX39APaVZiBT1RFQjCSMk36anbtNXYST23iyj1haI7ttS/NxADPL/xd/0+D
	 KPefCGkexGqmznREduz+LaOIuQvI8568oTKYGpamlN03nyJz27kheZm/jlKsDCYPU9zfR
	 p413DCAbVhJhr6Y6Xu4T6Lig7MQa9wtBWwZ4Q2nnWbaFRgzC8429yBaZKz4ZN874FAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="FctpM7u/";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 292CB606A339
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 06:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 292CB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FctpM7u/
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3869f03af6aso804765eec.1
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 22:29:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796711342; x=1797316142; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HYL/w6cuEAl4hEe+gtn3TdWQqmBre0g0nhndz2kikww=;
        b=FctpM7u//CZc/V6wMHZxOQ7aXZTeSyoYHzSpG7HqB5dusDOyBj3dFrQeINysisojd0
         y2RTfbPyDlRXknD9Rfc0f1+Jav4aOQJdBQKEOaD6F/ErlKZ/7fivlj+HF/qhk4kp8VUE
         ItfPLXmO5vj5P//XQm19knOeIYjR/ccdL6kPRoXqHswWLvXxa3zidmGVO19NX3edH9j8
         5gWzCPej3WJDV2JecYCwCbA3a4rKW7+QlfLRgsqhBDgH7ONkQuKFXhFoIBKeumTXeBtW
         YR3rjU+26ndtSPUViVKUgvK8bC7D0uxroIHf3jfgjRumDFT+FCcruqB/iewetwqJ+yfL
         sIVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711342; x=1797316142;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HYL/w6cuEAl4hEe+gtn3TdWQqmBre0g0nhndz2kikww=;
        b=f2KR0tlhcmL83PeDn/KoKtmzLgNzPv4VFnAGCFupslWgFL83zYTjLpSzNakpsn8M7X
         /VozNI+o3zq9JZ0119YtG3bYgLLk6NVQFHCpUjBAsxkgPb49tZe4oS72LWhl1lUS+n7Q
         a6PZlBD0aV+QjJxfC87rGAN7jq1fnL2Tywmkn+GEG7WpIAT/GUtYjq36IUrnAmFVwNgI
         LCkWgWyrJT/HMdiVLS0K9GEz0+GcuMKm281NpwibNlvjzK31lltwoPwiFYn/01Y0miqu
         DImN9JV4MDDS2iT1PL0op6zW94/oZn8r6O5iTxHBpY2kLUnEc5cecrhYXP3Lfci0NJsf
         /WYw==
X-Forwarded-Encrypted: i=1; AL+hErGgn8GQqKd4M/kngTZ/9FOuOZ8mhKMjS2Poi09d4iyvOBdu+rx0N8OgJrN3Uv751BAEs/L8IkaGxw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE155sZqYgzvhhnTshNkEEYtxkbc3Z3z6WqummfRtfEarxDDehH
	c1i2X7xlZNrRWjZVHiRmlpDXC9rFJncDHu7JiavCefR5vVq7P6aCb1nY/7c7b1euLUE=
X-Gm-Gg: AZFdTZf5V3KX0lqmHpYETmg91ClKSI6VtmVIdR00+ZC1SLsDRu9VcZzu2R/UcrXHRK4
	Z4D3AF+FYKcXWtEHh3+rF+VsrmGrLjBcBPdEwpj4/ndimuhEfzrFiuzXgKULqSBWmJNNoBetd4Q
	FZQslufy3CUXoALyjMpmrtduonqzQK9PyH/s5ZEWpUqbWYAAutp5O6gj0cd7H3m4g3c/wf9So5p
	cqR4WrcM6RpFYtWJw98mMTmW/rLnkURubksciyjqyMUVrn+fv2E8wXVt2j/zQO9K/15Bv1M7zLe
	JA5Vasju7exSFTYEkKCzhtrXhDonAzWxLm3Kkkcs0xoQ+wy9H67o7QLGJAZCmDUCUjjnKc2wphN
	p8DloJHYbdXFFoj9t+NhzRPkaqZpn+siM9PX3w1Ekon4PHMkfTK4QRQHAZETu6A+Cr64md3f7QY
	975M8MOUp1PC/5LAR0W7InRcN1OSK+Y4dDDDyQZOdD9WapmNqy2MEUWldxlGecXyXHn00kvioPC
	2wXThRun1DPClnIGFmV1UPccz9nfAZcBF6wR78Ga/FfKNUHTed1SnEcmbaTEHfBuec1bppmJvX7
	6hIlAYMERboFkeXBOOgxAzVsTfeIOKTKCZSLagCpGRBAOFuZwQ==
X-Received: by 2002:a05:693c:65cd:b0:386:ac78:a2c4 with SMTP id 5a478bee46e88-389abfeabddmr1728230eec.17.1796711341841;
        Mon, 07 Dec 2026 22:29:01 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm49208603eec.27.2026.12.07.22.29.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:29:00 -0800 (PST)
Date: Tue, 8 Dec 2026 11:58:58 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: rafael@kernel.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Add myself as cpufreq reviewer
Message-ID: <axejqgU72nVuYqCi@vireshk-B250M-D3H>
References: <20261208061140.48723-1-zhongqiu.han@oss.qualcomm.com>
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
In-Reply-To: <20261208061140.48723-1-zhongqiu.han@oss.qualcomm.com>

On 08-12-26, 14:11, Zhongqiu Han wrote:
> I've been actively reviewing cpufreq changes across the core, governors
> and drivers, and will continue to do so.
> 
> Signed-off-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 0b3804f6b3a5..b9f86c425593 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -7085,6 +7085,7 @@ F:	drivers/cpufreq/virtual-cpufreq.c
>  CPU FREQUENCY SCALING FRAMEWORK
>  M:	"Rafael J. Wysocki" <rafael@kernel.org>
>  M:	Viresh Kumar <viresh.kumar@linaro.org>
> +R:	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
>  L:	linux-pm@vger.kernel.org
>  S:	Maintained
>  B:	https://bugzilla.kernel.org

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
