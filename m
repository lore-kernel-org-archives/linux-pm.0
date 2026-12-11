Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978921;
	b=29voRWq/lX9f0xsWz4NsMD8fJLa4SDE+D4UFLOKy2Mxm78HCnl+bESBQRERhhuEk7VaK
	 DfV/gn1b1HMh2heMx1AXKVOZGMUMV1KTvq4xIVB5WJ5bPWtzmyoN/1OModE42QhGFv5zn
	 cjxmUCxjwY0gYlJu+CndfItHEATBpb8xoeudSPsfDrLXEsHoD4eIGm5xcA26lt9/KE2oR
	 38Is6ERmyAhyy+9JP3j5yjxrwVlca2/Qzp8hg79o4jD6QgIqNNyzHE1CtWLAU/fhrYICB
	 sfiqzNk+5uo+vNspW/oU8mwLKi87ZZzFQcx3q+rl5wHzisWCdZQBzfLDhLBJOkEOD2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978921;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+mh9znwoy5nouhQMbXoK8OlCpeo2WJOvGDsJ573WdLU=;
	b=2NmtTshhF4ZnzJuOu52RAyPXP25BxmQKbCGkARG4AFldW0lO5t9blmBf1rEyLKv/lqnJ
	 U1I3BscyJx+hOxSBmyUN5o6FAk87vwcx6KinpW2juvBDpTiGH72Pq6H8y6s9MlkmEW8Ko
	 367LLMDlyUUlMCacc6++G1GKOwgx2b12sOShfuerUgCF20cTQGThjIWWZShk/2BbiDjWt
	 IRtSMn2GPfOiaInX7OfIMhYlobMcgODkE25Kw4Q1KxoxPj1UA2A/8otTfwK8Hj6qwYv84
	 JCq2TezV8j0apaGRYME2Qui5IVmOhF/J2q9vYjuvgv0sc8S4D0Meh02va3nYau3Cv+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sab1QSZU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bP0JxW9x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB20606A325
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 08:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB20606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sab1QSZU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bP0JxW9x
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6JHmU3924022
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 08:48:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+mh9znwoy5nouhQMbXoK8OlCpeo2WJOvGDsJ573WdLU=; b=Sab1QSZU1iHj78w/
	i6dIig+Bdam74jTFC+7+/Y0pB2kOdMk3WQqaQcuPbNohCSeN4g/GqhIVRtWByaDt
	tespgvbajcpDWZ26WkeRDGjDAE1D7H1R05gXkftcKYH6pJl8SZUcc2rBDwyEhfqu
	MJ06KFly1gDQ1zClgMiVnDRePwTauM5Z6B1+CDTardM7KMEd26FVIL1ExGjf616K
	kZJYzeJgmK2/6NoVgQze20iq+KAl+BrUmjFFMd5MXH5o9+zyk24/IpVa8NUadjXk
	VGWiX25Qd+InVvWfCnzgwzO/0o/pZ9ULt+bHqzFAxBkEgq7kvBBBGSr1QN/ookId
	oDDWfw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt90h6a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 08:48:38 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b45655b428so798657a91.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 00:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796978918; x=1797583718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+mh9znwoy5nouhQMbXoK8OlCpeo2WJOvGDsJ573WdLU=;
        b=bP0JxW9xESmq7hOgA4sZ+qdctxuAl5f49jc3yZV+ddaaH71aaKDxTKMPOsmHj4cAnJ
         HcL1qKXJR0yrYhlS95x2zuatkXGwXYsfcC6V4Tbo5XEEGpLQIbHmXtFg9LpeVtZEbEIB
         PYkmZRs0vlzwXLDB6c/SJGnR14YwfrVqz+oQ0FEq9osdogpYuoOI3qf2Wrp1jFKVQPGh
         frtpmU/lpz7re7SgaYZCN2BreyGl29ka8rB7NoEssD/OB2l+g42NR5SYxbYZmG2uzrCF
         xR/uQPqcYAIUs/F8324KPUFt3coecu3mOMCWvp/ycIHwBcPf/ooIXfH1NAzgSjQRqJ2r
         GkSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978918; x=1797583718;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+mh9znwoy5nouhQMbXoK8OlCpeo2WJOvGDsJ573WdLU=;
        b=2dUAw+IURDzBYCD++MmPhfYYRUsu7jbBCNoCt6DsJAYY4Gf+cMg/dMCIzumH+pWDOL
         F6BXV2Uxx5U/3xkoKp4TLuPztVfJK9jDAiMUFRcEJL9FR46EBDgj/uk+1IXZBojrB//b
         kv2pNw2i7uC8zV3wS8wR3UjNMjVCgQujbX+DwSrl9z3dwYfed4TuOy6kSB9TwdGfXX3s
         IZwTJh5BIlD8wmrwbJ/eLDkjOt1x5+jPX+7gOwlbsiHz+6IWwPO1826hvd5e4YPzgb0k
         8/Piyf050guWimiUwjCf4GiMmom7jYwLWH12QnTP66MFm30pdvrbNYKfIi5tWhvrmZYg
         oGqg==
