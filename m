Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326874;
	b=IEqzUZYnCsCCHg1i+ALNb5dFvkfKP0OWcqqIEIoohSlmEB4Uif1qm9149mziYKTYtpcz
	 CrQXhircZ1nI6OuluKkPP1LYJV6Xi1f4gdMyq4Yv7wAoaSf50ebWQP9cjEMYyITkacUHp
	 ykL/GEcIZ0xGD+FJzZxOgmws8auas0NjwZR+RGQnijNB21xl/gaARryQK/eQ/2tYJ+MaB
	 bTcULGOqr1hIs508JNqwdomq/sqFrNSaJUo9BZX0RoFcfIqlr2/SEBY6xzilPChFeetFr
	 g+inx9nI1YHEGze5gYAi9rIOORuPO3MpvgP+YMMdU47azANhLrjuH/JXPYS56nHKOzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=;
	b=rSYVkzaim5vs8F0jhchZq2Y0FQEDPmei2q3uKPiuEXUMPtSLGnMLBrHqWPMV4F7+B/h+
	 9p37vNwchRGAP0AgIFzaWALGBjipKPNTH75/lf9aA4C2BKcTNXQRliYQlasSXqUsLzhTT
	 3x+Zy2Buse4vkn0fxY2zvKHD3OY/FKttFM4a1uQPyHvl27FYtXq/aw7Ya1Pk+4M/+70r6
	 oWK8YXsh2PBvtrmUphgT2o69S8yGEvPZlNIaAxS1okHX8o5oFg7sNVEwULCRH6lDhM966
	 m2Iz2I53W46qnA8c8YpST0yWSh24GI4k/xwKOGioRwtFnJpxgLnI+7LhRnosleojXBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dQ4YGdBy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBI4iPpu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D76606A322
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0D76606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dQ4YGdBy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gBI4iPpu
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53O5Y144941
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:27:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=; b=dQ4YGdByaIBFrUdD
	Q16SNFdYJke9a4HJc2n/ykwE8FA+HmxHZC8wI9PsB9E9eefNk2BSll7wQ3r6dhBO
	odU0U5D+ducIu+ia2ruYAvAhVJDMvmtIzYl6js5KeZJPBa1xGO03yj46Ywb8uwQp
	0RIRR2kBW1qJ+DW8e6FomQPs39YAaVWGss/cr9560jF37n52U5ha1PVDlJwHGdcW
	BsPWg9OEE0mReG6a2/DX5LUIO+VzOmW2FnDaH2qGYWPcWfixuIcPHawTW5lSxHk4
	4MqQRu5rns+EnFsNG8/bx2uqP8JKX73lQnSVU/fK1tfRmY25OYL74hUuIOLyXIsp
	EpCk3w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mh20f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:27:52 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc507006bso1456121cf.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 01:27:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326872; x=1797931672; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=;
        b=gBI4iPpuvphmHA9CBeG2HR2nY557S+YQWoN7IjWbYtxSySX+ktDS/bMmBWdZiDu57q
         Z3t39Pl0xqRIksEpK+w3hSEKS+6aKGleDEuCed1uk8GAfWnua4HiqgGwKVkAdAKk5bbE
         aaZMp7z4N1D/DL+Z1yCmaUapCRvQHOIaSGUhbteeqWkxlHRGAKBcd1A1piYPMXAkjyOF
         kZD1EhztcXrPbGqAzPn+Has8R9MIQLGF/7gT7PuuUL7QoMP21BgA2uYzNvBwOxdTGsiT
         2DFBTHpiRG6jtFO01BvdAhl8kizbaOAVvunTaRK/K7TYCE9ZZx96T75x9SLFZpBh6vgP
         PVRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326872; x=1797931672;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=taFHOW6ciSjmgyaRnPXlFDeJqlMgLrnAuB5jQr9Dlq8=;
        b=Kl0e0tco74igIJEg0ZXG0HJQI7rJlcrbSMg8iUO5YTPsKLLWQIqexrVRBtjT7dBDXM
         h4IX5Vv+UFUYX41F1HmReoDkUPRkivjO/vAxJXZ4mGHH25AmAWfdoACKNUo65JH2Sd6z
         a6SeppBlulcKszpUDtc/RrmYOUorstTPWJ7uBkhmSOkuO2B8u7OrHYnLbObH+zLyuP7C
         R2AC9DsjUf1dcm4lLQxE5K1Mbb5bI6wP9k38V5ifGQfWsud4aDZNdHbXRtNXrUE9XJmU
         XIHdNC4qd+ESMbFJhckfhCWJfalfq6SGSxljR1dOtyMir+5RJ+yPeB7ZkKIokqPU4Wh5
         yU0Q==
X-Forwarded-Encrypted: i=1; AL+hErGgOmDCGUvB6qAolI/806uLB7KK9mgU4MmJ1iuvd1I1DH+ICZqinKaWk3nuzi0wW0nL6M/uCsm/SQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z89VF1tjfWdCtXHjc8aXGJn4YdI98KqTAz5gE+joijKyDbogTwn
	oz3frot5c7gDq+wcuo1kSwtL+9YBWg/ImJkpTl+/pAzDKELhosKZV/Q83q7P0m94dh5C0s381KD
	KLCewJFgS8eXqrvrXB7hZFtlYecYmvA0nE9tzwvK+pGpLi2a+J1+HLNqM/lZ5jA==
