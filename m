Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833421;
	b=AW8CAve3t+fGWo/hmGf4vr2NL0AjldY0syae409OQGuD6i3kuOqHpHgY4yO3Q87Xph74
	 izNOTtXTVZP6WhkPNNe+39R/4uA+FBW7GWtovpLWdFrEyN0oChd3tZTjIYI1GTx8Opncc
	 HM8kNVqzHjOKXiw0XXhvtK/FEoUo5OwGMOvVSW6oenuhYlzvIodlk2T5j4obudOfLxc+y
	 gQyK6J40sHKQKKPCTUMIAvguixCrj/w2Qm/IFBQN5kpsS3ZELTjsbTV+hOMisYQdcqIY2
	 4MmHfrc8d4HxluKzrp37krJvl9+zQXryyDTwwRAWlkj4FKS0RYjewg36sqqmG6OYbJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833421;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=;
	b=BuGNilp4aS+YIdaQzqXwZhmHnSgiV3r11wAUtVV7HfZ18nVjR0KYxBR6GjFiBhmJgiI5
	 wld1f/XNRftoDcLYH2n+CTriLS93irNvLov8Y3ncQfPd/F7dUi2uQ76gwuLCJaIu5IKBb
	 TsysS4pTFJ3kTGPSfs697hS5siRk2UmlJLCuR7edL2HOdFalumcnaVDWvpoL4lYyw7pc5
	 1r513EchczJyGYMoJ28aceir0PCfMJdfSgmqHtNsNSTUoi91T6zKjB6UYzR2NTYFuMnzQ
	 AHxqtDVpakxK2nuWBSbRy+C24k93fWS2cConp+qIxVbLpPUEIHtI0Y6IlYdWsNo9Y5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIYwcKvO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMmqMzA+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BD1606A334
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 16:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28BD1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIYwcKvO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMmqMzA+
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9G5biA3665855
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 16:23:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=; b=PIYwcKvOTRKA8/II
	uS8UKGxyGwOwX2hA+ZVjMkCeqTB3bHn+PGZzVA9cG3dfWt56RN5T0katzsiAR743
	5JqIM49E9NQ+Lh38Z6DJJOtdvP8PeyL9asOdMA+hkK0NX6S0uWkEXFrqRhwB5LbP
	+cqzKIg3W6Z7yUQNv6C/d//rUo9MAoXhy6A4b++ExrVZ+X8jWQgWhw0r1y7jLv6F
	Jyby7y2nlUgf0CrL87HVBL1jVaMUD2wtMKz6+j0Vgwf6cQ7QFpE8QKY/WuVP8S/g
	X+6BEvqlE8s9mbNtcV61tGNVlLKnKnZfjdrvXyc93ovv0o1QFYYQj9sB78XK5uVQ
	5lDaMQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9abpu9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 16:23:38 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d3ad11f50so1927781cf.0
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 08:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796833417; x=1797438217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=;
        b=aMmqMzA+5vs+qFprajQMkKsjMSuLz/p2OKiXjE3gmOJbgURBqZ1F6LbgMAhEN+BUlE
         DI5xDmEAEzXBjFzvngF3mNOYKuGiNQqo8KOG8HGAlZM6WdDrd6NWtAmxWZuysf5rXJsH
         M+NNZwMDdgf0xuAeajZA7XnqGpw+VXqddKl7ukxnpg7ERg+SIb97gZbCOfj6KCLqss15
         MO++JV6EYPiOnkQWPI3Tae9CT4XzH8rQzHfjZp3ZT3q7zRj3Gm+UHZNhEaIoYQtALCpA
         jOppzBNLf65L6IhWsPThS7qzNmFxQt71Puca4XfzOJO5dI9sRFjW2Kvm07/Ef/fVQEe+
         3VJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833417; x=1797438217;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0e6qTogScJYe+CtUGsE6GHMiTDx8vL/+9bwhUzUFM1k=;
        b=Ax5gxwE7UTB3OeMfWm9RwlmblNZQ+iaKDVociFhHfNAXU2UCjeLQLg+bIZMyp8uhvT
         IQhZqEVfSQfSz4bJ4r0qpp2swdKDEG9z8iQIdn6UQE2SkvOr3sJIbkvGEqlWkVbRynwI
         9vEQW4Tz3xYM2uT+t65NYIct98WYYLoHemNpDqZwThGPEc03ngAMyktDwLFkQuVeCe1b
         qblgv6HhTxlE6Arcv/JN4P89Ncynbh055tgUyIhSM+30BeSCPMYWaaffl7lujEmlzo2J
         gj4gXQVtFgU5WKNKg6+sPCx7K5wHuoZ0Tyy/S3kTVNOnP2fKVnPqKYtkyLeLjkmNnyn/
         nPiQ==
X-Gm-Message-State: APuU4Z/jojhyB/vYN4JNreXRFVIB0LHFeYeVRYV5Ozi6/HnPawr3uvQn
	EHL+rRWJhyCkCISs6p9qAM1WIiPIHmpIm+W4kg8QjGUsy/LlyGl8YJaJAOTSnk7q3cmSfDiPMzv
	BZDAsu9P9PshcBMVkIkh4EdcYCq0+r9Gv46t0YlCRoAZCnI5fZPma7IQm3qOmfA==
