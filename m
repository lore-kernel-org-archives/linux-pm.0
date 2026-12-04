Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385118;
	b=w9cQQ16QlOYM/6DspyM5N/Fx8PtQgyTIRdf7ndA/xMMK80i/4Z/zxwen2QMcpGX7iphw
	 /7Rnel4mTxumjjWEakdpEl0wYAomr5YGakO9weFKJTgC9MRzhrczVfRAVDnU7Ek+QCiRV
	 zacaDb7eKUAH9tQlEFaZz6ljQ0LHR/FC1jCEMU5EOKZLr4kxp4TInVKOha+dhm+Iw+NIm
	 N9hvs9/524v8GwTOfluI/CvdpaJpWabWOsqgrE6bihNwzPnvolu3UwbjNx5c4wcyudn5p
	 COTmMvg3q04bBqCGyx9BLlFgP1oiK7TxivtcW6YrgSw/3yP+/QH+m1F6raJnkHjQEpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IeJ1PAqz8ybJnCvYu9sKlqAv6WV+kacV+1bwiMz/sbA=;
	b=oknd049ovWaJ7eBLFc4o0Hn4YktTcasJ+x4mDnPFQjVmCd7SqprVF52TXLpAV57ZBUMg
	 DwnisU/0ZSQSdFh/PKnWkqXMket73S5bMySM/wTm6FAMe/kmo0/4DoVxeXyT7amV4hlxG
	 GqPHw0LrsOtCA7o/w7EtpJ6+aSG2DngpD/cZqMXBHEPG/3+QCW7U/I3qgLH/ntjcf1Tgr
	 Mk9SiHn9PazY8zjnJ/l5iFaB6aYyYd1IVE0H5Pr3aLgTe8yHgks8f+1RgGpEomYP2O9AF
	 NLMlMCgkX412aDWbEGcqJem6dOWSI6v/Rwb0LtHx77NPxIeRg1W6jpj0ikDcyT79x4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckw2ldhO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TDDCwJgl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B3D606A322
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 11:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B3D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckw2ldhO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TDDCwJgl
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BHvDN3128449
	for <linux-pm@vger.kernel.org>; Fri, 4 Dec 2026 11:51:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IeJ1PAqz8ybJnCvYu9sKlqAv6WV+kacV+1bwiMz/sbA=; b=ckw2ldhOaOE617pA
	RlGFg8sx/CtVoViDTiclRbY3friRquvLlt89aPlsx2Ov7HhZmz1v1729T46bhjI9
	iRePujpr0h6aq2R+eWNoDZfoMPLkCbF753VTmZDnI+K5+Qu8JN6TyFz/TpCh2Juf
	iRr5RzDSRIi0GoPAYyLF1zP/HHrfpvgrc+KIvSVRUgO3PufgBws5Nl5pvim+EV7e
	Yvce21m9e4QKGW9srmxuc+3pXvJItyZCjcYYcYsMClo2EhCctwS1ydGm5piq8cAf
	4KRUof4eGO6em0MOCxRaETJK+DMI2Qy0Go5dIIb6CgtAiOnRpD41/9cbmThrgkKL
	TeWM5Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7uh580-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 11:51:57 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b0a7cbf164so939940a91.3
        for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 03:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796385116; x=1796989916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IeJ1PAqz8ybJnCvYu9sKlqAv6WV+kacV+1bwiMz/sbA=;
        b=TDDCwJglymiGwn15wMOq2IPSo/ueqIP/MHytGqGP+O8mAVBoS0cGBocE9i2KrBr/nJ
         OQPJqPz/eMB/zCGc8XMwFnZPbAv8MxGf2QTj+VnUtcjeZ07buphonlj7GXcJGXSoUsSB
         waHTUdd39U4btqI16nmBzQg7b4pDooC7xlG8mFbJ031POdfF+mXEI3GOPM/p5RjYUT3e
         54e4/EuNgQWVvtsgWDjbRHnC7cNGLEQN/Sl3iJcY6SzcjKAemwQn9m6s98NKHeh0HsYz
         xZWCUO7OC7o6uvO0psw2uuE2HskHQJa7t9DIhFIZa52rj/HKjcInzgeBBj27ZYuktL2Z
         G7Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385116; x=1796989916;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IeJ1PAqz8ybJnCvYu9sKlqAv6WV+kacV+1bwiMz/sbA=;
        b=c2bccG1S1uakVm6XXjHiCzwj18Vfl845MfyVfk15KpI4iykEb/TZLsYB73ZZFPzuQV
         KvSanIdd7vrvPt3EWMhNr5MPU6qTIU1DTNDm71ngvgNe8BNUU6ai9QvN9tqWr08+CThw
         rJMPXHMurC1Z1EWDK6O/81S7FNDRzNQAiVN59Dn4MCV2Kgb3URuaJfWhykzRGLSu/4X1
         78DJOMSN9RLKCgbZyfi/aPUnPqg6YPum6F9p5TBcK4V11USku443Jc+Axtum8k/+l8h2
         8Wzpgx2J225X750iv9orUdnbG85hXTKhE2qummIleXcaOlbuxOWjhmMV21moZUW3fftF
         gKHg==
