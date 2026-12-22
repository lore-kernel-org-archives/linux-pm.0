Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941641;
	b=BC09EYmuYJZwdNAAYDqPtVYM+uYVj5918DIyYdjbnxc739T/ngLPHfRLMp2yvzyJhEFO
	 qqnPGIGXe81Y0QyzfZTHHalwt53hSeweuVSMgeFFGdgnR+d/V11r6+yy4p8wpmnXurL+u
	 E7hsXd131W5UJwhjsqchFwhhbaVfCEPNpKLKgqIBfJvLBWW+rHV8fAUAD8FMJihWDAinI
	 HqCCCNXYjX2Vje9k6dLOm0reUNVsDXr2AMqkVmTTOtllipjgvXW4VEXIHJv5XnXz2e5pq
	 9VRlHZYeWnQtsXYgwFIGJWqOQ0o6ujN7AOrQnbGPuA738Y/s6uccxYb7L10Pyfr7pLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941641;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=;
	b=hJANrIyv9DlNFeS8v4aSCUzCzwRHvxFki4YLeXjY4gyAFho9DMU889W/IPrtwz2Ko52x
	 maX/cBKAkEPksZ5OBwRxKW1jTz3SlsNYzrGMdAywAntIKytZLV3KZxN8BNaBegN5dlRCb
	 ElCV7GB0ywNZGrHMQyo+e3016wIcGK+ka+a23iPRYBgzm/IQ9gIhbrIZGBjmWzmJLnmVr
	 GiFMJx9HdaHL5TlrU6zbjY+bDFvWmDdnmk7yYWzhuk2bRkrf4J0S7RYCa6d47Efk+WsrV
	 llGp2yEwVi7vhMkCnX6Wgtq38G9BKO8DaJlRJZ38p79YaK/nLXzs3C7+SqM4D7wh7BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+gegeAo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R42y17oK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45EBE606A31A
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 12:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45EBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R+gegeAo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R42y17oK
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BM081077807
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 12:14:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=; b=R+gegeAoA8XC6nLc
	jpxhQafsleAmcieoYrx8UkvG5ylwy/TJ3S6NO707GjG/x/GrlTik1m1XJGG+SKla
	Np7bhBXiApOuVGq4vZW8UPD0JCWlqRRD1FYhs9SnwwryZyDv55moxTJYLv1Op8lJ
	8r9tP3cRVeIyuskaQAtq5ERotqnRh7GZwTkCJxS+SbI4et+0nOto3VZ1Tg0RunmE
	Cl1mU/pbtUZgaUyyhGMmdSownhVE7xv/pDP6ZaSSp6NCuUccJ5HcXVaWB1DfCyb/
	yVe9pkB983rWNoefy+bveV70VcqDOXzTyThUxTJVdORAe78ZEjvSW4UooeUcWBYs
	LMH+5g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0ub715-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 12:14:00 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-953c4593a2dso117586485a.0
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 04:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797941639; x=1798546439; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=;
        b=R42y17oK22Jx/wE4jnZ0f5/sSyMwo1tXLnbn0wS/ood7O5lYtK4WiFqdFUI2Ku14Fo
         JK6rTrYfFF0ocrsUiFO0IBozOxsE30DyV8CF70n2Eo1s3/uJDufYykO0li5fHRafMstl
         zRHM7VRR3gVsWWLhf2UKf8nUB8BN8DIkvghIKzIQFPTdOack93esdrkpaQkpIGNBiAWb
         hUIUUXw/OqKP0Y9Bn/Ox8h8os9YDLocqJitZ1KDMhUQF8hncrvlNQ1X2EcqMC/ED3LY2
         o8ICCGNEVvqvW0HUREJKZAfM2S4eMXiwVpOwnAcIFF89/R3IruDnC2tbt2vSV6MbQ4J2
         08zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941639; x=1798546439;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/F+FbcWsHsVoEORq9XpYcau/N8ctC2NWYfChMCuVMMw=;
        b=b01ApRSgMxRQr5NJDhdi5zPZ2YPBmJ8QmFnw7yPe5k02uJWa3RISo0iZhMM40WiA1u
         j2Q+Cgj4fJAJQZ2Te2o/LeouScJcJ7IgtMePL4neKfOoJ4ungnEmITFxlmHezaZRKyKS
         a5C/eLWEo7mXX9T5yPy/nV/1irQhvz/1gllLWgBuKW7b7n7HS7bZzTq1DmGCrcWRFo/g
         BlkcKZduhgYuXg5rfUnzroQGWLdKGHZoojupq5L7eI6J2MMUXqgyLSGRnTUao/wH26S9
         MjynpQK+SLZDJcz5n7L4fQXcerhkjmNlZO8s4o/ibQnW/1go+zkX+hzc8A1IkXgumro2
         wguw==
X-Forwarded-Encrypted: i=1; AL+hErFSN1fserMLv4x5UyLe+8hxl5u4pYmR0h65MUhgpkd/gPLIWlwj1G+YPs91qDNpyI9fPBT6nOqafA==@vger.kernel.org
X-Gm-Message-State: AB4q+uECPlrxOX07Viqzi8xlH2ElT1TKXcDA4/NhWHJr3x9s+vE0g586
	/SroZXX49gQUaYbxsH9gi/ep3R55vaeJ5BKaBnvP1AAzR/eee8+Pf5smxcaNSlJ4RrtRkCI7iKN
	aSh6OUrbLyGg9aLK/qw2DEq6GiPW53Rs8kmJN8oDWFO01c6tpJqS9pOUr9+QAlg==
