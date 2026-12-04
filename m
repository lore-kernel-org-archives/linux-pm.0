Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368371;
	b=CaP+tQVKH2Eb6gtbIciZ0WrS+DYk61eP45u7AUn0Bv5u4tiqpyEXvFsTYivglZuQX/FV
	 A2hxkoXXN16rpIRqWZkfeuEjVqmZiaLi+Lz5m6wOtky7HUgqaznpu/rjVlCJ5AeVo+IAI
	 3e5/JTILIpSCVn5ttKtMY1TQRmX6SqImbJSphLFLvejVpH60ThTQU2bzIzdNxzykPN6qX
	 mIAX+WPPTonYp2Ftaq2rhXaij6OBVTSwuHLlkXpnyEEUwRLU6xk5SDOFybDkjEqxBLk+z
	 2uw/KCK9DUJsdCaz1lAMbsQEaPS3YTwkFIliqVYWT+tFixIOtB4Bae0rCACeMabwJ6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368371;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T+8qx2tvuXOi9sxDCVe2TlT59Ev4iZ1kmAwSeSrxG9A=;
	b=GkrXCALtj/vznadjafNgR3eS5HbdJfs+pUipi5nGUZgVvLAJI0F9YHIQ1yX8+9F11APW
	 Y7nG5l7pUXpTW+BsDI4VZvJQvJIPh/WtUOdtUrWUk3tFiwwttauKt/rePpEtUVEQttrTr
	 m3Pd887ECBFWf1uASkxSmxBcWrZK2hKbB5XzsW4f77Dr8ok51D9vNHOlbx69yrMILi2zQ
	 NeywVuqadeKTIh8Bw3AiBPuVvSKUizmYqx65GEyTdbRHyoTqjXI154QiGbg2xEecshdQf
	 s8lJrlKls/Ci6uVlu6VQpDTSTfWrK0yPYf3Uzqe2y/GtMrLQ9YdH3HRy9C6oFjRHBHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhgRmi8A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U1vqfDCj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BFF2606A32F
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 07:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BFF2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fhgRmi8A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U1vqfDCj
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Itun2774553
	for <linux-pm@vger.kernel.org>; Fri, 4 Dec 2026 07:12:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T+8qx2tvuXOi9sxDCVe2TlT59Ev4iZ1kmAwSeSrxG9A=; b=fhgRmi8AoEUSs5vi
	ypoEyRkBDcQA19qzXSznZ3LHOXSp918DiukdUKUQ0uaWNBki1pPUJjX1HfYygasi
	8qe/muXndnuMEerOzX1V0MR4mHnxKTb5LT/zUuANDN+BwYILDbM/Dux6aXTUoA9j
	LQIAL5hj7tQ1PHeDL69y9rCl3iftxyZtUTbJIUdo+JS526H1TGXsdiwvmBh5TGNH
	mUrSueBoKwEZvWVi//enwFCayr+OSkxLXFh/5hbIHLQOapz+53sijZTH7sWU15C/
	HGQ9ew2gDUHXH+wIJxQiRnuqrfDUTHRyX34Ncy6f6JMtuFhreo/p8FXdQ+iQ7VA3
	e2/UDA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s0bcj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 07:12:49 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a079256596so514565b3a.0
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 23:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796368367; x=1796973167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+8qx2tvuXOi9sxDCVe2TlT59Ev4iZ1kmAwSeSrxG9A=;
        b=U1vqfDCjyiw51Lurz7R53uq2hTyLi7CsidF7FHWEIc3TO5NVTdwzZKN+wTfRj/4Jzh
         4y1fhDmcYytp4Gni2TEIxxuHYUzaqrUmgyN/rhuoIqCf9t4F4GfiZuJcYSMsNHG4VZmX
         s+4N6+BzVolhraKFiwOjcSwIS6+9Lw5OoDtYwuRwVNT1Gq0grnhw50OxU6wiCYxf87m0
         feF0jRlnujdqbb8JvBygXaMbdkLMOmu6fDKKulXvWZ4JT9iuGJ3GVEirK4UXj39f/0uf
         dMk050AZB7wsi6UWoFQ724q6VKa76OIEDf9VqUjoyPrfBAi4glJuHPPJLNEhjHr6IADS
         WBUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796368367; x=1796973167;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T+8qx2tvuXOi9sxDCVe2TlT59Ev4iZ1kmAwSeSrxG9A=;
        b=Mo3klXcovTrnw0klbzKMpQfXErioozLeh31bNPmOsEroESe9QUaSgOMHUtYOMYZIiS
         LJEtui8vKmrh23kiFU7n9J2Y+m9yQIlU4Q6cQuE29KBOL5dIugpKgUuQB41jX5c6Flvq
         bfpTNGPqhgxr5vP9gVoz6EfKlDA1dsK2Lg6lDVwVSdxxi1p7tqdJr8huiHh/KNxHWMot
         0/7fBLozLlx9KQuoCo+X2h5s4KhupXFKxnpgLlrN/AgCAJ8LDP1xXE8dI8+ZLq/9gzRt
         XmgZ6W2SIB/Mms8FfCP44s513I4dkjiw9ffWUpz3wpDO7+e1sgTJ+gNr+cHV08HymLry
         y/hA==
