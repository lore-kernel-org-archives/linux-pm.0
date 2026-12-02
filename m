Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180131;
	b=j4HQr0VC2MnRicwDNYp6lWPEbKJTyKoZ0+p3Nh/luQf7LE9mUkodlZ5Nj8yx7YDAlcXI
	 wOxs/lTwnMv36uOb2ncYaH8n/8eoMsw3Yd424YrsoNfluJnjHTXyJa/obLX/sbrzQyEXr
	 bOiCkMyPbkvF3UhLx4WM93ZgL8QcQwOS38SzA8E7SmNklU0XqeJvY0GsBA7Xq2f7VbLGB
	 +XD1M+hrayxLyloAVEP/C010zLRW0X7HKZ07VTFRtWPCQE9WOIzO8MWZbQimZa7ifumhC
	 kydmzmEbIHq94FCJuD0oen1rDDTh7ANjpFta4cBoVBZ+3V+NR9zJJmgwFBK0DYmpVSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SL9MCdPP4MYjpXnOcT5KN8Gc0BxijdeydpcHUHD8muo=;
	b=tIiGdYeQAIo89s0r2TLWFMZDkeoLg4ETZLP08Eze5SsvM42Tne8J3d5PETRbt0E/mQZO
	 ntS7ZwPSE7qlo+FABRNvlnd+x5jXmbbWhxlbASfrjMPf1w7lFNDfxw+U7PKRUf/Qn9W4R
	 18FrnXyYo2hb0+0jQLDHNTfyXK1zwX9EMc3ejr4iWy3BMoK3o95sgsRtC5rOrwiEOVy0X
	 fiuqKXOyts+cfvE2sb3WHdZ7Yx5Dnd4Vvq2rYWJH8oHPDiCxw7Oid3FWrr1ePnB3Ek40w
	 hBtjL2AaWYI8mZdRfYLfSgr8rmoJPPC9LwbVMICRv0ZRwwmzSSoQdhwhjrmVdD2h/gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LkZCZBHx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="U/fKlyvU";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66EAE606A31A
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 02:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66EAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LkZCZBHx;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U/fKlyvU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1NXaDY591119
	for <linux-pm@vger.kernel.org>; Wed, 2 Dec 2026 02:55:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SL9MCdPP4MYjpXnOcT5KN8Gc0BxijdeydpcHUHD8muo=; b=LkZCZBHxZc/SyMg6
	vv/9MiL9kDDththL9dwHZ7MYvc0dCmZaEpqvQHKmJrkz1jZJhqgwrP2HRgWFIYni
	8AdbXVXYW1nRWYfK3zxVZRQgH1CkrM4vYQaJnbOPd5VPzA+BjXYogkkCxvZyZRim
	hDVPi7OvcyB6NmMqYAXH65lnUggwm6t3znZPDZuSx0TtyjGY8TdLVa/Og8Dxy0bF
	e8UTYurdwO9jUASgjEo2vzg7UYukA/JgdnrNfN6U/s78LNXozC94tIgHwxfrRJvk
	i2N8P/t4RZNCXAOi5N8JsG1dEavbHGGE4XcV1RbYIyyAufKWRkou1HWnldQUg9jS
	t9cJ2w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m89c65-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 02:55:29 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f045e399acso113670325ad.2
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 18:55:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796180128; x=1796784928; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SL9MCdPP4MYjpXnOcT5KN8Gc0BxijdeydpcHUHD8muo=;
        b=U/fKlyvUZxXglr9cc8c+OCff7+Y/Oj3OEJTipi1KX/jIUcrdGQJdWXUTKL8H1qsnFf
         796EAt3KAU+Yq75a4f2IGgeQgK5My1YTC3n5Z5bPHJ3RkhgNDNW85PeNZ8xmKqOEKUHk
         xNqVUprkv6pdRVE4OYJ6BMaoyXdy78zWNi4hr3M+DFJcf2BNayEc1I+srAP4bU6/cgQb
         XR37e+pPGHG9Y2OmxaO9aw9gQ7yvxX3VbgHjc3PxRdewbqD054OM6TPNsVi0iABV4Y2q
         pQGovJSG7lHMvTjKnO8IaMGDCOQp5Kh0H99gxF1MFzK7/s5yJSW9ViCuuGJMi0pRGp2S
         MhWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180128; x=1796784928;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SL9MCdPP4MYjpXnOcT5KN8Gc0BxijdeydpcHUHD8muo=;
        b=NXaSo/rfDJ5m7S8oy78mYo2APHHGnqF43heE3NUSs2fRTuDzgORKJIhQ1sjiUvIC/g
         MBGPBcbAklTUqRbjF1EKHIxdNQwDbjdytOotb+h7bhvexenEjs98XceEDGZzN8730LEk
         XseHI2Mj1b7BzyPz7Y68q1W4pbJcoUAVZ+m9JBrh1nZvgXEegIEwNopxIPLMhiIEPScj
         jvmvyWSBMZmccdtKOODCTY4mheXnOpTgX7q9q464F9yr+Qm9oMtZ9VtfnmDVtpAKIeko
         ySI+6Y0LusrjQbUXpnin+FAPj1MH2WG4PNdXJakO0imukJDe0LZ/uMNVdF7OdQok0L21
         GKKw==
