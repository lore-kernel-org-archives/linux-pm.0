Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795958702;
	b=VB5tHzXBzVwqwc74fusXcgLRXdhx92Qp6ZFOgbk30Nj0GErU6Ll6mnYYr6I0O2vHEEd9
	 ndzpVgjpdNnzNepJlpIq/KXIONPO+0TOqD0CPG2tYmbgbnVKJOzn5+74SVKcHodcgq7+G
	 dzseso7LC4xWMhgIF7cCZsmCwgixtsKhNNv/N4+O6lCPuW6tEzys3ETDrPc8Z4yUgoH4X
	 D0H0iGiiN+v64JtEcHvHr1yg8v0mD4oCxGLe03Z752YxcRRpcFjLoelaAy6tjqtoJbjLb
	 7epSQcPj1dEg+sl4siKye7sJoWct33xUa/DXagPhcFfkK8QOsdNYIRe37JLBGl39pdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ejVxTLR1GzdpwF7nNr1fY7CN+ELfIsThbgxZyObXWWw=;
	b=rgT0iOttlLwPnyuDxycnAk379zOvsCrTrDaTMxo9+LJ4X7qKg1dnhpqZWoiUcd95iNyw
	 RkReFRI8VCwrbiCvC0VdoG/jSFkAtCCyy0mzaQPMbQOo3Aaf/bsG+omWjMUq1NTZ/1zln
	 FqWfQ4RmMHAVKWJZwMRt8FemwytVaRyMY+dsfubJexHOX9PURvsESEWJMFuuJR9NWQoWs
	 lKfXHpv+aXiOqqnKxW0iBEAieQGmoYkAelVzIzzVI7XtilEnQL7+hDBDTfQ9OyYvgYSrZ
	 i0N4U/GpDwe1Q+TrN6hX4C9DemhkEs/NRkqKknQ2M/Vhf4s5SHpd0+6f3N+SvZRCPfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DYAaYJ6T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Omw0PKQk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3794D606A31C
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 13:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3794D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DYAaYJ6T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Omw0PKQk
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATAMtOk335980
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 13:25:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ejVxTLR1GzdpwF7nNr1fY7CN+ELfIsThbgxZyObXWWw=; b=DYAaYJ6TIymXLHsX
	Kq83XZTc8zxL8KWbQA2S5Hnr8+nQit8U89y6jUEro7jKZH8MJbPFtnRyhj/yHF/B
	rZYig2V2bEHcl2tZrvxJPClrXAMK/s5LHrYMnz49jdhyfOpMq9rYw54JD4HB/Xdj
	aDZRpsU1X37McVPaTE58ZNYkPu8vRWNBAv1MK06uyYN/GQWIpmerRj7brdLp8qAH
	SqD9upiV4hu/7UIJ6P2AGkpFbjuZdaPrmTIk0ztb8nzO+mNea2L7XVtbh8PR3dKx
	6b0TF54iuXfCms7YH2gZmdbGW97hxqfJU9Tv4dAqz/d8VwKC2NjNx4cxqEhBJNar
	IWe9Qw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnek9a4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 13:25:01 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a05b68f851so7618206b3a.1
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 05:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795958701; x=1796563501; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ejVxTLR1GzdpwF7nNr1fY7CN+ELfIsThbgxZyObXWWw=;
        b=Omw0PKQk9FcGa7SdEoetuJNJhQVfrChDKeyUwOYpxozi5rQ5rPIzJC4pv1TAcKf0ua
         plAMBb53mTsYC0xRy5X3+fbgXZoMgYlDE1z+9X6Ra8/xK+CNC7+exwrofM7M5l1YXRdX
         QUbkPYHoWTC/HGbEzd5NU9qLoo3QAYgOfNRm0urlm+haqZcEDRLRXg+oJc81QbHfR0o6
         o7rgSvz7Ps2I2zbKrcqmu/+RvSmo6t7guqYIJAbNJ85iqUTpVcsM4o59R825U+UPvp7g
         FiW5bWgFsSzAYlAkvxDaCMaUD1Ob5u0EBuP34XNt1Lch18P4zO2c1n0f0t+2ejEM/4hu
         eqtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795958701; x=1796563501;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ejVxTLR1GzdpwF7nNr1fY7CN+ELfIsThbgxZyObXWWw=;
        b=15/D8LqBbzmHawWnX07w+trbjI08TOoBDRd6Qejd9ww1IZ2Qe2I/PuGIKhB5VvGPnD
         g7xnIzpAa9/v8vjnK+8JefD/FlH3h60SK+BZ9Fz9/tdbgomW4eKHLrUL6glcDl4OQ7Vi
         FcK5+HrMafP/K68Q0fSkF1p+CUxnD3hiVbOxwmbFofFH9Mm/CHkPl8XgBU/doYYP9mE3
         o/2w9TTtOa/xFxhOO+piKLKGcbSbfs/y1QNvAlQDCq6B0dreoN/M3CgAaG7atS+2OfUy
         C0ZSXUgYl5OWgRDfQbdNdtGV8iBAI3ihheAMETxOqJ+NWygny5JVyg1s6UAOfn5RSw+1
         KEkQ==
X-Gm-Message-State: APuU4Z92BGfteDQC10q1mf6BCMJnOOqQt7YfQeV0YOvdbJEBfS0ARlyf
	bVNZQSKcghmBVWOmU0k8HYNdXK2A4LppaLE+0YIARJX6sa/saLcMk8QX0YWvRXhVMqCyxt7VumW
	ZD/7zOtz8TsCSSqNQfe1rqZWi5pb1D6ZExnIoAPaD4W45y7jY2UzEXbQog6FPpf0PLaDTiaNm
