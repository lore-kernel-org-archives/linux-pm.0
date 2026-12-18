Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569793;
	b=XNZU3/jEkIJh8ZelS3+QsveDnglyK20sGkHyV0TdNUnl+ouNnahqhBh5km+qY9b5OmVR
	 2PHscmJWnoVraz7PXiaOppqR12kGsq4ustUInnnS5cWM45TMg05Qks39pDmMu2rYYZrQN
	 b7OiGsFJ7+/NzR6f77N3VmDE5fWAgY8jtJ2lJIwEDADsY6pvobXox8T2pEwJbtD0bCM85
	 SHYjXkFO7AxV7kkprKNhP19LN7lFmVowjZjevQvbPBNcGbT7GsGkapJSAEv+nJrFtYjKn
	 kYbqQkW1+h4zvsjQPCfQVxyRWrD/oY0AC2R+HYmog1WySKF1qF0fzIB9MTb9eGPLz4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+5Q3W09/WPzl2adTZ4uulUiXh/1B1MtPQsprFYxyjU4=;
	b=TOU/eIGmNTU6d8NUSI3RkWUxpDyiw8gWd+gGvrBwG+gSXIMUJpYKXPdrYONN/+otyLQt
	 1dddNoDFLsVHi00gdjPb6N9/KWicBf2CHFQ90TZkjcJInYKyhtSwGWAU6hA2Ewd6lYTIH
	 Sq6peOiR3X0WcbekRPiJ2SFM5se2mZ1IP2l76tl/JLtP0RLbDxMPCNzJJXC/1O55jOchB
	 OByP/MrHPd2TUV7VyS1H/2YeDKaltKluBPWXShj0hnKARMcNogAJ6Zrby7ZJYvSsbCQl5
	 esNtFsNlnTrZfHURdRezYTZH4aknjLnQrPe/5v/DDcopn+2RzOwxO5M68hLbIP/gAOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3RMZp33;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Kj/3x30i";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E503E606A32C
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 04:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E503E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3RMZp33;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kj/3x30i
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bGcH1313333
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 04:56:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+5Q3W09/WPzl2adTZ4uulUiXh/1B1MtPQsprFYxyjU4=; b=n3RMZp33cZaaDkqc
	oWN+8m12baw93/E6c2821BkCMglPM1LNeNFnLfEcnsWYIeSipYJ21wnBL6kUTK0t
	FCpVyk2FAWIDfiqAOgoZr+CT57dPYqumXWAsNmVODIT10xLFzVi6NJ2BE4ojoMmf
	toPIPlArnaf0gB4zfH3O/Uq8Xpluw3B7RZ/Wt3B4EA1zgwKs+zfhG0BC48PaN3JP
	nZ4Pl12ZYZTmVLnA24F2Z8nBLk1MXpsWPQPqSPJBZfAh3erY452L4wIXkmNiAGV8
	IBCx4fMSOi3k9Z5NvaJVYnD+4nTd20E0ZM8R6A4HMGTOvtRTeevKOqCnUvWg90eU
	5KY41Q==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq6b5cg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 04:56:31 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce0e35f71c4so1058942a12.0
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 20:56:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797569791; x=1798174591; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+5Q3W09/WPzl2adTZ4uulUiXh/1B1MtPQsprFYxyjU4=;
        b=Kj/3x30i2XgCqo6+AQ6tTgSaGEDEop0ouElh+a6/HCyq7e1XX6tmTsBgkBAqM+iJLV
         KZPjd7WbYs3mSowCWgW30S5CM507n77hNDN4nzhiG8V7rpSDMmoBk8up5qKy/OCIHwbi
         q/uWCnqLNVIgk3ca8nhTL5bqKhjbM+SuzxeuTkPextOA/Qsj7nWRHjedYjGkkieHgqMO
         3nvJY2QdVF+7eiWK9vbGJ2FzQ5RAe2OVh0x+q0E5R5qSOj2DSbZX5cLRMhFSfSjYLCQH
         8H+3S566ZA4SV12VeL6DD7+34+EaxS/zN25NlPBc/BhQYtoDm04iaAAxygD463c9gGXP
         vWPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797569791; x=1798174591;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+5Q3W09/WPzl2adTZ4uulUiXh/1B1MtPQsprFYxyjU4=;
        b=Gc7XZftPri60t4wHf7NGnopFvhFTh5V4ddMmRJUNJoFEE6zyCDhLtgdNZKmab8RDfL
         IorIOsN6iG8ooAsP219K7om9kcqwnHJNa3BwG/NzJnWtWCwh/rH9tiS1p7bCXbZzyYQm
         gi/T30xtxBN9gsUl73lQNDFb91k7gxl9RHxJu8tkBPGyzbSZcuSHF3LBRffOCnwaCCNG
         pzRbGBGla0VWxGGo29ipATxgak3Esc+Rga0lhRdEwjbflp06b6lj3Njkf72LbpNsz3WA
         KDVGSII7V3WGISLNh+BlTuBXWoyn6/Da+OptGQV1U3uIlk7lSeLQdU2cvYC3//xBR7m2
         3dNw==