X-Gm-Message-State: APuU4Z96FBoymnCwPfQLcBmln2XegRCcsjsA6QheO63At6744+o/k5mL
	BQEYcrXr2R3ftG/0Aj+LQhMfNSA8ZxVe4xCP8Oi7aGFOa/hCRFXZCst3d8pAh19ML79dKXg651C
	bhrmv1Z6D1rl294b+gz5nGK3LvWfRggkJcQUWbW42+bWPZBi+g68ZzLGVOfDfXQ==
X-Gm-Gg: AZFdTZcVDd4192kz+D0ym6NnkmE5qTktZr4H2QFeWlC/c1m8Z/U3PsUMBU3yyBLNsg6
	R6Ds4qdpGZ4ga+MOcftnUcTNvIN5Hf/tN8k4nhXH2R8Uxq3waHu4Ran1dnqIqTBYd+wGdSiL4qt
	2VVqR/UdFmvlQopEgyLOPd7dw2CCOEnYZXayr0rkGk3/cKD6l9nmJZAUU+yyDpOL6/lfy9huPOn
	YwUikSwkRcyIWHS23DHKE93nDaLiArMFc/APkQJy6qHFEm1ODkaL1dMRBauUZnD9CMZj0EMK+To
	8bw0Vd4Ll99PuEgtN9YyMRGu6CByNTYNV7fCpd+fap3yaJz5ammno+ADNvLmaIEzDOUV9R8vH5K
	b1ROLAkMEWdP2+YcMCZdeor09bq6Am4UcxB2RDxcB7LMvd4PQL8UQ4P7ebIKTeShh7CMQS3PAIg
	V3MlXYF7eyHbx47Ni3Kr1fTqtFueUEFnLYS4BGfn/Tovo=
X-Received: by 2002:a17:902:f642:b0:2ef:da10:bea3 with SMTP id d9443c01a7336-2f03f1cf4c1mr412749555ad.11.1796180128066;
        Tue, 01 Dec 2026 18:55:28 -0800 (PST)
X-Received: by 2002:a17:902:f642:b0:2ef:da10:bea3 with SMTP id d9443c01a7336-2f03f1cf4c1mr412749325ad.11.1796180127535;
        Tue, 01 Dec 2026 18:55:27 -0800 (PST)
Received: from [10.133.33.245] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42b1sm191028095ad.17.2026.12.01.18.55.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 18:55:27 -0800 (PST)
Message-ID: <92806322-b63a-4236-8b96-f1001430316c@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:55:24 +0800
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
Subject: Re: [PATCH] cpufreq: gx-suspmod: Drop the PCI device reference on
 init failure
