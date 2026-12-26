Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273942;
	b=DC+195kJk1tdnEBSQA5HzhjDOVMAly8KtD3iJuWEayF/nW3rvuG20HX1R9B5h3v+RbGF
	 5xeT/QP5B1TWrQpkik8uh52zRYf+nHVg2FE6NnnlGIfAtoYEuQsxC7CqNgHixgy8oKBP0
	 ET3HxH/dWidGKwU2ksS8yb3j5eK9SssEfo/gyUmZjy7FQ6E/GA3pL2QwEhPUuU8xqGsjo
	 QxOg+9Vq0D+H6ZWl2+miMqzItid2oXKazyvnj65RWsyBSoauEqWsL9HXyjX4NYg58Gefh
	 Z7ibAd/ZSymkpckw/CIMQuNYeDPEhG/wCcmijfNBUw8xr4d82Fbo4jdYuWNVQgGg1Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273942;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eLBIcBdDMa9OvEqFdCD5r7Iu74bqpCXvDWW1SWAjKAk=;
	b=c4qZD0r+5rg7S5hWCFmy6PKT7RtHEYG2GmV9fEatbP7SshRbzaisRpH9sFRcB+s+gDed
	 jOfC+O001exElMYa4etVv4c65FoD/uFVvcTLiziA1BafRDG1PWCosZ/AdQGsOQXmFPzhl
	 60+f0jJMMUPuf0fRQHfJdq25++CmlBTY9Ctjjtb/ckRiTAuMWA3l0QBqfTGeQhqBZRojs
	 f7d2Z3X9u8emIZOSPOjjTUTpHAghNyodaoBtZDRrWyvj+798WeeFZODJiob8/kpQCGP1v
	 GCGl/PD6zxXtreKmCByXGk3Ha4J7Xk8wAlif6esjItnG1NMXDN96RJ6fE4c3QiuvrmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FupNJrY8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WlgIV7C6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D4F606A31A
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 08:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98D4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FupNJrY8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WlgIV7C6
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ7ac8s1647041
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 08:32:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eLBIcBdDMa9OvEqFdCD5r7Iu74bqpCXvDWW1SWAjKAk=; b=FupNJrY8U2GHdZ1n
	F5jsilp5iQhWfS8998wzdo7HnWthuIZ9O0dof6YweQzotXS4/q9OKPKqpWulQDjM
	F4/QgvHsJ0/0JP3rTacZvs9nvdCBZjjXK5yvGevq6SEG4gsuE7vpi0v4o7/vGnfq
	RgiA8uCdqYHAxPOBhpEv24jV2HJD4rr5YpMKZUh7NhqgGN8lz0YDkjErMHUaKm2C
	XItDFx2WbWFUfIjsB61HASqPaxQ57+JolIy3Hgxl/JDV+7Cklh/XsCFzCuyI+j7P
	vHK1mAwrKDkKAfKZb1Nz3i82y3hLE36kUGQ9IUED+YICQ7itfERbu7sAgn3aSkiN
	WZLHOw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt39f8hhw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 08:32:20 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc1569e8fbso1570119a91.2
        for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 00:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798273940; x=1798878740; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eLBIcBdDMa9OvEqFdCD5r7Iu74bqpCXvDWW1SWAjKAk=;
        b=WlgIV7C6t+GHFHfMXxE9hRe7xY4RZa9q22MLdFpKPaX+gfBCJcTRHxwXZPWaf5GUVq
         KxjZ6oKagqui0ckjjkDyz5igjjeVsC1La7akEUZtbPbiEIlSloAhSTEr1mGIPqBsCKVZ
         JVa7CerNLM0TOTzxb84J8d0x0GtrJFwCi165MhbZT7XFNCJvO4quoxu0ZT9LmsoWudRH
         FNiQd/1vvkKvCs1HIiH/vPZSLpkTd3kOkGTgKmutq7Y4LdAh/dbZ8X8CvlNgk0UMlnlR
         gWp8WFuF6J/F08BWe6XO8tumgc13C23lzCCGbOLeJE707YRrCAp9AtFyKRd1XpixiXBL
         py4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273940; x=1798878740;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eLBIcBdDMa9OvEqFdCD5r7Iu74bqpCXvDWW1SWAjKAk=;
        b=w++dfOuQ211xkxbL6RdMMkSSJ5WyFUrT7+zP40iIt07/dAXxhZBsqfmad+pZNXrRpy
         DRL+nYVwrZLolFN3tx7AGelB6dmUPkxHP5DQLP+7OaBkQ1o6ug6yV3h51P10AmWG+pZk
         o3wVYTiciWCDGsYtnNAagToMxrYLlWEASDIVVrzn1GxlA/XWcECCkH5JLCcr96Di43SY
         R3zwtX1R23pFt4aTvP32QVld55b05d2471/bG675TcqxC9IpsMD7STkePOg4DpfXkizj
         8L2v5xiYUQ9320VUJa36QA4ZwT3mutC/IwIh21WsyHoWno5D+H8ST/wZ+wxj5emoQMHr
         iA2A==
X-Forwarded-Encrypted: i=1; AL+hErG3s7mbcWxX3Ypt0du7aahxvU7C+en9Tm7ww3lJNutZJrLcMQ/6MmQGXxQlmZvkX5o6EYRlV3EoWg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHBfhVu0XP11pWivtvHQfCJUJ6h6DjGuBWTxpe5QBDTd843F1ra
	MYVCg5AMsjPMLrfMA2lUJNL8E2a6f54+HvVp4PpLxQxQgCHwhjEhr0GVJRifYup4PL8ZiO1U43V
	EcSzTna9g5q3n1xrugANaZzTxTK2W1a4HwoNjj7Jdrla9b2S+cwulq+cFadPfLZ/Q3MWoeQ==