X-Forwarded-Encrypted: i=1; AL+hErH92LNGcBeBSvXy5OWQuXdektdoHCe2D5dlL8L1NlJTTN2IQxzxcktYt5IlCPuTVMRZZpi5G+2s5g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHfmcuzdelYZYGsZBTZtVRZyEE97PvxgePSW94yPKaKk6wjuSHw
	CtJXA2UoeD/eMuwukTZ7/c2c2vBR5UJkROg3TgX72hYl+yrGtsbKNeF0SvVNKOxSH1OFbGsa5Uh
	fcD00FNkgC7sCTBURdT4n1MpLNWh+JjfmsHfLQ00cI/Yj/XTvHDj+9wf7WeFZfQ==
X-Gm-Gg: AZFdTZfP3hHcw8tWV4hGQIiLfbk/foK79E+lNXWUqCSO5fbRwKhoXr0MVZ981zdp8oI
	0iSETY8dFJPMxDU49HggrDjQ2Zt7YMQro3Jxq+RfHfDmAne0pO0ceyaJdY6p/6l0Na2FyU3ze3N
	f7QwZLnuwENsxvIhcFUmoZhneHNAtSe0opuoDTXyB7qbqDyStq7I2+NgHBsjwQwc3/ZskW7AepB
	D8YGVF0Ps29YNzynnXtpH3XarR6Jm9M0Ad19qobS3Xc8tgtrZxZzxPhcbvBPZXeNjsqBJk8CO2M
	zM5m/MTZFmZCOgUKN6IBjx9VPVJxiJB+cCo+Ji0nmmR+Y8BYxJcZg9qgrqymVBv1TT5EtCS8XKz
	YCoZG81Oebue+odv9WjRPgkSsJZfaGeuwHhNVmNZ0Y0Mp//dywqL4AMiQ47UhuDIDlH8J4n2Lwo
	6jEoArRRJsF+/lIA==
X-Received: by 2002:a05:6a21:918f:b0:425:b82d:8138 with SMTP id adf61e73a8af0-429e2b06feemr3970112637.0.1797569790609;
        Thu, 17 Dec 2026 20:56:30 -0800 (PST)
X-Received: by 2002:a05:6a21:918f:b0:425:b82d:8138 with SMTP id adf61e73a8af0-429e2b06feemr3970094637.0.1797569790135;
        Thu, 17 Dec 2026 20:56:30 -0800 (PST)
Received: from [10.239.133.197] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf9a00esm7816553a12.30.2026.12.17.20.56.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:56:29 -0800 (PST)
Message-ID: <8b5e4cea-b63d-4faf-bbed-32901ae0256d@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:56:24 +0800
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
Subject: Re: [PATCH v3] cpufreq: Do not mark the highest non-boost frequency
 inefficient
To: Guo Chen <guo.chen@oss.qualcomm.com>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Lukasz Luba <lukasz.luba@arm.com>, Pavel Machek <pavel@kernel.org>,
        Len Brown <lenb@kernel.org>,
        Vincent Donnefort <vincent.donnefort@arm.com>,
        Matthias Kaehlcke <mka@chromium.org>
Cc: "Rafael J . Wysocki" <rafael.j.wysocki@intel.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261217-em-rank-boost-separately-v3-1-77890e92fa36@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261217-em-rank-boost-separately-v3-1-77890e92fa36@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxOSBTYWx0ZWRfX8uiGwcXF25tU
 gy4sbb2tWLRrUp+Gghfj4xZVcIdPQyf5GeIzO29KzeFf5WTp280e2MHS2scB20IV0Loo/r4Ueua
 Z85xkUMwM8TVQS3qfIinksODmUX+Mbnf0j6l1eynLePXlfv/k5xz2xrWB53brgn6XwgUOvU2pkM
 BvgZ8Jx1sX0lFZR6JXDB7fvSyLPcUmT3DXwC7y9weo0WTOHX3dlFmscx9xxE3I+tSurpSxhvNC5
 UbJe2IXkNJ91seQFsgsu6deCsLIsR6h7MynBRxouZH1eEKO+3mYi1N3cQ1Sy9kZH4jPz9e1kVbg
 cXdrvRMpKWRGgIVDXuxDYzg9M1z1SD5XG7+yXl1vhShQGAPcKXillw5OiajZA6lFpQF/LfVtpq1
 bezdB+nbd0WLYFxdXKlmPZByAK/TVsp7f4eo3FPkOdaDfKSbjmck4hkYA9BNHv+H2LlY5xiLUwh
 tuVA2IF/4eKlgc4Tf0g==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b24bcff cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=XX4ZYp9WcqkVbk9HTz0A:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxOSBTYWx0ZWRfX1vebLAwy8vjU
 Mkl8SghMM3bDWyI/wT53jrtHM/gsgfJuHUmMbj8CMc2pjWbF6N7vs0V42VlVc2Cc9668uvVd64C
 KG3jh5xuk10N63rMl5snF8fveq7JsgE=
