Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545536;
	b=2epkw+oW4F3+b7TnyGsSUR2TyOcyxbPEZxwL3fpBmw7EQQw0hji7gbM+WztQxEhgnbPm
	 kiT0HCUq+whDw+7tqAXZy1B0f0Dwaou2nuLiNe67dOQXj/OYjp4rEIokQxeOGIB+1uBsL
	 5/iR4ynzRYWakGoS5TYDRrgEaUdqlB1377SoexPhWukIPFobJxamekjzwblxowQctF2hl
	 SZLS1/vnRZrHvL2mQQ3pRgBLtubNuFHE4u7BDdInObhCG5LNQfmClNyr220OgUQ0Y8eqC
	 9L1vZ70qnI6RhfLesBU3BA5tm29L8hfdakfn9lantssCM5fozm5yeKc3kv0rEmbf3mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545536;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OXQBfGKZ8snDiJc9k+icLUCldX+xEEAkhsC4Cjp40Uc=;
	b=xuOCThwWdJP0V0PYTbb9ZFMWHQ8JXGh6xr7aPN1OsasM6C1ULCwnaNGsXPG6wHQRuen0
	 XQPQwNhy5l+Zm9OJir9Qs1BoWYYGke9JXECTkhiKdwnqg5pfWZ4SjmaMtx+94deSGI5sa
	 rtThaMCH9wIKdLvl0TgyqK2+HSsuNSUw7akz3nKLtJqxw9PPGogenYQHlo60p9xMKlG74
	 lHlRT532Jvc1/A4f+QjT0YP8Mjtp8LDF19PszGJbWy20XWFwV03EzLGbV9IPepCZyaSY+
	 EghmwFzY/uVJ4ilAXTqChnaZ1/2X3AotuLU3n2BteogTHLeE9VEIZ4ie2suzMnrALxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fF6xp3Y8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Um99SfYi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8107606A685
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 11:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8107606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fF6xp3Y8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Um99SfYi
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkTeT1549882
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 11:58:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OXQBfGKZ8snDiJc9k+icLUCldX+xEEAkhsC4Cjp40Uc=; b=fF6xp3Y8OOm25EHM
	BkEewtT3dNIKxVPaJcvmJ0PZpUkwiz68fDiVmFy+Z89RTjwZN89FYTfQftZa05YY
	GNhxbRzHN126zJatc+c399C7b2zrIOU/UnIw1Evho5wb78XAzdZtb0FjOhD0lfh4
	3i/xL1tPXEHI4bJoX2x3wiHcqrMWdfk4MUEIDsmYNDcTVeU0PQ7romJ1ZyDaCCQn
	U15jY7+m180XuB5i/mP0jURAejoQNb/rLhyKGUT7RY/zi6TF5kCJrb4p8UTsFLA9
	/rXCNuW3TslmlD29X4Vxn280agaeqD82Vmuq4lWMh/vjgFgdU9ZqF/HAXK/lW4+z
	heF9Bg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwsttfn2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 11:58:54 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so5341875a91.0
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 03:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798545534; x=1799150334; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OXQBfGKZ8snDiJc9k+icLUCldX+xEEAkhsC4Cjp40Uc=;
        b=Um99SfYiQGJox54RmSlIpXQKEPGjTCVgUZi5jkWG3yGYyC1uDRRXHhnQhail9PiCYO
         lYHQ6dFjPgOvyZsfoMVGjqaLQO4ppK5/A6ilWugWHXJWIY0VL4LBIoXbQYfMunTRCWJw
         WIYcKw9UTD6cWSlI+gk7vskR7rmv7j2zSRTrdrQcoeqVCYj21a5ZjwQXSA7X/W93sWvZ
         zIKIxSLYha9ndS21JYOhgXJBNSGjKR6PLaeJb2lvcv3ULsAvA8CNbJM6ArQMDmw7uBt2
         o7Ns6UMYhTNV2OCTtWn8x/yShyMr0RHGUh7TJmwDY+yfUePIX/UjZwrbGinSVBvUsZmt
         4V4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798545534; x=1799150334;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXQBfGKZ8snDiJc9k+icLUCldX+xEEAkhsC4Cjp40Uc=;
        b=lXa15H888CKdJ6CJyh7yS27+O8LetSwvE9XT88uRpQ6t0wUqiAY/iXD/MszFKqfOps
         N5lZTmlyCvvzDKW+6mqQ8gpixzue1w5L8hcfujlO1+G5xrS2J3kPlC+FZsXDF+/dKyDV
         kutq99Zp/G2CcaA/ixuuE/QR1OGndhJVHjM+PtIZ0eQtQ2mWfSqcbdlQI+wRmp7lvBwP
         NnCu/F88dbw0clg4j8ua+6KthzQF1DuWq7lbh4YHy4ksP0fXz34oLsDDXpDU9Xpwy8xv
         QgPD/JV/xvInmVG2j3NWhPcADM5Fcfc7TdNUO9eujqN2VflEMZEoCyB70HYW4jyQgAMb
         k/HQ==
