Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625711;
	b=ZbtBskD2v3ofIdUPvbSnZSEnbFlnouXqwMVs9Fbbh3jWOJt8qYLJubRxCG4ebUTytORi
	 3RZaCvU92Ut4K6RBuwLRTjOnlgaI30h9wjNyTEIWad1rWbH6XAvYiVmcwJuEhc9Eo/Buf
	 UhYUpWL4TWmly3eeB7qgetE2qYwAvDTTLlaDoJc0OmXY8v+oXeKJiGG5DXEGrQcU+NskI
	 gugPKjiHYBYnM78Pif20QGZeXWq8jTLMuo0/ECC9YJVecQDR0t70QZpvXF/jnGtAxDQmJ
	 294xSNARtsqgsR98qi3RaKkPh3aMwh6hFgGNEzIxS0LrxOhZReqBhnm8/Fn7xbkb+OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=9qztKzCnXTtuCW/X6KnROJ08eZ34bkFABiXtYpUPrtw=;
	b=2Z6HxXz1bHVT27zSdOIsiakmQmGhbr3hLsZP5DcjunHL22QSuX4h8b0471iwoV8VwLnG
	 l+ukpyKlA/8+R2NXcPg+6FRC8/JSvsR6KKLFNB6yDKwo1JpLY67eCOhMb968awd1JsMtu
	 vZj18XCv0zIYY8is8TUHMf87IOMkZCbnz4YJVyGEA4MjF9ODhM5szgssPX8VSGFenf2Qa
	 mOmvcge8yT3xGbcAejqxepZfSPhIQRigjTNMmfg+cakd0LvW8y7lfqJmoAjVWNkL6/9xx
	 vat18g351/ebpwpPOCDEHXD2Pigros2zbzH3az72Cf5LloNviVDGNLozeVuNsF7HTlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZgJK6qHY;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67699606A31F
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 06:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67699606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZgJK6qHY
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f9938cso3217264c88.1
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 22:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796625710; x=1797230510; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9qztKzCnXTtuCW/X6KnROJ08eZ34bkFABiXtYpUPrtw=;
        b=ZgJK6qHY98MSBtWC9r1QX6y+KSF0uSUI6DZUpgftt4bOlrelDiLrYNZcmAyjaH+A2P
         KkfIsUj6LG45potP2Wv49n+NydfzfZqsq4aU+PHeLvXCDc5pdyDrKd6p2LXsTduILrGq
         nKQ/67ZqKKrMw6JlI7Y4tZbFOVq9LFeuvFcaO0JSwlln26Q8G5gDpfQtNs/6Jfb+QRwL
         FcQ0bip58u2tv36FHuQUvBPeH4N1Zl/TD+OkHo/5Lf1nsxt5qcI+R6JcrF4FK0Q418oy
         sBZpYnibXS4BwXwYtkfVS+PKNSrfaVO8ZFyrS3KROp5C8aYVDk2zzKnSQIMYF+7z3z4e
         K/1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625710; x=1797230510;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9qztKzCnXTtuCW/X6KnROJ08eZ34bkFABiXtYpUPrtw=;
        b=WSl62Xk8sDLuZisfN3NoWoIms29xClvM6oINU64lNRuCvpx9oPpGLB/gKmtyvj6gTN
         qc0YTnaP6NX84IHNNMUsrLnFnvc8g9zpIriRhvcRErnYCtSthnl4sGpZ7gZeFlK5ID0s
         FMF395+xSGpEhDRgR9kOYADBu7m/5AAST94DXyMNUEcmzG4rlsGB12QgV28so0eQLkmU
         mX6uf/Q3+m0irDTgx++h4Jq2CSZh7SQyrWCaRSq94DjFlYwuMjS9C24zWsOpvBYH/js1
         tFuP7fOUJno9XLaSgSCy0ns1Ai1h1+lUpfsWXH87b+pVpGcFF+ktPW6W89TS93+80+zc
         PQLQ==
X-Forwarded-Encrypted: i=1; AL+hErE1M7NCw3NXN61w+Siw+Iuzd+C3KMGm3mlXtAWpO9yZWhgu17QzsFiSs1os4rwO8o8SRonuAs69rg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGzoP0eOz/XZKgRlaLuNH2UJdFTPgNFfeOctVbhbwF8G1ehjrDs
	EF++dOQPInQAKpHxix355ZROCccdHqZVts4Igh6bOIV34yrYRS4VO1j7kDhuPtkuDTA=
X-Gm-Gg: AZFdTZchzNnM7W5TS949Ld0iRJz45NXr69JqsftWagZdP6BCd5TtWoxuDBbXwMAeuWR
	SQhG5+2i7HBnTe42+67QKXY8CpHPO+CPinb87F6K4NcG7TSUG7NGCxAu41Mg1Qynfy3q7lGF60s
	TKB2Ce5aFp0HQvd9eIhEaXXf/ikdvMm20K+7VTj4rtiOEKOHHq++99earyrFEjdYy1tTnba37TT
	DveBHEcoiJp/0wx8a56rWvdzP3NGSXOZTF1YrReF6rTVm2YIy/mdSxUoPZmb3DPC2n5lo1XVAKZ
	jMWXXRDCInppGR1b6VYea+gt0Yd/ckMq5FOR8uNx/zrAtTKp4K8LYa4ShxRC9d0sHLbwo1L3yuH
	ki6lXG0KX/vxJAmmkv5Y7PCPA9FLmGJ6/JonMQ038uEi9fzNOghVAhf01hD1tnX05ffCd8dOSBR
	+YJC9PO1e0n9flPhlht3Bjg94K6dTUjK3uwAkJy/+qHigtiiopck5JSLZvPeD47CD/l8lmRjJEX
	eBylfrKfwmEEf99QGKzFFAq64F0ptB+xTyteYRBEfjmALEMUe78JYt/IqqlRMiJIz0tKdV+f9oV
	DfKedkdDLsxvqHXOrIePe241pYoByNN/WemojzH5fYiSHrFYcw==
X-Received: by 2002:a05:693c:88c3:20b0:372:32a1:b384 with SMTP id 5a478bee46e88-387521f7793mr10102517eec.33.1796625710155;
        Sun, 06 Dec 2026 22:41:50 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm36889269eec.6.2026.12.06.22.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:41:49 -0800 (PST)
Date: Mon, 7 Dec 2026 12:11:46 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>, rafael@kernel.org,
	krzk@kernel.org, peter.griffin@linaro.org, alim.akhtar@samsung.com,
	linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH] cpufreq: s5pv210: Release clock references on policy exit
Message-ID: <axZVKmhY29-IA_R4@vireshk-B250M-D3H>
References: <20261203130650.836555-1-202300460064@mail.sdu.edu.cn>
 <7558cfe3-a64a-4dd5-a88a-ae2794832b69@oss.qualcomm.com>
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
In-Reply-To: <7558cfe3-a64a-4dd5-a88a-ae2794832b69@oss.qualcomm.com>

On 04-12-26, 15:12, Zhongqiu Han wrote:
> On 12/3/2026 9:06 PM, Tian Xuechen wrote:
> > s5pv210_cpu_init() acquires references to armclk, sclk_dmc0 and
> > hclk_msys, and releases them if initialization fails. If initialization
> > succeeds but cpufreq_add_dev_interface() then fails, the core tears down
> 
> Small nit: cpufreq_add_dev_interface() is only one of the failure
> points. If ->init() succeeds but a later step in cpufreq_policy_online()
> fails, the core calls ->exit() to undo it.

Fixed and Applied. Thanks.

-- 
viresh
