Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985536;
	b=IaoL8gCU/p8R+rJWCS2ZK3y44k8RQ8A9o+KojY0xxm54099RWFQmqcPIYzwN/dr3DDkp
	 uOxyaxlFFteuENxHfay10eqqSYo+cxQapwmuPOHmhSr6JCQu10wCtcURzNMIe7vjWvoLL
	 3MNgZCwNghh5Oe3yVn0/2DQ0L/I0iZLrIOvZihpNbZMgA2QfwaVts2+IFSac0PMr8LYWh
	 E1pG9hig3VYnOLz/hK1JbXoOGSKSrSaXXbr4FaEdzETypVJottnifwuM97pya93h1iOq6
	 8F2DsdDpaFQPioUhQxJJ+iH9R1a8wy+RY+GeGg39Y5+wBIpietmzevWqR9zCliFWjlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985536;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SePS8bf06Sbe7du7XFDGw8LC/6KGBqeH/EuZz+Dk4bY=;
	b=lSbFryx/djSFKlV0/iUs+2z4UmGwoCAyZ/j8JKkl4aCcrGMZFakxxQfxu8AjXwO/Rb1o
	 zIlAVCtv9WF7hrPNGdCnb675iOulSeAp5f/mtxaLgXSw4YaibDmLI+pNSWwet6rMBeZQV
	 +ptir0FBw50PyOeHdD/NpBFvOdZknWZQKvG45ohKG27eNfzzbZ6a5mGaJnZ8OjpIdNbkw
	 g4WGoISpfnwvXWwkNIbc5FPmH/xr19k3NVlYEWrdTdh+BvXRm5/n5hmpS9mhUHxl75F2U
	 B6QfbF7bEcjlhnEs8ezcQc9fc52nmmKgg23KN2xAIQI/eVrNbaXolRYYuHSFn2k97ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iLYf98JV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eR0Ssm71;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2975B606A336
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 10:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2975B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iLYf98JV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eR0Ssm71
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qGCj3115512
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 10:38:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SePS8bf06Sbe7du7XFDGw8LC/6KGBqeH/EuZz+Dk4bY=; b=iLYf98JVDyM6pa9p
	RUB78/AWwfSlAZoQuQHg0Yfe57fIqZ7qa0qyxWZZCfPBD2qyo4wbQF8cDJ9rUvg2
	sARzJHzWqqpoEeFmT3pmNsYBz77lKNYKPTpOQXx7r5SzgdkSVvjDdMvx8ZX5dQiU
	f5rn/SEZOmxkqoWYbaI7sZVyFQ3wOQKLHNzATCdN/+JErd/Oyn9PkT2APS+Q79t5
	UcTym91Y0riCzJU2CELMlDjKrG1ooDTYXVZqy+90rsHtv8jLMUt0d73FqD4WCOY4
	he5Ovq3rzHwShyyBfpu5dJbHJ7rz7Lpg+Q4JyOXwtzzenR2bxPBm5Mj8iN+yzJC5
	NPVhzA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjmsj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 10:38:54 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53657d237ddso1625631cf.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 02:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985534; x=1797590334; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SePS8bf06Sbe7du7XFDGw8LC/6KGBqeH/EuZz+Dk4bY=;
        b=eR0Ssm71iqpJwaA76mFpPzeJpxnuP9cLpUTWjnErp59iklQQTP9+V70/r/jlIv6tIH
         +r4hdlx1Q9qbVLpcfnzfThDSprgjgfBfjdCUinks1JIJuJhuVaalbBA7kWc9Bm2X9ZuP
         1vbq4mhWdcBCdBNjHrxoe/x6ceIE/kxLZYtyhLyFvwIfpkRsREbcHRhTov2cPB4OnNQf
         ItCJ51c6XJ92uueBuZwo3QdwFbosWfVgeokDeHlkE/tVfzpVpLMmQ5lBmGtgQxOLr6GP
         3kV0cFD6Vab7m9vrjUUajT6lTe2XnnxqnLCUgDDnnHmDIIgM0n4wgxOgmAVNAoTOYjxB
         odwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985534; x=1797590334;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SePS8bf06Sbe7du7XFDGw8LC/6KGBqeH/EuZz+Dk4bY=;
        b=pCPA0kfa6wyNOHm0vNGq9Uu7IgNBgqh/MngopZfBhrXAaqP87aOCrXWoohx97mXSZo
         YDlWrUE4xXw+ji4e3iWXlqjwGkbTDk/Aa4QxZ8OTqXUo3koVrEt6sLVOhtKVeLbqpm1F
         8s6cKpYV15q/NqloKV2T3IiDeStcCtG7PsCR82c7cSltNpqQagX640+gDUjEEfK9Jqk/
         8rsfxB5p1annUI/PrYf5SdT8Iaj2QYs3wAZKjN6wdRaC2iNDonlH2hK7kcgXmB5p2wWa
         wHi9fNpb5B91EievqjCkC7WAa78hO6XvXYvI/B1AjIC17XQ+YA84/DETniHJvATrrEV5
         MXpA==
