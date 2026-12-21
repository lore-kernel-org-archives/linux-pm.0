Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826934;
	b=ccvtgMfgxfOhdL/YKOuIT7FtnzU1O/ynKzm3EazkK8vecnIVJ4JPpdLTJc0+VW/mxXBE
	 7yChnQPGTZZKHaix4WO9yTd1TH2lOOxTBLx7e6qMDWVtG0j8YMIML22CHGeeUPVyyS2IO
	 Gg8nWBvnComBu1mop4mLlYsk+Ti5xSuixKpfKqQDyhw+jmQc+lZpfl1OLQaRlOI8ZZeSX
	 8LeX0ItfEUtq2NwQH6KK9s08i1BLhZ3G6srkGXYFJst6bbpXumYhlcPl35jBoSLsAkxvv
	 YrOQ15T838AaBuuhw0PCWPKO6noeoDx4tygkhSoXdVxMPqXJngEWJhvd7np4APUZjaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QFQZGzJyem2AnqFYQsKdlzABMbVwolfVVvd5DHfvN6w=;
	b=dNiYzCpdzyRKFqBksfmriBCVVyLBVIFMM4riemsjgCdaIzb560CFguFRSIGLZRirm48F
	 Q2Q7mqaDsqsVTKlNUW8sEo5q5tLAFRSpzRgq44m0MhLcTjs/hJoclFSLf3Qc/mHEBtORf
	 6TLldSYrrjV8tO2n6qbBMYp8PBY2T2SEiTrqNjsOljXauNEVQOM1QVQjf4WPyLCv48qG1
	 YfIpMCV8mblAjYwpFCGx4Znod31Regd1QAhavQ1LYufvqgzm/mscSiIzTiylleuuYA7Vr
	 t+4RyCmAlGYVH+piPOKsXaQQD2ZaHwx9NnOoEZ7E/raumX9weSM0Iqsi9XfCVIn1yxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dZMzQdDd;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E93606A333
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 04:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E93606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dZMzQdDd
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso1814608eec.1
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 20:22:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797826932; x=1798431732; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QFQZGzJyem2AnqFYQsKdlzABMbVwolfVVvd5DHfvN6w=;
        b=dZMzQdDdNrnasCN8FeSYCB+bXPk+BIN4yeoBGbnAaQrDfdQaYBGQeWy0BNOCjT+Edo
         jbnd1fmF3XLayNoVo+92/uCBPEAgi+2JopWr4MJKJtI5m8T1A1YA36w4/mZWozeN2p6U
         17cc7xhFfSqpJSrM5gqXx4qu5BI3xoDLcaQyMEZkF+u2hNwFP9iMb06hfaqHlC15sPuu
         HtkKAqM9n6zpsV3gsmnu5mYsSqIToWg6BmVonuuAAudc0phWGwzo70n7swy1w5y3YMsd
         gW8Xwp66sJvz5yEp6L+oZrQEOYHc3Rvcq+kID8NhqpxiatVdZUOH3VPITJG1XtlaW3Fx
         kKqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826932; x=1798431732;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QFQZGzJyem2AnqFYQsKdlzABMbVwolfVVvd5DHfvN6w=;
        b=jiTCxXsUYrIL8eEmlAn3goZ0gcbV0Jb5H23ZoKleSNpfTXm+83rERAyfgy0lvmbk2C
         z6CUksfiqMo8pAYNtwmrMrQtWx6twrf6OcSpKZCRpVezr+FXyCDcQ/Wbgv+UW1jbyBdu
         sTkPaKdN8kGsobk1sf8x9bIWCi/RqRvNhTyqcoTsufdRid5KwIe05/TIlUO+YBgF7K8y
         cHwFEo7O3mbVyxn9k8zAlAYZnVIYFRUTtsmxt3HaR0v/NbVSw/Vk4T05E/vRNfI0amuA
         NT7Zoa4yh9H5DbVrlo8cwZJj/bd9ike75nzQuth3gC/yJcsFmtof/YSg2BAQ7M2BkE5M
         +Jag==
