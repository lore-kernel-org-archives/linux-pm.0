Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294450;
	b=tsZ1KbHaSk2aKlvecVKyRPdUzUSN9KfsUI7liTSNpAAwtXHu679N9c3mB5lTSmvBTvoz
	 /DCT1k5fYhKWSIelIya1coc7k55rfxFljidwyd/G6J3HU1D1a9JM4LtwfNmN2AKRkfuSg
	 xszAcZoRp+eZJuriRbx3BI/5QulyXDDyP87QcyAcrTwlfwKQyQMUESf8P7MudnNEhCv80
	 lF6KP0ITVVjZByei3cLGLKMOQYUsvFiizndhmR5iITRd12uDQUXPy3fOSgvMnRC+IIarU
	 vvvIpaEsrPbv+OIMmIFAX0XReuYxTVoXvMyr95/68sGphyPk0iszZ0NmSaz++v2yhIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Q8fRW+CNCZjg3MgMkC9sWvv2RXuDKkJmFiObtWVcbxM=;
	b=Rs4vIUL1Ks+PDtsKhxN7sihbapMQ1JTT+WiYy/abx0WMTt+loyk63/nmPsg39QNZZOzd
	 6ZimfjniEGqodPwQ8J4fLLiGpmlUDLIKX1DSLDhFf0vGOnAzYFZ1D9NLp3EnrcCP6KVVv
	 Cy/YfKdpHyamHCtU3y4UAbOYSUTZPusBFxju5LN6XRJE8QcCwuofiW1YweT5aQP9uURg9
	 paPvYRdnBSc2e7Oxtlm/khj0lTrU5d7PFE8aav8RYuUL6efludnVdu/HawGSbKlwWEIv+
	 +RjGILQA/atZ4+AGAnDxSxziDmsjdkrvueP1xpf6mDq+s1CfuWc/73tnUNcXYsakvMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o2ZkGgtp;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC36E606A33F
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 10:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC36E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o2ZkGgtp
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b563e32936so9833445c88.1
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 02:40:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796294449; x=1796899249; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q8fRW+CNCZjg3MgMkC9sWvv2RXuDKkJmFiObtWVcbxM=;
        b=o2ZkGgtpxl6GPXZ4TWmCNY6Cna2lAz6qL2CKeFClCPuTaF5Om5kphbCCBdMKpZMaRp
         y0KdDGa4RM2ZoDjO30Skp21ndS2RUU2HxdkB/QQe2tKcNES5zVV55dkmUVgBK5tD3b4y
         3onl5cEbj3afsl4BzpEt62VWZikYJKbPFynkWOo8vcSYnkMHk/lqwgReNBMdGQu/7YX/
         A8+k/+vMP7NcJe53syKTlbZCWj2F0fG6DQ0C2j2eKM66ykrFF49zgxhy7g2Ed9BqotzF
         /KdZcQbrVm5QDLCVfji7nf8JIKXb6eSyd/axR4XiW2FAL4x4h4NdDtlvYbIDCYllrDtz
         MF/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294449; x=1796899249;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8fRW+CNCZjg3MgMkC9sWvv2RXuDKkJmFiObtWVcbxM=;
        b=xZ3k37JAIb+jEdt5BljvX0ta+4ltK9kHRjrxjujM/sO9AXO1qpXqMNVE77mPNa6biE
         V1nKVnDtxU1zsO7Nei6+BDcvXNcIctgGovUz05otq1QmXC6W9JQFaXbXMEQEEwEdA80V
         IFHhq3lxfFYCNwxRe1+t8Grzu/QaEBvhlIlY/xXW/Wprlz9+BE1+BGWOkr0kh1ANjyvj
         MwfPi4HIELUbYVm9Wndi/WhVoHfwkupLXuf7X9lGNjHTK9xYp33dnHJ/1giVwHcE7hC4
         dWndwt0F1IMw3Nj6mbh22WQnkjYgM3kxCPbE4TfjJsEKCFIyIdwIVDAz1z44DZ+OfI+m
         yWLw==
X-Forwarded-Encrypted: i=1; AL+hErGzvHdk3faLHOsZFe1YKAevyR7WFJ4yCPVoW0YGYTx0OOdjQSxbIjL5DOnquTgcMd4ySOZ8azfTrQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8qWTkGHf4fP5FKBlncRt+T6ChxzP5AFDO4Ah79RuWWkEgSYcuQ
	ZlZDdtEvLXBIIhAhfCjVQsl9y3dvFFbXDoGzjx0k4armUiZpg6t0D+esL+vDFJEGs8M=