To: Haoxiang Li <haoxiang_li2024@163.com>, rafael@kernel.org,
        viresh.kumar@linaro.org
Cc: linux-pm@vger.kernel.org, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261201154646.3553617-1-haoxiang_li2024@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261201154646.3553617-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxMSBTYWx0ZWRfXxqA311EAFFRd
 gwHYfFlEjYuhe08GhIFB6u53jH494VN5UsMKsNfyaoy6sQfIvwtElxjpaNk3eHsy/As+lLs17q1
 s0LY5b38ZbZLzuR9Y1S7r+hWyngLKW4=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0f88a1 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=4mIZeTqtXxS5ych8dLIA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: GBEgAHRP6rHQp1FF-vWrrHWc1jRdCMp8
X-Proofpoint-GUID: GBEgAHRP6rHQp1FF-vWrrHWc1jRdCMp8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxMSBTYWx0ZWRfXyFye4S8OrYWX
 vf4hntcglUvW8VK3i/TJvi6QEqSAC8pr0y/3u6q6fcYaM6gSc1vp9ZQLbudrAJ/3yP6GkEUk88f
 IP/PjyOgID+jP41h5pn6V0mAKMq51Vr1mghoHu53ysGs7n281dAzZeH9EfuzLJYO77m2JbPxg4D
 bSbDZdDd3MJFpR8wZNqlDoCHWsCHCbwkX76bbthvUA6wVfPQsejtUHDZFuOAyMH7JUnkr9K4P9c
 KtLXV49Av/5WSmoMm2uCS0gs6P6Jet5TS7e2haWEGauCqUxqHzMgQSv4JB8RtAF3beYiIWnYxS0
 Va0uV2DAejokGADZxXqCRCVgkY7pM7Yi8GawYBXE/adD3xgkFaX2wOCWytpD4tBywOou0ugJzZx
 /E20mHdRruthFXl+teFtyuc0S396hXvmQMpQi4vH505chv7zxDv/+obQmPdSxf/OqqP0AwtlbBe
 n9qzaOgVUboEq88RHwQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020011

On 12/1/2026 11:46 PM, Haoxiang Li wrote:
> gx_detect_chipset() returns a referenced PCI device. If allocating
> the driver parameters or registering the cpufreq driver fails,
> cpufreq_gx_init() returns without dropping that reference. Put the
> PCI device on both error paths.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

> ---
>   drivers/cpufreq/gx-suspmod.c | 18 ++++++++++++------
>   1 file changed, 12 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/cpufreq/gx-suspmod.c b/drivers/cpufreq/gx-suspmod.c
> index d40c9e0bbb74..308ef312883d 100644
> --- a/drivers/cpufreq/gx-suspmod.c
> +++ b/drivers/cpufreq/gx-suspmod.c
> @@ -459,8 +459,10 @@ static int __init cpufreq_gx_init(void)
>   	pr_debug("geode suspend modulation available.\n");
>   
>   	params = kzalloc_obj(*params);
> -	if (params == NULL)
> -		return -ENOMEM;
> +	if (params == NULL) {
> +		ret = -ENOMEM;
> +		goto err_put_pci;
> +	}
>   
>   	params->cs55x0 = gx_pci;
>   	gx_params = params;
> @@ -474,12 +476,16 @@ static int __init cpufreq_gx_init(void)
>   			&(params->off_duration));
>   
>   	ret = cpufreq_register_driver(&gx_suspmod_driver);
> -	if (ret) {
> -		kfree(params);
> -		return ret;                   /* register error! */
> -	}
> +	if (ret)
> +		goto err_free_params;               /* register error! */
>   
>   	return 0;
> +
> +err_free_params:
> +	kfree(params);
> +err_put_pci:
> +	pci_dev_put(gx_pci);
> +	return ret;
>   }
>   
>   static void __exit cpufreq_gx_exit(void)


-- 
Thx and BRs,
Zhongqiu Han