X-Gm-Gg: AZFdTZde6mx4ZNEHr67bp2krrYf2dbIipO/6Aqb1ufhWnzWYwoqREqbmjVxCm1nusZb
	1lzTHNndYVzQU1TSswNWBs+entqbX9v8XkS/tmB56jdzSRrNbTiR0vM5t8xwkl0zAx5i98Y6vJu
	4qudbjlG4Ur3ZGOQhQ6Sdx/zB83vd/pYHLC37Hi/3ehZvnNFvuUyAnHgAYvlmMzCvxdlUGohBow
	8FiyGDzXZn0BKuxhNnwitabQ6FQOsnSMpXSeBv52MNOZ6aFvMfxi9EWibLaVxEu/R90kCAv58r0
	2hr1pnFBsVoF3ke6QIWhVw9wySErOTaIAzvJ6nOc5Ymc5/zFotlAG2/BkBHhevAYfLY3/JT70Yb
	tST3Q7DrYVXd09jk0XcgfJg4SH/e4ca7YSi1IHhHhvQkdJIO6k9GiTQIzv2lJqNWY4RT1lg==
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr27407311cf.1.1796833417187;
        Wed, 09 Dec 2026 08:23:37 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e84f9b1f2mr27406711cf.1.1796833416443;
        Wed, 09 Dec 2026 08:23:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c52d36sm92145066b.61.2026.12.09.08.23.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:23:35 -0800 (PST)
Message-ID: <82fd01b4-af5f-4ef4-9448-ece058522bf4@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:23:33 +0100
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
Subject: Re: [PATCH v2 1/2] dt-bindings: power: supply: Add
 qcom,pm4125-charger
To: Raj Aryan <raj.aryan@oss.qualcomm.com>,
        Sebastian Reichel
 <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, Rakesh Kota <rakesh.kota@oss.qualcomm.com>
References: <20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com>
 <20261126-smblite-charger-for-pm4125-v2-1-20656509518b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-smblite-charger-for-pm4125-v2-1-20656509518b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b19808a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=-Vrl9hGkI0eceBTUBAoA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: Q3T70e1QC_PvQgyhwX_Be0-AkOubD-KS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX0Kb1l1dFnr+N
 ZidymrGAGUR1OC9k4bUHOB1wDbcYqu3IlaKXMqO+Ci1jwOb7IURK+gTBUAx1Wv86wyRiBlqE738
 VIrlCqXJEpl0+az+ufswB9HPOS20UQHAuBJoDZZryoqN2i7qtnQghuahOpCcnLrgIlJsDzAD2Dz
 4XkqYI2ne5aaCsOX6IoW4Bn+6mD/8unWhrbQHgoz7ZDiNPWRh7cphK0lTdCSDZ8MqddSQkQonm8
 ocGGnZwN+2/AKD88bCQN2szDadVryeb/ceMqjvIt7ek+4R42ejik2sUr8t5KNHCUz9fWGSFI1nR
 yRsC7COu0lJH7d598tLl9f5dEWmnD5VOx3I8f6nQgNH2/H+ntPthl27j+TBgQU7M/QRcL6b3VW0
 +6thRtXTahN1dg3hZqRs2NxaWI9JiCdMRKm9g2+x+jyx5jok6c2/VdZWch6c3CQR/JUndPHYExs
 16Hmv357mrPxblnvwnw==
X-Proofpoint-GUID: Q3T70e1QC_PvQgyhwX_Be0-AkOubD-KS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX3KU3pEx3E6Rb
 +LijT6hswTQpzakRbsllw/qo/tmXB4wDBNxGHmxaOlzseoUWG7gAtt+iLaTCpQq0W+6V6e9ho9E
 zL/Hi8DtkZV1dhm6ldlkNe+VxaYAjwI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090061

On 11/26/26 12:00 PM, Raj Aryan wrote:
> PM4125 integrates the SMBLite switch-mode battery charger IP, which
> differs enough from the SMB2 IP already supported on PMI8998/PM660
> (separate SPMI peripheral bases per block, a different interrupt
> set, raw ADC-based JEITA thresholds) that it has no existing binding
> to reuse. Add one to describe it.
> 
> Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> ---

[...]

> +  interrupt-names:
> +    items:
> +      - const: usb-plugin
> +      - const: bat-ov
> +      - const: wdog-bark
> +      - const: usbin-icl-change

Downstream lists a whole bunch more interrupts, plus the USB ones
belong to a subdevice @1300, please describe the hardware
completely

[...]

> +            interrupts = <0x0 0x13 0x0 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x0 0x12 0x3 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x0 0x16 0x1 IRQ_TYPE_EDGE_RISING>,
> +                         <0x0 0x13 0x6 IRQ_TYPE_EDGE_RISING>;

The second cell spanning multiple IDs is a red flag

Konrad
