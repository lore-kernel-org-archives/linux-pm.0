Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076796;
	b=coqO4IOLyI5FhaYcUln6Lp3y4fKWxiWElEWAwxvzEFtu6JilaZXTSuukpCKDDiSe2MGt
	 Cj7HBf50szi5R+Hlohc2VPgFdonrtjtw9YwoL4UbP6BjhqlQhjbKXLNWsb8sjlHaQhIL/
	 aL5w4mvBIEFRWA6B5jKcGxt4aUlLXJC9cyCVcAIHztwiWK3E/RIS8O004MXhk4+lZ2GfV
	 B0O89zjK4NV7HcRPvdotQjENayThP9BjGPOtorkrBLvOGr/Ex458A5u6on7TqG5nPidQr
	 51VtCEMthZBG3lWUrMgZVnpdQ3/vlXUvzW7PxK50PrTQPkrjKZSwcVe4hacyuJV8tjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pos1yuP4CsYLqQjIqWF5iXl2JAeGUDvXLQ5bzgphJQA=;
	b=ywAGtrGg1ktUFhGY2jXy1Tav4EycvV7v9gLosZJlr5hYeuDBWbX55aTXBjsKKagJcjL0
	 mQRdocaoikw2P3GJKgAj2bILzlr3zpjJCSgAOI5vqBIW6ev/3VVQ8TlMj76j80MupQUsK
	 uo1SFOEfqwcKXQqT6xDLkHDeB+5j2Q3ht96XgLKN+TKF1pLucYnKqaXVlEBDavtRK6uTu
	 OfH1EQMTLjLtgD+r3bDaHKZE5p4pei1E7XRSYvrdmK74OsCa2sh1pb2t77Rw4uML5AUiR
	 SmZCmWgX1Uv8Brl3B2ANHa1cKKMXmozeKp1yfM/w6QtJvY3JdMTqQ/IRGqD0PbKsu3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R3vdY1H6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YzUYdaEV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E8E606A31A
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 22:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E8E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R3vdY1H6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YzUYdaEV
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQHPR1826581
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 22:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pos1yuP4CsYLqQjIqWF5iXl2JAeGUDvXLQ5bzgphJQA=; b=R3vdY1H6gZ4x7oid
	cHrxLgIKA+2+YWuQkVxLEUO1uLPmpmQQ18D5m/eDCPjI7WdlQftyaTNN4uOAU0ge
	EREnKZsUQQI1pVNuoWdHd37e4P/PWl/+9Nrmk+D4aqlN73SS2OxfNb1hfISAhJL7
	pFOuvvdS4abf3DD699QlNvHuMxSrK2B63HtYjIFGSL3y8VTPZl+G+KV0oHfvsxwa
	ycmPLFgVUlRAS1yQsHQW4JzRLeOYDXfa+gTsefPyHCE8UezM0sp50NJp+u+D2gvN
	PLgdyChLnSk/+I69p1lXfEzQFKQKDAX0N6tTwqWNgX4JMaJl18GGSj727XcjzjVH
	/3e0RA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3hdmw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 22:13:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f32050e72so2374264385a.1
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 14:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796076794; x=1796681594; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pos1yuP4CsYLqQjIqWF5iXl2JAeGUDvXLQ5bzgphJQA=;
        b=YzUYdaEVIyDKzY1OKzmrpyuLDoj/bLNZdyggb8r7lBewdBiXzcphAzlp1/RiI/w7zI
         G0zKWSYZi39wK0Sg2Eoayr0Ea0+uzFyNUOag+IPKbaup0oahPDW2OgXri93wXoPtuXkb
         PBHpibO5A+FrnwIXaxNVOXyBdxCNJ2HxfGTmsHjZAqBuPRl9ocHXa+XpmccwrknGHXii
         g2jfdKcEtoHqmkMstFFOMEU7o0bv1P1stOgixJA0w7g+mZNjh30f8zmykNZvpeRwH5Q3
         vq730xcVX5iWs+nrmuiJDSXzc4eG/YcgHkjcI3krcj8v61HRBjxp/PHIny8WW9szWFUD
         WoJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076794; x=1796681594;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pos1yuP4CsYLqQjIqWF5iXl2JAeGUDvXLQ5bzgphJQA=;
        b=sOJSHqtZQH7NFkV8hARTi56E73BgPqgVKPc66qs0LzxlQOJvZZR8GGmQWMm8hovoch
         OuxAgjKi2ysmYve7TZQyhrdj/lC4IgEHduANSPC3Ium6I1fhxgvK6IOjsqX1Yvy2mo6f
         Qos4DZzrwSDBSTH5/+bijDrlnAc+m5BMJPxo/NbQseewjHNk9BwWLh+NeaThUhOqIXQ1
         gH+7L92vR8z+UeecRdBrVBKPvN7aYJUMAYrQD8ClLM/vpsFoL2B48fZGCwpsOdFLp4Ds
         FWbHvLpxCpOXdfZnpZcCUFqTlrt/WmBzU7zVjHfjpfQVKfMSIhCl9d51K7tcC8WdmodV
         mfEg==
