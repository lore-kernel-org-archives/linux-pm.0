Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797169687;
	b=IaehyNwnNb7SKn8ZgE/ZDssXoDFRhtHNXlhtgj7PLdxzrFCDglLNSCjkFQkYgPOkH5hn
	 ax9h+II4G8ogN7s+lz0nJk6itQZbIbaIAGONEb6sf+BgKX/wgKny1C74uSJ8vYceLTM5/
	 3YzF882pYe3ifP1FlEW/WFRMCUmWNWZZdcsm8+cCllWqKm7ntgOOHovX39z3tDkpICOow
	 K+21g0SBM86DDO2aYplfvjI0LXSH7c6CDUcbCR6sIVcmj56QG+Szrsrx+K/dWWTtW08ZQ
	 wINMAyK5P/Yeuzb1drKSQHLE/Oxcuz4bHFL6po3WBNJZERqBb6OPXyJebWiWc+DbP/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797169687;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=;
	b=LbvyxgdxtySEzNlxqlAMcyYBsVEkHSUHGaDQoQiJxQtqrkzjNiO/UF1E3sO4FmVD2PWh
	 eUBU1e8RPc+J0uFQa0hl+hreThvb+tHVA4qb8m2ZgAs814OgoCou5xlhMQBMoFtmXHdaL
	 xcwhkkwmjdBx/aIW0wxWvbt4VoUNtx7Xjgf8BB7jg3BlXJOHRubCuExtbT9rZUBwiARCM
	 PTG9xJZ3NvSW81lX6N1wRU8a/s4e+BDqeavJqk0VeXXG9KMohijEcQefylNujnEfsxb4p
	 3KUBDXwACPiXd8LE0+fhWMPz4vmJKNmu/Ju1yr8iBCT1isOL8oGAgIsratj+7w4NaUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SfLcFaUh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NTD3jdjd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4804D606A32C
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 13:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4804D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SfLcFaUh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NTD3jdjd
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbdDv2777559
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 13:48:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=; b=SfLcFaUhOqFmkwhI
	Od8JL33IMP5UAnO6rXxKaGhEIj6fY0mBmS/du/0L8jE+s9+aF1Jmx9U3p1YfShNY
	eMW2lxgwvyB41xobenXYAymX8NMMrPoi0FicaUjIVArMSjZniEkehjPTp3AAW71k
	BOSu7WnL0FavsnXC1b2CAnDjxwzL1lpAEs+4ht0WTmYIi+F7b1CMkVtyOUh8qD52
	JtS25SOZSIQJUedEjlLyQUIN8x68hioieO3ABR/7HolfDViPzcCX2u+5GDhx6QBT
	oo5cWcfjkZg+3Vk3GMtfbzI080uOVbw9S1AcW9JapsvPFJYja/XPv4bwAdvjAqn1
	T6oFIA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqtr6r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 13:48:05 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so1263308a91.3
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 05:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797169685; x=1797774485; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=;
        b=NTD3jdjdP2V/3GFcPdZ6hto1PtGM8dsIShQgcevrXF14s7fUmRm2TE9es11ZF5xIAh
         45kJLuiRb4kmTAEqR6Bme9FCzzwH0mQAUGw+CqLkRe/SbX4mh3D9CQtd3WH74yd0ageQ
         PbBQaI0BqRud2rbKJAkLXyOihrpJqp7TbzADITU+WPBxmSJLDhtevWSVYnqeAIzP+cZr
         MUqZP/e+em+y09klPiqEN8Nv1l/WZoE9O6MyKOHEWptvPtBB3jC0vqVrlhtEKoKLQJHu
         1KCd1I48zVdkAQpBPgwbwE+2SMSxNhY5yt0C7hfgdqefjMngwv+sy2n88ctoUkb9fdih
         dB6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797169685; x=1797774485;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GaBZXQaeu9e9hide2b2A1V0VtWYI+ek9DrEa2mZt16Q=;
        b=OC3aJ9GrjexK7gy1zNH7plYtq7+6tms2T8k4+uhnUU6ox4qoZQvuKwHSA/K4pCS+dR
         fcG0TUAtO9b30GvmroQujMHv6rtzFg1J/zW4LGltHXgEmdzz/i2WC3tOIyubWoBp6A7Q
         l/rUaX/cmkHGDRw/pWY796T0848oP9Ll4AbrEtc5uiFlOpgHoqFjfoCubV9j1GSlt/OU
         iAR5+oUtFlbB8k7Dyy1sLTKSQz6G/C5nTx2RnmD0mNxUEDh+MHsRZ7QswvwzoNeJr1DN
         sSnFQ76SAxUoE3mhoDXMN+B8P1heGQ3zFtTOmO1TwDwmqN1ITdhS1Z7/CwGfe6XitlmF
         MR3Q==
X-Forwarded-Encrypted: i=1; AL+hErFLbWvI14XElCAD9J8u1x7reRxgSzjN0spBYB2M/TGbWJRO1GPH5jJQmJNy2JmxBb5yj+TQjnHmqw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFsywOiJCwTttl+zSifVlwsw/PRfspvmwHHkVZhas9kz0wGsQ9K
	fe9OFzlSkLIrqgJXEb6FwVx0dJOaq8+KPWZnu4KLoIOnCppOPS36gd4bhupUN0BQGW6UitIn/bd
	Y03AVoWYqsSG6iQAHUgZkeawecLL9mjJnzyOLrqNUrjJgSUy/kMbLLYnAawkrWA==
