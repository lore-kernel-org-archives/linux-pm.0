Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007527;
	b=Gxn6L235LfnSaMgoP5lt7lIQI+SNNuWO1zkYYF8aXRj/H3wDWIxaABijSTIN3xdTMa4e
	 87xRiE6A3IuzYwaW6FFCawhaRuJsAwsCVMdrF1CSlR16sLuPSOlVgyq9Sx5IVmRJHo1zx
	 Debj3vzpCrE2HsvK4Klv3HCW1Tc82GQgjr7SRe8HPfxQtjd2yozZkE2TfT8wq3RDcM9Om
	 bBKS+nG8UnHTMJocj4mgXYHpRxfWPWnG1tA4rRcHGB8u26atKTpuosY07yy4otDBdlNCm
	 VKwdbMSKHU0Jsdu9l3AVf9hyJUKi0/30FEogxG/L/wpBJY193KCWdvsRjzLiX2U4DCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007527;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4jLchLma8wflOLSNo7UW0LYRf5CWO56c0GcY6XBEBLI=;
	b=l2BIe0hh/cNG/BNy5552Z/ZtQKPq0CktVpCi/1/E+WkoHWw5uVkeksuvUg20jnLB+3yQ
	 lk55FE9olBpte5awUka5xvFcjL+1RfGCssCo0UV6zZcoIiA5Qo5ZgqucA37nRjrATx7bD
	 u9lR3FXUcHxnkbz2duywjSgzWM+9mxdg+kxem/jFJe8dAcqeRdyj5aVHHzoO6NoPUnEpt
	 XZI17CjWL0uEzlkS5Hl9LWh3ywR4SiQk79yL8xIMVn6VHtwRREEGTs7LYjcEgM39LaGq1
	 d7EHXzqr2+/udIU6UHvSdfY3MCAWGN8H4ZKatvPL0PDx9jw1mLJywdexn9DnEjtqLdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z8bS4tKq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dcdtBpUD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D07E606A31C
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 02:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D07E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z8bS4tKq;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dcdtBpUD
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0kBAJ1464542
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 02:58:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4jLchLma8wflOLSNo7UW0LYRf5CWO56c0GcY6XBEBLI=; b=Z8bS4tKqEQAgsk7R
	EzwQW3nZ2ZyX+IxNqv6WqvarMWFcatDyiUg826Wdjl8OOYeAKmYoEnbzgvmoGlFe
	5xsGwbddHOmO08JY0n+hXzazifvvw1oamgrQdEpt8jKGn24Gnu3koPXCBBV4rfu+
	yigYOLIRRjUy+XDHyKb6YD25AYX19Fokwxd6KdiweZAeTh0pWQz53ma0nElBpCdL
	nzX4IEWqe2ja+VEBiws5/MT4EpwaGWFYCY41+pVjMmqbyu6lGllU7lte1jpbeEPY
	wAdKj7I7+Un4/0NpaFzG0Zlj7vqZhRkOnMmIPAT41ITaw5FjVM7GASF4eiFEYg/8
	Xx3Y1Q==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7nwsvmbq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 02:58:45 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b97460a133so7595546b3a.3
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 18:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796007525; x=1796612325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4jLchLma8wflOLSNo7UW0LYRf5CWO56c0GcY6XBEBLI=;
        b=dcdtBpUDIlxDBqZm6WllvYSDzQh3+QUI3AWqaXrbaJ4NyHxGkJ508HH1/qqKEV5vXF
         Xv7mOIN8WgG/O4t2jQ5rM1m1YroOio80dTkAbzQ/f4BzwHhpfWkWkHecNt6nmE+F0Txq
         KapG6J9yrzB9mkRryqtqAVBV64Wp1Hftshsrj8JnMQf45oiSBu/q0W2V0Gn4bW+DcVSi
         fL0lMw4PVrpvQlWfgkjBMEJHC5LOLZcVLQgT5COODADU+3XlAZofvASUZVkuh1bbH0qV
         IfKaKnY9uCbi0Fis96C+n3+2cnIe+88ivb+TwML2UJDti2mcLDTA/TMA559L9lFnOxl6
         YChA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796007525; x=1796612325;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4jLchLma8wflOLSNo7UW0LYRf5CWO56c0GcY6XBEBLI=;
        b=dFh0MnPMX6lPvVW+62L+Pk2alq4Xi/HICjWLzdzir1P5f02GfdcUQljGSIjfGXqsZ9
         W+4PPSFgrtCU4XgfiBWqKXooJLx/6jEKueh4rFQMv09WSXpPBw1nAtOUSUtOZHAf8x4K
         HRrTDcEiT4xuIn5GfQyG26IiKKTXOszvoXHvgV5/M/ujZ2h0hHppq46K+bhJMoc6TuOR
         Mz8L86yqdbIFTGAUiCi+O1fcQc47ee8PC+RTMTs4StySroZIqJ8vRp0scQ5ouLtAm70K
         5VOwaGRSDuf26yjgz7bGL3+qX1/3eNoYJfIkoWSSVPTUu+4LbSxhSoIYO9wyU8f0AoWU
         rqcQ==
