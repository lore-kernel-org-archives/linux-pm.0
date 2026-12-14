Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231308;
	b=z0XZYoJbl9KotJyIqRDmoOl2zF2MnxSWaZ2A16+LApPgiCwg5LG2QQehdO8GmOjL0OME
	 9QajjI8bfb9I0fEvy82Oc+97o6QCA5ERqBF3GWQaD3lvtBXcl6WVuW39dwoWLPX47nBHP
	 jnUpexXu12DpGoNTgXh0Qy6dbJF093abNK3Uzri2OT4nuhWz+9nRpznYUMKqNyvlrfyKv
	 zxfMYQKnqWcRipCTxi2adF/LlY0EWwurIO0RifXSYejiwUFELkQm6YHR0v4Rj+mhWlHkI
	 /0uZCdHu7nCZSKxaifuv9bE1TFiHGXUTJzljgFZSTH7Zyo6K8pPHiPZ2+/jE/2fpMBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=1GB3pKFpOH97crxjyuufNDjOrc4/mWxNLjiPqxfUT1A=;
	b=EYlQx/jabPzWS3jIimiU9W+JmT915kTNHUGXf8U/6NPNiRc4fMxoEJ7OfBw29aUTNTIa
	 S5V70ojnoUmBxShpLo9UPFYwDDlMhe7x+qL41w3HnrH1q5WGY5UrLVarUQDYr54CEW3No
	 ep2j6mbf+EqthjblooyfQJ6lMt+g000h4EkvBI4oi6yMMeTYncB03XXnjpkrhRryITfOL
	 edRktHRrZu4WFrIjSSUQDFwnLVw+cpo7IsxoxV8Ns87rFIl4o/IHALERTHWueGcM1P28H
	 ZlFc4f0Ef+WqWUU9NnFo5QU4cx5I4SNCEIes6ni3tCFpdouS+Tqk6lKTIj6T6o7fUFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KDK8ulZx;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01649606A327
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 06:55:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01649606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KDK8ulZx
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b5e1644e2fso1397672a91.2
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 22:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797231307; x=1797836107; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1GB3pKFpOH97crxjyuufNDjOrc4/mWxNLjiPqxfUT1A=;
        b=KDK8ulZx4kmMH2nIKf+drttDMWW18pFmL+uujjKp4EAoxaBb4H0N1mPx4omM9aWxiy
         xSGgYhY0CSRFX0+ejrmu0VZNXXCAKtPCiXYOXJPQxAazR6gkULhtGb8ZReBzo3+xllYl
         g2896wQXXzcTw7hVtq1d+B0xjOJnysdmUBU2FXOKf+LPp+YGyN5LnoMAlPYHdclFw503
         oiWHIoWwM+V9cbJA0JO15xSJa75mEB5K4qirG1SPZ77Nw/KSiHrQoSAzC94Legig1xbL
         si8XaVwHL5I40Oc4ZWbcokwEUbkoOMTDYarpJJvE152cgn/nDku9yDSeWJd0x89ErvfM
         p7QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231307; x=1797836107;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1GB3pKFpOH97crxjyuufNDjOrc4/mWxNLjiPqxfUT1A=;
        b=sS65a/iqLGeh05BpZKT7ddYtv35sMGrAGaax5g6e00QbITiHh1avXkur5DGZJHzOHk
         fQ72ndji6AU42fxQ/F5tWz95Hlw6hMEGPrUCiZJCGW4kc+Nb3M0IesgpnYTC4SgiZEFs
         LwFro7awu9K2p2fH6paIoV5NHIiK0lqiWKFVgIqdaL+PiiBeOZfuPvw7kSpQxeWAGQgs
         k56bdsnHiJ7xXlGWrj/t9l7I1D4nqzP6enuNcHdTyFzbGFSDYPeNL1BLlWa6gaB53Gb5
         342YqD5cHPfLtCB0RwDGdVdV83JkKkf+GT0D7RxyinI/G5edeJY04d5/w8V97b6EZIH/
         +zmg==
X-Forwarded-Encrypted: i=1; AL+hErFPY1IZi0Gm/zF/fIZgXFWHFEMFIsJSyVpcqEIlWxZuz7HV8339xXe1tWXdpN6pqba0VKp+FH7ntA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPJS2bhx6rpPAm6ukKOppatQL+ra6l3FAqgR6KunU929vAeBuq
	x6C74IVONuD1UMnqm09B3zpccjRsg6jsLx/bRVDhDLHsD837XuyHM9lQyHMBcdBoMSw=