X-Gm-Gg: AZFdTZckzLgmGc33OJ1vMvr0nc4cG7EuD0hk7Qy+Q/ePVjmyhGNy01YASio1rFUYPsv
	M+f3cxfzoKXh3bOioH2GRYzUhdUIs5MVWlxspFE51xNUSxKVVy7GfJC03t3phTtLiTqvOJ7J+4s
	vgYEVjTEsoFiQxs9+UV3/6ClWXtrv/78c93qpEiPe2U2oQf8p14B36avlZpicUgMXqB6HMlhphU
	5FE7gr2uiYcEa14F+rgubhdlbW93zlFnPVRNaqijO6RXc6IJuKBsLgVLzwrQ8s/pMhZSl/9IFmq
	PzRZ1mfMsxMUk/QYRAHl030wfZwvIzyWgEcDz+Ml8zDGL+9LC2PL7t6BAdVX+t6l3ho5PoEjM5Q
	jT8f4hWP3pO38wmcqvY7LMoVua7uMfCYeNQIL8vCJVhtUsxEkp//ndic9bpbUvUHPyqO2qpvaYL
	SkwhEUyHV0CLhTopr0XOw9hhursfj+sIs=
X-Received: by 2002:a17:90b:33c5:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b8ea00fa36mr2527377a91.21.1797169684716;
        Sun, 13 Dec 2026 05:48:04 -0800 (PST)
X-Received: by 2002:a17:90b:33c5:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b8ea00fa36mr2527361a91.21.1797169684283;
        Sun, 13 Dec 2026 05:48:04 -0800 (PST)
Received: from [10.133.33.27] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf508c5dsm12169409a91.15.2026.12.13.05.48.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 05:48:03 -0800 (PST)
Message-ID: <43677024-a156-4aab-a069-0b058302f02f@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 21:47:58 +0800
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
Subject: Re: [PATCH] cpufreq: apple-soc: release args.np after of_iomap()
To: Junlin Li <junlin_0118@163.com>, Sven Peter <sven@kernel.org>,
        Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261212105501.82997-1-junlin_0118@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261212105501.82997-1-junlin_0118@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: gr6Xqg5aFm9uVcRnzwE-Rd0hQkRsxrcZ
X-Proofpoint-ORIG-GUID: gr6Xqg5aFm9uVcRnzwE-Rd0hQkRsxrcZ
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1ea215 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=exTuIojHiOOF71P7otcA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1MyBTYWx0ZWRfX8uQ/JkcLhym+
 hbdRt+PudmlzfQYUMBqMJODg0VWqXC3k4KWppfuL7YaGp84jv0irL/Clwxpv4JVCc3RSz0y9Mei
 hXVk4vAAgtOMDB0HodM6KbdZ0UT5JrQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1MyBTYWx0ZWRfX0A91gd6/kWbw
 qVqJEhTChnOPaomSrRHZP8dODtviejTah4cu4sCY8iU84zAWPZm5YtCgTOiTMgsEBSx0K5ITBie
 ICFx9PJlKsm1bOYlekU2jNXhVSkK3ojrPdTFu9lBQOkShgZnwgiYvcn6LCI8TUGSopEUKlVP6Jc
 I5IMhCH/a/pbSIRMe9ossh5EKmmpQ7aWULZfBacKKNBhkIlWZrwNw+HisDWXusshyyb/vZYcmij
 db3rXWzpJXncqYCG5Yyqd+AG5UXGHCeuP4Pm53KLfr1mMKsxjuoAgSWZCjURjPhj1sSr2DV8fhd
 +jhGiMK7LcRFpB7O9aGhJnM0T4ZCyLi9KPtRMhi4rjStU5g8wwZmm8VRDCvtI2Cq/hjHhXlfpoB
 sksn4eitBzCCqjW094pHgMYbFlHdgb7500n7dkgpwcFyux0vbN9AJZKXpfaEKrXzJpcSvE3QKq+
 X82py56o+TonWrV7vYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130053

On 12/12/2026 6:55 PM, Junlin Li wrote:
> apple_soc_cpufreq_find_cluster() drops its reference to args.np via
> of_node_put() right after of_match_node(), then passes the same node
> pointer to of_iomap(args.np, 0).
> 
> Keep the reference until after of_iomap() returns, releasing it on both
> the !match error path and after mapping.
> 
> LLM assistance was used for code review.
> Runtime testing was not performed due to lack of the required hardware.
> 
> Fixes: 6286bbb40576 ("cpufreq: apple-soc: Add new driver to control Apple SoC CPU P-states")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>

Looks right to me.

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

Just a note:
The node should come from the boot DT and stay in
the live tree, so the early put cannot free it and there is no
user-visible effect today.


> ---
>   drivers/cpufreq/apple-soc-cpufreq.c | 6 ++++--
>   1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cpufreq/apple-soc-cpufreq.c b/drivers/cpufreq/apple-soc-cpufreq.c
> index 7c50ce74f..63332f8bf 100644
> --- a/drivers/cpufreq/apple-soc-cpufreq.c
> +++ b/drivers/cpufreq/apple-soc-cpufreq.c
> @@ -220,13 +220,15 @@ static int apple_soc_cpufreq_find_cluster(struct cpufreq_policy *policy,
>   		return ret;
>   
>   	match = of_match_node(apple_soc_cpufreq_of_match, args.np);
> -	of_node_put(args.np);
> -	if (!match)
> +	if (!match) {
> +		of_node_put(args.np);
>   		return -ENODEV;
> +	}
>   
>   	*info = match->data;
>   
>   	*reg_base = of_iomap(args.np, 0);
> +	of_node_put(args.np);
>   	if (!*reg_base)
>   		return -ENOMEM;
>   
> 
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa


-- 
Thx and BRs,
Zhongqiu Han