X-Gm-Message-State: AB4q+uFWljSGxjVAHFYOFKjIs1MPQQzRDEenxvdTvf1U4GGjytVQrwfi
	tJXJUOswo23NrCeOO2NP1nLIkvTMQIGBomTcdFADa95gjfzVfaIqoEaRC6LielIXe6SfNaffCIO
	WgYmOCYkrbEQE+rwZNSSYF3KIuhHXct9vMetaWN/yqvNJ9paTWLyZZxJamZ/TxA==
X-Gm-Gg: AZFdTZdSmycgEb+2Co62atkPn4FOXr5ESjUx3GOrFzZTFHl8Nz70xUgyDJpLMxRRgZl
	LVzBndtlQWWx159H7yhruvMGxUv9GEYk2Q2oTAO/O18oiQORfGF19mnB9M6sJ0rFUWcKNFyN+wm
	DC9Kx0XwrPRu9D4qf5JgtjcZirTnBY9Mi2DUWXPWSYOwsughQ+IYxhSEPIDEv417CSmG1M2yw61
	Wj/kvvkhIwvfbmj/Y0lSgrJnY4yyLF6uewPTV37Fw9NmMTJPWJw0afV38IHuU+TWub80EOfE2/j
	OimkBE2RLlxEpxciA49eAVJrS6gooz+jWBYdgiJ2kLl6il7lg4qqY5LfsovyzSx4/kV3+lqVA/W
	5m6I3Zbu4HX6foEBtpMQyTvnTzKb63nR1p5q8vsneBJCxTRH3cTfKnTcB3ssqbn3ssS1RW+j43r
	CsyOT2pkdaQ1iY9kQj5v+i/BIi6Eo5IAtX9iqgRpRAkw==
X-Received: by 2002:a17:903:2286:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f1ba131ac2mr16542805ad.20.1796385116534;
        Fri, 04 Dec 2026 03:51:56 -0800 (PST)
X-Received: by 2002:a17:903:2286:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f1ba131ac2mr16542535ad.20.1796385116009;
        Fri, 04 Dec 2026 03:51:56 -0800 (PST)
Received: from [10.133.33.37] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963001sm10151265ad.62.2026.12.04.03.51.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:51:55 -0800 (PST)
Message-ID: <02a7ccc5-cc4c-4fd9-af23-bdf8262ce625@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 19:51:50 +0800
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
Subject: Re: [PATCH v7 2/2] cpufreq: Keep global boost enabled after partial
 enable
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, rafael@kernel.org,
        viresh.kumar@linaro.org
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        christian.loehle@arm.com, ananthu.cv@oss.qualcomm.com,
        pierre.gondois@arm.com, zhangpengjie2@huawei.com,
        zhenglifeng1@huawei.com, zhanjie9@hisilicon.com,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261204031926.278915-1-jiangtianfeng@linux.alibaba.com>
 <20261204031926.278915-3-jiangtianfeng@linux.alibaba.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261204031926.278915-3-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: l7kibQxj7TTIeWqkqTRJKi7P-F9oQlP6
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b12a95d cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=SRrdq9N9AAAA:8 a=EUspDBNiAAAA:8 a=i0EeH86SAAAA:8
 a=7CQSdrXTAAAA:8 a=dBms5nstLSxwp5LJSWkA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NyBTYWx0ZWRfX/zuTjLyoQrju
 kqW4jbnSdITUgPWI0Vj50RC4+cZa8DPIaEtc92G+Ou21uL4pUQsj21l7LEhl/t8CHtUfMHAVpKD
 s2FeIiB8dUM33HMYj/ZvPdt0lE9pQRQKkTwiATdvUCivwk32WEMxFCnQlRvP6c/eIZNsLk1nfz3
 6wfe6j8luED6x94x+ult/TjQUHFwkUpk+avrZGINdTLV7JeWJeZyzRk7QVGExP86Xc/EjH+1VI2
 ci2GguYuV7Y+jkfSGqSZgd8CaIZPtHVhFRZTf0Fj+z2y0KAZw5KpZM5G7BgvKnL+aEYLRo+C7Vz
 pZJ3Ju34ipJ5ePfTKqUfrTL9GvmBhD6QDWl4lki/4eWC7cJQSFroFrz1f7BxbKdcm7bfW68CAJS
 ZBdvO7g1Lq0rGZOoxvGSFFU1a6dgVsYSTvZqiOFE19A5tbXsUSnqa3gL44jDzFevKtI4afZTrnU
 eDjFb9JVuRHsM8zCG0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NyBTYWx0ZWRfX4yZRN0SFLTUO
 n6DrH8MlAYl7gPvwEP3MK2gDxrgv/OYDVJ85TDYMpK5tiSeZhZt/DY2P5cnnVRFqMChhDSRoEsz
 WgguVNcfmeZnBOd1EeVfUJ+03YfjKFo=
