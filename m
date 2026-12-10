Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905757;
	b=AMzhuMJJs2Lca1YL/Cra7NNnSQ8UOp/ldfG9/miqEZ4O77m53um2XK6tRW2XZZtaJxM5
	 9mCHk8JILOkIk+n+piNG7xpidgeTeIsDh/GjQdHXLJEKEiOgEvdu4TQd0ag5GqAx47olc
	 dngwyTpS/SGsKNeZD4mxa8Hwj3rQpziS3tT+NE5mR06RpR59h5nb2fa5lfKrby5kp7gzd
	 0Bhp2zZGeyFGByZqHVn5AhLZr9O30jxDAnTIE05eYONCTCXP5O1c9sV8eIjX477aijAiX
	 iOHzxSsB5GcIWvs/BwbK0tmCARgpaC6PeB7AouqPuH7hinyGUkGG/nongtdWjv1yBgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=;
	b=BLIZgdrHQnDejCMjmD+acRjT8Sn4GpYVNuvzRbqSVBSSKzr/a9WSbfwCdckopqlyUCqW
	 lYTlz17O8gPH+t96REeYV9pLZroOyrSci2eDi3YvXJUAc11OQWT86D18aKP0iZjohNA9l
	 0uVE5cHvwd8xpMmB0Sd8YvKupg7tF1+iRtJEsQ2DslrW4rBP7wOJWy3hrJ+wk+4d88nSw
	 8HIoVNlo2dkoNSzAwj2KlF4t/ecK4wc229pxAW1xiUpix88whULA3tZF407AzQD/qNaAL
	 HnMzbavVCakQRt41XoJvX9QiH/RQgjgvA6fotc8/ctcTzY0S19RNgUZjOuAHa3vVmLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dVCU0m3P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bipE4YZ7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17AEF606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 12:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17AEF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dVCU0m3P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bipE4YZ7
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAA6jQG2397330
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 12:29:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=; b=dVCU0m3PdgUASMXg
	oHX0MHvKgBhj6pV5n0d9d1mGnqQvbWNty8WQK5Sq15onrkCPEfxBYis7eqs2ovwf
	w6gLETOKay5vJX/+svNB3ypJzSpWFUBAhRogKqNJEUWEdgTf3rFWovXBXgBTesy7
	xohBjxPMKEquJmKjPEpIy6CShFA7tKkRTG4OFrXRZmbA9ypvxhAnEyKrL/gWQ2Dx
	3773tNtMbtaEMDkATawWidvxXTVSdXbmyMMek+5TTyCI80mBE1izR2dq9cu608/x
	suFYMOLhP5uz6Hl+mveOf9dzQr/Bms7AP9I6DczB1X94hMLRSIJJb164BCue1GQd
	LAT2Xg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n9ned-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 12:29:16 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d62b80650so45595591cf.1
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 04:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905755; x=1797510555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=;
        b=bipE4YZ72x+nitNldUoSK8YNu79MY9kWt4GluLG7v7+qhg/CmghDwRWIbJ+rNJfEor
         OrOKCwGX/w0RKXDfP2RzyiX7Pe4VuI4kPAlOl1INx91m1/Ex6FfIhfeYycmRpHA/0AKO
         XPk0qtB9ra+Uno55X13v1HyNvivmHAyH6mn60usCVHYaiGI3E2CA9BXt0o+OluQUnUzA
         +Tnj7hPCshnZbGmL6CKhvnL0/sYCn0GuZAwkmohWNqdX43bPtLIYdOlEm6GQFJoZfyzs
         Fu6zKdCqKgSAyEAfuw/gjR9s6Rsl/EQKZeCTmGhO0jQyJfXlpsNclKqPVOglXwmY3D9Y
         Uksg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905755; x=1797510555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=;
        b=S/smYzvERr7MMTcf48W+X8B1dqoBjpOOseleOngh4uJt4UsAbygwL7yY4ELFW+6A4b
         9wVBVvLVS5WX2aO2r1spomSCRc1ySpGVyT2KuEFE1kSoUCBcMWaYDcvKuy8K4fRhfVTF
         7SBgMAlfr0qp6borboQ1IBh5S4XuAHF7Z0HaDuwcYRC0W/9lxbwfc0+Zk5SY0UEMv3w/
         VpleBHy5ypi6jd4NEunpxccn7JEJIymiE7x+HGpfhWGdR1y/Azp1e5AqxST4upp+vNPu
         lmx34oWHJ8Fq94xjA0HVC0msqmdmS+wsWJJvCiK6JVpLzfc66LYghFjc8s8BaR/qA6oT
         nJWQ==
X-Forwarded-Encrypted: i=1; AL+hErHKhATVZtEDOLcWpj9NEoqg/x5KfQKivOxmsFZZgbr2OETPhz9/XRqjD2kjCZ5kfSemNurLJg13Yg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/mT/aVmjB0C5LIj4jmn3TFmKcMPVapkqU9Zca3kz1QXABqbe+0
	pDqFoUyJCvjwvOo9qM1sUDE9/MvvCciJOlq1HhhoGq9Dcm8qwN5kZSQAQ0X4Um7VbZXQ0XXCDiJ
	2esJ8Cq20SToHDOG9nSiiZUA23js4sCMC2GcCh4VFwyvsNSOmHMHcqhaIGUg59A==
