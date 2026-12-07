Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612400;
	b=16aHhxHKXhTwCvpqUiQc2d9eUXIjwj4PmQH/dKegmruzRSPtHmw65ihG9jX4QYcKLh0k
	 CiBxPmAb8MuEe31goQ9uD6730OkSJubNHu59SE+5u4XaH1hw9WIjqffF/isjXoHz71UjM
	 f6EDCTTch1azcvIuahG7jzdgR8Z+URBh1Of0jwb1mocN/PkXjEF/v0pyAskKRjJYdNN7W
	 bfpKHJ3BPyKURnhzkxXM2pCJ1xiwYaiVWTO4ofEEf+xuBaPP18rBzGTPtFrQcNhahdKOy
	 KXXjg+ED9YwoWzaSg62C5mF4K8Ardt5qvVRYGjIvyJYfeNahWfFSrjgyKIz0aL2n3qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612400;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rkg0r0Ic/wRW0dLDmv6b72nmDq0YEcA28zVsxYa8358=;
	b=EqOitL0Ll1aU+SVWyCcoQeVzQ5CUltDc3fosBv41VY4+s5HtD8EEqwnLAsn+dA80eYXz
	 1jAsJ4FxAC3bpwtTIJ+69mtLJtOPw6oduFobgLSI/a0KjN75xjDV2CX2sWXfwoedwpbdb
	 sazjrDX4hZpxE75qxUbdcKFnJDGvPp6U0jjpOIxoHesWz220X5kzHwTWXp2NreGWwonrW
	 Tpzmh7Cb27jGZHwBb7UrXtVU0lOr/fHdaevN07/Xe/5ed/SsMqpRbZHgB1XCoSuFPsSCt
	 O9BaXc7fdMO54JRu6RAWo8BqUuYyVI1/FXfIIaqmqbSBXb2n+uAJHOWfqhpdcMalx/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Sm/JpKsO";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Sj/JU+hY";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAA0606A326
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 02:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EAA0606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sm/JpKsO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sj/JU+hY
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B708okA2884419
	for <linux-pm@vger.kernel.org>; Mon, 7 Dec 2026 02:59:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rkg0r0Ic/wRW0dLDmv6b72nmDq0YEcA28zVsxYa8358=; b=Sm/JpKsOqq2fbxmi
	E1xMkbHlBOmkqdozlGvsynhTijEoF6jQVfRL7MricOYOh3HYXcfPItVuTmlQXoF2
	5ADroHT0a3PGCNfdXOBkcrcJEzIKMZXOnAHRz2+LqdBEe/atQJJ4KBrDaSobCVW6
	7ESJJXBE2enecFiQHoTaX/bBp6eNSG4YTiPGbcLJGEDTADqvqHdwPk8eVyhdfdBU
	tuvXeKWukI1+puu68v97OKmb0bEBfJGoCKj6tOQBuUGhj01ZDYkji5oPVexslhl/
	cWhGB02Wxt7gItTvDFhWYD9xSf+lQ8CCRDNgPAl/w65eKGI+BnAYF951Nr9qDSpB
	CeR/bQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh587q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 02:59:59 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e263eb939aso261530b3a.0
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 18:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796612398; x=1797217198; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rkg0r0Ic/wRW0dLDmv6b72nmDq0YEcA28zVsxYa8358=;
        b=Sj/JU+hYQjEGL5bR0uUVxgM++36M9ZhlXGkUS5sdhz0/VTVmfIiNUKzWFrx3sELhZF
         F7E6KPfE8o4WZRKxRKs6YH5MX8vY0BgZS8/uLG6WUpgne6+lDe7KmIC+QKKJbEUUeccV
         jmQCOB43ByAUQGMAEgjw2TgeZl5vUYFh2qY2sxl9hnxUlIBuqCpL87QEvW142WQ/x136
         FAJtGhTT3KOwQs1nRQb1hhyWvRsEkl+C7IO42ge8qCZQMU7VSngDTk9UdwAWZcQlySBT
         mRJcdCixeVs7pL1iofEFEg8/0fGo9S5X9/ePtYWC7F3pmU2opaf6BjOwRDGEzN28pAMI
         ErTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612398; x=1797217198;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rkg0r0Ic/wRW0dLDmv6b72nmDq0YEcA28zVsxYa8358=;
        b=f/RD7GCektaO5/ItTWTDWPdWD9Ok9VzQisr7PxI7qpOpRca4gZ3ojh4wy7ABqIipgu
         idXxCOozV9avOsY3A+LFjSBKIFX2m8/qldaGL5J6zW+pOxbffq2Ye9uZGDpIWhZzE936
         UQKanMv55JVXcOZCLeHDIo9b8KN/vwj+vqPD8ws53oJXsikiTk+iynIlh4ZovvjCOou/
         dvVSfS/MtLIbHmh60Eo/KaVXZVShs3kr4JnVi3cqLeNJN/nncN/8Bo633e4AWFyo/Zoc
         QEQ+WQAdJylF/vXX0RZ7wwlgvSbc4Z7cZOMd9BZ+EGxOI3Y6AnMwWjTN6GyYDDAtE8qR
         Z6Gg==