X-Forwarded-Encrypted: i=1; AL+hErGRsZ7ZY0YKZiEWor+cUdas/INzYQ2rRdDfP4yeTnISWqHeNwvPBgruExRh+lYnGblVrgp3pFgRyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPmT8DV0JLy1lSy5pA1NIJKkgAVl6REqV3T76gORytMinA+MiQ
	WtQZlndh4C4lYG4oZvY0W5cXkfk2kCbL3lYAFcEcgsPdlBJoOPcugw0HSyuep8MBOB6LujDrH4L
	ByKvpwhP7xMglWPSt3L/dkRzf4cPbTGLvouGyDyGen6swclxs5YasvRCsXEuL2A==
X-Gm-Gg: AZFdTZcVs85z4ttKm2f5KOitIJZdrN01dxWBEjwYznBMFPC8vH5j8PhXT11AMiDhzUc
	tal8KakgSKuABIsGqr2Ssh2Vqf7psLf34qNoWt9gY3YpmvhA19Jwa3o3rdGq95ORlwDymE1dCRo
	DYwhKxFIYqWidoHK68DMBCuKKRe6N96K//lryH6cBpXu+Xob9w2cF1hVGZGsE/4W53FwW/CdLMB
	s7bbnlHgAKm5CTbaXmULkdWYsZktvUJsWuLCfePWrubvg88AwkP7iIVPTYLOgjf12QS+r7nyiMk
	EhyOXzL/hSFOE/PTA6oJjhofxsqj9M+HNFg61D943kvH2MePaTYg7asdOcA8Tf+yg4Q/OPey+w7
	CVK4LzjawQYHYbY4IRRWUyw5Xe1X1f0ctfM5vBu8klzo+sNdLbn5biiWRmSF8nrMqYcbQ/C9cp/
	70t54/qeKkwKabXw==
X-Received: by 2002:a17:90b:2fc6:b0:3b1:bee2:223d with SMTP id 98e67ed59e1d1-3bbbb7bd990mr17894036a91.53.1798545533722;
        Tue, 29 Dec 2026 03:58:53 -0800 (PST)
X-Received: by 2002:a17:90b:2fc6:b0:3b1:bee2:223d with SMTP id 98e67ed59e1d1-3bbbb7bd990mr17894009a91.53.1798545533191;
        Tue, 29 Dec 2026 03:58:53 -0800 (PST)
