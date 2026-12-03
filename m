Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292578;
	b=GvdbSLlpHMeXfFkU2mzbZBBNdnoQL/WLBVap0jafs8cZ+YMwKGzLHiqFTmc/I3M0ol2U
	 YYBuj3/CkRCKtfcwI9BCd2o3GyOcirsD/PZwBRQ0zXMXJqnSYibz9oG0SeQk9f7sqRkOG
	 e1cxLC/BqxDjAc9dPVxlVyN/zww+vvTuXmp08aTjsqCZrIOGpFEa7smQPvd+rkQbEsxQa
	 gMVy+KlfpO9WoMDGRbU17VIjvJm60+1FNU+oOC17dd8q7pJPMQa1gix1w/YkndlzYOUG+
	 p/uvVOApNdfgz9Hykh0PSIHZuxOiksxM2nwbUMj+CFShboCF+qmwR5YpPbzrJC87QkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=EilmpMwLLkmrSR+jUhhPTjdKc7e23si1dAfhW50OLrk=;
	b=Ec7PgG3i9o9K7EOss09uT5IZtB0+asUBpF9CvoLICEGRP8QmIJ5enRtC0A5YDDZqmnsF
	 quVqDgGRB2toq/PdOxodZX+XhJRxf7/TduiAvRHlBu8jeETElnRr26Hpmyaz2if0drGCb
	 a2RKKokRcZ+Hx/6BsuEwlMOpYMKlLLI0NW7uYI+gS3iddmd+OySChaE/QHznAHKC71Y4U
	 +rWuPR0SAZArqt00KKIGBqtFAyyPJ5mpmzlrCpM09mwV/PvuDHrprxEi5edqwTutS0teo
	 jULtRddaH215rdLkRsS8fdHqd34iOxkG5xf0FrJekbnFbpD3lkGdxLKLLrMF33KZaNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=e4yezX1X;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34991606A32C
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 10:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34991606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=e4yezX1X
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b59e19b33bso2291703c88.1
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 02:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796292577; x=1796897377; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EilmpMwLLkmrSR+jUhhPTjdKc7e23si1dAfhW50OLrk=;
        b=e4yezX1XJ10Z7N59sXnxPcb8lG1p6O/JM7a9eBFDK+yA5EexCVy8W7rPYD4uihW2xv
         q7KpM0MoX60deFv7uSIV8TuA8qeREIbwdWMb7YjNoksvwVQa6h2wj/a6qTtKYqdnWSKO
         q3wFizI4WGHfEn4gQyjZmMfzdStv30YBm9hpwIi9ah6tZRtx6OdeOy+nSLEV4cfUMVEt
         VXmxtz0VwxWxO4jGmGvSkwrCPde0xXbE4rCTsQ36D2gmzZnMCIeOKwxUScdy7z4sjngM
         7ZP8WRmykHtvN5jEFBENiEqC9VDNG7DkAF/VpmnCN7B8KQtxM9Sq0OasrNzdDubY376B
         IaQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796292577; x=1796897377;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EilmpMwLLkmrSR+jUhhPTjdKc7e23si1dAfhW50OLrk=;
        b=QdtuhNPMiAabl1q2CX2fDBPrXZsNcD+QjRXma8YTnhH83cQ4jioqB3uZwOYJ2F12mw
         +/gT7BcVR0xIWw2iww4oIUFbDtFK7oZRymOJW88M0SHDVDHIfbUc5/BYpiuXY9LRIZd/
         UsUmky0tIm8SXGRVf7SGoHgbVF58gZX6DAgq2trk6TT5tGe2xx6vm0ZjApQSABWBvR6N
         J8BQ0Hn5Z9rZoDS8xbF6pHbDl1Qn44b67xbcmrR85suCYeMZRdoU63gtdjQV4aZuVBHH
         85VTHckgyJhTFUMvkhct/Ab4OOJ59ywYwdXIjCBdsOCQuWmYN9rD+ezamshvu/IWlCbi
         AYug==