X-Forwarded-Encrypted: i=1; AL+hErGoJgyErNsMCiiKaNCtb/07WpJV7vN3krqjHamny73Jm9+Amk3YL1MHhU/u9Ze+l6t4Gb6+nzA8hg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+1iUW0yDLAw5x4vclEbg19VBYq1yuKmeEYxIvMt/S2e3sduVo6
	aGI0LSmugKblH5+dUdq0HUSF6I5c/Pxt6ti1NPimEfy610rHzlaxypaie1dH1JZSvxmcixiHgM0
	aOSjP3+7uoTWTcvjhjr3C4nxdBJ82KmVDy1vwR2f4H7Zsc+EnVaav36PqaR4s1A==
X-Gm-Gg: AZFdTZeS2pMEuVGuKXZBrKjvxo8Sold6cVBXo6glUCI+RLi7PWFA3p5rOF6yUqGGPtj
	DgkX9/t7T3FO0slMB/MiZfaRHOMF1G1ajbu+v6IxQR9RuRFohjfVac8eyH38a+RBs3Vs5WqYVYj
	TUVmoVEQnhRik9+LPkY20SVb54iUrVIj/w2+2USvfzyKDiJRPrG7rLm/r03dNSqAMU9ZaKLStny
	JJOROWcR3wsef9WAxysA8YDOUgBGKLMLXrZi07S21SV/I8+ztAxg71VZ4HZJF3lA7mTjRTgawda
	4BVPs9S3vEMQOrHAz0aIyQg6ybVlh6FlXyLAtF4m+4xNksgnJN4veeNAcn0Tq4DjcisyCAtasTL
	XEDDaZDP/ZLGG6/IzVk4zBcAdcK50/4arg/8mkZEk/3TmHPaL9JmFPj//w+rIAjyzuh0qNjtH9F
	iKCvq5PUERt2HcHZV16b1nOeKILybzbbXrt9qqbOXAM3Q=
X-Received: by 2002:a05:6a00:13a4:b0:899:53a9:1ddb with SMTP id d2e1a72fcca58-8de2da1060bmr1165639b3a.34.1796368367278;
        Thu, 03 Dec 2026 23:12:47 -0800 (PST)
X-Received: by 2002:a05:6a00:13a4:b0:899:53a9:1ddb with SMTP id d2e1a72fcca58-8de2da1060bmr1165614b3a.34.1796368366735;
        Thu, 03 Dec 2026 23:12:46 -0800 (PST)
Received: from [10.133.33.37] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13397305sm911240b3a.44.2026.12.03.23.12.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 23:12:46 -0800 (PST)
Message-ID: <7558cfe3-a64a-4dd5-a88a-ae2794832b69@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 15:12:41 +0800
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
Subject: Re: [PATCH] cpufreq: s5pv210: Release clock references on policy exit
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, viresh.kumar@linaro.org,
        rafael@kernel.org