X-Proofpoint-GUID: l7kibQxj7TTIeWqkqTRJKi7P-F9oQlP6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040047

On 12/4/2026 11:19 AM, Jiangtian Feng wrote:
> When global boost is enabled from the disabled state, a failure after
> one or more policies have been updated successfully currently restores
> the global flag to 0 without rolling back those policies. This leaves
> them locally enabled, with their boost-related driver/QoS updates
> retained, while the global flag rejects per-policy sysfs writes.
> 
> Keep the global flag enabled if at least one policy_set_boost() call
> succeeded, while preserving the existing error return path. Global
> boost = 1 grants permission to boost; it does not require every policy
> to have boost enabled. The mixed per-policy state is therefore valid
> and individual policies remain accessible through per-policy sysfs.
> 
> Restore the previous global state on disable and when no policy was
> enabled successfully. After a partial enable, keep global boost enabled
> so users can repair individual policies through sysfs. Do not roll back
> earlier policy updates.
> 
> Qoder, an AI coding assistant, helped analyze the issue, develop the fix
> and state matrix, and draft this description.
> 
> Fixes: 218a06a79d9a ("cpufreq: Support per-policy performance boost")
> Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
> Reviewed-by: Pengjie Zhang <zhangpengjie2@huawei.com>
> Reviewed-by: Christian Loehle <christian.loehle@arm.com>
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

This is functionally identical to v6. My Reviewed-by tag still applies.

v6 Link: 
https://lore.kernel.org/all/20261201023001.1131130-1-jiangtianfeng@linux.alibaba.com/

> ---
>   drivers/cpufreq/cpufreq.c | 13 ++++++++++---
>   1 file changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
> index e97838e40a54..48b2ccaa8c0b 100644
> --- a/drivers/cpufreq/cpufreq.c
> +++ b/drivers/cpufreq/cpufreq.c
> @@ -2887,6 +2887,7 @@ static int cpufreq_boost_trigger_state(int state)
>   	struct cpufreq_policy *policy;
>   	unsigned long flags;
>   	bool boost_enabled;
> +	bool restore = true;
>   	int ret = 0;
>   
>   	guard(mutex)(&cpufreq_boost_mutex);
> @@ -2911,6 +2912,9 @@ static int cpufreq_boost_trigger_state(int state)
>   		ret = policy_set_boost(policy, state);
>   		if (unlikely(ret))
>   			break;
> +
> +		if (state)
> +			restore = false;
>   	}
>   
>   	cpus_read_unlock();
> @@ -2918,9 +2922,12 @@ static int cpufreq_boost_trigger_state(int state)
>   	if (likely(!ret))
>   		return 0;
>   
> -	write_lock_irqsave(&cpufreq_driver_lock, flags);
> -	cpufreq_driver->boost_enabled = boost_enabled;
> -	write_unlock_irqrestore(&cpufreq_driver_lock, flags);
> +	/* On failure, restore old state unless partial enable needs local repair. */
> +	if (restore) {
> +		write_lock_irqsave(&cpufreq_driver_lock, flags);
> +		cpufreq_driver->boost_enabled = boost_enabled;
> +		write_unlock_irqrestore(&cpufreq_driver_lock, flags);
> +	}
>   
>   	pr_err("%s: Cannot %s BOOST\n",
>   	       __func__, str_enable_disable(state));


-- 
Thx and BRs,
Zhongqiu Han
