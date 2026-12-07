Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612821;
	b=1Mj3kxYK19tKD591NzRqRrHx5xu5mbvBqWxtZFYjYnSdG2KZ0h+SWEw/fDEOE3YemWHx
	 AJtnqCxLBb8KNNCabpQFuigA/VJ3dGjFn6ofNQdEsq7T1Q5aM6PUQ1Foz6/21Ohc2Jcg5
	 UitU2oV1CSJG9m0ejOyaqDJJZJS5QhOCYxVOEaALliwaHXx4Wubp6UBGpmbTJpBDvsuZu
	 CeQSE+817GntEGZf2Nd6AvtQkFvx00FSADaieaTumX0+k/wqjt10YMjNwRXzIROBC363L
	 Ymc99uobDBDaPGBm/lG1dwbGmQQM0pVlqalbN2iHz6OocbXhdRNPah9AXGGOs5mlb6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612821;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SCSFEpvV1CS+FIZeLNX4mjtkm2GaF/BpEQ4nVF4z3WA=;
	b=vHWK3SoA185kRM18PtREePwil7062whF3zfuBYupXrC5kIj31/G/kE7AJDwNYwSHnTNN
	 aWJvSuoPezf6noX5zyzSLIQdLMAmSJJ934gHmgTrlzAVgB2Y/xgRg5D7b1JaQ8Y0SJp88
	 VryLDsB0NXoSwvmBtPJRBGgZQeOGwW1J1AsRgg3LT0fMlwagj8nVhP/W5Doa5sgZcWOp+
	 U19cT0ZenPYfuLZ8pCtwtt3oOs1lMycfbe24Gf4K4Jxqu2iKioDcomOzAuGUdZiryu6Rt
	 tLijLAtDIKWH+jtRvmmX4Voqrqq0HUmbnxOlVfXQ3M51yikkd40oLS31uk/OMAm5HEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fiyOBzY7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DdsCRDVR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBFE606A322
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 03:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EBFE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fiyOBzY7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DdsCRDVR
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B706vM01441908
	for <linux-pm@vger.kernel.org>; Mon, 7 Dec 2026 03:06:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SCSFEpvV1CS+FIZeLNX4mjtkm2GaF/BpEQ4nVF4z3WA=; b=fiyOBzY7kPHamPay
	lIQ6VN94vujkdApuFEFc6/XbXN57R0sTJ6NTk8k9KMDqOxTuYgZQTV23I36wQR9N
	30Iuf+kr/ucWrMbNPkyKtearMLLEppzl9V+VOQMEeXN10Qp5W3bzbgIBhgpjCbwv
	40ObKrkF9TVdHNkcOKBChoIpOmFT2TM1PJ6k9GiKmRoo6unZfMJR6ylntihSiHL/
	MZKaha2n0T9X+3qRNkYTgmsCZKiapt3tHubFs9T+ArKfuFBXVHGY6jeruam0qX1G
	HZ71o7XLeP9/EhR8qF0YP5nbspajvAlkGOf2XHfYBpvI0qcd0lEow3cuJ1L/L94+
	M7bwrQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs5978-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 03:06:59 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso2463220a91.2
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 19:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796612819; x=1797217619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SCSFEpvV1CS+FIZeLNX4mjtkm2GaF/BpEQ4nVF4z3WA=;
        b=DdsCRDVR8Q/hH1sZbr1P8Uul/cH13qfdbZUo+qdGyy2zkkP+ND2sPhiCIAJmpGthzH
         cNmfE78S7FUEocOvmDAqnrmRtcUEPDlNAsF5mKYhtN6xLRqvPTF13AfHyL3SUwvnXKOd
         XQMGZHpb9S50KPH5lIfvsht9NzRaQ18ANvr1zEUtfuTTMQXEKmdYr/fmmpV7Ag3MBUQF
         bRNfj8CbdmhdfiwCJoGCpKOSo60JMTdL4UPIJiMzeq5nJDBSC+Yhi9gEbiJg4PaFLkKn
         GDzL2FJfURRZCLkQ2wCjuMt0Cb1o4HADgIqpsWqhl3/UhlvDL86AZSi2Lgqa+QVxzNr7
         7MDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612819; x=1797217619;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SCSFEpvV1CS+FIZeLNX4mjtkm2GaF/BpEQ4nVF4z3WA=;
        b=PmIG74amI8lfZJEn8An+VS4QpbXSOWw/TMeAYtH71OfcKwmOKFbCl6omsCu4HIP/aR
         WrYhKiL9rynQAzKe1CWtFXfNh7FO6PIj1+uP2kW0mDSqW8zt5gdxhfW4PRUCdpE2VbWy
         Ft0+rYoWjYSmU+BgoG41lPtpPSU1RlJwhTjVu9f+eWp0EmP64bKqjQsSeuGg97BJJGpi
         1m/6FNoLIhcJdkt1O3wm9yIb8fOrpJQ2cm2SERR4AtyzKClyYBXFBDyAGElzSR2kOl+t
         9VixsB5zDa7vLloPB6P03rholWjpdOzLkKDCCXSByxs9Lg2gixqwBPP4mCYr/L6FzZfH
         txHQ==
X-Gm-Message-State: AB4q+uEa7+0nMy8crYy8jmtwuRYJEvJ+T2smZBzNZvsuFipinjOz4Zhq
	M/qZ++qkEkB3CeNkrdRVzyRnNH9OnKKy6f075eNo+KUVtM8HwHsNPjpL6AlsbHU8CUIIoIJl74S
	JBFtnzTUdHd1j6S2h+P/AuUctXNfle8HZn4NuZripwMsQSCRIoW19GZ/e58o7zw==
