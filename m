Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185789;
	b=s/xMKYaIULVEtiJaNwH1SeLDhmzIKg2WVV/WETCQfYHcpx1/Neo4v5m9vqhEblL60tuL
	 Bkqg57GP39CUvB7hlrdctVOgJysxqeNaZCbHp5VPFvsr1RFPFL/1zHVkRp3q//7XBgNAd
	 EOvm2EJ42xZNrfOQot+tQzYSUsoTe5xpfllrqm2bjYozXXZp3wiTRgv0lo1dqiSX2OaXF
	 VRLCzphUhvsoj682CvjSDikArDPfDpqIiKsfPAHUpfk8KB42Wii4DpkGJ6eGGabPSTnl2
	 s1D9pjWj1iyZeK/S1pq5mw+Ksvf3oT8T/sPpVmuS2Ga4OLvezvZ4FtdAqYDsLewZdWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QTMGxHIMwrbE7SOAulefsOSDuo9Cz8RqAMp4WjEqfl8=;
	b=AdEVdfc+ScLRXzswTBIxXOdqx9vp89yJrEPWwialnMLPgMtrbytXF0Ew0WlmUqN6FHrr
	 jiGXuZtb04uoiuhTqXURNEHh73eMwLu9N9UI4DRSz0gtfUptbLw8MOaOos3TOzY5Mdd7T
	 6jldRxtNL7s0d0qPX3CuehKI9YgNM1F1ExzAm+ZxkfzZSAbeaYc/cXJEAguRrn6I8nhQi
	 fVZa/d7VE0u0+TRb4qQgbHbF0H2Y2B0OXnUedXFDVtDeZD8GJdouoBZY4Un9boXiFYF1V
	 95mSxOaWVpCRH2VK/bHZROYAubbI529paCe7zXmvnNUqSmExQaFPOU98jCuEi10eEow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XSbucVbS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rsb4XH11;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E0C606A31A
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 04:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E0C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XSbucVbS;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rsb4XH11
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u7Xg1858171
	for <linux-pm@vger.kernel.org>; Wed, 2 Dec 2026 04:29:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QTMGxHIMwrbE7SOAulefsOSDuo9Cz8RqAMp4WjEqfl8=; b=XSbucVbSuEJsEoxb
	THaR5enqd+9yOxMu1caelHfea1YlgXguNOkKHiolOSyCBG0CwnSJrk0xbUCj8/DE
	EtQ17Z0BPxJm/4cgpy2/dfuIsnh/kLHHzrNlHcTDPBVouGsdSAh91hpSdWuiSlFw
	Mhv5oT6cWElz4hduBAcyD8EHy8lCd1y6t3y1PM1IOzCeI3gLR8TUNGK40IVU+qqH
	YIgWoWwwtAeocrtDPpftLjERHlYJlDz86k7YaFkOsWzdbvRabpX6bveweP06pY9G
	OVMhP+aWVocNoCbb4Bcz8HNAJGAWTDkbCxNasNG8xUTw9DREY1y/Wlkt2se8D9JC
	maYNvA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9hena-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 04:29:47 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so5393134a91.1
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 20:29:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796185787; x=1796790587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QTMGxHIMwrbE7SOAulefsOSDuo9Cz8RqAMp4WjEqfl8=;
        b=Rsb4XH11bpRaWpfHROoJ1lx2hr2tYwgyCJd0u50VLZ2bTwzC1n5rbkK4S807v/zKs7
         x0QY+HdmdGJX/CEbBXeOOuzGS2c+JnFod7o7QzskvzBqYtZgtxValwty3a+Bt6ymyVvU
         qyfHeKzqXlgQ+bh4oweZRvM3HpwrraGZKHoC+8p3DkWpBm4q18e7ZaAFnscf2IcR26MV
         q92bCX8eoL58U97J2qKIuCrHxgB0IiSf/iNHVDiZeYNBsYkdnlpLy3ArmNksqVsRmZ07
         RFH94waf9QO1tPqE7xaQltODUkTNMFNQUATL0mSiGb+5Uj7jzgUxRY99xwPSvEQrxwsw
         4LYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185787; x=1796790587;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QTMGxHIMwrbE7SOAulefsOSDuo9Cz8RqAMp4WjEqfl8=;
        b=CRlscdSsOMrExXVI6YHC4Bs5Lmq/6pVg37nr3BVPTtR1QNE9cB/478QiP0i6/zVg6i
         VyHGcyly4BP4LbmyP3ru03z018K+pw5igszUrEtzmPu8/Ve7H6ZEDkRylWKBzFLS1jhC
         16/Q5lvCFUwm7vD/atQB/JZdG4mBnjpnVqxo76ulfga9Vnhez/x2bY4OiUis123t3NG8
         f7suZXigDsMI1Oy9KCZUJrGaw8drUcJo+4VXkj+I+UC+y2kRWq9mlVhA1zqIwIBoJiuH
         R/V3x5tn00K2OWzVIoKkt5JThnhCKZInMRmrAYb2cC+6lW044zp2W2CW/NNIGe75op/O
         s16A==