X-Gm-Gg: AZFdTZeMAu8w5XQD2nzv3mK8sufbULf+tMm/V587d9Jw4qbcNQNceheIXSbbzaqRkO1
	+mGHR0tJil46Vkk6lLIRrmvY4gZ1643kZPM4xHjr6S1GBfEVGzOMHPCqmHPrzjGMH6KC+SyJVgj
	lojSbPdJ5zorGvkmelzmm+1ohXrUXCtwlcMA7hDpxCOzFlhYOMbb51gMB5T2v+M7LDCCmWh5uCi
	igAV/5zbic1DLCSN1w2CPGckXVEgueQqsZYkWjT0yyOEQ44UKkh8FPVZc7RFQV6960Cc1UKyUwi
	kqsofxEIH1TfYjywO6CpFnPQzIiAWCGf7d+pH4c91/oMyKHC5d4LMah8i9X9wHCwJWbQQIXzyL0
	dxLiTHI6SEz7uzqzV49He6h7MYyET+T+dUPLWo4jc4PNWpEzh2/B/gx8VOy+A0weCa96KONo=
X-Received: by 2002:a05:622a:2590:b0:55c:ce7f:400d with SMTP id d75a77b69052e-5602fdd6e9fmr38340441cf.3.1797326871875;
        Tue, 15 Dec 2026 01:27:51 -0800 (PST)
X-Received: by 2002:a05:622a:2590:b0:55c:ce7f:400d with SMTP id d75a77b69052e-5602fdd6e9fmr38340121cf.3.1797326871354;
        Tue, 15 Dec 2026 01:27:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f88a7sm36747966b.30.2026.12.15.01.27.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:27:50 -0800 (PST)
Message-ID: <6c141bb8-a202-4336-ae33-1e54e79c994a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:27:47 +0100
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
Subject: Re: [PATCH 01/10] dt-bindings: power: supply: Add Qualcomm Gen3 fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-1-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-1-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Ms8R7oeYR74LT0whQTKWrc6S-ZUXEtLO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX4s6j/r9CylZG
 hcJebFoAI9tn5E2wHv9jE1b1U4lOQe3NYD0NvMv7wlq8mAoANMcaHdgxzzgT38o2/1vBYqg73h8
 crIVG5ZfsSPkvC+UusgSQUHfbOuF2KRaorGy/qWH3JgbmAgC7ubVKTzG1hWZUu0bLKy/FSGmfQE
 Y9d4cKS60zDJDQ6i67LL7hpylUIcJkLYAvU8UNVQBGK/WrynWFcqJmF2tHwLVkbPDxV054Pl7SV
 j4WE2/QuTgvWFPytGJ9pCfVlSPaxXcJkQ0uCJVCgoYG/dGkQhOB/Z4V9L3GW+jiwz7ARVJPj/JG
 wfTpo0ECUHKCXCi4Met9buwZJhd0ak+xgbGLAp4tw7DZDMEpwmWWlyZb1uTFNV16ID5b8DZSCZ7
 hjI6tr8TGmUXrP31EoSzKif1IKPhH3VlKI11bia5VqvvZG3UFMmzuJrr0ut6+TPjwEn2cWqVMnj
 BUXIeqbKqyK5ELjnsGQ==
X-Proofpoint-ORIG-GUID: Ms8R7oeYR74LT0whQTKWrc6S-ZUXEtLO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX0kEgrlk/40NE
 8JqDq6ToQeSnoAplwii6UT5m4f2Rg4ggN8ABxXIXF8BnP7xds/W06dAeDBs/9yqWPMBwSe4h3S0
 E0BU3cfl0OeV3pdYqXOskDByTQP7Gak=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b210818 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=aV2UUagJRzWls5HVjzYA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Add device-tree binding schema for the Qualcomm 3rd generation fuel gauge
> hardware found in PMI8998 and PM660 SPMI PMICs.
> 
> Describe all three core SPMI peripherals (BATT_SOC, BATT_INFO, MEM_IF),
> the three direct-mapped SRAM DMA partitions on PMI8998 (DMA0-DMA2), all
> 16 hardware interrupts, the RRADC IIO channels (batt-id, plus die-temp on
> PM660 for TSMC oscillator calibration), and optional board-specific
> thermistor coefficient and current-sensing source properties.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

[...]


> +  qcom,battery-thermal-coefficients:
> +    $ref: /schemas/types.yaml#/definitions/uint8-array
> +    minItems: 3
> +    maxItems: 3
> +    description:
> +      Three hardware coefficients (C1, C2, C3) characterizing the battery
> +      pack NTC thermistor curve, programmed into BATT_INFO_THERM_C1..C3.
> +      When omitted, the bootloader-configured values are preserved.

This is *very* "eeeh" but I don't have any better explanation..

Unless maybe +Kamal knows or knows someone who would know..

Konrad