X-Proofpoint-ORIG-GUID: sGupHXHnOLvAclLUZj2JRieszhPib5rv
X-Proofpoint-GUID: sGupHXHnOLvAclLUZj2JRieszhPib5rv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180019

Hi Guo,

On 12/17/2026 6:30 PM, Guo Chen wrote:
> The energy model ranks the whole frequency table, boost frequencies
> included, so a non-boost frequency can be reported inefficient only
> because a faster boost frequency has a lower or equal cost, e.g.
> 
>    3.9 GHz  4.0 GHz (cost C)  4.1 GHz (boost, cost C)
> 

> diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
> index d3d0d9d02aa4..5dcbf0ed403f 100644
> --- a/include/linux/cpufreq.h
> +++ b/include/linux/cpufreq.h
> @@ -1131,28 +1131,42 @@ static inline int cpufreq_table_count_valid_entries(const struct cpufreq_policy
>    *
>    * The &struct cpufreq_policy must use a sorted frequency table
>    *
> - * Return:	%0 on success or a negative errno code
> + * Return:	%0 on success, %-EOPNOTSUPP if the frequency is the highest
> + *		non-boost one, which is never marked inefficient, or %-EINVAL
> + *		otherwise
>    */
>   
>   static inline int
>   cpufreq_table_set_inefficient(struct cpufreq_policy *policy,
>   			      unsigned int frequency)
>   {
> -	struct cpufreq_frequency_table *pos;
> +	struct cpufreq_frequency_table *pos, *target = NULL;
> +	unsigned int max_nonboost = 0;
>   
>   	/* Not supported */
>   	if (policy->freq_table_sorted == CPUFREQ_TABLE_UNSORTED)
>   		return -EINVAL;
>   
>   	cpufreq_for_each_valid_entry(pos, policy->freq_table) {
> -		if (pos->frequency == frequency) {
> -			pos->flags |= CPUFREQ_INEFFICIENT_FREQ;
> -			policy->efficiencies_available = true;
> -			return 0;
> -		}
> +		if (!target && pos->frequency == frequency)
> +			target = pos;
> +
> +		if (!(pos->flags & CPUFREQ_BOOST_FREQ) &&
> +		    pos->frequency > max_nonboost)
> +			max_nonboost = pos->frequency;
>   	}
>   
> -	return -EINVAL;
> +	if (!target)
> +		return -EINVAL;
> +
> +	if (!(target->flags & CPUFREQ_BOOST_FREQ) &&
> +	    target->frequency == max_nonboost)
> +		return -EOPNOTSUPP;

CPUFREQ_BOOST_FREQ is static and this is not re-evaluated when boost is
toggled, so 4.0 GHz is exempted also while boost is enabled, when
4.1 GHz can be selected. With boost on, LE 4.0 GHz now selects 4.0 GHz
instead of 4.1 GHz, which is faster at the same cost C.

> +
> +	target->flags |= CPUFREQ_INEFFICIENT_FREQ;
> +	policy->efficiencies_available = true;
> +
> +	return 0;
>   }
>   
>   static inline int parse_perf_domain(int cpu, const char *list_name,
> diff --git a/kernel/power/energy_model.c b/kernel/power/energy_model.c
> index d19a65461ae8..ca4b369e3e07 100644
> --- a/kernel/power/energy_model.c
> +++ b/kernel/power/energy_model.c
> @@ -510,11 +510,16 @@ em_cpufreq_update_efficiencies(struct device *dev, struct em_perf_state *table)
>   	}
>   
>   	for (i = 0; i < pd->nr_perf_states; i++) {
> +		int ret;
> +
>   		if (!(table[i].flags & EM_PERF_STATE_INEFFICIENT))
>   			continue;
>   
> -		if (!cpufreq_table_set_inefficient(policy, table[i].frequency))
> +		ret = cpufreq_table_set_inefficient(policy, table[i].frequency);
> +		if (!ret)
>   			found++;
> +		else if (ret == -EOPNOTSUPP)
> +			table[i].flags &= ~EM_PERF_STATE_INEFFICIENT;

On the em_dev_update_perf_domain() path the table has already been
published here, so this modifies it under RCU readers such as EAS,
right?


>   	}
>   
>   	cpufreq_cpu_put(policy);
> 

Also, this still does not fix the case mentioned in v2 where policy->max
is capped by scaling_max_freq, thermal or QoS at an inefficient
intermediate frequency.


> ---
> base-commit: f1ac44c32cba88ad65dcecd4a279661d14e93651
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
> change-id: 20261029-em-rank-boost-separately-a7e7c7d78058
> 
> Best regards,
> --
> Guo Chen <guo.chen@oss.qualcomm.com>
> 

Sashiko also reported some issues. Please have a check.

https://sashiko.dev/#/patchset/20261217-em-rank-boost-separately-v3-1-77890e92fa36%40oss.qualcomm.com



-- 
Thx and BRs,
Zhongqiu Han
