Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831290;
	b=4ktW2hEH7Be/EixKzIkP5EZM3c4XVxKne8Cs4KdUSL1pa2MvAklg0WumSIfEsc12WLaU
	 QDhMhQ8MwNW6m+FTZPJCUm/frf0es8YzeLq3ufSQ8PP8K88skA80FX9YxSKW53zc4qh6b
	 ClOSbyZfNSqVY4jxdG3MQpWlRlnUQdumOnGDYWr6Yc0Ol73PTAorTLUen5D8XR5s6wuRw
	 G2UgVafisMu8fegobHLfIxpiN+dUACL24H/GGnV5wrDX1raZsy9UbEfsJhREnaQeMWQEe
	 oWzvP6ek4C2hw5qET+nQuec5nyB6nfHZoRteJGFEAQ5Xa/gXxFu8yV3UlbJx8eEFIIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831290;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8/EJgOQN4r8lWtq37gIiKfE3opBMO7JhjVVICpgb5BM=;
	b=5lopF8XHlr+v4yqKSrLew6F3+QzXqD4gn7yUcUj4Yw6GUHHSkNuj/hb9GCk68FB0+3a8
	 m4Ln5hgX4UHHsQ4t1Y0IHDAUXUljnKc1VeXblVtz2XSz4gn4lG+fpCAtIKcwKx/Z4GOoL
	 03r59tG1JI12RFH1mZ9Mvx3YG/wQSOPL7Nz/rzemapfLeHyodrHT/6rljMTrICQ2l2riy
	 MgOCozjm3Y323Qvfd0wrS9bonkVrvz2o81n3e45lEad62B/1X+sggaBEOoR28hkle1hA8
	 NqciptAyuZ0l5uUjAwBDrXAIUKwnU5nRyqV7AxkYg/H5IicMR8gO+HZvcfF6p9C6xXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TtOZvKos;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ClD3DLXQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF664606A33A
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 15:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF664606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TtOZvKos;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ClD3DLXQ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Edu3U1658558
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 15:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8/EJgOQN4r8lWtq37gIiKfE3
	opBMO7JhjVVICpgb5BM=; b=TtOZvKosYxjNlHHf0594Jk1QeCu4TdGFOXuW3jld
	IqkBK1D/JEIlHABtazp5F+r2Vm/3v1I5oCemcFAULPr3mat1A0SvM3jYHKTo7Hej
	vo7uJPiY/vOzogmx8jVqG2ms86YTpbzWmbM4DT2hQ/I2stylYKpt6xWcpOsMvqmh
	8sGJmBqGpVfHIvoqLixDVtQz/AaYrsg0kwHSJkg6DWPCWlDW8TRqvTOY6JteISZw
	ImXIFEKq0wB/KnrYyvyYZBpaZz0ex/mjj0MZvPgcB8RV0TgETT3UzSev30QP9ZND
	qoQsXI9dwaIvWljrjmBzOhz1DU4nmhRmUmqFEltBxOyhYg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv8cjs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 15:48:08 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9806e283b0eso672315241.3
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 07:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831288; x=1797436088; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8/EJgOQN4r8lWtq37gIiKfE3opBMO7JhjVVICpgb5BM=;
        b=ClD3DLXQhMHq2LgTxYcDD34yHBeFFn1/RDOLFtiq63gTJ7L07iVBvEMNBfpRotLfJu
         iufcxP5sGsDDB+i1fTGpZ3criJLh91wGGKhfXHDEFgvja+fqcL2ABmG/adXGjRwDnKRb
         o4nZIyIdyeCVZy1nSe8lvBZJT15B+6zYFnBaXlpIS8Vmdq2nEWDr6KNo0+PakelvYVvs
         Jf8DBoL6Wxp9lN7A+hUcK4cTDZqwjcSmiPvYDeTq4wZcD8iCyof+SXGuHM0tqQGpFmBq
         ZzfSuQxjbVQChdDhJWQlS2GiTwTh81MSX3HGAhN5HamyYWyediChAxUir1N1FJ4gD/22
         tfeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831288; x=1797436088;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8/EJgOQN4r8lWtq37gIiKfE3opBMO7JhjVVICpgb5BM=;
        b=Ochr8yUSD5r4WtnNgmgpPygX7xsEhM0gk8eibxbGMCeqHEhrLU07grer6HMkfpZun/
         v181AfaMmQpFa1JNFMviUHeRi1yrwrjc+vwmn4ayaeB3vPs8kUV15QbKXNWpHgeDeuM0
         6iGtAQgeB4VDXZdhIV8+KBeNTW2btXFWad/vbbV9t2GWOJKxHE4NKUliM5SJnW9UMyge
         hgn2CDWYp5+ohROpC1wv5KCqz7Yrz+ZNwbQCPopuqpyqAtjXr+b7fS+j4yEkvbkzFzCt
         9BR6X4ZVugFAxedUeUrEfOzXNa0t1OXX7NyMg0tQ0cC7d4pqXbHbEPAopwci58Vb8zB8
         Y2NQ==