X-Gm-Message-State: APuU4Z8nz9IewRf2zGz6GZ9eKkcrR4CJcM5o0D8Z7dfeKLm36tfOGDPX
	xySrJEJx8tqqNsrhSbSf2w5v6isdMQQ3i58f7wZE0JpqBodTpTJJiFHjrMn/0a2KZK9vl4sbI6k
	9STOyLvqUBytoJTOq4JR7H7h6Cc9rgwGlWnzTu4jePEmV9cO1ANwd+AK8qSWukw==
X-Gm-Gg: AZFdTZfu4WC/5q7doh1DSOSLa6hZeNH276qNu29LWdM2RklQmh7069qbiKu0CzUiyKv
	vPoH/4kGguIf+vIHHg44xy4jJ1UkiZETBW2/1m4Jj8QjY5dGhqtGjoRyiQyZlaicdgbp7O5tbrB
	H3OP/enyfSt+sGQa8JSWqjIvQRhE7LN7q9/PInNKFQL2bh1ctFzfHYzqkBPpY020yoeN6gZnpHc
	z61vfYSzd8Aj0xWbf9s9A1vlnc8zHVCR2CFfp2bp275GqjgVTYmJfebXpsLgZTQx/OOyMRDjLqg
	ooN+w212sOOm4Gf0M5fCDeZywdzSmPpZiSrqw98LVM6GRFB2dYoZ2JcGdoxFMpMEvUvp/UpbwOD
	NPy3xbEXLvEmTECpfJpMvpQoK78lfJ+tRdRlYb/0j1ef+ibd6iC6Yl6GtpAhBNEBmE4B+wG1ms+
	GsB3fd9htVLNTKumrRlVYKtHL/Q2NmYsC5Aw5vVCTIAcEY
X-Received: by 2002:a05:6a00:2d28:b0:880:5fe5:a818 with SMTP id d2e1a72fcca58-8c87d80b5f6mr29194744b3a.59.1796007524383;
        Sun, 29 Nov 2026 18:58:44 -0800 (PST)
X-Received: by 2002:a05:6a00:2d28:b0:880:5fe5:a818 with SMTP id d2e1a72fcca58-8c87d80b5f6mr29194728b3a.59.1796007523901;
        Sun, 29 Nov 2026 18:58:43 -0800 (PST)
Received: from [10.133.33.226] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077babfsm17032639b3a.5.2026.11.29.18.58.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 18:58:43 -0800 (PST)
Message-ID: <1fb5b621-d061-4518-bcae-f871fcf459ef@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:58:40 +0800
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
Subject: Re: [PATCH v2] cpufreq: speedstep: Drop the chipset device reference
 on failure
To: Haoxiang Li <haoxiang_li2024@163.com>, rafael@kernel.org,
        viresh.kumar@linaro.org, malattia@linux.it, davej@redhat.com,
        linux@dominikbrodowski.net