X-Gm-Gg: AZFdTZcYHwkPLARIJyBth2HdcBAFCWOUjyT5cYca9G5TQVmKd4gBR5xTza3GirGg83L
	OBLlKrVFLDmpx6WMFrex+xknVDREKlHnokNgyYoa7vOdEs8evx/pxfpeGJNjp90t4USFAJrBO8c
	Z2S77fVlXtv0/PlUoIVvGWySrif/kuqPcIKpSlQr/mQXDMA9hHQHjwz5Q02mSUH8xZmiP6g2RJK
	PtHezHc8ukLdNX1/N8Jllzw1yzDCAbEBl6clsyZgMEIzX8IO/jP8DmlMfa8ZeYkmNx2M3s54/It
	mWQKnltW520OdZUYzyXxDJX/j7OwFlBNb76OHSkBeL2OzzGCx5Qspxbq+EqEe3uv0E+UrRNBI7d
	fv8E//kDfMwK+V7rQb5GXomdckv3xpyo+5BMmOUEPfUuJFr2/dInPdcGai9ae5o0sSfRqzhHE8z
	NF2aDds9DkQY0Rqelxv+K+h0I+N+xRO4u2OiKKplNqrbOe
X-Received: by 2002:a05:6a00:b90:b0:884:831e:d0e3 with SMTP id d2e1a72fcca58-8c87cc43678mr21032536b3a.17.1795958700653;
        Sun, 29 Nov 2026 05:25:00 -0800 (PST)
X-Received: by 2002:a05:6a00:b90:b0:884:831e:d0e3 with SMTP id d2e1a72fcca58-8c87cc43678mr21032519b3a.17.1795958700108;
        Sun, 29 Nov 2026 05:25:00 -0800 (PST)
Received: from [10.133.33.211] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4c43bsm15446808b3a.26.2026.11.29.05.24.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 05:24:59 -0800 (PST)
Message-ID: <9cbf5c76-34b1-46b1-806b-6974efef369b@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 21:24:55 +0800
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
Subject: Re: [PATCH] cpufreq: speedstep: Drop the chipset device reference on
 failure
To: Haoxiang Li <haoxiang_li2024@163.com>, rafael@kernel.org,
        viresh.kumar@linaro.org, linux@dominikbrodowski.net, malattia@linux.it,
        davej@redhat.com
Cc: linux-pm@vger.kernel.org, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261128152849.1333461-1-haoxiang_li2024@163.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261128152849.1333461-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: WAJf7oq58JCHio0pmbsDQL4QDaWaNlh1
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0c27ad cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Byx-y9mGAAAA:8 a=lmduIosqeXquZIEDCzAA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MyBTYWx0ZWRfXxyMDIlf01L43
 7+p9m/M7FiQrOLAIV21Kj7rvEoAjX3Ni9/eRVNfQPQk3hNCqwSGQLBSPITnLNqXnXkn5Uc/OSxH
 H2BXM8S7cpya74VOe7MU1UMshKIXoGdGYBZStEAnpZHzPdcREgYkz0jAXSF0kS3Y/koY1vclg3Y
 A6RaLs1ZBZ04Kg66av6jrZGd3KN4hiTggtkukjcWL2b2GpqtDc8lnC0KHysTEgQzdXjWzTFaJ+6
 jmfVMHraNLP4BEUHQw4kpbtkDQRHAGGkHzUJwR3giqp/229hTE5bgKZytBdAo2pD3SlE26gRSIk
 GySNU1Cl6GEMAoJbxepA09qLVra4GuwFTUH/bDPfiQNTwK4A01BYctG+wKT8Qz1WVg/N0vRDo9V
 /pF5nTNb52JE1ilwA4HPP0odAfJDndEBBtrLje/7m+8FSH1tNyqGQ5X7w90KLmwBS5fgPnTBy5/
 VKn9yDs+3HSrhjHmxLQ==
X-Proofpoint-GUID: WAJf7oq58JCHio0pmbsDQL4QDaWaNlh1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MyBTYWx0ZWRfX5Vej8fjAsGaL
 lKnh/95qXHXEDXDKM9T6vxFnEp0sSFDaza3OqfkdnBJYZsycKOhT9mnPe23GG2pbFLUMFi0XSBR
 LNvlYRooJOfl1YC+VJ9PWUAif42jIo4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290053

On 11/28/2026 11:28 PM, Haoxiang Li wrote:
> speedstep_detect_chipset() leaves a reference in speedstep_chipset_dev.
> Drop it if speedstep_find_register() fails as already done when
> speedstep_activate() fails.
> 
> Fixes: 9a7d82a89a8b ("[CPUFREQ] Move PMBASE reading away and do it only once at initialization time")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---
>   drivers/cpufreq/speedstep-ich.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/cpufreq/speedstep-ich.c b/drivers/cpufreq/speedstep-ich.c
> index 262cfbde9ca7..14a734d304ee 100644
> --- a/drivers/cpufreq/speedstep-ich.c
> +++ b/drivers/cpufreq/speedstep-ich.c
> @@ -357,8 +357,10 @@ static int __init speedstep_init(void)
>   		return -EINVAL;
>   	}
>   
> -	if (speedstep_find_register())
> +	if (speedstep_find_register()) {
> +		pci_dev_put(speedstep_chipset_dev);
>   		return -ENODEV;
> +	}
>   
>   	return cpufreq_register_driver(&speedstep_driver);

The reference also leaks if cpufreq_register_driver() fails, right?
Could you switch to a common goto error path in v2 so that all failure
paths after speedstep_detect_chipset() drop it? Thanks


>   }


-- 
Thx and BRs,
Zhongqiu Han
