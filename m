Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805638;
	b=h7uHOkyGQai8XZb304S8um5lZKn6EGX/N7ONY1GTsW60eNEPuLMrBO23+NTNCDjzSiSu
	 ltS9AWwiHO28ZBTBQeYwDZEXMaPQEDUbrsUEGee51jy1/XnjLwI1IdQNuKeiRcAVl22t0
	 jHnLlZ2xGt23x2KL+xP0/phyVG6zDfgWofDlxe0gJ50njVKLWTrs0Yxo5y6B4MLZPRJge
	 /Ogakd7Z2bYczgGE0+dpYgg9am5AATd+pJFxO4Ecn29zhDokftsUhNN8Mfnt9x8ynw53l
	 ci3rwPvTXM/QGtJA5wD0NlI7Ea5g3WGXCvbExGA2Oz+gGK/gSLeJ593CJ4479yzUL/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bzR7R08qy0VOZdXg7ZYg6RaB9T/+ozB2Nkq5zw3fsEo=;
	b=lqAPLvImOrGOFIwCbAB7TYr5VcdVgIFIH4O45smHojJA+j2yi8inLVdgHj4EELE1evXk
	 cdVQu3mq3U1UasfduOyRUAJSoe87CISYH3+5g9+hjhcf1FYXNUNRbkfjlGyO3ogq5fI/x
	 SlvGStqn485V4+aOD8ilCmfodEdX7IlrygdCaabr8tj+PGyLlsBrNutN3FBV1Hg6msGbt
	 uQmlKl4VosAlUUToO9XyaZ4PBZxdmaVbbZabN4nA7RtmY2naMHhF+PnmiS0FltUeVn9o+
	 eERd0Wx+i/DtX/9pGIblr6BmiKQGnZvWKPAvCcCe3ZkGNBWE4FddkHUWhcB8LAYTHSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Tniyg/hY";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gdJrs4l3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B341E606A68C
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 08:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B341E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tniyg/hY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gdJrs4l3
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97ajOI1843181
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 08:40:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bzR7R08qy0VOZdXg7ZYg6RaB9T/+ozB2Nkq5zw3fsEo=; b=Tniyg/hY3p9Zo7J0
	y/EDkmnwlzNWy0MfMZ+RsG1qRWLXqFRsY6rhdoc0QVsv647+1krexPFd0Wv6zhjU
	MgoI6XqwDor3Y81kzd1sCybMw9BPczoYm0O+moJO0fQWBcEH9YHDjxbxH7enEelE
	LVYiNiqK5PQicyb2KhHT0nKIa2LvcLA2+/tSYTb7EJSisn4rV254+F2PaONoeRjT
	JAan55K8o9DHKKewLBnhrX5zsA2rpTEIjDKHucexaZSnaTDOT6JcpP3PAneUZA+n
	rPHpdqP9Pi4JTjKkbJ+2O+DU3NZCZbCEOwAC9aSdlZ+wYw8S67yTnEi7Mi3ASBB8
	rU3fgA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtchaae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 08:40:36 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db10ddf63fso107148137.1
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 00:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796805636; x=1797410436; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bzR7R08qy0VOZdXg7ZYg6RaB9T/+ozB2Nkq5zw3fsEo=;
        b=gdJrs4l3OAswECXSi/ZbCoiQqF8wVMBbmtOCdBIJXS9ZWPVLrvNI5OBZTme/xUgDdg
         MChV2SfuasijeItFzp7Kvo16hix+xUasvhyFmxPI5ycWd16KI5OCzYe5DJc4L/jz7c1y
         i7teunMopqklvGMVBQ4n8yYin1Jaea5z2BidJAyF7ze/Ngju7TmUDaWzWO5dxR98qftH
         rJEa4p84k3I/d/Y52QQ3GIup8Xc0qFDF/FKrDVuG6wKLJ6BrBWaq4CkNkOqHIWxdyd7P
         HLoq53iZdiLcXXXCE9bizQnvCt+hm0EoClGuS3De355k9kk2p9AGSXo2coi5cCIO6YmV
         WSow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805636; x=1797410436;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bzR7R08qy0VOZdXg7ZYg6RaB9T/+ozB2Nkq5zw3fsEo=;
        b=BR2sEcly/H13BJADRyvAk4OIMuFfdvAOEZ/SeTly3Tp2i+iZfeK45sLK+1PxJJw36M
         A8hF4Uz+kSgjG9zdv+f0S30db76ZU93FKMgH1NDArctD2855ZQTn3TLkWce69f/MkxjT
         VfWIkR4KFerdCzoTjw/rQ9frg26iUwbwHcNM8ND4UU+7BcIUc4yeWJh/ElXMzv2dSBmi
         r85eD93nsr9GAXjvfBELUKuNBryF6yb4qMaR5gylRa7oWuPsGF5F75EM8Mpg0+XFjqFt
         b0+qYGW4IxGDAAEaqVzf98lunfa6/frqzhK9HaJnoD7xUW1cc6Y5Aaq8SgrnX0Atnlqy
         jg/g==
