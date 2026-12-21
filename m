Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862912;
	b=HbQ93R21h/m758EHB7iYChxxViikBCqeq92idYQovFYwTh36PxvxCHIpTOwVA4+mp7KV
	 60pbGYSdW1Omhq02Aaim+ZASzyH48nxUVv2meIjvjcDns+9wi+oYz1gDs6+/A4cLMN+aH
	 qnTiTrS4N7pRx7dLo9B/kosLTtcf4w4Ettyw73slS6rFj3F1g3xdTcuWPgIzBMdgP00wb
	 ajB66b7T15G/eaRRmNCQXxzbE6NAXfx5SOClCobakTTHHxeum8WHBKhGRCnUPwQXWf0e4
	 mbWqj6vQNjZcPtx3eDFZtuqzGTiP7xRtgcJNZSyKJrHO3UU8jsuduBozoTzbwPd0qag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JBIp9FPCDEHxwn1CmqvA3pH1a2b+QmcNO69Nnn82eLk=;
	b=ISygGcQ2LZYcR8V7C5GVS6ubtotgLPFT5uxelyTsc9/mX12M+h5/850MvxN9jQJTQ1A/
	 UoUuQECL6pAyoCrqbFIPOver+TdUrL63+HR5kblIJWtONbiL5jRHWWWrI6VA9mXXpaS9f
	 +jDWw29iUsk4QkiG8jLkutdSerkpsUoaDOkur1UQTym/2pRjhhEyyCt//E2vRGKbGcXRh
	 9ymFqOBxamVrHHmfG5JFLy8EqYLJu4sVPhaav4P/tXsN40glaBMHfkq1hWrxrA6Wptcky
	 lZr+r1gL/K/4TwPaCJuVVuUVwrMq9fHp9LFB1Ur+tv/NUEDD5VsDPeAWYkzEIN24gEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXnLUm0Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LN50Vdhz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A92606A31A
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 14:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24A92606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXnLUm0Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LN50Vdhz
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUssn1288931
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 14:21:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JBIp9FPCDEHxwn1CmqvA3pH1a2b+QmcNO69Nnn82eLk=; b=aXnLUm0YRs56LOyy
	mJKJRuHiAHqqM2Nz2sdyNEmicYXWxTjUm+eIsFk2T2pv6rnvCqh53PaEI/4Nub5l
	T1hinDofhui3Zi/EPjeBj94ZiSksQSoALxXoFrEA/dE9rpAQnDHEVJ+yhmgNPcc7
	+/hgO8wCeTv9AkdOwWSkNeRC1IP7jAtgnqox6l5w/KIUHQs+3IJiG6ErTKSZFsnl
	TqzrOqG6qRRALIWIvUT+VICt2UqNwmPdYIZtGXP5If3J5KZZ+n92A0lDnUpGkRJ+
	I0+tJT8hJMMYnpbOI2AcXktOeGLtzflc3h3Ip9wgMMY1J2ucur/Cu5y2v16Qy9rp
	obIbmw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq0vx93j4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 14:21:50 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso2012624a91.1
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 06:21:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797862910; x=1798467710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JBIp9FPCDEHxwn1CmqvA3pH1a2b+QmcNO69Nnn82eLk=;
        b=LN50VdhztZlTlMG1/RZxo2ml9bnya2L7uTEtRCDdYWg/bCXH1SXs4F95bCpRZMPIyJ
         g7iVXDjnum07ELGg/PwxIn33cctfCpZrXnRDzjKyhNTZq3NoX7LHfe1RNn8OT0knGmw6
         7EoFKOcjOQe/QZkTUt+c+Zo4OQigCFYmmEh3KbjxarpXCdtK1281CaDc3xeM6to0ROsN
         syTMWijHS23J0WB70YCIQjOoR25EFekJp9QoLBTjlWUxg6mbsh3iWRSKs/ihbx07diro
         uNBQB8cuAW8T9DKAEbrC9mrcSBWIvdxxCv+UV8IFQVRfd64iIGJX2HyPJLENBgD3hJID
         cj2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862910; x=1798467710;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JBIp9FPCDEHxwn1CmqvA3pH1a2b+QmcNO69Nnn82eLk=;
        b=f89gHPVt+HpCko0w9c6oAy9pS5Z4sqorcxt4tMVblOnuSXJEMKUH1wHaMhT9f4IW2+
         KAB5anU3y++v253/d8GZmDFaH2FCmyd/bfrRT5LKqcUlBpO2celgYQF3a/IdZVPkoHfo
         Rhk1Vu3uj9NnXjbSwovXd4OtpQ68JGuYeQQpTnyFHTelHktmXPA7KQcJfIfNfDWSBrO3
         EVQKrMstjux0qb4f21z3AectXf7tvDfd1Fi8SfN75yAX4nExHV0+z0is/wkxkKQ/EJgE
         AP9FzUZuD6dXgRwV5lwtvauF82WdreRGeedMXY7hxV8Wp5Vx6pMW4+MkzEZ2FmAEWzum
         Cv6Q==