X-Gm-Message-State: APuU4Z984Z17/tIbflGebyL4LAnXxn4dj28xajWbL+ExLvahp2aBZ8r7
	gf9Oe6+MHBh2/mhHrJIyjaEbHrk6uOHJh9Ul5Kl7S73wCWr1+/Namte+9Ucuz6HPNotEyl0C9EO
	wql/QiG8uqBNTna2KpUCHW94IkVN138zgHoNCkaibKbD5dL4/Vnt88qHSc3ZDFQ==
X-Gm-Gg: AZFdTZcirenP0T6I0yhXTfyuL6p3su4g27ILGZPhohcUuCgihxl/XM/9xtakuY90y4Y
	xyCDAc7FlCoN4jbmxvTKUdzZZYrBNw1DvePm7uwBXdmLI0TopvPZ0E6Rg8lBHKgMB84cNUg8PY+
	w6ilvGN7qGO5hmbQOXTjw1+SNC/hB+HSPKRdTV6ZLrNY4StDGpwkCx4Pbf4SshUirzFmiJTDcGq
	aV8bOU92+2nUuiYc3yJd8CHShPZSMDCTBQdXmB5dq5bj/pgAF1CdeVfqpgj0X88fRixhdGELrNk
	V7NnkRhjPS7Sa3Q4R07bgxubQ06ASHHduNV0ZdV274FLRk7t7Gb8k1R+JgVCTdEBWHhIB+2/yDB
	zeNKt4k7fVMnU9KCgtz+ZFPo6g0MYLh5tc/S9yz8Iai6Sk02EdpBlZ6UMvpo06QkOobvcOg11kZ
	cni6Xb1eKYHHbfNC4BwUWjNAaFSMQlc24QMhC9BNu16wI=
X-Received: by 2002:a17:90b:52:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3b4f457a24amr26555702a91.9.1796185787260;
        Tue, 01 Dec 2026 20:29:47 -0800 (PST)
X-Received: by 2002:a17:90b:52:b0:3b4:f457:9e5d with SMTP id 98e67ed59e1d1-3b4f457a24amr26555669a91.9.1796185786722;
        Tue, 01 Dec 2026 20:29:46 -0800 (PST)
Received: from [10.133.33.245] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b420e1307csm59683803a91.7.2026.12.01.20.29.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:29:46 -0800 (PST)
Message-ID: <d547d712-4c74-4748-910c-cee20699040d@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:29:41 +0800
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
Subject: Re: [PATCH] cpufreq: powernv: Free the P-state reverse map on init
 failure and exit
To: Haoxiang Li <haoxiang_li2024@163.com>, rafael@kernel.org,
        viresh.kumar@linaro.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, ego@linux.vnet.ibm.com
