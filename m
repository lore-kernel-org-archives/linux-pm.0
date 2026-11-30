Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044950;
	b=ggpA/DPOEtj1Aa9oLPImZr74YgGSRFEfgWERTnzmyJhSlwCKaNRwv9jMfgtGcYp434rF
	 G3BpmcUVcvj4wSevzi58YI/Ik034AR1SpM8z1iokrDvi3HlDXhrntkhqQ+W6Tl4HjDSGk
	 1auIQXVlZUYNzUskWp7zLY7c2+iOfD4PkIipAH/WTPRkF6SzUlSt1+yxNTerFojP+KMxh
	 c4GoBxCpj5PREK7B0S876bxNRJ6kpsiJKcAnY4+/u1mrshjH+STJ69L8142xJtaadP8dA
	 w7OPrTzv9E2gO2eYJQvl/b2NAx9eOhOHlS6CYZYndRomQCyAJtuztFgJWaht3HpTLDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044950;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=;
	b=YexksNgJRitUHqhyjnpt7vyBa0NonDF3gOIiJGANS5dDQae2D8Erd720nHv4nnl6KWvP
	 Z1MedVAI11gWLWby0a/BGzfEEhK4utoaQqdK5LUhMGRmnTw5Sx7mvoRa8BixIHH0A+8tA
	 JAavQoMV1rsuoD/q+F6v5zwp30aktmvhB8UVCtL9EF6qQpv/WMxLat04gG10uYyfDI2WN
	 UxrF/8iZIb5wbVx7SeD+v8HMiC+Q8USMb3nqTeih2XA5csEWLh739UruvWD+QGunPgNZ1
	 B30W3O9sEywBFre7QUrQOCzmKK/IR/jZ2vS+zo+/7wnII4kRlsXOpHnzBEbUw8FVaLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVuxuMVL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IkEkDP8w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF3C606A334
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF3C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVuxuMVL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IkEkDP8w
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8CnX3703682
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:22:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=; b=UVuxuMVLHcoV6K1l
	R5KNxedSrYKlhSkECBRXDfHgu0u/r1tqRJ6ws0SVLQmHHd9XhAMRHzW1ACQHputb
	eyNCmrFFvewU/PxgkZP/U4ht14nDVt7Cuu8BVow5UJhbMjdASfbiLOFTiCU37Zxj
	ea0gY+IzUHvIj9EicPnAk/5sXK7+Q3nUpj+/HHfNz973ZJUV2WNAcycceXrSpGYW
	IrFA1P6kt69jqk2rtJPjMlI+OuV+OhZIF4Pz0ZjZ7W7v6kuR8B6nnAmzd+ezTrq4
	6FnOmuuV/FnTkj4YkjMLTcv0xHqYXIwAuxDhP23tuMuNMkIns1MLtPTJDmXQBIPT
	uygSZg==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xyggf9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:22:28 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b4d1cfe3cdso54841807b3.1
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 05:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796044947; x=1796649747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=;
        b=IkEkDP8w2QiokkhP/rPaBe/QI2PkWq8j/i1nQh6ltDbQX+YaHOuMKSzTVbyUBADAp/
         fm+luldZZeD5Y5c4iGW7yUrMXGFP2o4atH/1suLm8m/L4B12aKIw3fVPz6h8STbmxYcs
         YTn9/+n460R5BDWgUJMytPQb5vtcWnfCVnsX2+ExCKvXaSYjVvENzyDyJEpjB0CEQbKJ
         UA6lD8sv6LxD1zL2MW+A9XS7w/ilmnn+4LukKzTiq5dav6rVn8d4LEUtKC2ZeeYCbby/
         dtBQr+JydjXSyxR6ktOXIWoCbxs6Q8TcDqSK4fmkT+seXKK6ThpE3kLoG4xFumA/A4Cl
         Gw/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044947; x=1796649747;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=;
        b=lPSn3tMGdDAlGJCwP7hUtL2/u/YD+AUaET7x9+YF/64ogFtsBqNpd8VDpzfIbjKZkY
         FoXp3DwHAyOFqrCslp1Tq8UF1oEGvXH15Vtda37ZQ982DuE2SZrecqqh4NVfQVhm8oze
         +x5F3wM26h0C0hayj4QDRoU1bpUbpNFDNlAzgWBUniq13iqy+mCsU0g1X/VX5wUDtjmb
         /XH8sAXP+aOvMEp1s/0DUF1ztUNchzSrEHXkGM1Id5HN3KTRKWXj4xCr4ykVZBL4EiTh
         O1Neb8ZE/OPfSzef8FRe3XYy5IFvVSQCUht5lng8y9bp/fHYjDeYrOKL+WwZXFxyyQQf
         X63g==
X-Forwarded-Encrypted: i=1; AL+hErHjjMM8iY3xEk/1TR9A7hBpHSZrICAFkuLQASY4Hr44jghDTMdC5tLDyaD4qBZTOgyXGORqkOJadg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8qCrS7tsv74AA554I0R9kJCjD91+c379igsFiCV0gn7yTDz4aG
	fejwW9uzduX4FxX+WQ67bBMbtYOxcHig4cDJQ77rTZ8Viq1ITV2XKU3AaYbAxcVyO8/7SG1K6qw
	+FIGCYhI+j0Sv5WNueYRll3jpyWj1Pu6DqH6G//OMBYBhvRSnqRIt6ACb4HGylw==