Cc: krzk@kernel.org, peter.griffin@linaro.org, alim.akhtar@samsung.com,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-samsung-soc@vger.kernel.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261203130650.836555-1-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261203130650.836555-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyOCBTYWx0ZWRfX4VbOnOFkWYsL
 vCOO5BJGhGgGNU/p0o/H1kJ356WdYfSFx+rcd95YR81u4rOcxew0HL8K5VLpqCgDaYDYQ1VHsCx
 HShe5ehbpM+zOHdx8Zp6VbeHPQdhnBODH0FtfC0+6cnMkNkqZX84eNQwFVsOTlLmoijMraJ+VP0
 vs2bhadrSvjJsgRMhHsvc00lJ9TXdE/roqP7wUjLZqjd39V/w0fubkTXjlPRAGSUx4MUofP1nVw
 f62FMxWABaVPMJp4TEdnLSNWf0DCFi91xAfj6G2H/PF9H0BspOVo4Dez0OS9Y/ZTgciv5/ARQHM
 yAxRxA2eQnMJ1bJ25RGV4EemSExyeqF184LV3IO8yO3D7hX3xqLbijMh/V26wtsKfdxg80RH6e2
 0QlFo7gIi1Ee5BDY2OnuujUosgqC4Hv2AK2QFM/qDQnZiixc0l1guR4sOhFpuak+eAlIjwtZVlD
 Yxj5SR0XPoADyJn14vQ==
X-Proofpoint-ORIG-GUID: wdDf5iysrJtuJyINAAqMmtHGvrdrtBPI
X-Proofpoint-GUID: wdDf5iysrJtuJyINAAqMmtHGvrdrtBPI
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b1267f1 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Nts9fmlweFFsmVlUg9MA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyOCBTYWx0ZWRfX/AvVq1yVOI6b
 Zc4msDVRQNC6B4TzeNAybVl7Qm/Cz7FpJhCADLWWh5ahfim9JPWogy/H7GzxM6JYtvznPDj0Q+e
 5o9xcb2TDk7SdpHvEZlZZJGHXmITbHo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040028

On 12/3/2026 9:06 PM, Tian Xuechen wrote:
> s5pv210_cpu_init() acquires references to armclk, sclk_dmc0 and
> hclk_msys, and releases them if initialization fails. If initialization
> succeeds but cpufreq_add_dev_interface() then fails, the core tears down

Small nit: cpufreq_add_dev_interface() is only one of the failure
points. If ->init() succeeds but a later step in cpufreq_policy_online()
fails, the core calls ->exit() to undo it.

> the policy. The driver has no .exit callback, so the clock references
> are left behind.
> 
> Add a policy exit callback to release the three clock references in
> reverse order when the core tears down the initialized policy.
> 
> Fixes: 83efc7432f88 ("ARM: S5PV210: Add support CPUFREQ")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>


> ---
> This standalone patch keeps the policy clock cleanup discussed in the
> earlier S5PV210/SPEAr series:
> https://lore.kernel.org/r/20261130082751.2183908-1-202300460064@mail.sdu.edu.cn
> 
> A coding assistant helped extract the clock cleanup from the earlier
> patch and draft the commit message.
> 
> Cross-compiled the S5PV210 cpufreq object with s5pv210_defconfig,
> Clang 21.1.8 and W=1.
> 
>   drivers/cpufreq/s5pv210-cpufreq.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/cpufreq/s5pv210-cpufreq.c b/drivers/cpufreq/s5pv210-cpufreq.c
> index 29b1c5d..9d00c36 100644
> --- a/drivers/cpufreq/s5pv210-cpufreq.c
> +++ b/drivers/cpufreq/s5pv210-cpufreq.c
> @@ -553,6 +553,13 @@ out_dmc0:
>   	return ret;
>   }
>   
> +static void s5pv210_cpu_exit(struct cpufreq_policy *policy)
> +{
> +	clk_put(dmc1_clk);
> +	clk_put(dmc0_clk);
> +	clk_put(policy->clk);
> +}
> +
>   static int s5pv210_cpufreq_reboot_notifier_event(struct notifier_block *this,
>   						 unsigned long event, void *ptr)
>   {
> @@ -579,6 +586,7 @@ static struct cpufreq_driver s5pv210_driver = {
>   	.target_index	= s5pv210_target,
>   	.get		= cpufreq_generic_get,
>   	.init		= s5pv210_cpu_init,
> +	.exit		= s5pv210_cpu_exit,
>   	.name		= "s5pv210",
>   	.suspend	= cpufreq_generic_suspend,
>   	.resume		= cpufreq_generic_suspend, /* We need to set SLEEP FREQ again */
> 
> base-commit: ad6e0770a9243e916ade0207931108e5a2d7f487


-- 
Thx and BRs,
Zhongqiu Han