X-Gm-Gg: AZFdTZejE70QWZRmwDr6JfNtAZZgm9Tou3XIoaB1u8mEeYd+rTJzUcUPVlBq44b53Ge
	5uOYCUkPyefReB/n/gaO+Wuq8pmwbL29Du6r/X3vML1bxc+X0U8InGtuMn0nUC4x1BrlqCkiSwa
	Q9R3HGPPfQMloqDw7qDOR4Wdv/Cfp9r5XSUCipD2nHYG3/XH6fNAMYJrKwV5nOqTQJ1iREEu6bL
	F3/Hn/Xr3WTjVF2yD7ViTsDJrmABqHAVkUyYvOmCWYzXAfVshQ5uRme+FZb5Z4hp2mKQ5XbWkEM
	BtYJVqpmZU8UR2caXxySLod/vHvnldKkLfuZv7LmWfzhBCFSaPUfPBSDWxP6DFJtP0+Yh1kwyhU
	ndV5pTAL4mzTUs0AMfyQzwHYnulRKfSu3vcCDLPRSU8GcOzcgylkHeHkg06SSjBoGlZecZ3ShIu
	FddRvi45/pKAKdYYlWU5ByoCO8t2ck79TNl64PTDB/aKFFcmA0M0/yC8RS3KEjc0+O22iVm2lMn
	iu1PbwLKQV5tvQ6muOI3GPmUcIXrzau+zpwcSIc0j2ZKooKTeowHh+5Kq5cdjdHoz9lQzJ3Lej1
	7H6wP83gotahbRikhsRqu42LXhJ7iQ==
X-Received: by 2002:a05:701b:4306:20b0:1b2:4c54:d976 with SMTP id a92af1059eb24-1b55ff0e104mr37945360c88.31.1796294448515;
        Thu, 03 Dec 2026 02:40:48 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm100884561c88.12.2026.12.03.02.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:40:47 -0800 (PST)
Date: Thu, 3 Dec 2026 16:10:45 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: rafael@kernel.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, zhongqiu.han@oss.qualcomm.com,
	christian.loehle@arm.com, ananthu.cv@oss.qualcomm.com,
	pierre.gondois@arm.com, zhangpengjie2@huawei.com,
	zhenglifeng1@huawei.com, zhanjie9@hisilicon.com
Subject: Re: [PATCH 1/2] cpufreq: Allow global boost updates without active
 capable policies
Message-ID: <axFHLX0bpWbnj92m@vireshk-B250M-D3H>
References: <20261201023001.1131130-1-jiangtianfeng@linux.alibaba.com>
 <20261201023001.1131130-2-jiangtianfeng@linux.alibaba.com>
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
In-Reply-To: <20261201023001.1131130-2-jiangtianfeng@linux.alibaba.com>

On 01-12-26, 10:30, Jiangtian Feng wrote:
> Global boost grants permission to use boost; it does not require boost to
> be active on every policy. Saving that permission should not depend on at
> least one boost-capable policy being active when the global knob is
> written.
> 
> Since commit 77cf053b041f ("cpufreq: Return -EOPNOTSUPP if no policy
> supports boost"), cpufreq_boost_trigger_state() returns -EOPNOTSUPP when
> the active-policy loop has no boost-capable policy, and store_boost() maps
> that error to -EINVAL for the global sysfs write. Besides rejecting an
> otherwise valid preconfiguration, this prevents users from disabling boost
> before a capable policy becomes active when a driver starts with boost
> enabled by default.
> 
> Initialize ret to 0 so the no-active-capable-policy case saves the
> requested global state and returns success. Continue to call
> policy_set_boost() for every active, boost-capable policy and preserve
> all real callback failures. This intentionally changes the no-policy
> result introduced by 77cf053b041f.
> 
> Link: https://lore.kernel.org/all/467b9ef5-1fc3-4771-9895-363e815670c7@huawei.com/
> 
> Qoder, an AI coding assistant, helped analyze the default-enabled case,
> review the active-policy/error semantics and draft this change and
> description. Runtime hardware and hotplug behavior remain subject to
> final review and validation.
> 
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---
>  drivers/cpufreq/cpufreq.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