X-Gm-Gg: AZFdTZcEBFuCXx9Ct1X8t1GtMGn8kAtwWZwit4fMI04L2IFuXwwBkxin4RVZk0rCHEr
	eaQGVC1hUzCtZ39FyzBRSgY+uxLoXrOndG0+bsIOPReb1VkRpGxu0LGfnuHWpFCtsRvOtzSHJSn
	shvflD5Rg0llufroG3I2xm73tEeGv6ivcqB4x8WZzFAVMihLU5l7uHeqi9kpyM0PS8d4daAxeDQ
	tU+36p/cXG8AItWMF1kxp9E24IrXfhVDiFau2x9smgYp5sFvq4AtgS++lDYl3vWuM3pgmG1Ns51
	VHc741jJdr6wOZfhmeaesL8z9zw/9RwSvlt/pJ95S9/NuH4MWnp4YhDPaDhupGoPP6zggLxgsAa
	kLYDa22fz5Smf5QpwD1GVbcnDaVtfWoBnABjBPw4ESGfwIzhtumswXxL9hGa1xn4WKfMk5o5TM1
	zjhgOWZneSMuxSF0A=
X-Received: by 2002:a05:620a:a20f:b0:94a:d45a:4fa4 with SMTP id af79cd13be357-9562c9b8e98mr225856185a.75.1797941639455;
        Tue, 22 Dec 2026 04:13:59 -0800 (PST)
X-Received: by 2002:a05:620a:a20f:b0:94a:d45a:4fa4 with SMTP id af79cd13be357-9562c9b8e98mr225849185a.75.1797941638672;
        Tue, 22 Dec 2026 04:13:58 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm219596275e9.4.2026.12.22.04.13.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:13:57 -0800 (PST)
Message-ID: <16bd7c8f-31ee-4352-b47c-c93192df0151@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:13:54 +0200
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
Subject: Re: [PATCH v3 02/10] dt-bindings: interconnect: add the Qualcomm
 SC7280 Titan camera NoC
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org, mchehab@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org, abelvesa@kernel.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
 <20261218141704.3506896-3-atanas.filipov@oss.qualcomm.com>
 <20261220-spicy-loyal-deer-236e2f@quoll>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <20261220-spicy-loyal-deer-236e2f@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 0yTkHfE4TSlF_kQU13zcmomrU4ONjUMe
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a6988 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=iLfvnFTTotw6X-NzCrQA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfX98sF89E0y0TU
 txHJqct0mViv31HmeqjH3Hk/HNnPxvfphxtVCUiSDskSZwvB+R+fCk2J8CLR1dmge8Qsl1vIZNr
 5Th39AU0zEiSptmlNkaKIkLMqSwgdJg=
X-Proofpoint-GUID: 0yTkHfE4TSlF_kQU13zcmomrU4ONjUMe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfX+55uL6Q5ieCF
 Vmi1TwwduOqu5Nix3/n2UPM3h2RZpuszFUDZSVTp8Bj0XlSoYWjPm4yU9Zmdlqkn1IrrkgW1hfl
 vtEW4gQP+V5RtSimVnodLf1ECioBX+wAtQdOaEIfX5LAbhBpkZEe4/yPbRJr6Wc9oosXNinwOKF
 He1/c+cHLzIjfC8JcV0eed911pmWHv2E/p+v/zp4FuowYD5UfBa88PofsXBOyRRWhVldqOtXlXl
 r9GXHLGpPJD5lkSJCyEwgBrO/jwHQD7q1vkQaLoN2uCh5IUaMxNIsXsZUwppc+Pz7LaGfTzqpm1
 leQPlLFoDNGlrPNYOz4+LhJxcrQF+Mg0i6zhyjypWlK5qWooZ9X1culmJolA1lhl8Pps1ody7Pb
 t5I0M787tFhiWdtpMC3ig0Q0iPhG0DF/XOGYUx6AnU01ii6k4RSpQ6DkblnXOnV8DeB/L8JK9QC
 0nC5AeyiGCb/RCXiWUQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220032

On 12/20/2026 8:55 PM, Krzysztof Kozlowski wrote:
> On Fri, Dec 18, 2026 at 04:16:56PM +0200, Atanas Filipov wrote:
>> Add the Titan camera NoC of SC7280. It is an interconnect provider for
>> the camera clients, with one node per camera NoC port and one node for
>> the camera AHB path. Compared to SM8250, the camera NoC registers are at
>> a different address.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
>>   .../interconnect/qcom,sc7280-camicc.yaml      | 147 ++++++++++++++++++
> 
> What is exactly the difference against other file in patch #1?
> 
> Best regards,
> Krzysztof

The schema differs only in the second power domain. SC7280 uses CX
for the camera NoC clock rate, SM8250 uses MMCX. The node IDs in the
header are also different. SC7280 has IFE_PIXEL_WR and IFE2_PIXEL_WR,
and it has no IFE_LINEAR_WR and no IFE_RDI_RD.

Best regards,
Atanas
