Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831348;
	b=Dxen7D+4oGpPsHTZ4VjnYocG1gBN4DAQfvIM2ecAbp+OdHaW1EdDVgFVGZhgCFtgbJaI
	 FdzdAzCOcAR2yxgJ5Y7dufF2HiIeziPpaz4mO0USeuyRquTrG+/UOsZZ7YgXVyt3DgJyv
	 CEQfS4t6LBNMGV3tGg9HqVEaRfXkKYcRMo87aI74sIFuQp3VloTRxYQ9qXncd4QlftXwI
	 sjoBMp9Ig5bEgT07t52NLBu3cxTbqkZpHEJ/tpx8vD5bcKbG74vKtiAferlJ9CDQhgLRV
	 WVwOnS2CeNlBgip3fzeawmEJlNgwiEbpxL5//pTvLB+cPCUqFeEWHeMeMCkuMGTWG3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qdzgvKwJBMW/f7Qck6qc0IaSzKLqLZrP1fCam+V+YgA=;
	b=ZRSCT7kLHrHFc9FjBzXjz5JOYlqMOgcxFcCvxYxn0ghHoGQDzOhl4hROC/E9PtGQSMeJ
	 9zEXJq66voKEzicN1OjDplTMRUF4iZSjqm92AdAs8HLlXYQE4b0vyOBAIgBTNCbQ1lJ1r
	 k2sWiuJH22vR78BptDkLDxOwjXHBnj5oZrg/c4pm5iJ+P62qK8buawHn+tm3yxTqI6pgq
	 YqJs3QGC42PCGw+iar19BzOs6elR5luC2dH02E/gzseYOiOnTsfN9EDvlEsqz88PWzmaV
	 QUbr4oeDXGqukwJTjgJDeY9v7dEi55Z59AE5Eo2P6Nqu4YpeFwIDsykcO5l6/ZrrHWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QODgyfsC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=InRp+Dte;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B386606A330
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 15:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B386606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QODgyfsC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=InRp+Dte
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEiaL1063050
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 15:49:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qdzgvKwJBMW/f7Qck6qc0IaS
	zKLqLZrP1fCam+V+YgA=; b=QODgyfsCjSxSnVfo6HaZXGimzuhdBC+gLR47+fmp
	N+vhum1oQR863+tDfD0E/WtNBe04XhySd0RUPGLY3uWvDb7OXn9sVnKAGs7RAcQA
	lhafkoyorKpC4A9N4bk1ytmMOh3rOH4khYMhJiSGp88QjERvhGCsACHyC5/g3Son
	XgApSVV6auP5DqCEagJlNhziPxA1q7zicPTgibRCUlZhmlub+d7h1OcRHON8aEKN
	C0gC1euxvfK/nwtKHhIjGISEfTjphBDINBsHcRsx6NTjdlU9fOL9EFjBfLx9k7hg
	c0qp1TTYkfF4vYa9lPFho7c988snPpx5llZxVBcyklLHCA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqsa1v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 15:49:06 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e2a69fd42so15526091cf.3
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 07:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831346; x=1797436146; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qdzgvKwJBMW/f7Qck6qc0IaSzKLqLZrP1fCam+V+YgA=;
        b=InRp+Dtemo4JTzN7HXn+KoV8uoR/rHdUv7ns0tXAeJDmpKuGk/9MZi8UGSRGLnkPWe
         06/PTdmvTD4w5XPGRaHxbCkZNivl0IzSvmLeBVx1x+lNXapaMltH7d/hn11cS5663XQc
         Wh3GLl+dG/LG7UuAUZblSQRvdJnWTMu92IrY8Uf77aSd6f4PdRtdgecz1GOCEK+xvw4Z
         Bj4GY6jv5SsPe325kMkm7knLk3lkNCvlXTQPt7mFCOMkHemjJr925UviGkw5/KteZL9S
         9GT7lRgYXA+J8oOm3FBHDVzyuRBdvvLU8w6rVbKIZzDT4kvbXqwsI9BzLwKsDDiRBuW1
         9R3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831346; x=1797436146;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qdzgvKwJBMW/f7Qck6qc0IaSzKLqLZrP1fCam+V+YgA=;
        b=cXWTk3qUn8MOA5PWrEm6B7IWmNbTbuRSd802SuW8qsBe1HCuClmariosVeguiLpFBL
         2ldNToe9rTdfcQU4XRyettussP2WyGK4kyEdkUGgJMRW9gvU6SE/Uuw7RkBwX0L7PlsY
         8svql9+AKDbWZ8FgzmpaAjKLR8B1ol8cGMBs5j4KWiCkgmsaKHQwegjaPtpWjY+cyBet
         YIRvOFUDrHkkVP8PiBmFMj7EqWEYhchJUzwhKkmf1zKbA5P+lZfd7+trvygpx/89gE5q
         ZdvgScUWxOZueFD74U5Vf07W/lKwGX4lVVjbCeKfU3EGwTtHAQ6yamG3oy7J2X4R6KFl
         Nq3Q==
