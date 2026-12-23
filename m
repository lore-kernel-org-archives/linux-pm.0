Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016807;
	b=oHyC6jrHjAE56kZuDjqBp+l+76d00tMjYObeBBqCD03EeiMvN/0R5Dp0ga50RkUUlCYV
	 ezZglmoHuThV4gZdvZgofA9OJCNiQ3+SdzvpijfXmjfczhQFgIEHV2CJBIjfBMXL0ReZJ
	 miCypqOnAHKgXFbTbEcm+Nw+uoyzCokbV+ivQbWc+4nZJfbUWEAYPNqphKpPP8D7XtgF4
	 Y9ihtgSm2eBEPkUUQ89ftUM7WAmz9XqJj5iQb+J3LEDPFFy7SS2TOCex00vN92Y2hB2em
	 27xTr/JT6Q10BGHrqaCR3CV/1lB1WbPNrFyyKu2exEUDKvNZ/bLeeE7IylmrBFqCMag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=3jRrMnkzn3LqB6VZdOj0/2k6lfZQPD/dsv7MeVMbgfs=;
	b=RdfI3qwc+NhcFFKFWKHDPVq53oIxpVG0lIPcu52lKmQJTInArzwV9hDDF2mWQBu13Epv
	 B30nX29wfvIIrahwl6hR9KvQzedn/Cx9cIHBZCr/e05RiQUrRfJJCZgCzdg1hJYPSNXJR
	 DQa6O9aT8fsJ3rXH1YJzqSS5CfPWf+GNBB7zw8WnIg7Swwm7KHJkNfSvmQBuZUoRqO/n6
	 u2gPagmsPiyOww7QlzETwsufZQKzo+QXc9vhtCfg6X1CIUOww5lNKO8ChCCxUNKOuldki
	 Lz/8aqMd57nLFXx9Ivf82KJt2In2BwoCp09HQnoBfw3lI6Afr0lKJ7czSjuaF69SAfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SX6qEgWl;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B74A606A31A
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 09:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B74A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SX6qEgWl
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce44d36f097so604893a12.0
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 01:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798016806; x=1798621606; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3jRrMnkzn3LqB6VZdOj0/2k6lfZQPD/dsv7MeVMbgfs=;
        b=SX6qEgWlEUKND/Wm0hIWyWfJf8fzLbTEWfBw9vdOa4qjA+Hr722P/laOzqoC9L4Jsf
         zAPlo8yYUEisxvcWJh9c7X2XGHhifJZj4O0LoBVtWuFAxmquByNhQxeXCnIvPNYuwOA4
         qmk8hVAIrM6D6J1WGOI3O2IHfEO50/BOW7O83HTbLTXOpzKHnIxtuDeihW5G44XhEU36
         heUwUupJBFayT4rlmqQ/PXZvJKBVlrLV9agzhd0Kuepw3/KTK8Momt6hmJvQKKdP4qZz
         2ZyEDBpVHm/gv1NG487pxWTtZsJmDVUATw3NPgHvgxSxLjjQOD91uE+Od8W45Y9oylx6
         +stA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016806; x=1798621606;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3jRrMnkzn3LqB6VZdOj0/2k6lfZQPD/dsv7MeVMbgfs=;
        b=d4YyjW6sYrk14ghOSFOzzL8i3aNvQFqjrkgIJqaH48Nz4ObOT3fJUuqWBG8vxYgvrg
         lISijoZGq2GTlpMa2PCDbXprCI/CkjY6YBIMosKtVGcN8rY6kEhYrwptjt7tJS9IoxLN
         ZkouLWkhwOy8ySZLIn+gIcjcdv6rNjTkGNenfyRa6slYVQxi5tH2tmopj5b96Ig0uK9r
         2iMKNRgi1D854xhB3MmfJUIOUhaPqng1Vfv4Lv3Rsr+SVoHKcdIAvOHScgOtbQTs9vlG
         WW9N5dsQV7yNAXDvplr3G9yMHo435cAwW6Z5oQ9suG92tr+mwj21M+o7GXdiTfDYqSGH
         3YSQ==