X-Gm-Gg: AZFdTZdQLOI+MvBzU250im/Z99hHx/QtuBICxWZ2bhldGScB8jo1UJLKoHGkpuUjr9+
	Ff5j0HrggZmx0AArr3MOyAQ97GX8uMa9rm6BMsy+hPaqTr67VZz0QgvwnAVt0vxuidnygLXRp+9
	8ihM0wGriP3gpPamjURmMQb59Mob4Iev7Z17t2hZIcxSsosUB0XAQIwwkIfo+dsIj28NxdRhq1M
	5W5REBhnM9iynoOpZdgOtOlM3+APvWT1OgRHPdINsFTy7aJA/HVL5/4PdCFnxosC+EwV4W8f7Df
	MGk1ZnjKydqJeO5XrseulhSVVjCwl+HBBWMD3VQuOyMeSw+y/TocrA+z0zOtlCSYwSBBcWuCgT/
	OjZg2lZ62GYdpdM7WpenPgLOrB3gR2Epn16qq/+ICe2+R1EyZ2HgBJclZ9ti5UO+SqG5NgdmqlQ
	MMN7mvHiWOIEUybynmwBGBoMz0n3MZXQ4CUlHEbQkiMTI=
X-Received: by 2002:a17:90a:d2cf:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b5e0692d36mr8527558a91.18.1796612818884;
        Sun, 06 Dec 2026 19:06:58 -0800 (PST)
X-Received: by 2002:a17:90a:d2cf:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b5e0692d36mr8527536a91.18.1796612818401;
        Sun, 06 Dec 2026 19:06:58 -0800 (PST)
Received: from [10.133.33.84] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm19986101a91.5.2026.12.06.19.06.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 19:06:57 -0800 (PST)
Message-ID: <7ee41185-c176-46b1-a510-daed1aa699de@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:06:53 +0800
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
Subject: Re: [PATCH v3 0/2] cpufreq: powernv: Fix cleanup of driver data
To: Haoxiang Li <haoxiang_li2024@163.com>, rafael@kernel.org,
        viresh.kumar@linaro.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, ego@linux.vnet.ibm.com
Cc: linux-pm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261205152653.2722808-1-haoxiang_li2024@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261205152653.2722808-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNiBTYWx0ZWRfXxtTJNut3Od6f
 HuGUxfOJR/KDvsLxEoXKfErsvS+bm6YGeEb/owIfsbvjhssnIrVxyugMhZRPfeNZz/Y+fNVhAM9
 uUyZJ6xos3lu1mJFZtkO0fSfrGIATZhwUtTJ+9dmvNDGXNuk3fqYj6Me0Dfpj5vvbcaN1CnrXum
 p4BcBa9NdDjGVg1hblXfXmMPot5Q0m9NwgugpTYo84BhMka3f8DpZg0YsG+wfg/8bI4O+rBR0JJ
 gEa6BLRc0LG3miDERFIgtFftdyX4Q2Zx/b9z6pQqp885Xb7vVZdIPyacpNBtrrCFXBD5Uskug+4
 B7ZyRdlq0oZSSOuhTGBvnaoWGMs2r8bweNPtP/tQICeJfI/nMH8NrjVZRtdnxAttR2at2WrtlZR
 12o1YLeoatBN+FuYH1/uR8eHLW5yG/G/6bEIEVF1sFPrJgSdbSJMyrcKiZfpQM7ZmbmIK4ZbJ7G
 jSdoouQMV0Fd+YFrUCQ==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b1622d3 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=Byx-y9mGAAAA:8 a=fULi-HVcTN13A42h6VYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNiBTYWx0ZWRfX/Ye3DqAPYaiQ
 tAZktt7Vg028TVQaRD8nLbpZHvH3M0KGEWdYL6kAPb2WamgDDoIvGTLAtNG+xTxMDJAODWBx46C
 JawZf3lW0A41uJy1pS5u17FRJlK+T+s=
X-Proofpoint-ORIG-GUID: 4AiwDQl46WrcoEZ45bMGBI9qYjFYdHpw
X-Proofpoint-GUID: 4AiwDQl46WrcoEZ45bMGBI9qYjFYdHpw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070006

On 12/5/2026 11:26 PM, Haoxiang Li wrote:
> This series fixes resource cleanup on initialization failure and
> module unload in the PowerNV CPU frequency driver.
> 
> Patch 1 waits for the frequency limit check on the other CPU to
> finish before the driver frees the chip data.
> Patch 2 frees the frequency lookup table on initialization failure
> and module unload.
> 
> Changes in v3:
> - Add details to commit message. Thanks, Zhongqiu!
> 
   - Link to v2: 
https://lore.kernel.org/all/20261203153943.1001030-1-haoxiang_li2024@163.com/

> Changes in v2:
> - Add patch 1 before the original cleanup, as suggested by Zhongqiu.
>    Thanks, Zhongqiu!
   - Link to v1: 
https://lore.kernel.org/all/20261201160733.3570549-1-haoxiang_li2024@163.com/
> 
> Compile testing passed.
> 
> Haoxiang Li (2):
>    cpufreq: powernv: Fix use-after-free in throttle check
>    cpufreq: powernv: Free the P-state reverse map on init failure and
>      exit
> 
>   drivers/cpufreq/powernv-cpufreq.c | 16 +++++++++++++++-
>   1 file changed, 15 insertions(+), 1 deletion(-)
> 
> 
> base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5


-- 
Thx and BRs,
Zhongqiu Han
