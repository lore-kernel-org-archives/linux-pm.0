Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629274;
	b=kqcjHCtFUiUrmmzJRQilwXcOTtGOJbNYFVWOLjQWXzsTdPU60pyVhQyVeH4mDJ5bhxUD
	 INxrYwxm8C+zrFXuohK/4+GpmNGBLMoeT6oseTa1Vp9+6jH4btxbBAISyiVO1aGMO4LaA
	 04PPTN/+Mtsm9GFu0Zat4JZ0hyqRiii322rAQ/qby1OtGko0wnCcS5M+9Uqx2UvUaTZER
	 A/7F/L7tZhwZdCqJC8fl3nTcf0a+ULin7+hiDfr2ny9mBKLVo+eTCQ81xeejJKW+GHbum
	 9dpM/kh/BU5fIKih4roRl/DpVihJQ+vP/RrdgRe4ALNSHpkuKycK3Ad44o8ss1aqQvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=fgn5y/zkpNvQuXj5BBmIfInsZJlzd35CS6bX+r0y9+k=;
	b=hDqfUNzGQ0Gb90C3Y/hkSyCruCgD8aDhE7vBFeHpfjpIrwmNmCi5IfXom4xLBAaF0OGV
	 2NsWnsigiCG4obxq7jDmhO+ml/MRs+fJ20pmhdeTGYNobsjnIFNXUtfWCeW0R1+JS00v9
	 c0s7rt8DB6H0gUonnOyEDjzBWnJKBS2kIf2dcod1zKzDY3juJqfkGWkj/1tzqvxzOq4iT
	 V1wieM7stvmG42IM63q0/e6IwqoVMjQGeKFjkpKpSR/V+4qfBdP6yygfP5BZ2oXCs2KEa
	 YbD825nBuHtC5ydlJf/gg+mE6jJ7/SNXqC+rsYFlYNJjpFsmbM8MjOqZ8lfw5e2wvcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iAGjTfLs;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80903606A31F
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 07:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80903606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iAGjTfLs
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38699cf08dfso4627546eec.1
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 23:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796629274; x=1797234074; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fgn5y/zkpNvQuXj5BBmIfInsZJlzd35CS6bX+r0y9+k=;
        b=iAGjTfLsvd6UWoTSOdnCCM4/y1+38atzvyTO/D0OmKSPMAPXERkgqgI6f9YaWl6pij
         QenG5Jyu+bhX4521m9fZ4niGYOLxtbKfkbZ5w1+pluh+UI2V7AE+1m999/VXorbxwArP
         rW/9DrwQb/Ki8IFoMSUHFD+aNT7f36sauMkxz2YSfAj5Q97yRIAYVfyJ759Tmtmu1d/M
         F4r2RM9EoIqoEOCj50qi/pNdDvCqNX6EosnGiaDbtHXfBGavmUi7xDrYlwXyn1NFLVcE
         tjrH0F3NDH04WjPV3z929TX/YCMu+oajjQq/2guavGPRXk4nBNHFaiKpgB0yBiitD+y+
         yqKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629274; x=1797234074;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fgn5y/zkpNvQuXj5BBmIfInsZJlzd35CS6bX+r0y9+k=;
        b=B7zb8k+jgLx+Y8y7MPgPfwqyADAqMhBbwIYvo7bWBgk6cxB9MBYjRmdWd5GmoZJ1WB
         4mZTpzUWokojghf7LmnBJ7hYZIyJDNWOtqJSwul0xdcqAEnEowU+HEttn/JYuvZtbGZe
         47UXqveEeVqQqdYThK+ZWc/zslQSqAyIbelXojMEIAg+Zv9nvNpMwdMp7NbC+vm2PcX3
         jM8dbcbJKHMoBOdqiULOf6xKWyTOGOKuuitOI9tKW/Iy75JJcOqR/ZAkI/vPb+JHqbw2
         iKFHRgUBokoPS8TUgIbGkM1tx/vtv9VHbug4VpGymhA7uU2p7lh89/XgQT2nH8Bi8bGn
         kVzg==