X-Forwarded-Encrypted: i=1; AL+hErGNbED36qfLn2kq+iIboSqddErpZ18EGMPaFpbtFWEFok8gkHt71X2c4+kIPzWTbA/0zvACwrWYFw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGzQnklUHQGLrtFYugegwoPPn1gjc8HyWAnVO2LxKf19nYKgq0s
	59jgCPpRScz2W+jWhrpDZCVLwLrLhcoXPZcg3oGveIqh+LSFichTNSiSWz4OWuA4zRc=
X-Gm-Gg: AZFdTZftVLwxZrrMHMM+NIcZWkBtvBAnM8Zi78UQuBrJwa8G2/pCbqny11S60bTc2wG
	IX6er1nEScLcY5qCGqNIEb9t7yzGLN0HcC+l8eLTlSlLj65u4lKDXcb1/24WUdDR3lEVg36nEK5
	FAk4sMXdCShMiDnIaEDfWSvfvZv6dr2fCL07gJW9Id1uQVByCmJJrOreKCJmlpdCSK2X4uG6IQa
	AGAm0agP64ZjJUh4oea6YJd2KDp9As/doF9LDQhqjEsjes+r2/o29KLhlV/4NDk4uVKGOVWsbQC
	YGkngNqEPsuidJtHdwQo90EA4cESN7hmXEcGn4YA+N+vOzIopCO/4WOSOvXhcUl/nICc1x8ad7b
	hk8o8HxZcJj0RuicnzMech0Jks2Yeu1+isqqCA8M8UfZGYgLytU0SSmIKt4qN3TCuNXRmAxRE2K
	lXqdlBK4zZV2FNPR9xNKm+vsQrVd8zmdEo+fDdi2jdziNFrfxvFGaFEsSaMKhRgVBmaajCRenNb
	6awNbawKb/dOafdRl8TC9vZ+BJGYfXhM8+b20NkDd2D8w2R5jbeQqBt0KYOPBuzZ0iabNckm2tW
	E/Uxw0p3n5/8o6m7MO5jywkfTCX03gYLWjMi0BK8x3oshYNx0687PrTLEdy9wWvVYj3I70o6
X-Received: by 2002:a05:6a21:8b0e:b0:42e:5351:5d09 with SMTP id adf61e73a8af0-430dd0320ebmr3351380637.8.1798016806209;
        Wed, 23 Dec 2026 01:06:46 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535a5sm10687211a12.18.2026.12.23.01.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:06:45 -0800 (PST)
Date: Wed, 23 Dec 2026 14:36:42 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: rafael@kernel.org, linux-pm@vger.kernel.org,
	ananthu.cv@oss.qualcomm.com
Subject: Re: [RFC PATCH] cpufreq: Handle tables with only boost frequencies
Message-ID: <ayuPInW-51t_-h2n@vireshk-B250M-D3H>
References: <ayt6mQZJM2_zsfzl@vireshk-B250M-D3H>
 <20261223090412.1460511-1-jiangtianfeng@linux.alibaba.com>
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
In-Reply-To: <20261223090412.1460511-1-jiangtianfeng@linux.alibaba.com>

On 23-12-26, 17:04, Jiangtian Feng wrote:
> You're right. I should have continued the previous discussion instead of
> resending the same patch. That was my mistake. Sorry.
> 
> I do not have a confirmed platform where every OPP is marked boost/turbo.
> The all-boost case is only constructible from the OPP binding and SCMI
> semantics, so it must not be used to justify the disable semantics.
> 
> There are two separate issues. The generic helper returns -EINVAL when
> boost filtering removes every entry, so a fresh policy can fail before
> boost is enabled. That is different from deciding what a later disable
> should do.
> 
> Would you prefer to reject such a table during validation, or keep it
> boost-only and reject a later disable? The full-range fallback I proposed
> does not provide a non-boost QoS ceiling and can leave the target
> unchanged, so it is not sufficient by itself.
> 
> I can rework or drop the patch after your answer. I will not resend it
> before that is clear.

I don't think a boost only table is a use case we need to worry about
or try to solve.

-- 
viresh