X-Forwarded-Encrypted: i=1; AL+hErE0VBMgusvxQKC2J511yLSDqgGEmE6zhE5LMqoAg/CcmjOOHfYxPsosdBA51zrsm3uudc+Jav1+3A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8q2+/jmkVdis+scd9QYVmdDt4SFqUiwKiW4rLOsWWHQvUC1iaO
	DQ4z9zCpw1OTpHoZlGGHkzr4/jrjVBvnRxSITqR7K3sfaXrw30DitIq8Mfe93FQ05YQ=
X-Gm-Gg: AZFdTZf8cGRAQCTlWrXwmQM3kw+D0MYFdST+OZL7PBZZNwpiRfXnGRgLN6JGpk+AfV+
	YNwNxcuyDuoGiyzGWYhHBnAUGdxzVAJHKH2ZCUINqF/8RNb2EIVzUQ173TX09fXpzJZ6kFox/Iw
	7zah+LgKIKNPFK+EfHVEbzF7M+TsYrUF1oFDHY6fGz4KRChPfx8+DRUDljsuCazPl9E/GzEAux9
	euPq61P6l+9X0EFpHMLL1Dw325XfGbbBah/qChl7OmWq1oImzhuuSKfO8skSPMXmvY1VegKzee/
	zvFTAM1sGL50QXxkBHSN7bDwU5lPadYvIbuvWx69Nxwpn5i+dbBaTh/x/KcPI9G1eSJpYWX055P
	TBOEeeKOtLwJegjeq5U0od8/eKVzsiOmaAuZ5RfoVOZoqyrsP7u0FhTk1S63J89QKqaIH5usDiV
	NkPC6CxyM52oTF0jJAqMLJn0WGXM5uyR16LwPmwnE0YKDu74aA6BMY8QlOeB/VkJnlUlpdejN6o
	uOLxAwuP6rpyxIvOyccl1Ukp1kPR374WmuHKHEBSCjIP9cOG3W0tQyg/XipIpCEZkuVmAKbmGRi
	Q1f+7AzDs4AgYwsLLEgvSbWlnrPPdANjxxOFF/kAAOx3KOjUJQ==
X-Received: by 2002:a05:7022:e0b:b0:1a3:8d5f:6f93 with SMTP id a92af1059eb24-1b556882ac7mr61938868c88.17.1796292576713;
        Thu, 03 Dec 2026 02:09:36 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm100618681c88.12.2026.12.03.02.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:09:35 -0800 (PST)
Date: Thu, 3 Dec 2026 15:39:33 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Bilal Hashim <AeeSec@126.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Miguel Ojeda <ojeda@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
	linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rust: opp: clone cpumask before adding OF table in
 from_of_cpumask()
Message-ID: <axE_3fYK40Xsi643@vireshk-B250M-D3H>
References: <179604464473.13032.3572169864639839233@126.com>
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
In-Reply-To: <179604464473.13032.3572169864639839233@126.com>

On 30-11-26, 21:17, Bilal Hashim wrote:
> In Table::from_of_cpumask(), CpumaskVar::try_clone(cpumask) is currently
> called after bindings::dev_pm_opp_of_cpumask_add_table() succeeds. If
> the cpumask allocation fails, Table is dropped before table.cpus is set,
> so Drop does not call dev_pm_opp_of_cpumask_remove_table() and the
> C-side cpumask OPP table is leaked.
> 
> Clone the cpumask before calling dev_pm_opp_of_cpumask_add_table() so
> that an allocation failure returns cleanly without leaking the OPP
> table.
> 
> Fixes: d52c7e868fbc ("rust: opp: Add abstractions for the OPP table")
> Signed-off-by: Bilal Hashim <AeeSec@126.com>
> ---
> Changes in v2:
> - Drop the unreachable Self::from_dev() error rollback hunks in
>   Table::from_of() and Table::from_of_cpumask() and keep only the
>   CpumaskVar::try_clone() move (thanks to Zhongqiu Han).
> - Update commit message and add Fixes: tag.
> ---
>  rust/kernel/opp.rs | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)

Applied. Thanks.

-- 
viresh
