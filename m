Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585342;
	b=nmEhmm6PXCSyYHh/5dRkklCYpc82/GYpRCIFoZnxoKaWVUw/Abz32loWF6xv9BB/fihJ
	 VMMeBr16F8L0Bm3WYb12JyYq1yFZ503JVpdVfyAG7DZskSq+oARH8jO9MvkW0IHqmbjgI
	 vSbThppfJvXF/2wWTNzTBzEopgiirVF0JZ2z4qsrdMexnvoi33+j9q7lIv0MmWQipDdCX
	 Po5wthNGXRVH4Pe54HQNFOcl+MVQRKucH/JWAFaXhrulwSbcKfErF7UJv9UHEx3OhvntP
	 0w4ScenDPaCJGmFA9SNpd9vFr19IrHZWKiSaKZ9oBkUanvbbxzLRoDMSE5i/E/qiTTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585342;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LO9ffif3MXImxFQiWpYn6xab67+jlRLKxnqSOx6V6bM=;
	b=Uu9e4vXN78mdXUn+Wq6xBwdqdpMU1P+0wd9KPdJkNcvaKak54TD1twVpMwQclLWyHcfC
	 sVBfF0l64lXtZchdaNamOiECYlad/IgzFpF9gyHZVMfuPspzvinMrONMM0I4UODcFA2hs
	 NXn7UM8EL2DQ1Z3yy2gsSP69t7J66hdg0KwYDE8ZhBuxgaWGuU7KfA5MTMFEt+H5sIZ7P
	 9Rcd+71w0e9Z1ZFSAjGRXe9g+VsPw0kuo6wR58USId3VzMeyw3xcoo6aly6HoUK7KFOiE
	 gNusPSAUyV31p6pXP99ArCcniCiRgPP+8bqfaK8cgVv5qEmBTKHpMOPaH1j9XiZrr/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=akxO118T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mvccn5cV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6374E606A32D
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 09:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6374E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=akxO118T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mvccn5cV
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QAbH1837221
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 09:15:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LO9ffif3MXImxFQiWpYn6xab67+jlRLKxnqSOx6V6bM=; b=akxO118T/TEKasLM
	tScq3L9+xw+jqwHx64EnTgSti4RrlZLLJlgSzJzP/v9YpzPMkgjP7wOQOkqimmX8
	YY4ThjP2HEI43cDeB4diUnTjkpzwo1MEWajnJfJgrINpPhdVCWDXCpDl05pZ+P/w
	SKMW+tYP9TlVgC84Ms3XHqMOxQyAEV5YpjoGteafXfxJzajq4pFfEjhH5m9tLKKf
	eYd1Xl/3H/LsHPlXwyjDKxTpOS20zVAkNEG+XtW5jrftXBk9HVFbjKJ8GB7Sg3Gc
	Sb0wQLg6C8J+m2ZJcK1BNkJ7Cf1Edopr5mqrapBV5bKTtIcu2kMuKcoQBEOLOwK8
	jtVJsA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a1ucv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 09:15:40 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-944138ed63fso290290585a.3
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 01:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585340; x=1798190140; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LO9ffif3MXImxFQiWpYn6xab67+jlRLKxnqSOx6V6bM=;
        b=Mvccn5cV5L+hPgoULh49u9mpLDYRrMAldt+5QAQVLZa24sQzPRsArO4RazpnrMxKNO
         NxcY3O3ngBKK00w7xElZl197a3icUk7ce45JWSxZIW8ZUOaJcQh76M1OdAhr5rNwJXD5
         EBQMdmr06jEVuEtZugagiai5Myu/BywI3ljxh7rTRjBhgYc93XkBHuMhmNQjaL/+Vpbj
         NV3I9ajszSGIODHomGmqI2KdcByBX1NnwSMDUuC7367XCYTsqJCy6aaaIMwFINwkPHF+
         nb7Ws3s7cM0KtlC7WFcwOPL0qZF7IyhWM5OWB7uuRpyOugMX/epFMSatJ0jVxbLgit9M
         FH/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585340; x=1798190140;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LO9ffif3MXImxFQiWpYn6xab67+jlRLKxnqSOx6V6bM=;
        b=hLNizxUOM7j3SrJDvHABWU7MmelKmIOOCrxZ8BHFth4kEKn90YVFS9AzyvucvVM1ej
         d3R0S81uFvUK+7D/na9EAfnMPM0UqbqxxiMf1CwCCwY3YQJNVk7cp2vVX7mXL8Fznx7V
         Jtzaq6ICa2u8GQ4TE8pHWm/zyWd480uKwBoxXN7gbiRghIuQUdCi0IhrQqiJZQ8m2JDL
         rytRr2vOqtM1z7gatMBPIJUkCwy0kIo08KaMt8GXp+oCbrB16f/vIvRLsjKd+OhI+cm5
         1PSI2JZmDVrNjI+c1VdyIhiC8R1X33zVWqYrM2A7bttGvbUqFlScBgRyX70i1rldlBby
         8i3Q==
X-Forwarded-Encrypted: i=1; AL+hErFQYDRGZOdbQC815HKZOQy/Gq6wvEc2XEuMUfWN81tFjZ02jAl/lGW+hf4haonGPNioxAJqweVALQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFA5WoLRhkrUlTISTHukFJoVfq+HTTymoU127bxf5bBKOZbNc6O
	c8whCYk2HRpz6Cw32/NfoRi/cn5xWb9EC2/+egILCmsLosO6k9m/UJxIksQBr5SbvBuEROxAXN8
	ZQbaEwimAhzbOCC/FvR2GBfkFeEbT3bjlIQ7AuZD7yeJ3vyAyKR+vaI5u3/5pqA==
