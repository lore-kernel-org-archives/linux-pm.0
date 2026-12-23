Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031965;
	b=h1digfDQZXqsRG7eql5D+N81pRQy5FIkJV7Gt5GQjUDfLo0cvxVVNMf32xhRsoxT/1o1
	 b4L1qchgwVwVc8hKVtY+anWJT369zcP8fI/AQ20ICsEICDcvSs72iPehdU9fGNNvDRsQn
	 sWBMdCvyvF0VD34I5+GRzEQ6PzDFnqlPAnaPMteTFuqBk0jE0orHXPkpybycrjGeAWzvl
	 D1xYRpUlbArbiF8hmzlIkvn7SzWDWnKQlcRMTbuThgx/w8ti2rUSAqH/jT9P0IOWUX0id
	 GZbryt3RJ4dcULqYDikT8vZuKxK5M8P6rAkkkTvS7Qb6dXwV/1KTCcgN1tWqMYqwUYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031965;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=37E4XPmk+LuTpow5cPLBMenDCWxsq8T7zb0qzj7Ne5U=;
	b=HJH+nmYomEl8uF/HdQx+AhjuCpogGqyksSjIASyYjw/ak+FHbxo1NHTrU0xjjLAlA3Gv
	 ZThP/+z2iU1q3ZRM3SDOcZaEUPltRDYEFfPfGJqZh4Hmhjy7w2SkKBXTbw7/rx8WE8FqU
	 vw7wY5DTq3c3QIkPFDToyjRenYWdgC6vlIm0smj0Vd+I2VELJyDF/1SX3FgnKSu9uKddB
	 74l+W4w5wOQkJsALvVK+gnlWoicn4A4KVerLl7swxWHUDfoHo0L0bJW8mRl/R2Z3KvhIb
	 LMyYMFmjyjK10p8nYbjYkhXaErO1D3SXuzL8rZs8/xlyxQersgcFYrMYlf4GhMxdb+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WlOPnHs7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fck/9EB1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFA8606A333
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 13:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FFA8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WlOPnHs7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fck/9EB1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCb27K1521365
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 13:19:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	37E4XPmk+LuTpow5cPLBMenDCWxsq8T7zb0qzj7Ne5U=; b=WlOPnHs7QnpUPWfn
	vTiWrrE4+4HM8/AlcuP+fukvuZmOTmu4heSpCAzvAWmisHscK8GTzdVk1otZDRay
	vF1A4ppvViXbxv7AYNtmAydIf4bkBJCnUJSP6C1bQfSlkDT7kmrCVkc8bGio+hCt
	GLzKd+iZI69yt/sl+UyDIeXwr15ClL3Jn0f5s8GeyfeHIwTZ6ta53mDVi29gRowV
	Oh/bzDuDbCZ87Rc5IKd6cv9Mzv3Z5IVatZ4VOQbaPIPlT1S6GG0HAQlj9lpnC04U
	BjYHg2Cymnk0cKIMnq/qr0x6HA9VD22cVc3Kz+7ssP9MjnetMOvGRmK4Lw4KtG5z
	lminkw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj49vx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 13:19:24 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbf18761e5so363283a91.3
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 05:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798031963; x=1798636763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=37E4XPmk+LuTpow5cPLBMenDCWxsq8T7zb0qzj7Ne5U=;
        b=fck/9EB1y7l7BSJow5XsOJxB7J+gbgwfw4lcpvN4XPzE5+cqZaD5Jv5GnnaI506yu1
         vnJEJgcW/WYZEox7ytctVesQTATIUiF0KLkViMfPdKHPDSvJSm2PTOR5+pPRUqikKy30
         NtVMSE+rMuBaZghFoL9TIs8dEz8oRlJg+oaStKgyDfK6i9lbih7TJ9YAi5EMrZrQYn2N
         XL50MUZrPUvR4XtXf0eEJKUM+VxBlnIBz+1Qt89NJD41nPvXpLRglaMdy+PtjEBxJv1A
         rCtgl33OYbM2I50YDDnXLl4LuWrwk+uib3VkIzkEQPkBJaQzniZgfOTurEGdKJ4uNZ6M
         9lzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031963; x=1798636763;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=37E4XPmk+LuTpow5cPLBMenDCWxsq8T7zb0qzj7Ne5U=;
        b=I5QaIeI5O68S3YguBx3rWxC4kGI/WgB9sdTn4RiDfLfu+v/DmVe9t/Zdxhf9fA+i+W
         4R0UmNl7RIPy2wRuALd0aMUzkijlkw1Itus0tg8jltICwazoxI0lUhnhk6LHL2k2AkQX
         xIa1Mcz6NVQu0XwUnFOU50o3Ze0hJPbxVPrWySAO/Gi/wAfMoRYzsezMwVB65O02+9Km
         CBVPoWE/bMZJPjTNzvO1j1dgY7qQrRatL+EQXBzbbUYXKIhKxfUsW0pkVBlrFoZUb8sP
         CXMLbhqCcaq3Hz2sUHVh8aEmmj2BtlQ3hevTG6cxliFVe4yb2mMsD/LFYMQBSYJ9FWm6
         uGAA==
