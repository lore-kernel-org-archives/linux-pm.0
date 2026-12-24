Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101316;
	b=0Y6fepOjKS/dFt5rU4RDesHW0IqR+HV97BwgTGmzY4IlNZng/2muyIcoEDU+1O3aOcvY
	 hJMCMHqr9vWNmZStfP/7a6fSoiuKc5O6TVTPtgymhzaoZ9lGthqo28TbhHI+uwf2TUz2d
	 Q4lNyhVRXQ802AO9lsHBKy2SNOeMwmAUA1Cq65ak5EZMrO6D0H2OCwGe4B0o4neN2MuPS
	 bohKAE38FBvnI4saSwCF96rCm86lUJn2IL3mrYFLTkewxODuy5N2B5Dx8YED78HcY64j8
	 aOJjt7WbL7JULMsEkahB/8XCOSUnIaKl3X8Og2u2SlrHgtclzRKVfKGgFkapBSsT/rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VY+1cgEKH5nryJAzoiJOSz1nheAB0pQOzvakpopaPk8=;
	b=xscS6tydZWlJmd+laww5cIIG20Tv31qy93sL5oF6uV4VrXj7VfCDFfLf6PiUvg6Ym44g
	 P0uyj9TBKq4w1lrW/gTxKh2TuQCK6wk4HpuCJT0cmPKuVfY4kcffxyPTFLXDAMTIdMKpp
	 0uSptv77kPA0QFnyx0kJU4UZBVl5tbprZZ1uio5EoMUXTxWESm8/q22MlvxMq9ONPGEQt
	 STmMvA5zau7dYLrFBld8QyAupHBXJ5kfmniSsy3MHYUzmX7OQbcWH4Iyqrz55yppnS3Jz
	 mXiXBxX58mKxQfOMDCPiFH9O0ZRf7F0BYgQDhd8y4vqdOjzBjEayaX0LdVmpJQWZ19g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O5LePXCD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GQ7Qsl8V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B9F606A322
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 08:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B9F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O5LePXCD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GQ7Qsl8V
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SFkd3367077
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 08:35:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=VY+1cgEKH5nryJAzoiJOSz1n
	heAB0pQOzvakpopaPk8=; b=O5LePXCDomTPNCrFjbQz+Sghnxm9BByqr7gb/bPx
	SlTaJSdj+Y7E9qTpKYIKNj/YC06GwMLKi9b4TSHHqPXctA0ZMoj88JsikaRJdS4X
	xo2+/HtTwSpQqbzre+kKfCZyaPG3GJ+sMKvGaSY/AO01MZ3TUZWOrBK8zm+L+NpC
	PDZcF4jq16Y8975Z1eX+r/aCDBDl4PL+y4hfQmguBZYnY18gLS6zkuSLpA9AJx9B
	6EH5voREvwC9z6ZwTr+WKPsfpQlJKAiAN8U7wZniufCw6Qz7XiMj/Z87yeoj6vqK
	k51DH2XKuu0CCAZ+cIRfvXolxiUtjH9KqW/wsJL/ypVxRg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0unxq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 08:35:15 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbf7ced1a2so952281a91.1
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 00:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798101314; x=1798706114; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VY+1cgEKH5nryJAzoiJOSz1nheAB0pQOzvakpopaPk8=;
        b=GQ7Qsl8VYqpJ9/Yy4w3MVx/IncOHArkoCjLS5hAg81hd++Kzboo+3Qs6owAwnPMaTh
         cCR22jPHdbVNBj1sscbkOuHN5Fzh97ywXUrMZIUefAbUbBOflyQYOollMmMKQvdvLOcR
         jEXlcZ4xA/eFnHygYJnSlU2M7SgLSYOvXFRP8IY5fYUclbk+FfM+7pb/fmB/PcuNrf4f
         KLpGyhsuBbF+v2Pc2gsDcrpgMRHBOySx/qzwigTCBzciY9ax6BpZUvcfjeKEvqQ3moze
         GcSDZJanjlx+NosWMtBAdbuhIF5pOFfHhlQ7Oo53iWmTEqtX0F9LfBOiLgXHZ/ZhKrHO
         qKnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101314; x=1798706114;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VY+1cgEKH5nryJAzoiJOSz1nheAB0pQOzvakpopaPk8=;
        b=Us6ThIpyHpvmzANJJpwSKtzYmmUTU/XRj4SxdBOm1I9P+OfLHSanAVL8pxBihSGzOs
         8jTj7ya7CHTJZfnAPwLCV84sesWbnEGNcZ8zu7ksoB8WJUS/viqm8ClaP4F80g+cpJNV
         pZ4TlnRi9cw0Q0OF50kUrq5pzHPtpokug4kiyfKvph7M98eHpU88Htd1F4tDxAuWggXM
         m/NeldCZvjW9JwZj1IbwU1Wxp8lCsKW96Sa2Sa7Vlf6779rb7d073FLd23qNImULHEKw
         a0CLgGy213LMuqosJBoK5Dj1g9iRy56YRizZ7tRsBf1GsTZmB6HDbjAOVcMDFxXlXu0I
         JcJQ==