X-Gm-Message-State: AB4q+uEUVZh0V/nq6DPPmMvhRaaXR4zyNOCFGpMV8fE9bnnk4Vji0MGk
	ig3X+Or2pezeifcs95Hm9wo1QKBum/P8rfjVkOKrnyQw0pnhaYEslBtFHW0XDsQi4R/o+qoYAB5
	eg6bvwX96GeXq3BZGZKJP/w18syIr5tLW6R25+OUi7BGMPVK8pIKbvcLPU/IEZQ==
X-Gm-Gg: AZFdTZd2z67bfN1XqebrHwgQweTSpuCwwnfGQpoRWcXS3xWk+pu7A0oixSLCD/1tc4T
	FpLUFMQYifOZr4s42GwC52ZihFdRWgRwCugN1Yq9PoLyuxAMw7h7ZZ84i8OZWTZ+sRaPS1i1yg3
	y7ACRmjOAPACckrHZpAwZBOiIKyAFD2DXciKQTW500yntsFgOqBYnV92c0wZzQFA95wWEqIa8uM
	D1O5zCjRMmcM20LbZl3xYqHdd2TLhFR+sJvFcG9hp1Ncd2PEixZ41HzCGXK0xoWZfUz3d+ll647
	2WYtVpP6Yr61kJ+XfSE+pI11K6bTnAfE4mS/JZdnDvD/r9BjqD4AijxtCe7lekW2NsTRU4Gkrqg
	YwTyIe97VnIBqq6+z+HV9LTpOrUV1mIAJuRXCKSU0gkt6f8YPSUKUHhzvoKue429YqBLneiUxPQ
	UtBWfWMH0RcZOCmmzE3g/dWi6FG2jXD2QKe+NrpjOYtekW/A==
X-Received: by 2002:a17:90b:4ac9:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3b8ba6d6819mr1603310a91.20.1796978917341;
        Fri, 11 Dec 2026 00:48:37 -0800 (PST)
X-Received: by 2002:a17:90b:4ac9:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3b8ba6d6819mr1603279a91.20.1796978916666;
        Fri, 11 Dec 2026 00:48:36 -0800 (PST)
Received: from [10.133.33.127] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf003da1sm2548960a91.6.2026.12.11.00.48.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:48:36 -0800 (PST)
Message-ID: <dabaa604-5375-43a5-add4-3f66c2d5b6ee@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:48:32 +0800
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
Subject: Re: [PATCH v2 1/3] opp: Use the first clock for multi-clock frequency
 lookup
To: Chuan Liu <chuan.liu@amlogic.com>, Viresh Kumar <vireshk@kernel.org>,
        Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
 <20261210-opp_core-v2-1-ee08f482ac24@amlogic.com>
 <def3cb80-7bfc-4011-96ac-ea1bf2239582@oss.qualcomm.com>
 <f6b8951e-3629-4a5a-9141-91b2a7a67c3c@amlogic.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <f6b8951e-3629-4a5a-9141-91b2a7a67c3c@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNCBTYWx0ZWRfX4oOgOrysLaXg
 m4z9Qy0nECKZNctGNDauqt+jDBBVh1IWcpUA2VsBpK1HH6nmernXZDCrRnwqDZ7OR+w9uDAgSDb
 fWMUHQKH8C8/f5WHUZNWEMMWFTEJWvY=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bb8e6 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=_EeEMxcBAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BY5PBP3jAAAA:8
 a=DBpr7RdhVSPIk0-ClAIA:9 a=PRpDppDLrCsA:10 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=gQW0MTutLl7eKD3OLfcZ:22