Received: from [10.239.133.197] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6df083f4sm26819156a91.0.2026.12.29.03.58.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 03:58:52 -0800 (PST)
Message-ID: <6eb1e703-a7b1-44ff-8104-b26683b48f91@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:58:45 +0800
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
Subject: Re: [PATCH 05/14] cpufreq: qcom-cpufreq-hw: enable boost by default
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
 <20261223-qcom-cpufreq-hw-fixes-v1-5-5ac11efbcc23@oss.qualcomm.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-5-5ac11efbcc23@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0NyBTYWx0ZWRfX2dR456Mo+/dZ
 ECYA5UYKatKoiInqNFFt7dHzWcVQFOmE79W1jKdAInVPNQjOTKvnsXkJwTRR1lHXX5gtUrKAV5z
 PKlM3WmNXom6LGPKrgE2+NSLCmni8cs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0NyBTYWx0ZWRfX9B6zTi6YpQ09
 6sIB6wiRFSnmTPpXWH7rcrzrVvhoFhjr8+mUVOirhsofaE1fyRLH0S7vl5HAqnz/GD2thDXx3OG
 qK89NpJQHRKuBkrz5TIxaX4P+d7tVaiRLGr7EZ8J8CDiub1lxach32+dJlzvNUHPXJzX0Gnn3HW
 8jitRIT2H9/IPKCQFDXMeFfQ6XIJruSkGcBpJHzmRR1ylS5K28CPJ6QxHtuPhkIyDQDUEanJiYZ
 LM6VQuxIuGtVbjLyhdBBQdf5Y68xo77S0W+8ROwvEYQpxE5PsR89kfl2SxgSkExxRlmDyHaYFt6
 S+lnHZokGgv+cP3ahmx/wmmLJscM2/sUfkDW/LMcQ7C2K80i/F8N2mWIMnp48N14yIbMhNmReyQ
 LMqcMm2ak7f3MGdMew5qmjSIEQTEXYxAu6HMXTodaVdOxh4apWolU1YwoK4rgucCaDdXCOinZ1Q
 av95ftDyvSkY21POtWw==
X-Proofpoint-ORIG-GUID: y7LQMRR4OoNdUDIQrHKEWD5AArthccrd
X-Proofpoint-GUID: y7LQMRR4OoNdUDIQrHKEWD5AArthccrd
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b33a07e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=3SZOUasH5E6K1PHLwdYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290047

On 12/23/2026 8:18 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
> 
> The boost frequencies listed in the LUT stay unused unless userspace
> enables boost. On Qualcomm SDM845 this limits CPUs 4-7 to 2649.6 MHz
> instead of 2803.2 MHz, and on SM8450 and SM8550 it limits CPU7 to 2841.6
> and 2956.8 MHz instead of 2995.2 and 3187.2 MHz. The hardware itself
> enforces the conditions of these frequencies and falls back to a normal
> frequency when they don't hold.
> 
> Other cpufreq drivers for hardware that manages its boost frequencies
> this way already start with boost enabled: cppc_cpufreq enables it
> unconditionally, while acpi-cpufreq, amd-pstate and intel_pstate enable
> it whenever the firmware leaves turbo enabled.
> 
> Enable boost by default.

AFAIK, this should depend on [1], otherwise boost can't be turned off
once enabled by default, and on [2], otherwise schedutil still tops out
at the highest non-boost frequency.

[1] 
https://lore.kernel.org/all/20261228105047.1053918-1-ananthu.cv@oss.qualcomm.com/

[2] 
https://lore.kernel.org/all/20261224-schedutil-boost-frequency-handling-v6-2-25e79e59ffb1@oss.qualcomm.com/

> 
> Signed-off-by: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/cpufreq/qcom-cpufreq-hw.c | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
> index 03079d213cd0..9a4781afbbc7 100644
> --- a/drivers/cpufreq/qcom-cpufreq-hw.c
> +++ b/drivers/cpufreq/qcom-cpufreq-hw.c
> @@ -658,6 +658,7 @@ static struct cpufreq_driver cpufreq_qcom_hw_driver = {
>   	.name		= "qcom-cpufreq-hw",
>   	.ready		= qcom_cpufreq_ready,
>   	.set_boost	= cpufreq_boost_set_sw,
> +	.boost_enabled	= true,
>   };
>   
>   static unsigned long qcom_cpufreq_hw_recalc_rate(struct clk_hw *hw, unsigned long parent_rate)
> 


-- 
Thx and BRs,
Zhongqiu Han