X-Gm-Gg: AZFdTZfIAFCrggSoBwo0h4j4aZhaSM6MLvCrwKDrrXtDseQOrzN2ADLstPRoXNDSisC
	8m8p6GMy99TBhQyxEusY/UJYefPwnahO6PZu2pqrhJ025OIl1JnWiytrhpj4Dhho5aK2yi/Ha0B
	K7udzDkI+cAPCQ0SFkDeUxrA9IIi9QlEE9t3KpOWzcfrnj+94mHCk4ao9MP2jE4rSZvnqhWYItT
	KABtff52NdSAp/YF97puTDDNj1un5uT3S3i2St7x04fuH6sjaM6dyzKb5ihG4N9HFu5KgU2jt7O
	xt/LbVOoCiy16lIx+ahMUg2ByqAwfDYZ5gkDNQndXoj7U7PrG3WWI7Q4tB5sGqEF/92QPTQj05K
	5vrPBFO7NmnBnwva2nRO/vwpKF6vBy9pkFn6utF6lKebTM21NhkeD/DQkM6RnGWUEdAR2oM8Vsl
	DMNfJltBtFfl1r3qCHZzWhZDvo
X-Received: by 2002:a05:620a:28ce:b0:94d:817a:353d with SMTP id af79cd13be357-94f0f233d2emr908605985a.5.1797585339552;
        Fri, 18 Dec 2026 01:15:39 -0800 (PST)
X-Received: by 2002:a05:620a:28ce:b0:94d:817a:353d with SMTP id af79cd13be357-94f0f233d2emr908602185a.5.1797585338932;
        Fri, 18 Dec 2026 01:15:38 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c6e710desm29581466b.81.2026.12.18.01.15.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:15:37 -0800 (PST)
Message-ID: <099d01c5-23f6-498a-84b2-4e2992935c27@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:15:34 +0200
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
Subject: Re: [PATCH 0/2] interconnect: core: Add an optional commit callback
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        linux-pm@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24f9bc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=rrvpFksajBFMGxuNnpIA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXzbhcDhhrO95u
 w/ttBkclB6Yecs4qd84iGJC9JZATlKegLdkQnewpz6QK4efbjLi8KpdRutioN+AjHrOYhC8ksGb
 BDlDCW33Bd0TocB6753F12hPOGvT+QyJDglJveT2ZcQTXbg0e07Nk4K+/6UbK9kbz/6f4FsoHfe
 M4LDFPpvL1oLVIfAtXnNvgZELWE7N7KhM9G5JbU/+LT0bYzbhQKuYQ5rRpFS9kDJMp7whnYhrLM
 ahTC2Mw1ZO/Hqp+KgintfkuwC2JgxBTKji/lxUCBeCuzZLHd1j5To9avPR3AehBZwGi7OnL88jE
 bvxLLhJYdkemimA3dn266gUTVUVy0zh+YD8g8KZxJMQo9vDTNSiCYt9ZU05lGwuxnhNHNxoSDMr
 HWKjOypFoV9oPzg+MUv9s9GStVKnREIR1H8bfbh0VHOE0t8HfbFxGRUVtD8UdsYjimw4p2rPRxp
 ziX0B6iKLCqCHVLvaPw==
X-Proofpoint-ORIG-GUID: eBMyaDb64PJHeVjG5TVQgnmCQMgw6wu9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX+/4BEnDNkb5k
 hFUegBP9Yr4qfKXq5ZC9gcSPGB3d4uTF0woIDJCKI2zn5eXIhgbKx4Ivs3pEofyHFciWmqPPQjv
 GfWJIfIHGGLksX/VsGxIipz17YGEi8M=
X-Proofpoint-GUID: eBMyaDb64PJHeVjG5TVQgnmCQMgw6wu9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036

Hi Atanas, Thanks for the series,

On 12/15/2026 11:36 AM, Atanas Filipov wrote:
> Some interconnect providers scale clocks or power rails to follow the
> bandwidth votes. Today they can do this only from set(), which is
> called with icc_bw_lock held. This lock may be taken during memory
> reclaim, so a call into the clk or OPP framework from set() is not
> safe.
> 
> This series lets a provider split the work in two steps. set() still
> records the new state under icc_bw_lock. A new optional commit()
> callback applies it later, without icc_bw_lock held. Providers without
> commit() work as before.

I want to add as of today there are providers calling clock API's
from set_bw which means that they also need to switch to this model.

Apart from that i think that the documentation and guidelines in
icc framework documentation shall be updated to say what can be
called in set_bw call.

One example is icc_rpm when qc->bus_clk is used. Other are all
icc-clk providers. 
So it will be good to have follow up fixes for those providers once
this functionality land.

~Gjorgji

> 
> Patch 1 adds commit() and the locking around it.
> Patch 2 lets a provider with commit() leave set() unset.
> 
> Validation:
> - Built for arm64 with W=1 and sparse, each patch on its own.
> - Tested on RB5 (SM8250) and RB3 Gen2 (QCS6490) with lockdep enabled.
>   The test used a provider with commit() and no set(), together with
>   the other interconnect providers of these boards. Camera and JPEG
>   tests and an interconnect stress test passed. Lockdep did not report
>   any problem.
> 
> Atanas Filipov (2):
>   interconnect: core: Add an optional commit callback
>   interconnect: core: Make set() optional for providers with commit()
> 
>  drivers/interconnect/core.c           | 98 +++++++++++++++++++++++++--
>  include/linux/interconnect-provider.h | 11 ++-
>  2 files changed, 103 insertions(+), 6 deletions(-)
> 
> 
> base-commit: 0caf783ff13f7742f816097f9beab830026a5983