X-Forwarded-Encrypted: i=1; AL+hErFb0j0yJyhrtpJecUukPFwUON1e3MEN6SzZas9Y/wMIR9Gg5yTTNwI/qqOdAIpKTTd9CuqsO4xQGw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGr2RMiCUiQWlgHhHHCR1gK6Yr8cwkynhORF2TWtbJIbSlcTowv
	bZVyDccB7WBLkgP9UElq+a3hPOj1uiYdbfyUnt/qb+ZW3wnTMztIbGNAooBy41pFUwmLIfHMlHW
	vdEy/6Bnb+7EPImHh2q/fPgkHhJyQz1ByNAqAUGfypXHT63g4Xd4+P5dwyDx1Cg==
X-Gm-Gg: AZFdTZehKx3el8y8nAFmKXtea4582ujDijosQhOS17xadID6253G3xbtHTpYaW8qXKD
	oBq4Ori7uvI5xXtkOZh3jL4gMDUSYOU3p503/JBqWFX0xd5tBCP/eqbLTuLn0ABW5dUJWrzpnmC
	XmaObsIAYzcDRVKPc9cB7PHFivu0cqeiPmS6LuJmR5qR3inMXkpnIieoTGjLFRP2qfdCChziDbV
	RXADOk1F//s4b+ubs8Xt96Y3C/c4I/HL5OC6dryfRNx7pHAErf0NvI6QhvHxrd2S4pYx8/wjcGK
	hE/6VdlpegxyNuOtReJvNIAkC98cCqJw1sVmNcE4DhIiHWmXVWx9c/VHJKeGwPT00LWKmRBIND0
	FJBxinTbGLp/pbREOtax4YzoTUpnzqTr11Mp7y+xpAyd1XnbAOAZYOb6T9LOFrpeo6YtCCf5ND1
	lKBqZvCdsorql9Yvn61qFUSxBWRXUbt1Fe7WJ3zZPJyLB5+39mPCR3aQOWYsOC+U4uuNhtEyvrF
	jw=
X-Received: by 2002:a17:90b:5110:b0:3b9:9dff:b5e8 with SMTP id 98e67ed59e1d1-3bbbb6b8c81mr6393054a91.48.1798101314414;
        Thu, 24 Dec 2026 00:35:14 -0800 (PST)
X-Received: by 2002:a17:90b:5110:b0:3b9:9dff:b5e8 with SMTP id 98e67ed59e1d1-3bbbb6b8c81mr6393030a91.48.1798101313834;
        Thu, 24 Dec 2026 00:35:13 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm26534904a91.1.2026.12.24.00.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:35:13 -0800 (PST)