X-Forwarded-Encrypted: i=1; AL+hErEN9/psnT9GlXzZEM15Tm0FR+Z3zgjlhHLyBv0GBNtY1HsFQDBxNUdPdGmyrrbWjtLsFda6wE8Icw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGCkrfVRC9lBmppLzYQ8HduqMgd5Recf8VKxUbzRoS7HKdVARf2
	txPw6S5QZH9X4HfNoqKt/7Mgd76rFfHsLw55jhwA+s5X25ADTD5Mlu63ydGHSvEIJPo=
X-Gm-Gg: AZFdTZe+k4olLCfKvXSMNpykc+pXn2eoxqJwpwGD7DLspjvbMH8gdk6J6c0o/BTK3iE
	q1EFt53vktHFCZGdLOaRt7MrllM4fGmAhQIEyqikcae39e74iNQReGn3SHz+UeEwennNaqx5ZeL
	Ja0zC7DTaxHevxNkqvYFtNo40qNw9veXnpJsiVFMnv8OrTbF9hUl4xd7WXoYa5fZAifvCZX+PHU
	BX9YW3pN/S7PuwqoyWNddt6fREWb33gRQiJNUBPleQHjmEjB6/HoHGQjMJFdmCB9XNHtcaPeJJn
	Rnwte+i90myqFdiB6U8m/JDZjjE6/H5bElexvrmeuEt+wffGJiZ4s2AAtk91AqPIX1RmKV3/QN3
	41E6FjTWboT0hkntxOyEeu0Xn+4RjgmLxegXZb/IO/R8EfuIGTSQnrwwYfELZmDFv5w/otCcZqy
	jSGfnezHZjT+igEf3E1tY1lR9LRZkuvbNulzshoSqSDEPkaCGXR2aYTnQLqF3IZxHTZSEoRnpqm
	NuXiDkeF4b8Zv+rnblnETJTEPGFaaJHnV5R9RUQS/ep7CHyJfro1uzZBBxrG/wOR+MNaI8gQxsT
	/V67iqZutTFBY4BmMJvvPsoeSYzkx4VqVorjNd2dldf75BP+4Q==
X-Received: by 2002:a05:7300:d0b0:b0:387:5482:9e1d with SMTP id 5a478bee46e88-3875482a737mr9093885eec.36.1796629273122;
        Sun, 06 Dec 2026 23:41:13 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm39100609eec.20.2026.12.06.23.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:41:12 -0800 (PST)
Date: Mon, 7 Dec 2026 13:11:09 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Chuan Liu <chuan.liu@amlogic.com>
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, kelvin.zhang@amlogic.com,
	Xianwei Zhao <xianwei.zhao@amlogic.com>
Subject: Re: [PATCH] opp: Allow multiple clocks for primary clock operations
Message-ID: <axZjFenQlhbtgEnz@vireshk-B250M-D3H>
References: <20261201-opp_core-v1-1-c43c8f010b5f@amlogic.com>
 <aw6dn9ogupAM9n8P@vireshk-B250M-D3H>
 <142270f1-f22c-4264-b141-6b67c3d3fc61@amlogic.com>
 <axFFEsXCqN0JyPPF@vireshk-B250M-D3H>
 <d162aba9-9f42-43c5-9eef-72cdde5732b8@amlogic.com>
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
In-Reply-To: <d162aba9-9f42-43c5-9eef-72cdde5732b8@amlogic.com>

On 04-12-26, 15:14, Chuan Liu wrote:
> I think we should keep the existing single-clock OPP APIs unchanged and
> introduce indexed variants, this will also keep the assert_single_clk() in
> the function that supports single-clk, for example:
> 
>   - dev_pm_opp_init_cpufreq_table_indexed()
>   - dev_pm_opp_set_rate_indexed()

Okay, lets try this once.. Get working patches and lets see how they look or if
they break anything.

-- 
viresh
