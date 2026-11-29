Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960460;
	b=G1Uiz6aRrgv6mLTKVT2ZIFtarhLBxBH15caUywVh0dEQZh/4wUvrkqk2CHfAD8DH8Ol+
	 sgwS7/NgEKjUErOXgQ/v4Rpop5MNdKOXzY58mh+5FTnRQOHCmvoHUw8mSOcmAFOgdHyuy
	 WhvgxK+HWZr+YAtVRaGv1ypoThzt6lIOywYJ1BqIMViZbxMvBoQPk1kO8ve/h9BMMHHTr
	 GsENnrRET7kYhrrPNjBQG+vohiGpDWqbhOQsPcfIQXVO+qa37IeeTR6ZhgM3Be1Y7ae02
	 lPJlVOxB3YnbuygJ/0YDztVkawjw9mJmdLYlgboKKwGcp0svQJRuW7DP5br7MQNL7YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GNck5q0ngRZYCzQcdB09Q5sATvJHat2L90ZPCF2ED74=;
	b=yPlIyXCfzP065CVAYtOrT/12bcBh+NLPWQtaMdmw9l+U/3HCVM516fDasCG7TMSj2Ghc
	 zWcB7y/9QIG+zt/w8xgelZanaM8y6DXPLGhzzVcc4TfjmNYZQ6bknrAO/VWaPhlG17YvJ
	 y5Hp3OnOVYC+Lb4UTs/fyhwZ/ntkYnAvuYAB1T9Heyzjm4wdH918vFI0iv266o7243oAW
	 hgNpCTJObLPRXigbEI7EhLwju1n2FX1wfcLxJignIC3VW31H19EQetP9YPZ9xL8RrJpqh
	 LG9X7BiBbSocnvjfPWqu4CK1hIKrwUHTAZ499dHErf/yCjPeijVKJ2QBR0JnlGZWwRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HNkJvM2c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TU0zIAL+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3A2606A31C
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 13:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E3A2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HNkJvM2c;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TU0zIAL+
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALeYP3020744
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 13:54:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GNck5q0ngRZYCzQcdB09Q5sATvJHat2L90ZPCF2ED74=; b=HNkJvM2cjnFcqbfQ
	H/js/YzlXzp3oXGwWlTw+Mf3mz+txwyVrjhiYvo2p6L0bcotB8LqtEE0tLD4ysdA
	I4ol4lgf5kC2eezt416Zsi4BwnnEJSdB+bty+2hMSEpxZJUJkFnz6qLLYBXNJkyO
	KmqYQz79INSQ8/zRCbuUMSNCPFTbO6uQ5V7Beu1IYMmyzCH2yKqMKAGipIf3M1jT
	wN/KfBKL4JC8ywKTktmJ3W8PeC+U0KdY7ljn9ChMex9aIOltBWdLfdaUTEi5miSG
	6aKamxfkeACQCyJ8Z6VIIE8ZMh+Docz7A5jqeeha2XE4ACr3G9uV8EWLcEZBw7Ui
	z66gKw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qqejyms-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 13:54:19 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so4977104a12.3
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 05:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795960458; x=1796565258; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GNck5q0ngRZYCzQcdB09Q5sATvJHat2L90ZPCF2ED74=;
        b=TU0zIAL+htKpHb3QpaNXd/6jfaMV9MNj3iT5Fl/Jv9fQkKI85wVWLLvZjseBGBfd5X
         NuJftQjvGwu/nzEa6R6bb3TjPYzY2TkwE4RZ2cPPy0mDwnDUsvKW4ry0IU2lSYwznLfO
         G/4K4c11fFYbd+K0DjJO0+LsduQNHhaVrJyaD3jm/W0jr5U4dwXafXdcqQ9WJ+tCWeXt
         urnlK40pKWbkneE6tu/JXg2HeIcVz/U411TLuzw+fZfjhbIvZ/KACmr4t8ErA9kh3r28
         G0qvjn1oqcg6VPjmRkiwoY/BB6TeiNnx23G1RGAVTbWtUOgGPANTO4BHJ53C7101DrEc
         A3LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960458; x=1796565258;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GNck5q0ngRZYCzQcdB09Q5sATvJHat2L90ZPCF2ED74=;
        b=fq6Pcccy/itIoiVUKSNQh1dvUMsTvQmcNXDOeBJEzmCizCzJDKi3YddVGCb9p1UsPA
         apFH7uYvytDm54metJvJ0Oq0t1+cAC3TGYefqkXIBYrgRC+ggRob0fIPzk30SCNFN2Rc
         LC6sQo6PHmexkeKZojXPgRoHZi1mAIk9mmdUYgwwKtMEmQXLBp/QkMHrvigw87rOKhpV
         8aG2l6duZW5b6NxKgiMPhepA0ptkcXbXcipqE/kOQE0slkNkyBmJcySN6rGzZkKcoCNI
         pCs5ZHjM7duQ2AHneIs09LzjQ+72XC0pm3W9Il8zmzB6bC+2p7AFweyC7v0EOLNAfwzk
         WBSw==