X-Proofpoint-GUID: cSFtg7Ib2ghGS74VC9_-rGjjhZHZ0Rm-
X-Proofpoint-ORIG-GUID: cSFtg7Ib2ghGS74VC9_-rGjjhZHZ0Rm-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNCBTYWx0ZWRfX0FvwfgCu4D9A
 0HUOWUYSM7fWKI2aix+T0UZalsf0t3JfFqRib9ZtAwqSMpMsMxKt3s5gF47RsFJNh+G1eeM2UI2
 mrCGuRqls3b62kg7+KpQPsZtm7tIQ7sIAevd1qcAPcvgNegksvViMA9Ms5EVYsLc7ulGgYUk6sO
 KCvyyMvXDWvw38ySCXvk14o5v/yQLg9Ofn8U4l+7rGJU+EDo2twsDz8FOc+y/DObKDLCT0cra58
 ZdzPSC0fv875j1ujWapSW7T6vcQg0t/E9zlNTfAj3IoxVUmiJvWy43JMHaKKjGvC/nZzE+cHnxJ
 ubWskDZxHSj0TwrMV65JF27VvZQMawXONU/qiTEIZIcHEmO4HAS1OdcUEoBaxqc43aE+UuUvH5p
 TPxHlomBNwbM2dyImnU6VQj9uHLMyOgCxZYSSGJH8TV+Tr7bBYKSKZHuMQOnR6+LHx9uZMNZXVF
 4yM3+sDjwkP4El8HVKw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110034