X-Forwarded-Encrypted: i=1; AL+hErGByys/DGF02zDXyxUtH5+8fjjXcyLhXBWi7ewJI+2o+UGzvbL27xSXMtuwXaP0EUZnCN5vsYFpnw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG0KQKcWLLXWfhGzTbLuXzZzlZOYKAY3DAeRcsO1oLC0j2mWI8X
	Vo4EiUFplP9GozpJGJtfPS7J85Rpw3T3DosiFMwH4psoFIedUb0dIsRG/f1csbgEerY=
X-Gm-Gg: AZFdTZfXpezpT7HG4SCNqsWiSbV7di2ODBdTmByTWzrsvuANWOM++AVprTowaV6/8WP
	y23lZ8/WDCHJMCL6eUbo/77/CtQskXDBbZ51hq4juIVWgnqLeNvP25nL+1GkK5wLE6OneIIgF6k
	BzF+uz1PmWZmvUM02MyQfZV2IqBUbWbNY+cd/9+GPHHCbp9mje5GIoYAQVx/xlED6Bdv8w2pMpI
	KWs66rkoH5GrG1JYCVpHeTlotfSkJMNGXbm2YhqndV/3LvuduBfofTprWXQmRzraWNcpk0mJ9WP
	WCfMaxBQMb2GhlYJ8Kc2goxOdgxfZdwv4czVsXPucnhsh/L5jLZKEuZR595b/4eXqknbbMldYAo
	NWpuNSBJra310bKqvMJzUf6W52VQWTFRuCkWjv5XzeelWn0X0x114m6pj5g+gpSwWK3F85qMuGU
	zWjODByHBI+T62c71yIf+PBkhcKsmunlV52vjVXIiQAYcBAiCxFIiC5f+cgx9Cksku13hLst307
	+afALPhiyqgc6MBGT/JqHWo+tYvvxrRErA0OxkQlCCMcC/zcONLo2bE+NwtdZgCP27Ek6pPqAy1
	OnrUgrlg2Btyx3sGAQUf492CVUyvm4zkkNAwO6HOygUY94+4GJI=
X-Received: by 2002:a05:7301:9e41:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-38a9a516e92mr8240933eec.26.1797826932013;
        Sun, 20 Dec 2026 20:22:12 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm20712426eec.11.2026.12.20.20.22.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:22:11 -0800 (PST)
Date: Mon, 21 Dec 2026 09:52:08 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Pierre Gondois <pierre.gondois@arm.com>,
	Jie Zhan <zhanjie9@hisilicon.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
	Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
Subject: Re: [PATCH v5 1/3] cpufreq: fix policy max not returning to
 non-boost freq on boost disable
Message-ID: <ayipcCl0MTt0yy_l@vireshk-B250M-D3H>
References: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
 <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>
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
In-Reply-To: <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>

On 18-12-26, 18:08, Ananthu C V wrote:
> Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
> max boost is known") introduced a guard for cpuinfo max updates to only
> increase, to preserve driver-set values above the freq table maximum.
> Later commit db80ad776cd2 ("cpufreq: Remove driver default policy->min/max
> init") dropped the 'policy->max = max_freq' assignment from
> cpufreq_frequency_table_cpuinfo, leaving that one-way-guard to be the only
> path for cpuinfo max and consequently policy max to be updated, causing
> both values to be stuck at boost frequency even when boost is disabled.
> 
> Add a forced update argument to cpufreq_frequency_table_cpuinfo() and
> use it when changing the software boost state. This allows
> cpuinfo.max_freq to decrease to the highest non-boost table frequency
> when boost is disabled. Keep the existing guard during frequency table
> validation to preserve driver-provided maximum frequencies.
> 
> Fixes: db80ad776cd2 ("cpufreq: Remove driver default policy->min/max init")
> Suggested-by: Viresh Kumar <viresh.kumar@linaro.org>
> Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
> ---
>  drivers/cpufreq/cpufreq.c    | 2 +-
>  drivers/cpufreq/freq_table.c | 6 +++---
>  include/linux/cpufreq.h      | 2 +-
>  3 files changed, 5 insertions(+), 5 deletions(-)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