X-Gm-Message-State: APuU4Z+RGS74mmy3CL/q9m6e8LC5BepW96hLsDbKTH13ljyaQGxiaHym
	KeO7cYQOAC+VSEa2JA0PosRFFqB3LQ0/2PNYe/WF5M4VpiI7DPrRuFV96WP8K90F9CcOCh6+k2Z
	g1h/1ukzYYVhXfJeSdiCPlalVpmrpV0hkF0MgcMTxAVXvWEuARvOBTEV63xNk4Q==
X-Gm-Gg: AZFdTZfbEfhzkY2uOzk0jNOdeyky8OhAYx8fnRV6phRk0t3PRT8CrDV1hc8SvixctTP
	divQG8pwPd9P8F7XWkUE820LgeOMTckq5mE2D/urdWLnFvEy8TeAsjtqryxxcw4ZDlJc+cq/j5u
	gdVlmIwyP6XvQAUGwftEQHni1HFl1Zec8V/CCYz3oCt9u7I5AGbIUCS+vvATQNKFH109JKBSrhm
	4DOwSsdJt4nEjATgFCMqDmysEV0OtjiSHU+DCr0wsD0zvzK7AgkxQPbCzRNbVVfyTpFk3hLtLcg
	M9jEneLWO+oQs1TUai3yLsXW7/zt02EHrn9xpqvnxzkeInDt2V3T6l3Hn9F7fOIjF9Me1MpOz+f
	uZld87msLX6+o6SQcKa6GWFm1fwzhQwmyEyUGFKj58TAfh91Jj2QDUQ4b9wkODximyMfPEBXvIW
	xBzeG0D4ZpBF7pbmckrrGeTLwTJR8Bd9aTRF6Jrju2X9WuSg==
X-Received: by 2002:a05:6a00:4b03:b0:89e:3ff1:920d with SMTP id d2e1a72fcca58-8c87d01fba2mr28709321b3a.45.1795960458416;
        Sun, 29 Nov 2026 05:54:18 -0800 (PST)
X-Received: by 2002:a05:6a00:4b03:b0:89e:3ff1:920d with SMTP id d2e1a72fcca58-8c87d01fba2mr28709303b3a.45.1795960457938;
        Sun, 29 Nov 2026 05:54:17 -0800 (PST)
Received: from [10.133.33.211] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873b2434asm15652606b3a.45.2026.11.29.05.54.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 05:54:17 -0800 (PST)
Message-ID: <9ad40f82-5fac-4e1f-8498-467447e711e7@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 21:54:13 +0800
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
Subject: Re: [PATCH] cpufreq: e_powersaver: Release ACPI data when BIOS limit
 lookup fails
To: Haoxiang Li <haoxiang_li2024@163.com>, rafael@kernel.org,
        viresh.kumar@linaro.org, rafalbilski@interia.pl, davej@redhat.com
