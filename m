Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133019;
	b=F8XiDyXiEtbg2IhKFiezNUV1aam6drGCRNWbTifxxT9V00v9yx7uxXUq0TfGDbVtqeO6
	 DvQ+FpkADScdEWrYHWbp0O4+bfo+zxgp57zU3jYGHDXiGsZqyUz0BiizNv8Zhli4ChCJN
	 k6+xwBXHw/lLxfWJVnGmRHUnD6xQlScYlFyU7G6+kx+DCDtZmRGc1gjfx6GiZXq1vr/nD
	 TCdcWN/WpJW1XFpBNhjfa1jZnQQToGhKsxmZjU+rIa3Sb2MlN+5mDcUtgsiAtmxImbata
	 7YzHWrmbbW2tMbEH80j91R5c/pslX4gF18WqDEda9J/NY1M7Wcn4S5sv6MzWNToy2rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133019;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=autCF3ozaFZMB8OqZ4K4b5lJITxWNwwscQ2BydPnkGw=;
	b=QcfvGdS5Qk0JWfgqCip4R0DVI68n7ErEMdDmryKogFGKaXQKGTcpzzo05dRzY3UxNxU9
	 UpEI2EFsjLDlniuXZ9PEJwE0i4Sj91r4wIDurETgWFM3FZ2F19OKhRMvsyLrtwP42zbS4
	 FF+2VAfVuWgphjO0DBcRktaD+W6Duj4sYY62TcB0FnY7ByjqpBb0qD6zaNwV/fPfA1RGn
	 dyVhe8NNhcT9oZsHBHcuz0PbzgEDxWQQISwaIN3NXgpQVtwKUhb3OxrtBCvPnmHl+1Wp8
	 96qFnEEAE5fWNqLVac0DjRJznUeTBRzWo/pa170CQtD3iZgxY3hZEshJBjP2nC7ewLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XcrJP7Nl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IRVSfDvW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA53606A6BD
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 13:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA53606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XcrJP7Nl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IRVSfDvW
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1efS007066
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 13:50:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	autCF3ozaFZMB8OqZ4K4b5lJITxWNwwscQ2BydPnkGw=; b=XcrJP7NlQFZYMeP5
	+XXeyYX/VhMBCXkgp+IyTgFfE56g7zTWsaIXXTRvTtmcjOLdcBQJad0wnJUSe/yF
	7Wpf5UWejhx3xDYxbDF4HZraOmdpqlhG9Y/CfEO/VTx6x77LLBnNzHAyQkVKYheS
	tL1sYK7apZeVBzx0gbkl5vJp1EZeaadV4PznNl2eptk29IpWF6HBFRP7hXDn5W49
	P4DQBoK+iIKYyHjoIZfXrgBcTwwiC8pv1XsZEw1SqbvyGY2JmM6vCw0f5ZwtVzhz
	bbhy0rnuG7PoUy4kZlIfbfddzhk9UE5lbktb0pBdvSgAvqwOvjAjH0EDcEpacz0b
	F2Qc0w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1c4j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 13:50:18 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso10207818a91.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 05:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796133018; x=1796737818; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=autCF3ozaFZMB8OqZ4K4b5lJITxWNwwscQ2BydPnkGw=;
        b=IRVSfDvWGydy4zKPc3XBC0fhLcvUhMbevsKxTqsHYQW8TcmRVBKz/7GKYhTUMMGu/Z
         MlOHaZclIRHMUo+nWSXEoPYrFwF5fiWwAmcIEJrjRJmeweYtfSXczAdrjBaq6LYSvf8x
         ATvfZxCsqCaXzBLvBaHuQbTMcTm8cFWs9vKRnO5j4zZJgN/mhshC+FLyg7+eVG7sHd4k
         YVk8SJF5K+8sN6niceyb/ZvS4dXiRChVWZdUdAol3dlUKcZzCJmL7MPwinEbgqF4ujCM
         B337llnUYFLWaXFkkNLWeme0rD1l1obq68qM6b/dJY8+CyIP1bGBRAeETnn7Fd6jNS0w
         vzIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133018; x=1796737818;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=autCF3ozaFZMB8OqZ4K4b5lJITxWNwwscQ2BydPnkGw=;
        b=LwhSxZIxSzmzooc1B4Xq0dBOVskjWRSbb8F2Cy+5EAPrEET4ohjTd/p1M6hI38yZSx
         +Uzebd3NMOKI2Z57XbGlTqMAgLXLHdH+/q6vDP0HrfCefpfjbGH/kl82QSv52N3WcQE9
         VpjYeQVSi04hTsN/9KwfgnmjMLt4qZ4t2tS4sAeWSxkipgK+1Upxp/aOVF3/jglbSDKI
         IFM9kZyII2+fZG/Ep4lKvc330Sflwr/3Z8PrwSR4t8odpbqDbkZXMk1FOfWHLO+1S/By
         mGh8wXUorFEb/W13j2eO9JUp7aLOVvTk/fXJHOM2Q+2r0nPhhIlcH81ZmIV5X+/cSWVU
         8MgA==