X-Forwarded-Encrypted: i=1; AL+hErEkkbCMaA3aX0wFF+W0bVMmH7ata+u8kqBoB7+vQx6MYjOde38+LTXHxIADhcTV8qM8c5gBHy1m8w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHix//dyCf3CQJTdPECiX1XaEpPzWmiHzbHliD7OaYMcy2myp1D
	4o6jquTClCSQss0WJYFWHgrFsIBY1Txs3AzRekKy8y9RWxvdo4UM1O8CmeXq/EnHVczNCFBm33Q
	wH03ajPSFXMMwg5FswMWJM4dN822IoZIL4ozVC7Jmp+ytjqo1fVzGpFhIaR+uRQ==
X-Gm-Gg: AZFdTZdzUg8QtNXFac/SIeA76zgQ6afbt7NyW+PY2htTsgUpltY3m8upyj7kCQQ0XJv
	m3koCp9UphwHZl5uMUwhfuI6JlbGva9f9TsayzKEvp7baoQx046s+dqYKYeJuoya+r/A0/ipPEQ
	cq039HVwwIiPMGzC94iKR48U4w/zmEvEXc6qVQ0ysMdLPleKtjw8MPJ+kMftFuOtvmJGz9bOdVG
	OzvLVYMND1yxNWhJ+IWaQlLGnXvb7lnln4S1OtAZiRzeV6bW0C+xM4kQq33EM8Tpui8XNYo+Qvj
	6Tupz09hKY5psnzEXc+6e2jBFQ6z3D8Y6S60KXfC8IBNldxuXMxdwXsVBdkTIP11z+5MdJfJQXU
	XJE3c/b1bAjEYyIRz8ScEL3wK+OBhAXbbybCJOxVSfg8wPx7NXS43NFk2zLYItu0KO7K9QeXzxM
	oT0yPSqgQ/7ouVteT+t0b6GkbQnPESzeL+vQ==
X-Received: by 2002:a05:6102:6a8b:b0:7db:341e:8da8 with SMTP id ada2fe7eead31-7db48f2122dmr635790137.21.1796805635842;
        Wed, 09 Dec 2026 00:40:35 -0800 (PST)
X-Received: by 2002:a05:6102:6a8b:b0:7db:341e:8da8 with SMTP id ada2fe7eead31-7db48f2122dmr635784137.21.1796805635265;
        Wed, 09 Dec 2026 00:40:35 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:2e9d:5648:516b:2d75? ([2a05:6e02:1041:c10:2e9d:5648:516b:2d75])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671642sm4407996f8f.26.2026.12.09.00.40.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:40:34 -0800 (PST)
Message-ID: <bd48a0ee-d9d8-4437-8f10-3fdd936b6334@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:40:33 +0100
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
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>,
        Lukasz Luba <lukasz.luba@arm.com>
Cc: Zhang Rui <rui.zhang@intel.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
References: <20261119094706.3439040-1-daniel.lezcano@oss.qualcomm.com>
 <CAJZ5v0hpem9Zi-LUYHUZV3zt74u2oZaW17dZFZ9umW-rxMKEHg@mail.gmail.com>
 <9a87c420-4dcc-43ff-9205-066329c873e4@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <9a87c420-4dcc-43ff-9205-066329c873e4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: PeJbS84J9sNWfeHNnAZfuEUOIxGB1I15
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX1TYLj7UbhfH8
 Uv4ojIKOMzn8hydeZb3g3QCTS5YiIowHrR2fIPx3YkSPTeFXfln9YOh2JF5G9mEyDRdYapg1X7v
 7xWMuxK0C0PNI+07y/s35lAcRU8IAB4=