Cc: linux-pm@vger.kernel.org, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261128150358.1323440-1-haoxiang_li2024@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261128150358.1323440-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: BI9-ju0YqlJ_LXdjUQ4DVe1T-4Ed0rAx
X-Authority-Analysis: v=2.4 cv=Uv/2pOwB c=1 sm=1 tr=0 ts=6b0c2e8b cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=TYwyqzVNPnwQj2L-9ngA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: BI9-ju0YqlJ_LXdjUQ4DVe1T-4Ed0rAx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1NSBTYWx0ZWRfX3gnMl9UsRwnW
 CDFibyrbTD8HEyNqWqcP73xPzQnXZRt+oVplvwGrOvE+LT5zIKzxDuG+B2t1HxjQCXG40S0jTWr
 CJHWBO7iTxr17pJ8K9F08aNtJtJUCK8NzeAl4k9VQRKaLaGzE+Kk2UVleNbDPJuHlqV5z6yRfSD
 DcGEl779tZHhtFteh+5su/NhktnfwU05L0qKB0k17TvKBFt8f8Nj7hhKEsm08p3T0mTjjAfXtzo
 66z8i9CnaeEqMz0mDEHDSf+l3wH6D52+8giXp5sOSyZSizp4psE/lBhkZzPnQr+yyN28ZLHLaLY
 R9wFMfzoe7W1B8Jln4vB24uJMz+1d9ZRvnspZFcHzQ3N8RK5jyfPdLR4/ulTgTTAHbFxzeB6aw6
 eQnVumnG4E+YvpnqL6Bk8NpE171ZSmQvZpIO0/hACyq1yhU++vQAVqdlzfIZEpdKWsalo8QSTIW
 vlaUgXa+nDdaRX0lJQQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1NSBTYWx0ZWRfX8GG27VLWs1v7
 KKOjvW46UvwiXGlzGaD7s+v7DHWOcEuGdGSlHgi98rI2RLOAY4E0Xunx5JWLmG8ZkIfORCUgVIB
 Wd+AL17zPT75yyF1Jhr3Ty1/Drs3DkE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290055

On 11/28/2026 11:03 PM, Haoxiang Li wrote:
> The resources allocated by eps_cpu_init() are freed only when
> acpi_processor_get_bios_limit() succeeds. Also release it on
> it fails.
> 
> Fixes: 27e954c24167 ("[CPUFREQ] e_powersaver: Check BIOS limit for CPU frequency")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

Nit:"Also release it on it fails" -> "Also release them when it fails."?

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>


> ---
>   drivers/cpufreq/e_powersaver.c | 7 +++++--
>   1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/cpufreq/e_powersaver.c b/drivers/cpufreq/e_powersaver.c
> index 54689ebadeb2..da2bb6d7dd15 100644
> --- a/drivers/cpufreq/e_powersaver.c
> +++ b/drivers/cpufreq/e_powersaver.c
> @@ -284,11 +284,14 @@ static int eps_cpu_init(struct cpufreq_policy *policy)
>   #if IS_ENABLED(CONFIG_ACPI_PROCESSOR)
>   	/* Check for ACPI processor speed limit */
>   	if (!ignore_acpi_limit && !eps_acpi_init()) {
> -		if (!acpi_processor_get_bios_limit(policy->cpu, &limit)) {
> +		int ret = acpi_processor_get_bios_limit(policy->cpu, &limit);
> +
> +		eps_acpi_exit(policy);
> +
> +		if (!ret) {
>   			pr_info("ACPI limit %u.%uGHz\n",
>   				limit/1000000,
>   				(limit%1000000)/10000);
> -			eps_acpi_exit(policy);
>   			/* Check if max_multiplier is in BIOS limits */
>   			if (limit && max_multiplier * fsb > limit) {
>   				pr_info("Aborting\n");


-- 
Thx and BRs,
Zhongqiu Han