Cc: linux-pm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261201160733.3570549-1-haoxiang_li2024@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261201160733.3570549-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0f9ebb cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=Byx-y9mGAAAA:8 a=u4qEaS1aASXs1O_aDccA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxNyBTYWx0ZWRfX2aN2OuSewytn
 QTzoOqE0/IiUNPvnJOUyJa0J7FA0J/C+aNZSS49+ATy088Q/PpSYFySMOytmYaVBwsu6lCZOa3M
 FZu54oe6fOOC9zO45KwC8wOfA+2PURI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxNyBTYWx0ZWRfXw+qojtDsQnh4
 uFf+znU6nLi2DDxsvBZZU7FX8j7OyNJ4TdpcCGMtVUX7rjPChKiYWhWpElcwyJqOeUG11fXGDJa
 6Igq6jzhIGxgPG03H+KdnRaUcDC6u7MmTqcGPCeB7dqbnC7x+ESsUzVrY/XqVeM4Qcd3HlH80Bm
 mCALY7vXbBE/v4klPkBJZ0ANPYh3PDAXNoJHa6J5WJyJpK3OdSi0nVCo6pDia56Ce1TPOV6NSE1
 psifKagBIDnF9w48Nri9AYb6C2GGJ+mfRL6BeyqwXPJ2kNwCObe1XBXPlvVc0Q2v1hZ9eq493MI
 7tT15GXLvOCgS81Xpoes3VB1YzK950KmHqK1UPK0FyAwxOb/UbJxoZRDQzQfl4eydGJNjzU1LSO
 CAUg481VpqVxNjYZ/eVfiK2OR4FFEchng6QBT3eqE3+a0k6UIZG+MCs8eJq6WWekQL4sHoAFAzn
 v0YGfoIlJb+YuiaK6dA==
X-Proofpoint-ORIG-GUID: blgHlplx_Mc3GTlLkfQCy3eR-ov72Wgq
X-Proofpoint-GUID: blgHlplx_Mc3GTlLkfQCy3eR-ov72Wgq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020017

On 12/2/2026 12:07 AM, Haoxiang Li wrote:
> init_powernv_pstates() allocates hash entries to build the P-state
> reverse map. These entries are leaked if allocation fails partway
> through initialization, if subsequent chip initialization or cpufreq
> driver registration fails, or when the module is unloaded.
> 
> Add a helper to free the reverse map and call it on all relevant
> initialization failure paths and during module exit.
> 
> Fixes: 332f0a01f0dd ("powernv-cpufreq: Fix pstate_to_idx() to handle non-continguous pstates")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>


The leak fix itself looks correct to me.

This is a pre-existing UAF: work_fn(powernv_cpufreq_work_fn()) sends
throttle_check() via an async IPI (wait=0), which can run after
clean_chip_info() frees chips[]. d0a72efac89d added cancel_work_sync(),
but that does not wait for the IPI, so the fix is incomplete.

It seems that this patch slightly widens it: a late IPI that races with
free_pstate_revmap() can now also touch a freed revmap entry. It might
make sense to fix the IPI issue first (maybe using wait=1, though that
needs to be checked) and put it before this patch.

Please consider if we can fix it first (maybe using wait=1, need to
check) as patch 1/2 with this patch as 2/2.


> ---
>   drivers/cpufreq/powernv-cpufreq.c | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/cpufreq/powernv-cpufreq.c b/drivers/cpufreq/powernv-cpufreq.c
> index 9dee341b407e..b32cccd27b5c 100644
> --- a/drivers/cpufreq/powernv-cpufreq.c
> +++ b/drivers/cpufreq/powernv-cpufreq.c
> @@ -1108,6 +1108,18 @@ static inline void unregister_all_notifiers(void)
>   	unregister_reboot_notifier(&powernv_cpufreq_reboot_nb);
>   }
>   
> +static void free_pstate_revmap(void)
> +{
> +	struct pstate_idx_revmap_data *entry;
> +	struct hlist_node *tmp;
> +	unsigned int bucket;
> +
> +	hash_for_each_safe(pstate_revmap, bucket, tmp, entry, hentry) {
> +		hash_del(&entry->hentry);
> +		kfree(entry);
> +	}
> +}
> +
>   static int __init powernv_cpufreq_init(void)
>   {
>   	int rc = 0;
> @@ -1142,6 +1154,7 @@ static int __init powernv_cpufreq_init(void)
>   cleanup:
>   	clean_chip_info();
>   out:
> +	free_pstate_revmap();
>   	pr_info("Platform driver disabled. System does not support PState control\n");
>   	return rc;
>   }
> @@ -1152,6 +1165,7 @@ static void __exit powernv_cpufreq_exit(void)
>   	cpufreq_unregister_driver(&powernv_cpufreq_driver);
>   	unregister_all_notifiers();
>   	clean_chip_info();
> +	free_pstate_revmap();
>   }
>   module_exit(powernv_cpufreq_exit);
>   


-- 
Thx and BRs,
Zhongqiu Han