X-Gm-Gg: AZFdTZdtGpnXfy4EGRfRJL9cyLtPTYKGdjVjf36tmWUl8+QRVhs+wi0esNvHZcqHhan
	Fcqo0garppzG364I66bRywQiJzUN+WWPRaB7GWo1QYWwJOyuYeCFjv+Vr2koFVqFbqsyfz2jrGd
	IfYTflhDpqInoS3igElV/18tGGVuBuJ67qVrn97SnZ9KpAU6VEQ4UyBUBVejuxxaWp97M/xnyb9
	z1W6JFq02H65F5ScnGGYCYQ4znmCJzZjE2ovVGNnbDtZ7Qq3vezaWS7azTKXBte2/BXL11TZg96
	KAXN13ttmHD3NAUHgNhx6SsQ20smFVcCQ0tMZHhJ7/h4TM4dyhdc13zOQTrrCsc8+rmGWYfioI0
	v35i4OpQM2aXboG3jz2T1tRb2fa10BkOqLIjj5yyAz2jzw3EtfUFyhMlIC2OTrw/UCEQdTQ+3i+
	IuCxeTltmGXuxhk9AWbqQ05BYD2KsrE9BkwwO06SexFCmT+J3e5hJ1
X-Received: by 2002:a17:90b:3f4c:b0:3bb:aa61:3bf7 with SMTP id 98e67ed59e1d1-3bbbb486d31mr10405652a91.19.1798273939967;
        Sat, 26 Dec 2026 00:32:19 -0800 (PST)
X-Received: by 2002:a17:90b:3f4c:b0:3bb:aa61:3bf7 with SMTP id 98e67ed59e1d1-3bbbb486d31mr10405619a91.19.1798273939417;
        Sat, 26 Dec 2026 00:32:19 -0800 (PST)
Received: from [10.133.33.5] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm30634140a91.14.2026.12.26.00.32.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 00:32:19 -0800 (PST)
Message-ID: <e620be77-9cd8-42a3-8dbc-10071ca12863@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 16:32:12 +0800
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
Subject: Re: [PATCH v6 1/3] cpufreq: fix policy max not returning to non-boost
 freq on boost disable
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Lifeng Zheng <zhenglifeng1@huawei.com>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
        Christian Loehle <christian.loehle@arm.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
 <20261224-schedutil-boost-frequency-handling-v6-1-25e79e59ffb1@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261224-schedutil-boost-frequency-handling-v6-1-25e79e59ffb1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ZsZvHbc0ibYpIQoVb-ZuwhZyIpk4xTDr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDAzMyBTYWx0ZWRfX+qmPo0hkFh5v
 bv5IjpPYlhJSstXEvp53KMpL5MNpiyXNXCzsjprDaN639IzZUOUEwDMxRJAhMs/vsL9V9JAGIvE
 tqh4F12nvPyWLL4lyq9fWzel3JtDu4Rtr3Y4dt+XsN3qo3PXFEpR2vREgKQhf1W3c17LFRhHnlK
 Q3CUHkHw/MWBN8d7h5zAwN5rMHMMSrXpPpMi2kzNGfIqWo3AI8AX/BAv2IyZc8F9V2ALUuzmLAV
 Wei5dVOWZHpLpSEfLqvkdpUlYq98CkT95feOv97fnEdCxRWLYcsMBlPpznmYu+gijtT2+hCEd0d
 B95cSLDe1TG/Te2PKobY4wOkB8Yf8MiRPSEUQmVu4LQ/U2WcYmj5k3JBkynWjyNnbmXL6JWk0Ab
 dgI9Q9pXjLTt1yJk9mmt6OAQaMF0lQvsAr7DTlqCybgpaEw0YhOFzJA4ILuBr6LHGxmzdUvqyDg
 pKUBRMid5Y0iMZtCZ/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDAzMyBTYWx0ZWRfX2OI9vEMxL6ir
 QNDZrkAPtwh+w2WG1v8Qzrgz2gu+XOdlh1IhXV5gXzQYscH7J/Nru3pXtZTp53jXQK1f1J9mE/h
 WRWlwOB2pcytoCt7dg6odsAeZyI9bns=
X-Proofpoint-ORIG-GUID: ZsZvHbc0ibYpIQoVb-ZuwhZyIpk4xTDr
X-Authority-Analysis: v=2.4 cv=G/OJgNk5 c=1 sm=1 tr=0 ts=6b2f7b94 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=OhutUxDV9k2Bnvn5i8QA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 impostorscore=0 spamscore=0 adultscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260033

On 12/24/2026 5:03 PM, Ananthu C V wrote:
> Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
> max boost is known") made the frequency table scan only raise
> cpuinfo.max_freq to preserve driver-provided max above the table
> maximum. Commit 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")
> then switched software boost toggles to use cpuinfo.max_freq instead
> of policy->max for the QoS limit. As a result, disabling boost after
> enabling it leaves the QoS limit at the boost frequency.
> 
> The table scan still lowered policy->max directly, so an immediate
> read of scaling_max_freq could show the non-boost maximum. A
> subsequent policy update could overwrite that value because the boost
> QoS request still allowed the boost frequency. Commit db80ad776cd2
> ("cpufreq: Remove driver default policy->min/max init") removed that
> direct assignment, making the stale limit visible immediately.
> 
> Add a forced update argument to cpufreq_frequency_table_cpuinfo()
> and use it when toggling software boost so cpuinfo.max_freq and the
> boost QoS limit can fall to the highest non-boost table frequency.
> Keep the existing guard during table validation to preserve
> driver-provided maximum frequencies.
> 
> Suggested-by: Viresh Kumar <viresh.kumar@linaro.org>
> Fixes: 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
> Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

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