X-Forwarded-Encrypted: i=1; AL+hErG9CpE28OBByPsQ9Pl8iDM4HnLAXoQVTDW31uXoBUqsv6llCvGPeAUaGCKXjAgI55jHLW43xae39g==@vger.kernel.org
X-Gm-Message-State: APuU4Z8382OGjXkdNCNtzVHkq40k7YRDlmE/ZUnTVz3JupyjODOblgfs
	Zgk8Yo+pFKxOc77pP63zNtH8n/A65KhTHWmmHzw5MXfnFnbRBi7jdV4utsGZy4YkEsAZV8dcdfa
	HNfH6XQJKBScxS/Vv4a8ONg1GRvbr+1iSeBwuz7yzqGPTkE+6BEdM5aSznfaaUw==
X-Gm-Gg: AZFdTZfU0reHGyQjTzuwAyMLXFmN8KTtcbuGqQRx+vaRdwuABwc7M9/cXJ1+v7ZYTSt
	C3K0Fgsf5DzvRcqt++91PIsbG96z9vrriMNesWEZ7xnHrwZdG6bxUu2Q7cpH/S5MC/d6JLOvCry
	181QU6PNOI2S8AQBzfgpvCdeDn1PLe0TJ1qesPDF3lHDadXK1Rr0yhBfOdwOj7OCxH+e5R90xGh
	FsLicP0Rui6OJR3oXwgeK4UgotimVY+IR8s2sLqIIvAFS17bAX8oIPk8VHHTCuaWVXFpbtCdQ39
	CcDqW0cMxQE/yHp4zebRuVtkwvQTyNnR8CJ4/aNEen3rfUMxI22g3UIOb7cfAM7WJZAhQvYwFrS
	wXFHfLhm1XMDxhFxS1WVc2TfkVUA8M0r1XcKmgoRZaqMQ8RSG8pJ9Rnubj7mU6Mb+ZpcnlHCKqW
	iQtVBKzTfqBSNX0UamXNu6VrmYEW1XynBWpcsXVN3BYs4=
X-Received: by 2002:a17:90b:5109:b0:3ac:9c37:942e with SMTP id 98e67ed59e1d1-3b41c953f98mr39804386a91.49.1796133017603;
        Tue, 01 Dec 2026 05:50:17 -0800 (PST)
X-Received: by 2002:a17:90b:5109:b0:3ac:9c37:942e with SMTP id 98e67ed59e1d1-3b41c953f98mr39804357a91.49.1796133017032;
        Tue, 01 Dec 2026 05:50:17 -0800 (PST)
Received: from [10.133.33.245] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm60683589a91.15.2026.12.01.05.50.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:50:16 -0800 (PST)
Message-ID: <0085e298-fe27-4e10-8e8b-0bde027df5e2@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 21:50:12 +0800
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
Subject: Re: [PATCH] opp: Allow multiple clocks for primary clock operations
To: Chuan Liu <chuan.liu@amlogic.com>, Viresh Kumar <viresh.kumar@linaro.org>
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
        Stephen Boyd <sboyd@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261201-opp_core-v1-1-c43c8f010b5f@amlogic.com>
 <aw6dn9ogupAM9n8P@vireshk-B250M-D3H>
 <142270f1-f22c-4264-b141-6b67c3d3fc61@amlogic.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <142270f1-f22c-4264-b141-6b67c3d3fc61@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 925S4uVKsXhYAlrHJdaEP9mH0SOSPQds
