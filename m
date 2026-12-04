Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357763;
	b=KsBXW9A2oVlgkhskADFLtZUSmiHg9PwznLuMZE6wIo/LJHtL9QHotyInVngwFnRq8wsq
	 3on0dXWO9h3mHokpyNThxdWzp/QtnzC/fJ40R9zlHvTteTaANvq+LTVyUTKf6bd0FKZyr
	 xiYsxYZ90TOglnTVzP378fx8/3UYEPLaLtCTmWdGH9aYK9USCDOeNSqm6UEv+WRNU9lbJ
	 32lZ1m6hbp56ymgBArn39luDg6X/w2BG4/4nhKw+xWPYQ7NFYdE4yvx/mpaUMnIz+v0/7
	 kx5xzk2qOloqgLKCweBY6Z84phawdKcGZDJCg/ImB758k61N9Kgo2IuMUtGR6A49nJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357763;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1zIbO8LpM+9hLSQ6AqqFfnJtQs6FM+9umy6tu+SDCH4=;
	b=Z4QGwx2yVkouL341P5RBRV8TeX0s7m/EqH0SuuaKPmZm4NyoMVCGYpUOPoNbgg4OjosC
	 sGR0j/auWRryT8ysj7jLYbSXJAW4ZjI1795PInBeHAuVb4pNe7zQU1zcrjV1inILCm214
	 do19LW/v9V+s/getiFLKdE2R0UfS/qfCp6pADJiScfBR5nPO/TQjTUPnVh1EzqBQgOItc
	 px6HO931ykiLIPVFjDyYe2K1o2nfDtS7N8HY9c9R+nfX9KWzNCuKAfbNxTiVkNKjD4eJ0
	 qUs7tIKlJjf98ClgUjt+lI6UZFtudCJB7oBNcE+qY7GGfGbknfoanvt+0JPpbnCKVqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RBLlBYmP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VPY0MAru;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7A2606A336
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 04:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F7A2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RBLlBYmP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VPY0MAru
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B40kHhP950604
	for <linux-pm@vger.kernel.org>; Fri, 4 Dec 2026 04:16:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1zIbO8LpM+9hLSQ6AqqFfnJtQs6FM+9umy6tu+SDCH4=; b=RBLlBYmPxotYJalv
	wxLm3DQi0PgMUakuVMK9m2RbU+T05RouB1AJa03ffbl+48RoiByvusxKSnMCMsOt
	ogxEwiEkcUeTEDCeLNy8BHWma0ep9ZtZefu9qB7i4eSe7qxXNVfzHA8QGOF3Q0Xz
	RRop4zE5g3ogGuPcD8IT7d1ngV+IdPfCCO0kQZDPYaqU2tvk0us2n0opaA4quw3k
	MZXlK1GRe+Pl6GwbNdFyNanHB/vn2F7vqk0I9Tv2kv8mNYZwKLiNFCb4fJOoTDml
	ls+IImdC20hmgN6QI5cc176eKz538HoX3oEp/8xopuP8CzP75zE1g7xSlWpVbbgT
	ID8JBg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg229fyv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 04:16:02 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso472691a91.2
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 20:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796357761; x=1796962561; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1zIbO8LpM+9hLSQ6AqqFfnJtQs6FM+9umy6tu+SDCH4=;
        b=VPY0MArunjFJtDv/q9qmjjmGZ3kbclcL9Y43SeybL7mTE3iT4FE5PV4kI+BdkaoDOD
         n3Iv4UKTj/nB17oiARmUB3UyN6KbMwBzDoqwkxSmY6G71GgmmgvKKfBJzGtzdzNt2zvB
         DSyOu3Swb8HwlHZIUkR58OYjELczyEbrVkkaA84UoaIRdkIrKEWJsr/X6dlzbKbvtszD
         +0f980szre6ElPFLROLBVVD+zhGxARqecqe2kfCXp/GUQZ6NOpCroqKcOp/L+h9c5CK7
         xkD6I0LkwPOAre0Np9G4AzKFGNQ1SWhDYsAbKaki7N7egogshyOc9qwHDPAUIy1pAZsQ
         3Ikw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796357761; x=1796962561;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1zIbO8LpM+9hLSQ6AqqFfnJtQs6FM+9umy6tu+SDCH4=;
        b=I3rhVJafPj3iEfBzw8vWv0SXV78LzKxFDNsc2CXvLwpPZ1XUK4G7G8tqP4W8E4pDIH
         dZum/Xvcxf/zHmJa2LUWd9vPSqMXu5gA7uMe4nM/Ql6z/sjjau2WzkEBxtXCsozgryH9
         07fAuuBDOIou44Hn0Uu1iS6muBiBbVoTOs0VBDjXUZmIRTIJpFkh92DTXce2TdDKCqL5
         xhp+UcCeLLKj7wRLR+jHrMiV0SAZjg1Q2D+cpQxcK3mV2cCmjzv675llEkaByZ7C6eUp
         uaoFxk/vzKqtqVqhQY/4yvYV3OPeEUqiXIecMmSl4hKdE/NQtbmYEFapSDdQSDiriVCj
         iYww==