X-Forwarded-Encrypted: i=1; AL+hErHvDUOPQohdP3AiR8VDprNpfi20CWhlATJhvsvsRFsB8wszdFlv4cCOYiy2QEEkfusjVVw2fWjyEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG+rOQkPPaQYF7YhLKlKpy7jRIHAGtbGGtEhO2iJtCbxgHCinN8
	nU36ZW0yVukphVLGliVM4dEsk99AIhAfajjEnQim3XDBXOsPM6Vae+WeDPQdxi+JL1oVxJeNA6g
	6smJt+yUcPuoNgWwHaqsenOTxMJkfQq9gP/Of7OL8AXH/GqJMfvIJUxwInwsXGQ==
X-Gm-Gg: AZFdTZdUyTaJif+BAKGSSiJ/UoyVAWFFp6ydHHUFna/3ulvEWFCBRi8I1iheyaLfv6d
	nfK64Lq6kuqWb2+3lOWcwUk8sCUG2eCC/U5vxjN6MPc3jCqkHXoqnOUucL4KoJjxmcU2ZZ4min3
	GCxT+fay9cfmQMNCauUuCyksV4WvQRW9rSt4qWON3MJCqOInWHMJo1ga6LD0vRuDyIXVei/jNyI
	+XH/Ltiiv+BBvAIarWtPJSlKL4FGfJGXFCV3vjWzVfUDD6qCq1bCjqcPVSbckGDhKDZ1JaoS6Ha
	CoKl3wixPSS9f8+cZGbdahzgKOqNr4CJKvwK4y64Sp599IHuuA1DmrUO4fzs97pNKARB7Fwy5Gc
	fkggSBT5bW3xpxtD4W7rUJtmOJWh6GEAe5J3nCShhqkbRj3QibHegxcJ9To5sM7WscoyoIV+tg9
	l3t05wEB0VQBV90wuVhZycUctKMf0upoxQGzNnCZ4QImY=
X-Received: by 2002:a17:90b:4a81:b0:3bb:a3ae:9d27 with SMTP id 98e67ed59e1d1-3bba3aea1ddmr906418a91.41.1797862909445;
        Mon, 21 Dec 2026 06:21:49 -0800 (PST)
X-Received: by 2002:a17:90b:4a81:b0:3bb:a3ae:9d27 with SMTP id 98e67ed59e1d1-3bba3aea1ddmr906382a91.41.1797862908772;
        Mon, 21 Dec 2026 06:21:48 -0800 (PST)
Received: from [10.133.33.197] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm10560297a91.12.2026.12.21.06.21.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 06:21:48 -0800 (PST)
Message-ID: <7c78cd28-63ac-4084-8e39-117021e55f59@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 22:21:42 +0800
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 1/3] cpufreq: fix policy max not returning to non-boost
 freq on boost disable
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
 <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX1k+euy5Zr0jp
 x5RyijZdDzgWCxTHYfla1PAq2Atc+GspaNcHDFLpqNoBlnR1RM2qfTFQzvccxv/NNAoBxVZzoRU
 YVzFnP3xPOHyhgg51vner6pfFhnySws=