X-Proofpoint-GUID: PeJbS84J9sNWfeHNnAZfuEUOIxGB1I15
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b191404 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=JLxAw2iIL1mEzpfsldAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX2vWH/oeQzzOB
 dbA9xIr8azyiCMIEWHissV38INdU9qV5Y2XSVl71ZYOLp3TbDzFR5zKpi+54bqFBPOlTp1EoQo8
 dcdyzYvKRBOKx4DRG7AxS/Qc0giDxHh81SiN4GvHnqbohjjSpsCNTPYjWvJ6UNA7nzX3AdoRluD
 04DgohdjCUbmE2irA3f//W/zFDpoXkpSnSOzkbwuwyOQioYTi507r5usLvtBDjMAEVhRLluY7K7
 YFiD/OqE1N2yJgwaXpSxaxLAcEWKLeKb+3u1/izeG5/8TCp29M0fEJ5mfaa7bmOVIxsUouc6MBn
 y9LzJhaskNFuBH9+qPMZ45PECvPqNbBJk9c2nD6CFNaqzH8tAmttpIpjBOen8maXpBfKa7kM21H
 VDc24C6hfkQcDEYyaYnyTrtPOk0Ekfynf0pGOwWiWrCU6zCnb+4UEbxWhef3JADmxh9Z+F6sxsr
 dg9d5HYqHNOMwe/mDYA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090030


Hi,

before starting to rework all the series, can we confirm we are ok with 
the approach ?