X-Proofpoint-GUID: 925S4uVKsXhYAlrHJdaEP9mH0SOSPQds
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfX9tpW3rGztsF6
 c65QjpIJB9HDpmQ/Mt+FutlErtmyAnTvxj/EBq+qYXlzAT4dAiOXiSSakSQ5pXI03NgugRqXI/y
 EgkJxVkK1nRF8UenVaPbodB2XRObej7RoV7io91dZHckEnXxaJzidLLqy0w/iKE1xMXq9zxh/9u
 X/2Mm+k5oZnSjxHT+4o9Xp4cJH6XHQpTHf4jk21F2JaEnXA//YLzQbiJB/2o2+dl56Ipz082MQC
 V32NiL3EE9FHIiNPIXGVtncnqsbCbpXQaPDr7kUZScbaBhpPuRdymztIamsEia68nh7ziaoiqE9
 fhRXNVfuFma4A+zwkA5e+LMp5uZf2fhODKhQ42cpdwN4kcmEGEnf8YgrlBCKAoC6DfRJNIa1bZS
 WyzpkQpKSyERw24jTwmJqldR1M7f/FZ6UUGYuNw4xnhg7iRtIW+S1pcGg6ACBXdwgZdRnL2IF+t
 /r4zXYQcbyMTdcEiKew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NCBTYWx0ZWRfXw7CXVkERygk1
 oLrplNHpqcutDGIinkLBp9+O0/ojnUldS6w/qRDR953xHYT/cEixPyKf2VMJDnIEMr3Ga1fjlex
 chi5wSc9rkhSeOyJ2a22i2+egDoowQA=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ed09a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=iwHfj0v4dbTm0dfxz50A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010054

On 12/1/2026 9:01 PM, Chuan Liu wrote:
> Hi Viresh,
> 
> Thanks for your review.
> 
> On 12/1/2026 6:12 PM, Viresh Kumar wrote:
>> [ EXTERNAL EMAIL ]
>>
>> On 01-12-26, 17:34, Chuan Liu via B4 Relay wrote:
>>> @@ -2376,24 +2376,24 @@ static int _opp_set_clknames(struct opp_table 
>>> *opp_table, struct device *dev,
>>>        opp_table->clk_count = count;
>>>        opp_table->config_clks = config_clks;
>>>
>>> +     /*
>>> +      * We could have just dropped the "clk" field and used "clks"
>>> +      * everywhere. Instead we kept the "clk" field around for
>>> +      * following reasons:
>>> +      *
>>> +      * - avoiding clks[0] everywhere else.
>>> +      * - not running single clk helpers for multiple clk usecase by
>>> +      *   mistake.
>>> +      *
>>> +      * Since some OPP helpers still rely on the primary clock, update
>>> +      * the "clk" pointer to the first clock.
>>> +      */
>>> +     opp_table->clk = opp_table->clks[0];
>>> +
>>>        /* Set generic single clk set here */
>>>        if (count == 1) {
>>>                if (!opp_table->config_clks)
>>>                        opp_table->config_clks = _opp_config_clk_single;
>>> -
>>> -             /*
>>> -              * We could have just dropped the "clk" field and used 
>>> "clks"
>>> -              * everywhere. Instead we kept the "clk" field around for
>>> -              * following reasons:
>>> -              *
>>> -              * - avoiding clks[0] everywhere else.
>>> -              * - not running single clk helpers for multiple clk 
>>> usecase by
>>> -              *   mistake.
>>> -              *
>>> -              * Since this is single-clk case, just update the clk 
>>> pointer
>>> -              * too.
>>> -              */
>>> -             opp_table->clk = opp_table->clks[0];
>>
>> Why is this change required ?
> 
> OPP core uses opp_table->clk as the primary clock in several paths, e.g.:
> 
>    dev_pm_opp_set_rate()
>      -> clk_round_rate(opp_table->clk, target_freq) [1]
>      -> _set_opp()
>         -> _find_current_opp()
>            -> IS_ERR(opp_table->clk) / clk_get_rate(opp_table->clk) [2]
> 
> Without this hunk, ->clk stays at ERR_PTR(-ENODEV) for multi-clk tables.
> 
> [1] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/ 
> tree/drivers/opp/core.c?h=v7.4-rc5#n1439
> [2] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/ 
> tree/drivers/opp/core.c?h=v7.4-rc5#n1245
> 

If making ->clk the primary clock for multi-clk tables is acceptable,
the "not running single clk helpers for multiple clk usecase
by mistake" bullet in the comment above would be stale, and the @clk
kerneldoc in opp.h ("for single clock") would need an update too.



-- 
Thx and BRs,
Zhongqiu Han