X-Gm-Gg: AZFdTZfuR3LXA+qTvYGsMVUcOrTWl13K6L6wzmUEuJ4Bgz6fZ0/zWTTM9G5LKaHiojI
	nW5Lt3jTR91Rj5U/KOpj8j/Nz6bElVZbLKssOIbQ6xi9swLc800hBTbirxDG4q7xspnAXmzRRKu
	sLizrPTGg3giDAotGJWi579esIFaD1VE78chaS+7fbPlLtPAJ42SGk2/FzocZLRzOwX4g0GBknl
	qbrzPTfbNV+rZRC4U9xS8DAyK7ibVpVot0yj6oqtdA9cJL4n34MErJ8WTeyhF/13LDxZaVrAmWU
	Mv+/I/mXFc9HbTxCT2nJ07A++HlLeITqj77I95b7PhDOy1RkJN2BgVcyvCs9Tzp6kI7b5JqNaIe
	Q5Sp/MjzhpGcKIKIu5571tM322F0Chm1Qvt7F3jo9HSl0QuGIkEvjl+DY1TUNwEaoRzxTFofVPr
	RzPh+3zK6naARA4xNSrWntZLMikFiOxmh3Dz8JUgNNvxWcLeNmG3nRiLNWr7JfQdwLt7cDbJiI8
	QDMZ4P6iACgs21lY9b7JNNTp3u195yNJfGY2cKXF0syIDwzKlF/VsfOWs721Z8vNGvVlurmT7v+
	zHxL0d8pLxYIJo9mdvZFNesZRh4fGHg=
X-Received: by 2002:a17:90b:2550:b0:3b8:b7c8:a867 with SMTP id 98e67ed59e1d1-3b8ea025870mr4009665a91.35.1797231307178;
        Sun, 13 Dec 2026 22:55:07 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d577csm15371329a91.9.2026.12.13.22.55.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:55:06 -0800 (PST)
Date: Mon, 14 Dec 2026 12:25:03 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: =?iso-8859-1?Q?Ram=F3n_Jes=FAs?= Miranda <ramonjesusmiranda@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] OPP: Don't let opp-level override the required OPP of
 the same domain
Message-ID: <ax-Sx1f9yqGH-Tjh@vireshk-B250M-D3H>
References: <20261210223715.3899989-1-ramonjesusmiranda@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261210223715.3899989-1-ramonjesusmiranda@gmail.com>

On 10-12-26, 22:37, Ramón Jesús Miranda wrote:
> From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> 
> Since commit e130ca9d4873 ("pmdomain: core: Set the required dev for a
> required OPP during genpd attach"), a device with a single PM domain and
> required-opps in its OPP table is its own required device. _set_opp() then
> programs that PM domain twice: _set_required_opps() sets the level of the
> required OPP and _set_opp_level() sets the opp-level of the device's own
> OPP. Whichever runs last wins: the opp-level when scaling up, the required
> OPP when scaling down.
> 
> Before that series, _link_required_opps() handled this case itself: with a
> single genpd as required OPP it copied the required OPP's level into
> opp->level and warned if the DT also had an opp-level, since both would
> end up in dev_pm_domain_set_performance_state() for the same device. That
> code went away in commit 0880d087c98a ("OPP: Drop redundant code in
> _link_required_opps()"), and nothing replaced the "required OPP wins"
> rule.
> 
> That became visible when the Qualcomm PCIe OPP tables got an opp-level that
> holds the link generation (1-4), which pcie-qcom only uses as a lookup key
> (sm8450, sm8550, sm8650 and x1e80100, plus the hamoa pcie4/5/6a tables in
> linux-next). After link training the GDSC of the controller is left at
> performance state 1-4 instead of the RPMh corner from required-opps, so
> the controller has no effective vote on CX.
> 
> Seen on X1E80100 (Microsoft Surface Pro 11): pm_genpd_summary showed 4 for
> gcc_pcie_6a_gdsc (NVMe, 16 GT/s x4) and 3 for gcc_pcie_4_gdsc (Wi-Fi,
> 8 GT/s x2). CX only stayed at its corner because of other voters: with the
> two USB controllers runtime suspended it dropped from NOM to SVS with the
> NVMe link still at 16 GT/s. With this change the GDSCs report the levels of
> their required OPPs (256 and 128; the DT of that kernel asks for NOM at
> 16 GT/s on pcie6a) and CX stays at NOM with USB suspended.
> 
> Skip _set_opp_level() when the device is one of its own required devices,
> as the required OPP already sets the performance state of that domain.
> This restores the old behaviour without touching the DTs. Devices that
> use opp-level without required-opps are not affected.
> 
> The problem was found, and this patch and changelog were written, with an
> AI coding assistant (Claude, Anthropic) while debugging the CX corner on
> that machine; the measurements above come from the device.
> 
> Fixes: e130ca9d4873 ("pmdomain: core: Set the required dev for a required OPP during genpd attach")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Lets see if Ulf has some comments on this.

-- 
viresh