X-Authority-Analysis: v=2.4 cv=a6qlZkSF c=1 sm=1 tr=0 ts=6b2935fe cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=iRaq9atocQxnE3erAewA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: NN1X75mFzW53elfQvLCi70CDLQ0-56Wj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNSBTYWx0ZWRfX8VJhBt+OxrT1
 ONPMyW93toO+mwsWulLLCXlmXSUz/CRR5IPTYJHtdDr4AOHz2y5r0wYg2w+uqMauAdIPhPu7Hi8
 yk7y9Vcb86ms1SeNDCttegNYQ8QJqmf2Ba/6B+H04xpUN2yQNd8OBPW5JR8LCwhNLFUTkaiX1GF
 gKUYXx/8sjC+3LXYSM2uV6EmqiJayYEF1OS1S/TTIJ/pQjCRNICmU8BFJQBlJXGtS2gvM6iXbcL
 5PDIZ6A+sEU/M0M4++i1IwTDHxiSbi2QaLJ5koAOQni35gcv7YQFRxy3OwmNdawLGAfUP/DxGnI
 QJv7uQ/k9sPkPYxhWtsXE/bl4xpXBTb5Xp3EM//Gv6EnXoP5DNd/TUM5TEH/NPZmcVNBFlwa2e4
 bwbh1iLNIbUuzOTOO9GDkMgEb9Ks6/Wcm9QsLuhUWK8tTS2kUO39YAgjzmedtQlRhxTQvmi19NW
 ry8uA6omWddCKiyIbQQ==
X-Proofpoint-ORIG-GUID: NN1X75mFzW53elfQvLCi70CDLQ0-56Wj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210035

Hi Ananthu,


On 12/18/2026 8:38 PM, Ananthu C V wrote:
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

Should the Fixes tag be 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS
request") instead?

My v2 test [1] only read scaling_max_freq right after disabling boost.
At 6e39ba4e5a82 that value is still written directly by
cpufreq_frequency_table_cpuinfo(), but boost_freq_req keeps the boost
value. On SM8850 with performance:

   # echo 1 > boost
   # echo performance > policy6/scaling_governor
   # echo 0 > boost
   # cat policy6/scaling_max_freq policy6/cpuinfo_cur_freq
   3916800
   4185600
   # echo performance > policy6/scaling_governor
   # cat policy6/scaling_max_freq policy6/cpuinfo_cur_freq
   4185600
   4185600

Could you double check on your side? Sorry for the confusion in v2.

[1] 
https://lore.kernel.org/all/4f0915c0-5950-4e45-a72b-0db2942f00b5@oss.qualcomm.com/


> ---
>   drivers/cpufreq/cpufreq.c    | 2 +-
>   drivers/cpufreq/freq_table.c | 6 +++---
>   include/linux/cpufreq.h      | 2 +-
>   3 files changed, 5 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index 48b2ccaa8c0b..994888e16708 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -2872,7 +2872,7 @@ int cpufreq_boost_set_sw(struct cpufreq_policy *policy, int state)
>   	if (!policy->freq_table)
>   		return -ENXIO;
>   
> -	ret = cpufreq_frequency_table_cpuinfo(policy);
> +	ret = cpufreq_frequency_table_cpuinfo(policy, true);
>   	if (ret)
>   		pr_err("%s: Policy frequency update failed\n", __func__);
>   
> diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
> index ea994647abc8..2650fa98c263 100644
> --- a/drivers/cpufreq/freq_table.c
> +++ b/drivers/cpufreq/freq_table.c
> @@ -28,7 +28,7 @@ static bool policy_has_boost_freq(struct cpufreq_policy *policy)
>   	return false;
>   }
>   
> -int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
> +int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced)
>   {
>   	struct cpufreq_frequency_table *pos, *table = policy->freq_table;
>   	unsigned int min_freq = ~0;
> @@ -54,7 +54,7 @@ int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
>   	 * If the driver has set its own cpuinfo.max_freq above max_freq, leave
>   	 * it as is.
>   	 */
> -	if (policy->cpuinfo.max_freq < max_freq)
> +	if (forced || policy->cpuinfo.max_freq < max_freq)
>   		policy->cpuinfo.max_freq = max_freq;
>   
>   	if (min_freq == ~0)
> @@ -351,7 +351,7 @@ int cpufreq_table_validate_and_sort(struct cpufreq_policy *policy)
>   		return 0;
>   	}
>   
> -	ret = cpufreq_frequency_table_cpuinfo(policy);
> +	ret = cpufreq_frequency_table_cpuinfo(policy, false);
>   	if (ret)
>   		return ret;
>   
> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> index be1eaa43aeb0..17beab6eac69 100644
> --- a/include/linux/cpufreq.h
> +++ b/include/linux/cpufreq.h
> @@ -795,7 +795,7 @@ struct cpufreq_frequency_table {
>   		else
>   
>   
> -int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy);
> +int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced);
>   
>   int cpufreq_frequency_table_verify(struct cpufreq_policy_data *policy);
>   
> 


-- 
Thx and BRs,
Zhongqiu Han