X-Forwarded-Encrypted: i=1; AL+hErEKBHuFvJpECfmVEE/r/+pX6WWzP81kQjxT5+iLv4yTKfWObDMMOJ6OGlptVmiorfnXMk79ckUmHQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9GN62toyCHXpoFr8ePeMok0dl2EudpLqAkPwNOZRMB9M0XxqsV
	+VYqvHioChLqHqf3q6wEumadXMRB0IKJ8MFFASfVqqgldEKXcQQ6vFXWKJl/oQqReSQgGBJwdoj
	tjotqa4NK5YEgdRwCye527j9iSS7Fmsll6aw1TzT7ptvgXi7cF6x4YCIJGiHSqA==
X-Gm-Gg: AZFdTZc8XQZVB549KInn4L2LeeUbJqsYZ06NzPW6l1GIIMrs/aISxR781HTDqjErCGB
	BjOxbzFGkEWuQYcSwARxUiQlco8GllZRkWrV5ikI3c/4Za3g1q3D+5lzdbaETCT1rQTD6+amYhE
	8XwZzFZKUkATv//tDgRj86UjRQgaecmWSILAmMKbkxvZCAvDK7nNOpiy3UyFDuBhAPnN95CXt79
	B8SeKndgg6IcaiRzbGqcKKQKQC556aygXGv981Ef59GbAwfkCPuiZoJCl9f45hgzUMLRYmGZrdg
	yTI5zHTF8sV1gRcY8yTIwD42VCjwvZ3KLEDV7vpCo+6mvxJ80N7NKBmHi15ubxMj4XoTNVsVnTR
	VPooikrES/7SwnD1uBlJcn4ylvkLr0G34A+BY6vbFm7DAiPFA7KINeJpNl4HEt/1eQhZhY1t4XU
	FNoo0wOfIbP4qDA8RoLXzErYlIW3zsxBqqSDo=
X-Received: by 2002:a05:620a:6081:b0:93f:3829:8492 with SMTP id af79cd13be357-949bab61af6mr6024351685a.78.1796076793877;
        Mon, 30 Nov 2026 14:13:13 -0800 (PST)