On 12/11/2026 4:27 PM, Chuan Liu wrote:
> Hi Zhongqiu,
> 
> On 12/11/2026 3:34 PM, Zhongqiu Han wrote:
>> [你通常不会收到来自 zhongqiu.han@oss.qualcomm.com 的电子邮件。请访问 
>> https://aka.ms/LearnAboutSenderIdentification，以了解这一点为什么很重要]
>>
>> [ EXTERNAL EMAIL ]
>>
>> Hi Chuan,
>>
>> On 12/10/2026 11:00 PM, Chuan Liu via B4 Relay wrote:
>>> From: Chuan Liu <chuan.liu@amlogic.com>
>>>
>>> The OPP core supports configuring multiple clocks through the
>>> config_clks callback. However, frequency-based OPP lookup and
>>> initial current OPP detection still assume a single clock in
>>> some paths.
>>>
>>> For multi-clock OPP tables, use the first clock as the primary
>>> clock for frequency-based OPP lookup. Keep the single-clock-specific
>>> helpers unchanged, and use indexed lookup for initial current OPP
>>> detection.
>>>
>>> Also allow dev_pm_opp_find_freq_ceil() to use clock index 0.
>>> This is needed by users such as CPUFreq table initialization
>>> and Energy Model registration, which use this API without an
>>> explicit clock index.
>>>
>>> The primary clock is used only to identify the target OPP.
>>> The OPP configuration callback remains responsible for applying
>>> all clocks associated with the selected OPP.
>>>
>>> Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
>>> ---
>>>   drivers/opp/core.c | 18 +++++++++++++++---
>>>   drivers/opp/opp.h  |  3 ++-
>>>   2 files changed, 17 insertions(+), 4 deletions(-)
>>>
>>> diff --git a/drivers/opp/core.c b/drivers/opp/core.c
>>> index 4ccce7b6afcb..69a872522da4 100644
>>> --- a/drivers/opp/core.c
>>> +++ b/drivers/opp/core.c
>>> @@ -769,13 +769,22 @@ static noinline struct dev_pm_opp 
>>> *_find_freq_ceil(struct opp_table *opp_table,
>>>                                       assert_single_clk);
>>>   }
>>>
>>> +static noinline struct dev_pm_opp *
>>> +_find_freq_ceil_indexed(struct opp_table *opp_table, unsigned long 
>>> *freq,
>>> +                     u32 index)
>>> +{
>>> +     return _opp_table_find_key_ceil(opp_table, freq, index, true, 
>>> _read_freq,
>>> +                                     assert_clk_index);
>>> +}
>>> +
>>>   /**
>>>    * dev_pm_opp_find_freq_ceil() - Search for an rounded ceil freq
>>>    * @dev:    device for which we do this operation
>>>    * @freq:   Start frequency
>>>    *
>>>    * Search for the matching ceil *available* OPP from a starting freq
>>> - * for a device.
>>> + * for a device. For multi-clock OPP tables, the primary clock is used
>>> + * for frequency-based lookup.
>>>    *
>>>    * Return: matching *opp and refreshes *freq accordingly, else returns
>>>    * ERR_PTR in case of error and should be handled using IS_ERR. 
>>> Error return
>>> @@ -790,7 +799,7 @@ static noinline struct dev_pm_opp 
>>> *_find_freq_ceil(struct opp_table *opp_table,
>>>   struct dev_pm_opp *dev_pm_opp_find_freq_ceil(struct device *dev,
>>>                                            unsigned long *freq)
>>>   {
>>> -     return _find_key_ceil(dev, freq, 0, true, _read_freq, 
>>> assert_single_clk);
>>> +     return _find_key_ceil(dev, freq, 0, true, _read_freq, 
>>> assert_clk_index);
>>
>> With only this patch applied, a platform that sets up a multi-clock CPU
>> table via dev_pm_opp_set_config() now gets past cpufreq-dt probe, but
>> set_target() still calls dev_pm_opp_set_rate(), which passes ERR_PTR(
>> ENODEV) to clk_round_rate() and then oops, until patch 3/3 switches
>> set_target() to dev_pm_opp_set_opp() for such tables.
> 
> Are you suggesting that replacing assert_single_clk() with 
> assert_clk_index() could trigger the oops related to clk_round_rate()?

Yes, but only if this patch is applied first, alone. Probe would
succeed, but the existing set_target() -> dev_pm_opp_set_rate() path
would then oops until patch 3/3 is applied, right?

> 
> I don't think these two are related. In fact, the oops you mentioned is 
> one of the issues I am trying to address with this series. When cpufreq- 
> dt is extended to support multi-clock OPP tables, registering the Energy 
> Model can hit the existing single-clock restriction in this lookup path. 
> This change allows the lookup to use clock index 0, which is the primary 
> clock, and avoids that failure.
> 
> Viresh also reviewed this change earlier and considered the risk 
> relatively low [1] (PS: If my understanding is correct).
> 
> As mentioned in the cover-letter, I was not particularly keen on 
> modifying this part of the OPP core either. However, without this 
> change, cpufreq cannot register the Energy Model for multi-clock OPP 
> tables. I therefore decided to make this targeted change rather than let 
> the issue spread into more places in the OPP core.
> 
> [1] https://lore.kernel.org/all/awgLGFpH73_fcnbC@vireshk-B250M-D3H/
> 
>>
>> Documentation/process/submitting-patches.rst asks that "the kernel
>> builds and runs properly after each patch in the series".
> 
> Thanks for the reminder.
> 
>>
>>
>>>   }
>>>   EXPORT_SYMBOL_GPL(dev_pm_opp_find_freq_ceil);
>>>
>>> @@ -1242,7 +1251,10 @@ static void _find_current_opp(struct device 
>>> *dev, struct opp_table *opp_table)
>>>       struct dev_pm_opp *opp = ERR_PTR(-ENODEV);
>>>       unsigned long freq;
>>>
>>> -     if (!IS_ERR(opp_table->clk)) {
>>> +     if (opp_table->clk_count > 1) {
>>> +             freq = clk_get_rate(opp_table->clks[0]);
>>> +             opp = _find_freq_ceil_indexed(opp_table, &freq, 0);
>>> +     } else if (!IS_ERR(opp_table->clk)) {
>>>               freq = clk_get_rate(opp_table->clk);
>>>               opp = _find_freq_ceil(opp_table, &freq);
>>>       }
>>> diff --git a/drivers/opp/opp.h b/drivers/opp/opp.h
>>> index 9eba63e01a9e..59f6df40e2de 100644
>>> --- a/drivers/opp/opp.h
>>> +++ b/drivers/opp/opp.h
>>> @@ -182,7 +182,8 @@ enum opp_table_access {
>>>    * @supported_hw_count: Number of elements in supported_hw array.
>>>    * @prop_name: A name to postfix to many DT properties, while 
>>> parsing them.
>>>    * @config_clks: Platform specific config_clks() callback.
>>> - * @clks: Device's clock handles, for multiple clocks.
>>> + * @clks: Device's clock handles, for multiple clocks. The first 
>>> clock is
>>> + *        used as the primary clock for frequency-based OPP lookup
>>>    * @clk: Device's clock handle, for single clock.
>>>    * @clk_count: Number of clocks.
>>>    * @config_regulators: Platform specific config_regulators() callback.
>>>
>>
>>
>> -- 
>> Thx and BRs,
>> Zhongqiu Han
> 


-- 
Thx and BRs,
Zhongqiu Han
