Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292197;
	b=4sYI4fxed6mRgu4NOKESflZtNti+pLrd1w6RhgXfJjK9XcwW/E5EHHd339q6YBZh8pKE
	 0XmDbvHWDdpMERuEeswANpp8+d0ghElgH0E3C7QIHgVJ2zmnLs6ETZAB0+60w8yckhzHp
	 X+NcWvHkZrESmjWfSN9qAqamZlzCKd1JNe3nkglKsnaUBmLFv73iiOc/+hTJ2ItTht+TD
	 SFlrjgyWU2lkV8msDNZXxs+LlEl9cgUT0Brwu/NK062t8eAUjQj8tCdMwFn8qxojIr2ti
	 JgvwN1LgOJTOBwesAzm5QhM/Fy4IGaAiZMUBpfrnzUFsJB2PAKXuglxhjatf4yq3bkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vOBfj5zs30dlOjZXBfPJ1csCH7XBSLpkpaBG/2VJ8MU=;
	b=nRBnGARXA5p4vS8rAMEefY7KmHEcYbe1JchreqzDjJTC1bb543ed/olmntuIQxY4pWw+
	 bqYVwxbp0XYBxjg3bYKEkmSOzJVIkN9uJDS6KPbzKn//+7Bp+cOmneys2oNQPjCCCfpb9
	 UiKjHjKLBClf9kLvgN7B3CVo+83nL44O/hEnLJvDstbRQbQEv7a9PppyP1spj9ScBXm/s
	 jODOjz/R0GivnWoxDWEC5RGVebAaQD6Pc+EBM+kXuf+n0vVkLWSupT3J9V7/swstMkI7j
	 T+Ii/IqJ2866RJGyscqAtHggHMaEF1icXBgUkfs09CYggqbzIxy1d4KAyUYvtwNjryA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lRMOAxqc;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8121D606A32D
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 10:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8121D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lRMOAxqc
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c336eab8so975191eec.0
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 02:03:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796292197; x=1796896997; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vOBfj5zs30dlOjZXBfPJ1csCH7XBSLpkpaBG/2VJ8MU=;
        b=lRMOAxqcAgJiblVjvwX99UYc1ndKCsr5M2tLQwILDI9aYFE8xmZZUSpKHFLf4xYC0E
         fzxXJH1bvbxjlkmqt5DCZgZyw+bE71ClWKv/qcBoGp4RspK8BjSm7YM3KO5feqADsdoR
         FHGIuNaIx+t4+sX05tyPYc9fXGYT3qEBnPCzKpIS+JntYzN1rCeSOO55620ZwVU2fTe5
         StJWlU8a+NmeGtieCNArIZCA65Tac8ohqkzYAnjWBODnEhZxgMstvbDYneZ/1QMfUUDS
         yr9satXsojAwAxvYRIjEghG3jRHjAX6sYGMIDdGoLVFMvnF3Upf4K+wvuxn3V79ulFqE
         IvCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292197; x=1796896997;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vOBfj5zs30dlOjZXBfPJ1csCH7XBSLpkpaBG/2VJ8MU=;
        b=1yHDM2rVB73i2Lt3ud9Ln5U8WUTWS8ldsiqR9XyKObrW/L7MnkMc+ZVQG6cOHuQ8PQ
         95r5IJ2G39Sl5kiVnuqh65chngk6q8pB8PHUg2WBRf4LuxN/JGOvBQey7GWDpYHzubZs
         0hwqUIOJgGbDvqoATp0Y0Ci5ZXgeGcL4Rz9nSiPFqKyjBAQV3xTbYSaytrjqTFX1Lq6X
         3LvMNgEr+8lU89kWIirX7ZxFXYzp4Fp2E9hdec8i/i9wu1KGiMNW72mPZjtzfkKATSFr
         W9OnPLzWAbGVyVGy/HCBNfS0P7Io4mIucNVMCj34Yji7jWKC2GOh48/RwHfF2f3v33Zs
         Fdzg==
X-Forwarded-Encrypted: i=1; AL+hErFnvqpWfPm82rh5IgPeqlapu2G38jTrITWWW+PkGgPUslLUErC47O52MRJe0EkGw/zny1nvVYboXQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+iDBVUPOXYZoSpLkpDINMTovd+4yK8mqwVBNeTX91jODqMiFqs
	Xsg/yunE23QrFoHELyIpHqN12PC3RxM5NTep5qFPJ8RuSliNgSmvyIbH7K1FR2tqiCmCEswT1T2
	hOhRi
X-Gm-Gg: AZFdTZfazr8Qedxe4y9RfNQZaV0VeOgD/Tm3jclOjXKIGj88CukJFqGua//KCygVzb1
	z9sYyWflFpIog4CruQxpXx3Td9N+bMybfp5/9kc4hzdgpIvEe0wNGj/0+AS7X4etMgxrBYTrxtd
	Vr0g3IeCW4GYAiPu5CxXButnXSby6GPspm+4vuRvPkKQLPOXvSvXcGrgYSJ/SGIVJDqLJiHxqfX
	T40KO3sZH4lIWfbxdsP1YhgCh+vogGcDUnhYJ7diMckaxmJWjkKGfbAlvt+M2/SBNLeSRxXKjBz
	rPjkRNUF4rwEEqfbS+ZfVrJ00yYs6G1d5KviWRjHYVMl8k2AMyObN9DgyG5TUgrmbjBnHASYnVl
	MCYj28Sbw++wAyd9tQ7ibRNYWvhqqqygN6KAbv4YUqB3TrMGT7a9o0a8Uyh9yczwOJSly70kI4s
	JRfVG2nJvSvDJ6wz3iNmnKuydScFV+8M+dgl9jxGQ/Qcupw14wZAuCa/z2HLjBgDz7Xth7Qgzza
	iAMwHgaXy+a1zA9SzMYni0RvtmGxxr39EPodcwXayBCMANUSdnMlulh4QfVFrKt7g23KFL7NAUe
	Dv7nKLiQGlh/asBjnaZ8+WPn2L/Q
X-Received: by 2002:a05:7301:6786:b0:386:c453:dfd8 with SMTP id 5a478bee46e88-38742d5d9dfmr2191785eec.14.1796292196371;
        Thu, 03 Dec 2026 02:03:16 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm125139524eec.15.2026.12.03.02.03.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:03:15 -0800 (PST)
Date: Thu, 3 Dec 2026 15:33:13 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Poil Zero <poilandgginchi@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>, linux-pm@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v3] cpufreq: rcpufreq_dt: implement software boost support
Message-ID: <axE-YUgf7OLg3lzp@vireshk-B250M-D3H>
References: <20261203032351.1043233-1-poilandgginchi@gmail.com>
 <c407d265-45cc-4149-9dfd-013aee3f3900@oss.qualcomm.com>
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
In-Reply-To: <c407d265-45cc-4149-9dfd-013aee3f3900@oss.qualcomm.com>

On 03-12-26, 12:33, Zhongqiu Han wrote:
> On 12/3/2026 11:23 AM, Poil Zero wrote:
> > rcpufreq_dt advertises boost support but its set_boost() callback returns
> > success without updating the policy limits. As a result, enabling boost
> > can leave boost frequencies outside the policy's usable range.
> > 
> > Use cpufreq_boost_set_sw() through a Rust Policy wrapper so the callback
> > updates the frequency limits and QoS request. Start with driver-level
> > boost disabled, as cpufreq-dt does.
> > 
> > Signed-off-by: Poil Zero <poilandgginchi@gmail.com>
> 
> The change looks correct to me, and I tested it on QEMU:
> 
> Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Applied. Thanks.

-- 
viresh