X-Forwarded-Encrypted: i=1; AL+hErEX6wVOqvwMJfLrxL/8m+WcEdLZ468EN0Lwiy4IgePGGPhl6vVtui+rOU18x+LUnGYR5/PdXPUTzw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF42FRdqalIN+NHMupOlzlLSWaSpv+sehSvKzQJY6Q9TrBsOejB
	jpOtq76JeSHavk5O/tg9defCkXi9VW/sVGVN8Ap79jqYGvcyF2S3kxzTTcOQRvQQrSwLI84XeS4
	u5Q2cIIIaZ9kG4idABRq10ERpVKrqG2Z31cK9W9ghGKQJr7fv+kl4mh75UuM3Xw==
X-Gm-Gg: AZFdTZcBz9pAlqXsW3v1LptMqsP/r1nIu3nrkix2yuhDZx/JjASqG6lF7IVR7t81V5s
	3ziQgVDFQBpwP9Oj9+nrl9QUhw6jSq1x/1khss0MwqDQ1mseqGZBHpW8xtURwCAF7LuOMXMiNVa
	9CTmliexxMfYbCEoaSrOCkU2eEIaplsyHT9p8oRM+K9oedhjcPAwMxweZUsRfHFCgaBYPxcwI0Z
	O5b0zfRUZiIFUCTeeyeSEY3v4nDCv/n1SFCcZzacWpMaeTC3hkxIWTOTcp26NYOB0vCz+kH0/73
	Gf67aaXtk1yPBHLucIgLbGZ+gC5J2I4Tkx4TmCGl4+qFOBPSCbsYhmiN9d28I/ffo/VMGys9AOE
	fCH8F4J4BRKrDpXGvQmHtoEG7k6knGmk8dR7OFcBhetv5nxHEaYlkUs0YQSYQlGhbKCYy
X-Received: by 2002:a05:622a:58cf:b0:55d:535f:fb26 with SMTP id d75a77b69052e-55e7da2e688mr41379081cf.40.1796831345783;
        Wed, 09 Dec 2026 07:49:05 -0800 (PST)
X-Received: by 2002:a05:622a:58cf:b0:55d:535f:fb26 with SMTP id d75a77b69052e-55e7da2e688mr41378411cf.40.1796831345182;
        Wed, 09 Dec 2026 07:49:05 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:2e9d:5648:516b:2d75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad07bsm38123945e9.13.2026.12.09.07.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:49:04 -0800 (PST)
Date: Wed, 9 Dec 2026 16:49:02 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: amitk@kernel.org, thara.gopinath@gmail.com, rafael@kernel.org,
        daniel.lezcano@kernel.org, rui.zhang@intel.com, lukasz.luba@arm.com,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] thermal: qcom: tsens: select REGMAP_MMIO
Message-ID: <axl4blpNm_j6VEE9@mai.linaro.org>
References: <20261130131553.81434-1-hppiscas@163.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130131553.81434-1-hppiscas@163.com>
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b197872 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=Byx-y9mGAAAA:8
 a=QQHpjBfj-xLNFNq_BjkA:9 a=CjuIK1q_8ugA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX1Dy/w9YNgpX+
 KOL3lzf0r2/sbi4ez5BbDtDis0Aa74ulQ5Sh40q5SAzLEHqn338/8XeWgZsFA/AQxy/D5jDEX4I
 YNg2VXJbv8rdGFjMWcBpiuIB85VBCpc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX880NSn6NdiwG
 COMMnKD+0/vNlFgJxx1t8sBWZCpLAJ8edQaps2T5JYZtHHzRfqLDds4xuNXSJ90KjBwinE6bjOI
 L4MP5b0Qx6y4v/STW9EcY0Y86tcHOfwRByla3pD9ib1sLKJW0tr5MV+DbHe9nYL3e6pPIPYC5ZV
 wqpE30MxD7tazvb6cbUSbjgkK9Cid0sjityAr+4afKjsiuajUgcK90meQy5YHEjY1ytaElbUeBe
 nsAtUSV5vbOZyLMRT2YTneuAhbf6eGKb6+sUHu76qpd2N1efpRa14dbwmlAt/k5u59RgABs/xhl
 0ktfpuOAIjgMfqqK5tU4ZE74I9IsxS9ZAh+c/5skRr+6BVeH6TaQSQjAE1+MKAPaV4Vvlh0XpRY
 YY7ZPpscUihQqksp1Gy8sF6m2MB6LH//tpOTvHs3w9MtoxX0oh2pd33rQHWPRZAnMy9f7TS2IDS
 tAKU9pus+ydGe/h8TCA==
X-Proofpoint-ORIG-GUID: X38-waG1dLa5jVIMg9Rp9klCxUGPhMrd
X-Proofpoint-GUID: X38-waG1dLa5jVIMg9Rp9klCxUGPhMrd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090058

On Mon, Nov 30, 2026 at 09:15:53PM +0800, Pengpeng Hou wrote:
> tsens.c initializes an MMIO regmap using devm_regmap_init_mmio(),
> but QCOM_TSENS does not select REGMAP_MMIO. The driver can therefore
> be enabled without the required register-transport implementation
> and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 9066073c6c27 ("thermal: qcom: tsens: Add a skeletal TSENS drivers")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Applied, thanks