X-Gm-Gg: AZFdTZeTRD6tUfJ36oo+j4zvgpXBvXMDLNPdwaLBBBSHVg4nT9Rre+rW3y0/aaUcJcw
	wMl/J6pLCvR+MBKxHfOAc9scwFkflqMk/DgIBaqd4gvMIuiLVA00a1Jfs2AWl+UzFxi+u6O28S7
	Ibou+tQ/i41z2f7T5xDKegUjw44C5xYKVEWoMHtV450EHu8jtk2Tpb9zQ0YYeHufrMMgXCUJ+Lk
	EFEmwB/1PEkqjSO7BSPSdkqiTE7VTqvBqz+Scy/jWzIPOsIzRIhGj6C4i1N7EPzoi511yLgiHI/
	wbjXxbRk9wBYaRq5uycc04zRj4FYADAoyujVFHw39pBzMyp9s8rWKiHyubTdhIDRoJJk6GObg+7
	ntJwOgRUBQNYTIZyRv8zFyTx5BnzWYLkWYSuvSPALSOa0K9leCNiybuzfabf0QEdrXXM/jw6d85
	qmk5ZhRrfF6IzFCg==
X-Received: by 2002:a05:690c:dc5:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b5204f191bmr167696117b3.55.1796044947076;
        Mon, 30 Nov 2026 05:22:27 -0800 (PST)
X-Received: by 2002:a05:690c:dc5:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b5204f191bmr167695827b3.55.1796044946648;
        Mon, 30 Nov 2026 05:22:26 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2052c8sm65119661f8f.41.2026.11.30.05.22.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:22:25 -0800 (PST)
Message-ID: <90ebfb59-3333-432b-b735-2e621bf15d10@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:22:23 +0200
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
Subject: Re: [PATCH 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: Bryan O'Donoghue <bod@kernel.org>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
 <LeF5wj9mAGV9qktTGcFFg-rJ34vOamHo8dhvBjPSZ0bwETp_iXk-wstd0s5nBq40ORj1Q_Jt7hMFeeIGL56xkg==@protonmail.internalid>
 <20261130104955.1288089-5-atanas.filipov@oss.qualcomm.com>
 <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX8JpEKsJHbR1a
 /K6fDpowKJN8V4XaJJjtGelmbYi13dhrdFmSIcXonHE652btm+JC3MAfUIL9DPdedByPC8euBhm
 1gu5I722tQKgyglRN8nnQur8O/LLza9lMpSkp5G9JSTko2DU2Y1h96+kw+qhWpogdkY1Iz056xS
 hZBtsNZaAFBBdyhT+86ye5ae7tHSIpx+HIkmlR8wyCIR2n7hvCywEYkCww7alb+5B1cwWdxnS6y
 LANvWlnnv3Rd7rTZ9Z4nPKI2XIgF405/oNwaa5HxvZfN8Sh6XNBNzTCLQ+UHf8UkLDK5ggpHcrb
 DSX2ajtBAeUwbqyVrhJb3beHOBAn1eBymH5VnzCw7ywztgKi3N09f/gOj3/WSKNs1Lo2uJZ9uby
 T6JbqxjpY6ymqFNjiQu+BymqJfSWJoMImBOck8sh5eAKlxRP0rre0LxLm4/+Owz9h9q7y8mSLuO
 ZMW9bzKzEPixBORPAFA==
X-Proofpoint-ORIG-GUID: nXumUbCK39Egc0dAHOXS--d2Ttx4UlZz
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d7894 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=AE4ORiN3VHStGIZsChsA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX2gGCsoiLA6ao
 vw+N5RqNbgi4gwQhLO3192A4U8jNrhEYSNdLZc2aYf0mu48JbvLICI1h2gPnq5B3rlAiDgqKbSt
 +RiqJovsZYZUAIcXeshRM0onN0NSU2A=
X-Proofpoint-GUID: nXumUbCK39Egc0dAHOXS--d2Ttx4UlZz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1011 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300053

Hi Bryan,

On 11/30/2026 2:16 PM, Bryan O'Donoghue wrote:
> On 30/11/2026 10:49, Atanas Filipov wrote:
>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>> aggregated votes, and the rail level through an OPP table.
>>
>> On every runtime resume the driver writes the static QoS settings and
>> enables the camera NoC error interrupt.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/Kconfig           |   1 +
>>   drivers/media/platform/qcom/Makefile          |   1 +
>>   drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
>>   drivers/media/platform/qcom/cam-icc/Makefile  |   4 +
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 635 ++++++++++++++++++
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 142 +++
> Quick query on this design. I thought you Gjorgji and Dmitry had agreed 
> on implementing this as part of CAMCC somehow ?
> 
> I guess the conclusion here is that's not possible / undesirable. That 
> said looking at the volume of code here I don't think it should go into 
> a clock controller.

The CAMCC proposal was dropped. So this is what has been agreed, based
on my latest knowledge. Separate icc provider is a way forward.

~Gjorgji

> 
> ---
> bod