X-Gm-Message-State: APuU4Z/9TY75ePJZN5ZxMSKvMAuzvucus9FBIRbiXjtTEt5FOdrRDf9U
	Qn+5jwzi6d+zSNTG/MRhWbVLfUZoMiOihhkRbn9SIOxQvmWHpZT8/e6hPSA5T1VuICHH9Zorkcp
	lxLGltTu0umdFBqIxFQ6tlFUjmDf7ZyiMiYvV7Xkgjjef6QPhE5aq7A7iD2xadg==
X-Gm-Gg: AZFdTZcOXoOkPqe687ZDsj6TwAR1h4/+BLmLs7AGxywfGopjPvp6IiNmCEoWZ9YJLvh
	EWYu8EjwwvU5hw+BrSbY/9tRpog7PDYJ8TR0OwGGxe6nF2cEMG1G2CmK0ReNRDxpB0FETQJcObB
	k2pnHRxfpIDlpM7QB1posbvaxs6+npJiY9bEDC6t8VQ9en2M5JI1emWf57gQEjTKKccPtOTtCw8
	TSRsJVaIXoZLn0Pa477lHG1T8Q0c7K0S8cssmVcI4YLQWQVU8qiWOdWMnwrYzfrRL+ZclnkhnpB
	/prsieDQd2C1BJSux8/qDk6FdWF7+C7+KIi2cnbnJi0T0vZI995LabTFQc+aCPgZVbMPGa/vwgo
	6G/di/YB9RGRxgTiNXol3Q/1z8tHvFcazOOnFXO43F1bnmUuGVdJbQwdbCp0xCKmc2PPehonrJM
	5VeJImmek0E2/TewFPISg+qA8fqPHDz1ry0lZFEpCO4Q==
X-Received: by 2002:a17:90b:1b0a:b0:3b3:c930:35d5 with SMTP id 98e67ed59e1d1-3b5e066f000mr587691a91.61.1796357760911;
        Thu, 03 Dec 2026 20:16:00 -0800 (PST)
X-Received: by 2002:a17:90b:1b0a:b0:3b3:c930:35d5 with SMTP id 98e67ed59e1d1-3b5e066f000mr587669a91.61.1796357760424;
        Thu, 03 Dec 2026 20:16:00 -0800 (PST)
Received: from [10.133.33.37] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef80sm641499b3a.13.2026.12.03.20.15.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 20:16:00 -0800 (PST)
Message-ID: <5e282484-9135-4d4a-a00a-2c5f44f13e36@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 12:15:54 +0800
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
Subject: Re: [PATCH v2 2/2] cpufreq: powernv: Free the P-state reverse map on
 init failure and exit
To: Haoxiang Li <haoxiang_li2024@163.com>, rafael@kernel.org,
        viresh.kumar@linaro.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
        npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
        sshegde@linux.ibm.com, ego@linux.vnet.ibm.com,
        shilpa.bhat@linux.vnet.ibm.com
Cc: linux-pm@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261203153943.1001030-1-haoxiang_li2024@163.com>
 <20261203153943.1001030-3-haoxiang_li2024@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261203153943.1001030-3-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: QSyp2pQJAsUXYl467UwsUu3mSQvQrpch
X-Authority-Analysis: v=2.4 cv=Rf4FmFtv c=1 sm=1 tr=0 ts=6b123e82 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=u4qEaS1aASXs1O_aDccA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: QSyp2pQJAsUXYl467UwsUu3mSQvQrpch
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAxNiBTYWx0ZWRfXyPoD/QwOmFhH
 aKgz6JqZj+GgMesScBgolxrpLHXYlarl7S5/2PqocMf0C8VDJSRGjs95pTFISIabS8GxiuhQtY1
 C2gON2oEbMgZQNnKlCHo+uVsgC0MYVs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAxNiBTYWx0ZWRfXzNklbAoHC/R2
 GvKdiQQoZUyFD+vHToPZgR9NQTRr/4wbqTuNSUiqeXIedzH2ZV7kXq28ubN4UH785m/9UIgi0Ih
 n7aSW3RhnDrVQwYf2unR8K8GUvoO1HDld2WU+9l1l0WWtJfAMyD9LrJAF7Ulgn283qmPUPR20jl
 0ACOpSZNtGCx7rlop8y5pGShW7J9urGbKLEftL30UTyAABfet6DvB12iZ284CJBhm8wGPQx5rjI
 gZerlfK4kUr8UQTdxePO0YG49OA7Pvwwce5h/m78yRrizsn0qcoZWCbFEXh2psdennKBr4t5ME8
 fR7rFvkXugwkX6u6nAtXkPneGMBYoHHZO9qh0Od1zCPO+U4i1OKvHs3DqAkB2CtPdDoUleMrxUB
 d5aYbYUfQG3BCwoprcMxjggxK5B4RV2pBw6GPj/iFmnzk3mAPAEi+HI0XAh98VeGn4Mw9Hvj75/
 /D+4oqTvOJl04ASJGeg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 impostorscore=0 spamscore=0 bulkscore=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040016

On 12/3/2026 11:39 PM, Haoxiang Li wrote:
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