Cc: linux-pm@vger.kernel.org, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261130021043.2112758-1-haoxiang_li2024@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261130021043.2112758-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxMSBTYWx0ZWRfX/PdRNb89K2Sz
 YNFYy0eWpaShd8ZjOmQngh6P+6MSbBO9eq7rF+CN+r5CrPbEMkOjhqEq/o15RpE4dOJNFgADIXr
 0rxW23UscFl4cmo5RrstNNIda50eNKrTC1IFevgqymj0nbVBxt7NtSuteEGZV4jG5vRt78um6Y4
 4D1sfS3eLzhBBTBNh+iC4Tk8bETn6e4yIYc5LDZFHegnyk6A+tpQkD5BYfdvtoeo53un1ZmuKtf
 24Pw7Uz6GGmDQg+sMD6PDzSIwsdUDMjDQyJ5+C32aSkxobwwm7we/HXmlTRIAx2zRgQuHMa2kLs
 6gomR/Ka5lrZWa2qapTfWzmA0r7S73qdJufHhK9PjqMc1R93MwVyOJu6ZIEfVTIliNjVLUUNCNe
 JUAwDSkBcYgd+UX/VyZDhrkbHaMYPvdvdVB8ocWle26TAih/OcaXfVxPXjK9+MhOCxPr+Ez12GE
 wU39BBRQQWtKavh/h6A==
X-Proofpoint-GUID: OCAOsCtEKacl_zr59ZdI7W2ZCgUX7gqG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxMSBTYWx0ZWRfX1XdEAKvKYb8I
 wg9VJ6yo1tolv4jIwEtLKjr3RwhlSkg7PkjbKfPRkFzmFkrzqhH6ODzsvhqbhMhoBp7fkdBiuE1
 Zz6D16PfH8y1/2FLSxdISLmJtYzHXSk=
X-Proofpoint-ORIG-GUID: OCAOsCtEKacl_zr59ZdI7W2ZCgUX7gqG
X-Authority-Analysis: v=2.4 cv=To1zFzXh c=1 sm=1 tr=0 ts=6b0ce665 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=YkbmNetZ9r17PLSCFf8A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300011

On 11/30/2026 10:10 AM, Haoxiang Li wrote:
> speedstep_detect_chipset() leaves a reference in speedstep_chipset_dev.
> Drop it if speedstep_find_register() or cpufreq_register_driver() fails
> as already done when speedstep_activate() fails. Add a goto error path
> to unify the error handling.
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Fixes: 9a7d82a89a8b ("[CPUFREQ] Move PMBASE reading away and do it only once at initialization time")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>

> ---
> Changes in v2:
>   - Also drop the reference if cpufreq_register_driver() fails. Thanks, Zhongqiu!
>   - Change the commit message and Fixes tag.
> ---
>   drivers/cpufreq/speedstep-ich.c | 24 +++++++++++++++++-------
>   1 file changed, 17 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/cpufreq/speedstep-ich.c b/drivers/cpufreq/speedstep-ich.c
> index 262cfbde9ca7..d327e6b26074 100644
> --- a/drivers/cpufreq/speedstep-ich.c
> +++ b/drivers/cpufreq/speedstep-ich.c
> @@ -333,6 +333,8 @@ static const struct x86_cpu_id ss_smi_ids[] = {
>    */
>   static int __init speedstep_init(void)
>   {
> +	int ret;
> +
>   	if (!x86_match_cpu(ss_smi_ids))
>   		return -ENODEV;
>   
> @@ -352,15 +354,23 @@ static int __init speedstep_init(void)
>   	}
>   
>   	/* activate speedstep support */
> -	if (speedstep_activate()) {
> -		pci_dev_put(speedstep_chipset_dev);
> -		return -EINVAL;
> -	}
> +	ret = speedstep_activate();
> +	if (ret)
> +		goto err_put;
>   
> -	if (speedstep_find_register())
> -		return -ENODEV;
> +	ret = speedstep_find_register();
> +	if (ret)
> +		goto err_put;
>   
> -	return cpufreq_register_driver(&speedstep_driver);
> +	ret = cpufreq_register_driver(&speedstep_driver);
> +	if (ret)
> +		goto err_put;
> +
> +	return 0;
> +
> +err_put:
> +	pci_dev_put(speedstep_chipset_dev);
> +	return ret;
>   }
>   
>   


-- 
Thx and BRs,
Zhongqiu Han