X-Forwarded-Encrypted: i=1; AL+hErF4iz+DS53V/c3Br6oF/+FPPkkT2xndsbFko0B9NNDYbOEqbrVmZFOVDN03baQzF/Otf1Np5ctepQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEh7UNSlOkD/QpT31EGakRkW7fy+CztQ7mCK3J4+VQXb1MPFZGY
	4igZqGwUoE1YspMtQMWeYCARRlIhlMHt7Jm+/JcgEANavd6kTfDlhxDgs0ff1S4Jc+b+Xhs53jt
	h7SJ7+Qngbm8yLC+CpCBrwWe9fHaV4wbqfmN1b3Sn3gGHhnvYG6C6azBl/HzBHg==
X-Gm-Gg: AZFdTZcUHNE7Xwz7wyQbn0DCXMRSBL6HHcxT10Vchj7AliymsTvmYTHuZqstoeXAWq4
	ximZGeQaubiq/St0B258YuIhfbFBdINLB3MTsRC7CFPooJddptNYdZa7+WE8ox5YEQefqj8qDXU
	nQvdkDSf3aDxQCN4yV2QBlgFkMMHILRPoFxAQ7VlU3ukmfPfmjh9Kg8ErtSd5AQBMJ0Bjc4LRK/
	DqMMYjVG6pMqEaYPKoCbq2nW4pbA9TqvsjI3vrRZptySoZqrfZFD8a/0PDo1/8tnsr0nOFjWBJl
	CaT7ZsptD4VzEDhIxqFryJ7tgqLZNqjOSl3Ke1NBEoRhCIDMw4M7oIUhIEsrgwYNgx3YdbPwAKr
	swMhm1csFOf95FrD0J/mzsO7GCG2T43OOQkSgpajXGeu58NbWUEkAvfivxLJn1RHnrAsSJI2PQ+
	Ex67uwkazD9vGEsl+7Vy5BYkQ9foBw3FMaqbsdDvhy2ciCmwc0yMOngw==
X-Received: by 2002:a17:90b:58eb:b0:3b9:b404:bb91 with SMTP id 98e67ed59e1d1-3bbbb6bc280mr4445166a91.49.1798031963332;
        Wed, 23 Dec 2026 05:19:23 -0800 (PST)
X-Received: by 2002:a17:90b:58eb:b0:3b9:b404:bb91 with SMTP id 98e67ed59e1d1-3bbbb6bc280mr4445129a91.49.1798031962678;
        Wed, 23 Dec 2026 05:19:22 -0800 (PST)
Received: from [10.133.33.197] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm1631892a91.3.2026.12.23.05.19.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 05:19:22 -0800 (PST)
Message-ID: <3c8fa6b5-b92a-4cf7-8b99-2dd12c6dd77e@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 21:19:16 +0800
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
Subject: Re: [PATCH 01/14] cpufreq: qcom-cpufreq-hw: clear hw pressure when
 throttling ends
To: dmitry.baryshkov@oss.qualcomm.com,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Vivek Aknurwar
 <vivek.aknurwar@oss.qualcomm.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
 <20261223-qcom-cpufreq-hw-fixes-v1-1-5ac11efbcc23@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-1-5ac11efbcc23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2bca5c cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=jtF1GkdFwrp61M-Y6doA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: szN6JeSdd56Dr6YAGEQTqj53ogq9gzcs