X-Gm-Message-State: APuU4Z84G1+Ip+/UyPxvIpl4WP+vWf87I7m9ebtpSuhpViEk0hJq5vMR
	rfc6RMqj4ahgFs0ZuQ2Xv52iNzbHsFGOpH8vC8OPYMOwbLc4zuOV0IrI8E5taIMlfgokx1iWXB3
	XVragYLhMH3uhBXKHIwBVbCXmUHe06E34FkQoWk+rrfBi7HAd9g8/PHn9sJKxew==
X-Gm-Gg: AZFdTZdnDo5RZh7u24bDtf9+s7vacFB2Q6DCtaGXSuDO8wVkSPxq3KZnMD/dz8gEZrT
	1vFyCvuI8qQ4oTaz8gUEiUluDEBG08F8QZAFj3Z7TMSeVyjUQXMsLRZ9JbEYDHweH+CSc2+cLbl
	HkPRN3W/bJgPQaZ/yJl56BFIDASoDTBhAm2gUM2ywVB9CrU34/GwgZ40YsM2R+NuhSjKzap0Hz3
	xlXhWP2osC3W2/U7KJu/oOwNpTxQ8BtheHokzhL8Dda9rNDbamj9oCxVaXBuBjZo1hozOvavHS6
	0okzKIac4YCLaC1xaWTmpiq8EM7IfGy9x8ub+V6Yh7OsO1+MJoV0H/2fvEPvUu8+9+Cc3aQ3IEX
	sJxrcsUI1SEhmDlPdytYlO0FjVMEToO975Zjk8WWHZ2x2wXf1EDLCWq04tZq/lOSnM6fuoHQtqa
	LciQKOQFiN6hGLzWeVhq0d49hHrgyRlJza21KN4qGcpw0=
X-Received: by 2002:a05:6a00:92a6:b0:878:34d7:6a24 with SMTP id d2e1a72fcca58-8de2dd04a1cmr8588818b3a.38.1796612398435;
        Sun, 06 Dec 2026 18:59:58 -0800 (PST)
X-Received: by 2002:a05:6a00:92a6:b0:878:34d7:6a24 with SMTP id d2e1a72fcca58-8de2dd04a1cmr8588794b3a.38.1796612397919;
        Sun, 06 Dec 2026 18:59:57 -0800 (PST)
Received: from [10.133.33.84] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e227c88afdsm465226b3a.32.2026.12.06.18.59.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 18:59:57 -0800 (PST)
Message-ID: <2cc2cd54-99f3-49d9-bed7-3be37988f937@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:59:53 +0800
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
Subject: Re: [PATCH v3 2/2] cpufreq: powernv: Free the P-state reverse map on
 init failure and exit
To: Haoxiang Li <haoxiang_li2024@163.com>, rafael@kernel.org,
        viresh.kumar@linaro.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, ego@linux.vnet.ibm.com
Cc: linux-pm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261205152653.2722808-1-haoxiang_li2024@163.com>
 <20261205152653.2722808-3-haoxiang_li2024@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261205152653.2722808-3-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNiBTYWx0ZWRfX0jseTksoou/w
 fakbelZoe1kNCfi3OHoHkzVGpEH+xThpOYV5Gw7GO72NwP9MBjjw6q3FiXtO28yhLfL+/JzSpZM
 HL5KSl3EV48MjwNY03UO5IFToRMDETwqu8Be796MKbbkRk5iFk9KrNv1vgJcNVpfU6Xh3LYGiMr
 Dw8oqcdhN6X6tVs63+TUPhtKnkAbYebhnViGUg1seRvj1IVys7eOPYxseJ9yoFwQUVfvLBNZLfC
 bE1I20l00MJxmDJWn305M7inBgnJ1eLFISjec7Zkfr6s3oCa0T1/M+0iGPmYwlOELcGR/5oOeuz
 9pfuODVrA1VbsiTFZf6U1odkrn/ZpaHA98aOk3rst9Of/Gk/CnXL8jviT1y1GNUqTeye9bX7t5r
 foiJdb/awkxcu5BfY1m52ikQNpCofmsPbpBURLH6vSLpTDOeeRA7PULsjYb1TFLK1i0FxjQnm5Y
 wbr7WqQSnrvh0CSUFKw==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b16212f cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=u4qEaS1aASXs1O_aDccA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: YhiEiJk9nQahSi7eZCF73G9x5WoYEH_x
X-Proofpoint-GUID: YhiEiJk9nQahSi7eZCF73G9x5WoYEH_x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNiBTYWx0ZWRfXz1M65Dzp9Agk
 8sWtUyONiFJ/B8hYuOIXmlynTabuzaDdgDSvHQOxo1nWzim1IEhOfGd1V1YjsV1B6+rGn8PXPqd
 nIqpoRliGOtfOubrUaKucoyMSDZUmmw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070006

On 12/5/2026 11:26 PM, Haoxiang Li wrote:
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

This patch is unchanged from v2, so my Reviewed-by still applies. For
future revisions/patch, please keep the tags already given on patches 
that have not changed. Re-adding it here:

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>


> ---
>   drivers/cpufreq/powernv-cpufreq.c | 14 ++++++++++++++
>   1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/cpufreq/powernv-cpufreq.c b/drivers/cpufreq/powernv-cpufreq.c
> index 42ff23e14095..7015beec3f9d 100644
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