X-Forwarded-Encrypted: i=1; AL+hErErGo5oLfLBnrmiM2XtISXouGvjonaFLrrxLrDccuGwUNgzmce9W4zL/+yJYF4sV/GwFqaUwm5TIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ1AEA4+ka5sFxyT8DAvrEOb77kbRbQy29EXjw9v5l+eZDfr3f
	+ttq/bZFaiKeKJTV97qPi6Upw7ChqL2lepBN9jQmX69WzMLd/FvSRkoSllOkcoeItFAMeO51LFS
	Rmt6Vkt1JIWpwG2LnfzTQjm8nCYesvpjF9Nnx2QozUwW1tMqFpqqLeL3/V1+OXA==
X-Gm-Gg: AZFdTZflodNY+N77tYA2bjlnt8Q+Gae1oL0mLJyijXe9/0290BSt+ExEvJfucGe3u8W
	RfgEhWVsjS6hI+rWZ9RPoJV8gLYscM8opnzEdg4FbHks54x/kjR226Et6ACpWxnJgQTnRSf00tc
	EdjqI3QfMAexc0AaSJGZA15rU7qdik+PaoNyPPUCJIRwTmJQ23D8BTLmHK/i9r3xJYGvfctI+u/
	b5FeZC8+rmf6o+bVgvipPkNJz9ReHCtYGgO3FqJGFz5/C36JTdf3wOuK6iBXgZaVKuWH67JK3uS
	SDpnlU+0oj60Xr3q6x5fptsFxL8yZodhgNDn5taYTDVp9CBVQ9Ip/5NkPlylCk3XNUAA4BpwuiF
	wqUBdsBvx/vBeldyVU+fyAi083mBmkBOnQQ0ECUW0gPMOxp8iTwUKgtELXxu8UHML0O9a
X-Received: by 2002:a05:6102:6cf:b0:7cc:2946:7f80 with SMTP id ada2fe7eead31-7db490b04cbmr1399447137.35.1796831288129;
        Wed, 09 Dec 2026 07:48:08 -0800 (PST)
X-Received: by 2002:a05:6102:6cf:b0:7cc:2946:7f80 with SMTP id ada2fe7eead31-7db490b04cbmr1399417137.35.1796831287616;
        Wed, 09 Dec 2026 07:48:07 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:2e9d:5648:516b:2d75])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm7561573f8f.54.2026.12.09.07.48.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:48:06 -0800 (PST)
Date: Wed, 9 Dec 2026 16:48:04 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, rui.zhang@intel.com,
        lukasz.luba@arm.com, anarsoul@gmail.com, tiny.windzz@gmail.com,
        wens@kernel.org, jernej.skrabec@gmail.com, samuel@sholland.org,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] thermal: sun8i: select REGMAP_MMIO
Message-ID: <axl4NH-M_n61ORYm@mai.linaro.org>
References: <20261130132741.84221-1-hppiscas@163.com>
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
In-Reply-To: <20261130132741.84221-1-hppiscas@163.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX1AOq1GGymBBT
 vP9nrB+0cX8H+kWd+IzJLGnexbgN8MESV9VGhIlaQeHqfX/FM/kv3HSSi0nBobgYAYVG/i2EoXc
 if0+hMvtsMcUitLIvcoSlAVglDHoAGU=
X-Proofpoint-ORIG-GUID: PID-NIxnhFKNCNyFu9Sxb_vR21t0Wl22
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b197838 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=Byx-y9mGAAAA:8
 a=Yhi1oHZ5zbdxLsb3pL0A:9 a=CjuIK1q_8ugA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: PID-NIxnhFKNCNyFu9Sxb_vR21t0Wl22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfXzwabXYEiCqJu
 DzwmhfD8XW1rIqoWQLw2zhy+vVaNMHgcEQbil3Gf+74t32oxd7T6Jc9eCAPgi5UegSRhgWGO5xD
 NuhSH1Dl+M55t38a9dkDBB/Fyb1e7f6dxDRqepUb8wwfcE9NYlLCvQYE4NvWvh9BcBUW67dAf8e
 rAl2Us1IQiOPnuW8VOoUtQEbDsBZKwKrVz7x0lprzqSimpAicnSk58Hi06gFEqqdH47+fa3Jf9p
 NWvmuqKsjmm7DdOB1RgVt1+4p470qPq74at9wJBxLfzJjjZ37tIEFCeGyQWzByPR5f2eugY06WY
 0hX/Tczh6KXHun2VmPvuCuRkNK5oFXQTC2JVygYIADvNb08rohg/duqO39m79ZBUfausvA5CbT9
 1IOy36v/SA/JCa34hjT0TV6SqUhFzEuA/SLZNj8S6Q7u8QQWqfhOoo4qVvLQULmfFxFfxK87q7k
 IRjXz+Rz78YA1RdJpuA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090058

On Mon, Nov 30, 2026 at 09:27:41PM +0800, Pengpeng Hou wrote:
> sun8i_thermal.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but SUN8I_THERMAL does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: dccc5c3b6f30 ("thermal/drivers/sun8i: Add thermal driver for H6/H5/H3/A64/A83T/R40")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Applied, thanks