X-Proofpoint-ORIG-GUID: szN6JeSdd56Dr6YAGEQTqj53ogq9gzcs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1MCBTYWx0ZWRfXy0UMEYOhwntf
 OYc1M4EjKaAXNXtCeoEWpjVRoxUKUPywXKRMZN5AEL2tu+T/oi7NpkNnXL4gzS/Xy6qEhZbXDhn
 l1jAux8tm0vHN+1umCj0LVUFR8O3Bvc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1MCBTYWx0ZWRfX1j4xOZB6o+4L
 GKJrqtdl5OrV75OLsf6AKR0Ga0WlA2WU8Su4Sjm3+cOxj0W7Se0EC0kNPAVlKfLYW0D+NW7LPJR
 DEgEQ7gU5fusINAtEE5rAYg+wXogOLhYhiQfQ7zacIiLn4uDS/BT6mYWHmCk5EkF5yzzLi00kdp
 lXIYarT/VArY8Zgip57h0qMxR4a/gTGwPiXX7TZZ8unLA9vz+anhZYowPAjCT5rtXnW8HZGTFYI
 Baa4gcCjMTyVpvjBN3czD/+UN10G87Z351ADcUG6HFJ0vBUVN7D0ct1KLv+5e/Q4Yx7uH+HEn7M
 qUNXRm1EJgilqQbIbrDR3mO7+pdgi6vaFbaUzP6bO7psN6qSpDaJmWdieAS2cos1ap0v2L4omJV
 7WsDBzS2wAfHaN6Td8ZTdpRNR9ir3Q6n9EH8Btl0c68+oNGqt9823+MZ+Esn+op1njJtR84NHPP
 uVuAA0zAl23F9VhHl7Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230050

Hi Dmitry,

On 12/23/2026 8:18 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
> 
> The LMh polling loop updates the HW pressure with the throttled frequency
> before deciding whether throttling is over. On the last iteration the
> throttled frequency is only known to be at least the requested one, which
> may still be below the maximum, so the loop exits leaving stale, non-zero
> pressure behind until the next throttling event.
> 
> Report the maximum frequency once polling stops, clearing the pressure,
> and update it after that decision.
> 
> Fixes: 275157b367f4 ("cpufreq: qcom-cpufreq-hw: Add dcvs interrupt support")
> Signed-off-by: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/cpufreq/qcom-cpufreq-hw.c | 12 +++++++-----
>   1 file changed, 7 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
> index 2f731ec31774..8c9e5017278d 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -353,9 +353,6 @@ static void qcom_lmh_dcvs_notify(struct qcom_cpufreq_data *data)
>   
>   	throttled_freq = freq_hz / HZ_PER_KHZ;
>   
> -	/* Update HW pressure (the boost frequencies are accepted) */
> -	arch_update_hw_pressure(policy->related_cpus, throttled_freq);
> -
>   	/*
>   	 * In the unlikely case policy is unregistered do not enable
>   	 * polling or h/w interrupt
> @@ -368,11 +365,16 @@ static void qcom_lmh_dcvs_notify(struct qcom_cpufreq_data *data)
>   	 * If h/w throttled frequency is higher than what cpufreq has requested
>   	 * for, then stop polling and switch back to interrupt mechanism.
>   	 */
> -	if (throttled_freq >= qcom_cpufreq_get_freq(cpufreq_cpu_get_raw(cpu)))
> +	if (throttled_freq >= qcom_cpufreq_get_freq(cpufreq_cpu_get_raw(cpu))) {
> +		throttled_freq = policy->cpuinfo.max_freq;
>   		enable_irq(data->throttle_irq);

It seems that this makes the exit branch report zero pressure, but the
exit condition it relies on is pre-existing and broken when the first
CPU of related_cpus is offline (cpufreq_cpu_get_raw() returns NULL ->
requested freq reads as 0 -> always "lifted"). Before this patch that
case still reported the real throttled value once; after it, pressure is
always 0 while throttled. Would it make sense to use
qcom_cpufreq_get_freq(policy) here (or address this in a preceding
patch) so that the new behaviour does not depend on it?

> -	else
> +	} else {
>   		mod_delayed_work(system_highpri_wq, &data->throttle_work,
>   				 msecs_to_jiffies(10));
> +	}
> +
> +	/* Update HW pressure (the boost frequencies are accepted) */
> +	arch_update_hw_pressure(policy->related_cpus, throttled_freq);
>   
>   out:
>   	mutex_unlock(&data->throttle_lock);
> 


-- 
Thx and BRs,
Zhongqiu Han