X-Gm-Gg: AZFdTZemb81JdTURLyaNMmbZQz2VAfFb4GGFflvrf76qdtt1N+ME6ZnkjidwVmlceiO
	Z4AMgtMC5n+StVJkEyTjYJYAAs3C+bAYNR+kFI3Sq6J2T6Z1x+kZjxh6XpIDGM//Nl0drXyvz9W
	L3iTuE902gvaJoiJWJ3gICioWPt1+/ZPj5uEbXoWpLcUh1TjmNEsWI/pM3CnnvlEvET+LOIulEJ
	HI1MJr5YX16y0PYmMGpP2O+maIrej5g/zls/tz5XJO/F4kctELaGUGkSZWqvswL2fQ6seZgEEOU
	Q1nslB+ClqWALGjrYex9Tq4RDZdNX9JfCM7j3cyclcrl5x4KNEI2Xa6uYIufRFogHWmvEf8fSTz
	pcrewnpPyjaW1NxZcKdgplta6TAolrKastI1/1nzan7ejp3eljtTOt/00B9kv6F8z2nyMgmiGQq
	a2UXJl
X-Received: by 2002:a05:622a:13ce:b0:55c:b800:ebef with SMTP id d75a77b69052e-55e7da59ff0mr86003561cf.50.1796905755221;
        Thu, 10 Dec 2026 04:29:15 -0800 (PST)
X-Received: by 2002:a05:622a:13ce:b0:55c:b800:ebef with SMTP id d75a77b69052e-55e7da59ff0mr86003061cf.50.1796905754607;
        Thu, 10 Dec 2026 04:29:14 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551dasm61371975e9.1.2026.12.10.04.29.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:29:13 -0800 (PST)
Message-ID: <9044ba77-b985-4f11-9021-99d84657c73a@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:29:11 +0200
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
Subject: Re: [PATCH v2 03/10] dt-bindings: interconnect: add the Qualcomm
 SA8775P Titan camera NoC
To: Bryan O'Donoghue <bod@kernel.org>, djakov@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <aQxahBTYfnNKvb-vJJhSHhtPre8fdTAfRXAjhtQPqITsNUsf3qAdqn1sAxnufb3NxKpltXZ0D582JnXzOR9mQA==@protonmail.internalid>
 <20261204075339.4077387-4-atanas.filipov@oss.qualcomm.com>
 <ad6bde39-fe0e-4c02-b41c-3d75797396c5@kernel.org>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <ad6bde39-fe0e-4c02-b41c-3d75797396c5@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX9qdU/vPpgP4I
 M4JPWKu6aIVW626lmFD03TMDxvdcIEGIE4nKesOj4CaDmQu0aFxartNZVyKhEzouJtEzj8/zl+4
 qcj8G37+CUefQzp6P9kPu7MbT8nZeRE5apKMtlCXAJDdorhSg7b0PRte7HKGa0Pf5g3Z20A0ezU
 EasUzpJ9qsPalNwLtuyb9/MIwH2SqT9afRN/1H2qknuBUM3bpis8W1Iqd+HbE9Re5HXj5UoGqwc
 nFRqFwwynmnP7azHJLaS9LrEr93K5231lH1ZdywyUMsWlQQJ3FbXFzAFSkWExQu4/eZX1MmnhI0
 RKm9yiiMBH6PECDSf/QsVyhyPwSi5J8fdpTb6NcQyqxMrcFLLFssUFu7ayqi/XTFCMfuCNInNCZ
 jmDg0zduAcPf0Ygyc6URt/tVYF0oq/6mJfcHqQ+l6MbFlgZ0xWPxMfCgH6GBEhmV43EA4rWL/Wr
 KprGZepDc6B2IRx/nQw==
X-Proofpoint-ORIG-GUID: p5pMEbg_7TKs9z3UzlhuQMRz5b_nEaZN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX8xj/OOrs1nk7
 FNCtvC2Aib1hb4OTnBtT5FkOyKPS9uxNWYOuZ36KxEckSY48QhOIXDooMIioYuJym2AJQH7hejH
 /n2FRUVwwXO3ugosFr/BNa3rvAgjl0U=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1a9b1c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=GcbJ7pkdiHHq6avSSUQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: p5pMEbg_7TKs9z3UzlhuQMRz5b_nEaZN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

On 12/4/2026 1:14 PM, Bryan O'Donoghue wrote:
> On 04/12/2026 07:53, Atanas Filipov wrote:
>> +  clocks:
>> +    items:
>> +      - description: GCC camera AHB clock
>> +      - description: GCC camera HF AXI clock
>> +      - description: GCC camera SF AXI clock
>> +      - description: CPAS AHB clock
>> +      - description: camera core AHB clock
>> +      - description: CPAS fast AHB clock
>> +      - description: camera NoC AXI clock
>> +
>> +  clock-names:
>> +    items:
>> +      - const: iface
>> +      - const: gcc_axi_hf
>> +      - const: gcc_axi_sf
>> +      - const: cpas_ahb
>> +      - const: core_ahb
>> +      - const: cpas_fast_ahb
>> +      - const: camnoc_axi
> 
> Right so this maps back to the comment I just gave. I think one of these 
> clocks is the core ahb/axi confusingly core_ahb is missing from sc7280.
> 
> So, I think you should have an ahb, axi and cpas_ahb clock in 7280 then, 
> based on this list and I suggest core_ahb and camnoc_axi become "ahb" 
> and "axi" here.
> 
> ---
> bod

Agreed. In v3 all three bindings will list only the two clocks the
driver uses: "ahb" (cpas_ahb) and "axi" (camnoc_axi).

Thanks,
Atanas