Date: Thu, 24 Dec 2026 14:05:06 +0530
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Christian Loehle <christian.loehle@arm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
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
Message-ID: <ayzZOnHR4KLfeRwp@hu-anancv-blr.qualcomm.com>
References: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
 <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>
 <7c78cd28-63ac-4084-8e39-117021e55f59@oss.qualcomm.com>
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
In-Reply-To: <7c78cd28-63ac-4084-8e39-117021e55f59@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMyBTYWx0ZWRfX4UO5IT6NNRXK
 283fw00fMD0Ia136B2Q9rOvlA/BVwsa3trdKxbj15C1a530shA7wn8VB5qpfzkIlVBNrB4AtNNd
 Qh/wXHkvOL2HHee+CXXUHJLnvdFEGv+fEmkfLd4eR2W7fm2iRCBA3tqwgzI0ceK3OkhqgjBAXvo
 BvVOY58mEBDk4Pg+wtgNPkULJWY25mHJwCSi2vMJcG9V1DUPsUDF5lc6ywHvaq9mmEuROLFGkeP
 DyslA+pCDwyQTl7wIpAx1qt3sPLuO0HRfX8tKtCzOzZI7GWC6URYU0DpN+iY+z+J6YdJz9t37AO
 hIcEL/AoEh9elpqMu8W+4CDj89aydhgh2xWOHpSKHk7QLGWdo8FNcdVNZqyLTpGZLkfsMPhqTI5
 yO8LWplowAUk2MLDMszReEWzBB7j1E9VKQ71bo3XHomBmr3l9BYn4iRoo95uBIEFykLEvfHbkO7
 1YiY7IT+zWHseKBsL/A==
X-Proofpoint-ORIG-GUID: DQSTr_YO_jhN0oZPGp_Oo1RDc6pCSYfc
X-Proofpoint-GUID: DQSTr_YO_jhN0oZPGp_Oo1RDc6pCSYfc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMyBTYWx0ZWRfXzrM5OKjbFOVa
 KNSanryLjjWQf9fF05I2Z27qydOTuv05tcau/5XEukA+xeZg+6R1Play9MZHXNXPA6STEQ7eeWc
 KncUT8jF8x+spy4eq9BH5PS04fzDuGo=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2cd943 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=F2RlXp15rQ03n__1GQwA:9
 a=CjuIK1q_8ugA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240033

Hi Zhongqiu and Christian,

On Mon, Dec 21, 2026 at 10:21:42PM +0800, Zhongqiu Han wrote:
> On 12/18/2026 8:38 PM, Ananthu C V wrote:
> > Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
> > max boost is known") introduced a guard for cpuinfo max updates to only
> > increase, to preserve driver-set values above the freq table maximum.
> > Later commit db80ad776cd2 ("cpufreq: Remove driver default policy->min/max
> > init") dropped the 'policy->max = max_freq' assignment from
> > cpufreq_frequency_table_cpuinfo, leaving that one-way-guard to be the only
> > path for cpuinfo max and consequently policy max to be updated, causing
> > both values to be stuck at boost frequency even when boost is disabled.
> > 
> > Add a forced update argument to cpufreq_frequency_table_cpuinfo() and
> > use it when changing the software boost state. This allows
> > cpuinfo.max_freq to decrease to the highest non-boost table frequency
> > when boost is disabled. Keep the existing guard during frequency table
> > validation to preserve driver-provided maximum frequencies.
> > 
> > Fixes: db80ad776cd2 ("cpufreq: Remove driver default policy->min/max init")
> > Suggested-by: Viresh Kumar <viresh.kumar@linaro.org>
> > Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
> 
> Should the Fixes tag be 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS
> request") instead?
> 
> My v2 test [1] only read scaling_max_freq right after disabling boost.
> At 6e39ba4e5a82 that value is still written directly by
> cpufreq_frequency_table_cpuinfo(), but boost_freq_req keeps the boost
> value. On SM8850 with performance:
> 
>   # echo 1 > boost
>   # echo performance > policy6/scaling_governor
>   # echo 0 > boost
>   # cat policy6/scaling_max_freq policy6/cpuinfo_cur_freq
>   3916800
>   4185600
>   # echo performance > policy6/scaling_governor
>   # cat policy6/scaling_max_freq policy6/cpuinfo_cur_freq
>   4185600
>   4185600
> 
> Could you double check on your side? Sorry for the confusion in v2.
> 
> [1] https://lore.kernel.org/all/4f0915c0-5950-4e45-a72b-0db2942f00b5@oss.qualcomm.com/ 
>

Both of you (Christian later in the thread) are correct here. The commit
6e39ba4e5a82 itself seems to be actually documenting this, albeit with
different intentions;
from the commit message of 6e39ba4e5a82 -
$ ## With the patches:
$ echo 0 > ../boost
scaling_max_freq:800000
cpuinfo_max_freq:1000000

I will update the fixes tag, thanks for the review.

> -- 
> Thx and BRs,
> Zhongqiu Han

Best,
Ananthu