X-Received: by 2002:a05:620a:6081:b0:93f:3829:8492 with SMTP id af79cd13be357-949bab61af6mr6024343585a.78.1796076793203;
        Mon, 30 Nov 2026 14:13:13 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:1050:954f:1bcc:f59e? ([2a05:6e02:1041:c10:1050:954f:1bcc:f59e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b8e564e39asm30903374f8f.57.2026.11.30.14.13.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:13:11 -0800 (PST)
Message-ID: <9a87c420-4dcc-43ff-9205-066329c873e4@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 23:13:10 +0100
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
Subject: Re: [PATCH v1 00/12] thermal: Add multi-source thermal zone
 aggregation
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>,
        Lukasz Luba <lukasz.luba@arm.com>
Cc: Zhang Rui <rui.zhang@intel.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
References: <20261119094706.3439040-1-daniel.lezcano@oss.qualcomm.com>
 <CAJZ5v0hpem9Zi-LUYHUZV3zt74u2oZaW17dZFZ9umW-rxMKEHg@mail.gmail.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <CAJZ5v0hpem9Zi-LUYHUZV3zt74u2oZaW17dZFZ9umW-rxMKEHg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: RGJoKDff1PXjm3eGO0xKM9jklU_gYZ37
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4OSBTYWx0ZWRfX1gfqgJFrY/Qw
 K94MJsUTn31GwBROzLH3U4YClVt6xAQ52iYsJ+6hltIVAaEAyy5aRaVnq8VH/t8QbLb3JEVUndK
 FCw45rORGWStLnpWEXy6JDjlBUHy557FttLPanyiSEWZFdBTwpOJDDPXnSN1v1tvq0sIJ7d6VBP
 blsXbSdjRBTV7Ta26qpLqyHSoODMsQ3R6Hdq1D6uiJQT3Bauj7EHBgyB/gd4IhgNj7+f7WJx1x6
 4qNPXVu3ZCBAQ/nJOtkwxvLgx/ygYq3u8VZ/0lT/1Ziq2d28qvT82VZJd6Ei/M5375hpXcDa27v
 QT9NpwfAjsK8cNZ1thdihjdDPb+Gwdb2afnekkLc+3uPkuv4NDn9SWQwoeFcaGSZotGWQPs/BH8
 znRLpV679OZkgMBv1Nxm+dwp8XspS2pUE+kUGwNznYcrQNwKUmHzy1meXm89949QEfGR8lD5uJX
 7gPvYC5CwHQC1tWU82A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4OSBTYWx0ZWRfX4E0mbrQasD2N
 35BnVc3IvIizSX5oHZWqza100AWei1BVI8XIELPkPZg/w9/p08w5unDKX9RekpPtfkHIdFK1zfx
 vHPzr9yNu17byRaq1oX4j5N5TBNFsXQ=
X-Proofpoint-GUID: RGJoKDff1PXjm3eGO0xKM9jklU_gYZ37
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0df4fa cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=DgMVr-IAtYwPWcpdPtoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300089


Hi Rafael,

thanks for the feedback,

On 11/27/26 14:50, Rafael J. Wysocki (Intel) wrote:
> Hi Daniel,
> 
> Thanks for the series, but there are questions regarding it and some
> of them at a very general level.  It would be good to get answers to
> them and some agreement on the basics before going into any details.
> 
> I talked to Lukasz offline about it and we seem to have similar doubts.
> 
> On Thu, Nov 19, 2026 at 10:47 AM Daniel Lezcano
> <daniel.lezcano@oss.qualcomm.com> wrote:
>>
>> Thermal management may need to estimate a temperature that no sensor
>> measures directly. For example, skin temperature can be estimated from
>> readings near the processor, display and battery; an internal board
>> region's temperature from sensors around the processor, memory and
>> power-management circuitry; and the temperature surrounding the battery
>> from readings near the battery, charging circuitry and adjacent
>> components.
>>
>> Each sensor's contribution depends on its location relative
>> to the target region and the thermal paths connecting them. A linear
>> regression model provides a practical approximation of these
>> relationships: coefficients fitted from platform measurements weight each
>> sensor's contribution, while a constant offset accounts for the baseline
>> difference between the weighted readings and the target temperature.
> 
> No question about that, but it does not directly imply the necessity
> to do some sort of temperature aggregation in the kernel.
> 
> So what's the motivation here?  Why is the kernel the right place to
> aggregate temperatures in the first place?

First of all, temperature aggregation in the kernel execution context is 
not unprecedented as you mentioned below.

While these examples do not establish the need for every aggregation 
model to be implemented in the kernel, they show that platform-defined 
temperature aggregation is already supported by the ACPI thermal 
infrastructure.

The proposed DT-based implementation follows a similar principle, using 
a declarative description instead of executable AML code.


> We all know that such aggregation has been done in user space for a
> relatively long time, so what problem is there with that which could
> be addressed in the kernel in a better way?

The motivation is not that the kernel can perform temperature 
aggregation better than user space, but that it can use the resulting 
temperature directly within its existing thermal management infrastructure.

This is particularly relevant for embedded systems, where thermal 
regulation can be handled entirely by the kernel. The lack of 
aggregation support introduces an otherwise unnecessary dependency on 
user space. Moreover, feeding a user space computed temperature back 
into the thermal framework relies on `emul_temp`, an interface intended 
for debugging and testing rather than production thermal management.

Another use case is when an embedded controller performs thermal 
regulation but requires an aggregated temperature derived from sensors 
managed by the kernel. Native aggregation allows the controller driver 
to retrieve that temperature directly from the thermal framework, 
without involving user space as an intermediary.

In both cases, kernel-side aggregation enables autonomous thermal 
management, independently of the availability or reliability of user space.

This does not preclude more sophisticated thermal management strategies 
in user space, such as predictive thermal models, workload-aware 
policies or system-wide power budgeting. The intention is not to replace 
these mechanisms, but to avoid imposing a user space dependency when the 
existing kernel thermal infrastructure is sufficient.

>> This series provides common support for aggregated thermal zones, allowing
>> estimated temperatures to benefit from the thermal framework's existing
>> trip handling, governors and cooling policies.
> 
> What do you mean by "cooling policies" in this context, specifically?

I was referring to the existing cooling device bindings and the ability 
of the thermal governors to determine the appropriate cooling states 
when trip points are crossed.

"Cooling policies" is indeed redundant with "governors" and somewhat 
misleading.

> In order to use the existing kernel code, the trip points and cooling
> devices for those aggregate thermal zones would need to be described
> somehow. 

May be I'm misunderstanding but I don't see any reason to describe the 
trip points and cooling device bindings differently from those of a 
single-sensor thermal zone.

However, mixing interrupt-driven and polling-based sensors requires 
particular attention. Translating aggregate trip thresholds into 
individual sensor thresholds is not straightforward, as the aggregate 
temperature may cross a trip point without any individual sensor 
crossing its programmed threshold.

For this reason, I would suggest restricting aggregate thermal zones to 
polling for now and addressing interrupt-driven aggregation separately.

> Also the aggregation coefficients used in this series would
> need to be provided to the kernel so it knows how to do the
> aggregation.  DT seems to be the only potentially viable source of
> that information, but I'm not sure how realistic it is to expect DT
> providers to produce sufficiently accurate information of that kind.

Determining accurate aggregation coefficients requires platform-specific 
thermal characterization, regardless of whether the computation is 
performed in the kernel or in user space. Moving the computation to user 
space does not address the accuracy of the underlying model or remove 
the need for the platform vendor to provide that information.

Platform vendors are also in the best position to characterize these 
thermal relationships, as they have knowledge of the mechanical design, 
sensor placement, materials and thermal paths.

>> It has two parts: thermal
>> core support, which makes aggregation available independently of the
>> firmware interface, and OF support, which allows platforms to describe
>> aggregated zones in Device Tree.
> 
> In my view, OF support is key here because realistically there's no
> other way in which the kernel can expect to get the requisite
> information.
> 
> In ACPI, it is already possible to define thermal zones based on
> aggregate temperatures.  It is only a matter of providing a _TMP
> control method doing the aggregation and defining a thermal zone
> around it, and there are no limitations related to linearity, the need
> to create a thermal zone for every sensor involved etc.  This means
> that on platforms using ACPI there is no real need to do temperature
> aggregation of the proposed kind in the OS, at least in principle.
> 
> Given the above, it might be better to introduce a thermal sensor
> abstraction into the DT bindings and define thermal zones around those
> sensors individually (single-sensor) or in groups (multi-sensor or
> aggregate) without modifying the non-OF part of the thermal core.
> Wouldn't that be a viable approach?

Yes, that's a very good point. I hadn't considered the ACPI perspective 
when designing the aggregation mechanism, and I agree that keeping it 
entirely within the OF layer makes sense.

Interestingly, the thermal sensor abstraction is already present in the 
DT bindings but has never been fully implemented. Building on that 
abstraction would also remove the need to instantiate a thermal zone for 
every sensor involved in the aggregation.

Restricting aggregate thermal zones to polling for now should further 
simplify the implementation.

>> This series introduces support in the thermal core for deriving a zone's
>> temperature from a weighted combination of existing thermal zone
>> temperatures and a constant offset, reusing the readings already provided
>> by sensor drivers.
> 
> This sounds nice, but only until you realize that whoever is going to
> register an aggregate thermal zone will need to know in advance which
> (already registered) thermal zones they want to aggregate and how
> exactly to do it.  This requires information very much beyond anything
> existing and tight control on what gets registered and when.  It may
> not be generally achievable, so is this not a problem?

Yes, the registration dependencies are a valid concern, and I think your 
suggestion to move the aggregation to the OF layer and decouple sensors 
from thermal zones is a better way to address it. The dependencies would 
be known from the DT description, leaving the OF layer responsible for 
resolving them as sensors become available.

The main difficulty with the OF-only approach is that 
devm_thermal_of_zone_register() tightly couples sensor registration with 
thermal zone creation.

A DT may describe a single aggregate thermal zone without individual 
thermal zones for its contributing sensors. In that case, we need to 
address:

  - Sensor registration order and creation of the aggregate zone once 
all sensors are available.

  - The API return value when no individual thermal zone is created.

  - The existing sensor callbacks relying on a thermal_zone_device 
pointer and its private data.

  - The lifetime of the aggregate zone when any of its contributing 
sensors is unregistered.

The challenge is to decouple sensor registration from thermal zone 
creation without introducing a new registration API or requiring changes 
to existing sensor drivers.

One possible approach would be to maintain an internal sensor registry 
in the OF layer, populated through the existing 
devm_thermal_of_zone_register() interface. Aggregate thermal zones would 
be instantiated automatically once all their referenced sensors are 
available, regardless of their registration order.

That is more or less the current implementation in this series except it 
relies on thermal zone instead of sensors directly.

However, automatic registration prevents us from passing 
thermal_zone_params at registration time. We would therefore need to 
introduce an interface, such as thermal_zone_device_set_params(), to 
configure these parameters after registration, and export 
thermal_of_get_by_name().

This would allow, for instance, an embedded controller driver to 
retrieve an automatically registered aggregate thermal zone and 
configure its governor to hardware_governor, independently of the sensor 
registration process.

> Moreover, the linear aggregation assumption this series is based on is
> not generally applicable to temperature aggregation, especially in
> cases like skin temperature estimation mentioned above, so is this
> approach really sufficient to cover those use cases?

Regarding linear regression, it is not intended to cover all temperature 
estimation use cases. It is a trade-off between the accuracy of the 
estimation and the complexity of the model. For platforms where a linear 
approximation has been characterized and validated over the relevant 
operating range, it can be sufficient for thermal regulation.

 From a physical standpoint, a weighted combination of temperatures 
corresponds to the steady-state solution of a thermal resistance 
network, assuming constant thermal conductances and boundary conditions. 
Linear regression provides an empirical way to identify the coefficients 
of this model. Introducing thermal capacitance extends the model to 
account for heat storage and transient thermal behavior, while 
preserving the original formulation as its steady-state solution. Linear 
aggregation is therefore a mathematically and physically consistent 
starting point that can be progressively refined to better approximate 
the actual thermal behavior of the system.

The current implementation defaults to an arithmetic mean when no 
aggregation coefficients are provided.

As for maximum temperature aggregation, the corresponding mitigation is 
already achievable through the existing cooling device arbitration 
mechanism. Individual thermal zones sharing the same cooling device will 
result in the most restrictive cooling state being applied, provided 
they have equivalent trip points and cooling mappings.