X-Forwarded-Encrypted: i=1; AL+hErFDvE/33fGD1v9RmIQn/OxpugyBEpnw+QAUvzXqvSR2oO2L1v07cWoYGrU+a0rd1dgZ3VbTaiV1YA==@vger.kernel.org
X-Gm-Message-State: APuU4Z86EiakhNm1A/VhFBeDy55kl3jtc7SkzsRnq1D/Wvd9Dx9tM3Ss
	ZpNxIHpZIXLxgqLcLHVcZRwtCVKDZWFcjpxhRl+Y9IQ0dO1Teq3Vl4/Ymx6wbJrzzgb18noelPV
	SdiJFC6S5WLle5+xPLeTBY6+uugAD9taYp29mQPzPb9PAeWCdRUF+clVpv5wYjg==
X-Gm-Gg: AZFdTZd8SVur+Yy+GGN/3KBGji7UvToluPy5N4h/5ByFVGT+lnD2n+hjebXC9gwQWvf
	uTjEKyzZihQMlo/CjO5AxJQpn2je5DJPI6/+2AAaNtIUjTG/nHeS6y/7kQ7DBviQBft7X1l2Rtq
	wwCTbo6EgTEdN9Mu9oh0CWHy/G1dwdWRORlEBKuy7bs+7STJmdAsn3RQtdJwuoucDBnBErZBPFJ
	/TJYW9zh3T3YiKUHGv/vKHvbF+Dx0UuVW7sVLdDoGSkB3IkCXPuLnHP8Hgei7d6tDk9xAZgUdat
	6e9/T7WwAMg2UJWnhjXtlIfOeVa4iAkUUheEuC6fBJoaAxrG0B+HXwytQVRsSCwfYRqWfIvRbrL
	WlZ4C+N8N3yAKFMDnn+xhDOqRpDoPPqf95efm2jlugkwxAuf+JOjaV/uAr7f6+yO/m/4lW7Q=
X-Received: by 2002:a05:622a:e702:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e98fcaa3dmr42495551cf.1.1796985534203;
        Fri, 11 Dec 2026 02:38:54 -0800 (PST)
X-Received: by 2002:a05:622a:e702:b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e98fcaa3dmr42495281cf.1.1796985533774;
        Fri, 11 Dec 2026 02:38:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aae9e9sm63896666b.57.2026.12.11.02.38.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:38:53 -0800 (PST)
Message-ID: <101fe98a-c1fd-4b58-a3aa-3f5a7eed3306@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:38:50 +0100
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
Subject: Re: [PATCH] thermal: qcom: lmh: Remove the IRQ domain on teardown
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, amitk@kernel.org
Cc: thara.gopinath@gmail.com, rafael@kernel.org, daniel.lezcano@kernel.org,
        rui.zhang@intel.com, lukasz.luba@arm.com, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261211092010.1139446-1-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211092010.1139446-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX5iceMa7af8x9
 atn87U9q4oXhpJXAVs3/VCABbiwhwBNx/1TCqacra0nDKEDP18LuWd94NCzU03cVnQrLSe8mxZt
 sceqrWW1c8jm1At2aveqtRLIM4sahNOVOz0N6h1JFlTkVNxAQT/IQQbwuJ8b27TPLKxFQwimzQc
 41vTV7RVl58zg6v6HlJS2tfrsqyMXRJPzDrfgjRTVQXKD5wmV4l68IJqN52PXS2xa2mKJwH47B+
 RVnegp/0/rFGScUWqeDEXBp8766dTSIP70z5oPSZfAjycOja2u75p9UAuBut0lUG5yU+PLZLoX0
 Uy1YDfCrnyAIxTJr50wV3whBL6yInxg/NLlzy4QpBNVUpuq/mVpVM6xSTG+KkoIwevwTaPsT5uI
 CDMvZ86ejVexbeVhb/5mrLVgWeAmi5xuwHrIjhciHF/g3JN1c4KGO09TK481uOqr8S3ekM6qExj
 enXDZ23KgwWtEA1u3kg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX0A7xXcZjBxs/
 my9CPc9pzYdtGNoUKqSRLU2jFY27kaL3Q816GVOGDwKJkUFQuCaORrGYhDKUAJg/UcfkE/AIC0e
 fFHHPRaD+q/YIBL3H/EqpCzWt8FyoOc=
X-Proofpoint-ORIG-GUID: mzAyZpR6DVdIgu3ULpVFMWghMYeFU1c9
X-Proofpoint-GUID: mzAyZpR6DVdIgu3ULpVFMWghMYeFU1c9
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bd2bf cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=AeF1tYT3GGSeK1XXhyEA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

On 12/11/26 10:20 AM, Tian Xuechen wrote:
> The LMh IRQ domain keeps a pointer to the device state after unbind.
> Register its cleanup before requesting the interrupt so the handler
> is released first.
> 
> We found this issue with a static analyzer we are developing to track
> memory objects that escape to kernel frameworks.
> 
> Fixes: 53bca371cdf7 ("thermal/drivers/qcom: Add support for LMh driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---

Can we use devm_irq_domain_create_linear() instead?

Konrad