On 11/30/26 23:13, Daniel Lezcano wrote:
> 
> Hi Rafael,
> 
> thanks for the feedback,
> 
> On 11/27/26 14:50, Rafael J. Wysocki (Intel) wrote:
>> Hi Daniel,
>>
>> Thanks for the series, but there are questions regarding it and some
>> of them at a very general level.  It would be good to get answers to
>> them and some agreement on the basics before going into any details.
>>
>> I talked to Lukasz offline about it and we seem to have similar doubts.
>>
>> On Thu, Nov 19, 2026 at 10:47 AM Daniel Lezcano
>> <daniel.lezcano@oss.qualcomm.com> wrote:
>>>
>>> Thermal management may need to estimate a temperature that no sensor
>>> measures directly. For example, skin temperature can be estimated from
>>> readings near the processor, display and battery; an internal board
>>> region's temperature from sensors around the processor, memory and
>>> power-management circuitry; and the temperature surrounding the battery
>>> from readings near the battery, charging circuitry and adjacent
>>> components.
>>>
>>> Each sensor's contribution depends on its location relative
>>> to the target region and the thermal paths connecting them. A linear
>>> regression model provides a practical approximation of these
>>> relationships: coefficients fitted from platform measurements weight 
>>> each
>>> sensor's contribution, while a constant offset accounts for the baseline
>>> difference between the weighted readings and the target temperature.
>>
>> No question about that, but it does not directly imply the necessity
>> to do some sort of temperature aggregation in the kernel.
>>
>> So what's the motivation here?  Why is the kernel the right place to
>> aggregate temperatures in the first place?
> 
> First of all, temperature aggregation in the kernel execution context is 
> not unprecedented as you mentioned below.
> 
> While these examples do not establish the need for every aggregation 
> model to be implemented in the kernel, they show that platform-defined 
> temperature aggregation is already supported by the ACPI thermal 
> infrastructure.
> 
> The proposed DT-based implementation follows a similar principle, using 
> a declarative description instead of executable AML code.
> 
> 
>> We all know that such aggregation has been done in user space for a
>> relatively long time, so what problem is there with that which could
>> be addressed in the kernel in a better way?
> 
> The motivation is not that the kernel can perform temperature 
> aggregation better than user space, but that it can use the resulting 
> temperature directly within its existing thermal management infrastructure.
> 
> This is particularly relevant for embedded systems, where thermal 
> regulation can be handled entirely by the kernel. The lack of 
> aggregation support introduces an otherwise unnecessary dependency on 
> user space. Moreover, feeding a user space computed temperature back 
> into the thermal framework relies on `emul_temp`, an interface intended 
> for debugging and testing rather than production thermal management.
> 
> Another use case is when an embedded controller performs thermal 
> regulation but requires an aggregated temperature derived from sensors 
> managed by the kernel. Native aggregation allows the controller driver 
> to retrieve that temperature directly from the thermal framework, 
> without involving user space as an intermediary.
> 
> In both cases, kernel-side aggregation enables autonomous thermal 
> management, independently of the availability or reliability of user space.
> 
> This does not preclude more sophisticated thermal management strategies 
> in user space, such as predictive thermal models, workload-aware 
> policies or system-wide power budgeting. The intention is not to replace 
> these mechanisms, but to avoid imposing a user space dependency when the 
> existing kernel thermal infrastructure is sufficient.
> 
>>> This series provides common support for aggregated thermal zones, 
>>> allowing
>>> estimated temperatures to benefit from the thermal framework's existing
>>> trip handling, governors and cooling policies.
>>
>> What do you mean by "cooling policies" in this context, specifically?
> 
> I was referring to the existing cooling device bindings and the ability 
> of the thermal governors to determine the appropriate cooling states 
> when trip points are crossed.
> 
> "Cooling policies" is indeed redundant with "governors" and somewhat 
> misleading.
> 
>> In order to use the existing kernel code, the trip points and cooling
>> devices for those aggregate thermal zones would need to be described
>> somehow. 
> 
> May be I'm misunderstanding but I don't see any reason to describe the 
> trip points and cooling device bindings differently from those of a 
> single-sensor thermal zone.
> 
> However, mixing interrupt-driven and polling-based sensors requires 
> particular attention. Translating aggregate trip thresholds into 
> individual sensor thresholds is not straightforward, as the aggregate 
> temperature may cross a trip point without any individual sensor 
> crossing its programmed threshold.
> 
> For this reason, I would suggest restricting aggregate thermal zones to 
> polling for now and addressing interrupt-driven aggregation separately.
> 
>> Also the aggregation coefficients used in this series would
>> need to be provided to the kernel so it knows how to do the
>> aggregation.  DT seems to be the only potentially viable source of
>> that information, but I'm not sure how realistic it is to expect DT
>> providers to produce sufficiently accurate information of that kind.
> 
> Determining accurate aggregation coefficients requires platform-specific 
> thermal characterization, regardless of whether the computation is 
> performed in the kernel or in user space. Moving the computation to user 
> space does not address the accuracy of the underlying model or remove 
> the need for the platform vendor to provide that information.
> 
> Platform vendors are also in the best position to characterize these 
> thermal relationships, as they have knowledge of the mechanical design, 
> sensor placement, materials and thermal paths.
> 
>>> It has two parts: thermal
>>> core support, which makes aggregation available independently of the
>>> firmware interface, and OF support, which allows platforms to describe
>>> aggregated zones in Device Tree.
>>
>> In my view, OF support is key here because realistically there's no
>> other way in which the kernel can expect to get the requisite
>> information.
>>
>> In ACPI, it is already possible to define thermal zones based on
>> aggregate temperatures.  It is only a matter of providing a _TMP
>> control method doing the aggregation and defining a thermal zone
>> around it, and there are no limitations related to linearity, the need
>> to create a thermal zone for every sensor involved etc.  This means
>> that on platforms using ACPI there is no real need to do temperature
>> aggregation of the proposed kind in the OS, at least in principle.
>>
>> Given the above, it might be better to introduce a thermal sensor
>> abstraction into the DT bindings and define thermal zones around those
>> sensors individually (single-sensor) or in groups (multi-sensor or
>> aggregate) without modifying the non-OF part of the thermal core.
>> Wouldn't that be a viable approach?
> 
> Yes, that's a very good point. I hadn't considered the ACPI perspective 
> when designing the aggregation mechanism, and I agree that keeping it 
> entirely within the OF layer makes sense.
> 
> Interestingly, the thermal sensor abstraction is already present in the 
> DT bindings but has never been fully implemented. Building on that 
> abstraction would also remove the need to instantiate a thermal zone for 
> every sensor involved in the aggregation.
> 
> Restricting aggregate thermal zones to polling for now should further 
> simplify the implementation.
> 
>>> This series introduces support in the thermal core for deriving a zone's
>>> temperature from a weighted combination of existing thermal zone
>>> temperatures and a constant offset, reusing the readings already 
>>> provided
>>> by sensor drivers.
>>
>> This sounds nice, but only until you realize that whoever is going to
>> register an aggregate thermal zone will need to know in advance which
>> (already registered) thermal zones they want to aggregate and how
>> exactly to do it.  This requires information very much beyond anything
>> existing and tight control on what gets registered and when.  It may
>> not be generally achievable, so is this not a problem?
> 
> Yes, the registration dependencies are a valid concern, and I think your 
> suggestion to move the aggregation to the OF layer and decouple sensors 
> from thermal zones is a better way to address it. The dependencies would 
> be known from the DT description, leaving the OF layer responsible for 
> resolving them as sensors become available.
> 
> The main difficulty with the OF-only approach is that 
> devm_thermal_of_zone_register() tightly couples sensor registration with 
> thermal zone creation.
> 
> A DT may describe a single aggregate thermal zone without individual 
> thermal zones for its contributing sensors. In that case, we need to 
> address:
> 
>   - Sensor registration order and creation of the aggregate zone once 
> all sensors are available.
> 
>   - The API return value when no individual thermal zone is created.
> 
>   - The existing sensor callbacks relying on a thermal_zone_device 
> pointer and its private data.
> 
>   - The lifetime of the aggregate zone when any of its contributing 
> sensors is unregistered.
> 
> The challenge is to decouple sensor registration from thermal zone 
> creation without introducing a new registration API or requiring changes 
> to existing sensor drivers.
> 
> One possible approach would be to maintain an internal sensor registry 
> in the OF layer, populated through the existing 
> devm_thermal_of_zone_register() interface. Aggregate thermal zones would 
> be instantiated automatically once all their referenced sensors are 
> available, regardless of their registration order.
> 
> That is more or less the current implementation in this series except it 
> relies on thermal zone instead of sensors directly.
> 
> However, automatic registration prevents us from passing 
> thermal_zone_params at registration time. We would therefore need to 
> introduce an interface, such as thermal_zone_device_set_params(), to 
> configure these parameters after registration, and export 
> thermal_of_get_by_name().
> 
> This would allow, for instance, an embedded controller driver to 
> retrieve an automatically registered aggregate thermal zone and 
> configure its governor to hardware_governor, independently of the sensor 
> registration process.
> 
>> Moreover, the linear aggregation assumption this series is based on is
>> not generally applicable to temperature aggregation, especially in
>> cases like skin temperature estimation mentioned above, so is this
>> approach really sufficient to cover those use cases?
> 
> Regarding linear regression, it is not intended to cover all temperature 
> estimation use cases. It is a trade-off between the accuracy of the 
> estimation and the complexity of the model. For platforms where a linear 
> approximation has been characterized and validated over the relevant 
> operating range, it can be sufficient for thermal regulation.
> 
>  From a physical standpoint, a weighted combination of temperatures 
> corresponds to the steady-state solution of a thermal resistance 
> network, assuming constant thermal conductances and boundary conditions. 
> Linear regression provides an empirical way to identify the coefficients 
> of this model. Introducing thermal capacitance extends the model to 
> account for heat storage and transient thermal behavior, while 
> preserving the original formulation as its steady-state solution. Linear 
> aggregation is therefore a mathematically and physically consistent 
> starting point that can be progressively refined to better approximate 
> the actual thermal behavior of the system.
> 
> The current implementation defaults to an arithmetic mean when no 
> aggregation coefficients are provided.
> 
> As for maximum temperature aggregation, the corresponding mitigation is 
> already achievable through the existing cooling device arbitration 
> mechanism. Individual thermal zones sharing the same cooling device will 
> result in the most restrictive cooling state being applied, provided 
> they have equivalent trip points and cooling mappings.

