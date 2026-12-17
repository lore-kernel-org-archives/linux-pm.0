Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489479;
	b=NoQvPw5MoW/M455PFbJhBsFU+pWowa9xUdW+NDSt2WVo/8iDDWzYnxpZWC6ZSbE3B4L2
	 vypgVNhaIwITAnofRwHQQkb10qU7Civi5ObRMnuHgS7IPQDrPqXkfzot6FTs/ByTyPOkT
	 A7A84PrzsYHCYpcJZgz6n9AZs6pwzhM2mE8xBEVInxwxO62fY6B+jNIS37nLYpRDJW+53
	 43iUAnre3KDTVNNNYxKod74Ln0T++xtJQh0Go6+E9fUFlrze6bQOIdPPQe6vTLpFP/cc5
	 Zje8X8RDPdzs2yuIrzowkOfVftIAQeumhPSCvEPCpMWDXIOc8O17/mGM2qWKgPqw6Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489479;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=upvmvP+asZebzKz3ErxYRx/Ir/dJjNWxpJivBgWUISw=;
	b=Cuuc7T1rXHqjiau+VVkEvh7WC+06pgdTJ+OJ6bM9Dgas1CMiK0iZIwR9XG3V109Wmw1D
	 4G4BgOrdXfkfGNr/6aIiTc4jNUFoXtWbagVUnXLIPKbrcWv8wMAa/TfIEKpW3P5WD81F6
	 ogfriblSIBImV2e8o0G5xXqw5nOOJ2eOyM2TzRK7w63QfeJ0dFK6F8SOhWDYklTs8FCBP
	 LiJJ0FKeTZ5LRHHUm64zlx6fCbl0xRgVcqBdpcDDeqDiLS5pDPeDw7OulIMY4X1NJTzcV
	 ifVQlJSReKqq6AeV3X94wRYFgo5H1h9apElwIMlF9gLaoO9ghN5idscUtyzekXnMBtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hg4GND2M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NNOYvKVM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F62606A327
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F62606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hg4GND2M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NNOYvKVM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bR6v2402204
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	upvmvP+asZebzKz3ErxYRx/Ir/dJjNWxpJivBgWUISw=; b=hg4GND2M4QkoLU7E
	wLr7rMfB9qsl/4yL6WPlteVi1Vpmoab0s3TeXnsqt5URr9W3HS62IL8b4XpwYMDA
	4pU+dLtgLZjNIBh2HiLyr9rip9J8UwsFe5/BJ9ZI58aqbWTEXNG9YIz3hDp3YWMF
	9UExiaq34CYXyETZG1m/IrenXR6yl/CVII1r+oannGFATkkcSfqUDa6ZnMd74Cef
	ZnmzjYJXa8xHsQ1jTU7xxydGl6TVSjBd4lZfEVSYT3/QMPLkImoZHX6l8/oggEWN
	iq92wrIsjj+EJULN2o6BDI3M79IPCxP9WzdZz68WfEcq41Xgv3rM+1keQmYcxnfX
	7gNC3A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hggrdj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:57 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so402848a91.0
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 22:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489477; x=1798094277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=upvmvP+asZebzKz3ErxYRx/Ir/dJjNWxpJivBgWUISw=;
        b=NNOYvKVM0fYJF7fGl9PU3xR5U3sCjPXs/g7dziD/N+MJry2hAPZW8dNpp182Ga6VbH
         nJPWsgvuSrgn2N6f5V1XeQDfiF/1H90Oy6DZjmzi4v+m+Buf5K7t9J0cOfmr9I7NF/g3
         ZebPQ+Af/HF9IJTr38Lgein25PhNDPEHeL/m6fo1m2zWQYHvFp6W9K/D9X7fDl8MSX6y
         soI9xJwls/8tEdlP90G021PCYxtJ4HbMwRY8kHXPOGbmceyQRxQ3Nga8GCeu3/65YHXN
         ViFxoaBPjK5W22jtwb/9dUgd5oYPKP+xCK9MgRSzaWR58B58UK+wfZz2KzeZAwKNsq7h
         lKKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489477; x=1798094277;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=upvmvP+asZebzKz3ErxYRx/Ir/dJjNWxpJivBgWUISw=;
        b=1Ty6qttNsVSN++nwld6AwrocIND0/6VO9A0HT4UQimUuMlo+H2ksDno1GYlOomEd8r
         oPg1NbWA5Fb7VmBegUqgatahnkIAsMKvI5gx4yf+mivhvy160OTQ/8hdxSfZ+izyQrvr
         JuXuYGByCKtJq8wq4iJdhrw5EDvu+Rq8tN6361030ICvcwcrtWYAczLAuThOPsH4bGRc
         jpEZmo20VrkvEpXUHybFsCy/U1RhvDcFYdd9qH9ozjCaUthzpapEEwxOTLOL5VSMOKhl
         p8/aa5XFRx39ti5Z3M//G9sFVgW2xxsb6jgN23dlApSShBJEHtWAYSui9UjYZ/29n1s3
         0sXQ==
X-Forwarded-Encrypted: i=1; AL+hErFibB1s2h04dcn/2OsY90dsXiirQfvIZ+U26ppBha42JAQlZ679ZcDWoSlAG2LXU4abkRHHq/loKg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG4ocvsmj2Tl6iPrXpO+qTbGy5ChinwtnKqe1Z+5LYwJjZ8O3Bb
	MeIWAeyuEXToatbR9dI5HTbwuCQ9EKtqHzLGuCD/EmEj3w/4cz/zAb24DHiD9jeQ7wHFtHT1duF
	q4MNXkyegizCHVgwDBDL96lof3tm2Z96E5K9xkuZyTiuzPdYqBIbfJV7F0XLlsA==
X-Gm-Gg: AZFdTZetPjc7etUD+EBRC1JvcuU0tN7tDKYnjXmlSi0SLvAg06NZythxlKcpgC/PRzb
	7/uiE1qYWNrGp6PgOJqmJ3AQRs7EEKz6DCPajd042s8JfvjQm771DZkLX3QxzvdqhYWGimv485V
	gofoIE6Zz8HRYnM4UZl7eg5RX1JTDAfZ1c7Nep5RVhkp8+X48t7gmvGX0m27u9cR8LBlY+LJ2B2
	/R7Er4J0aAINGx3FFO3ZKbUlQSCqYXGEHrtDLoRPFbe7sY3dylUAG13k2xnSOJlBS+/NgWP75Xf
	hM/29+dak2UKRhOZMonnfTGyGNWwQIJ9EhVwBNU6RTv5Y30V68utZGVP9SanY+3/NboBMZLxxxF
	HVht+iEy5fojo7QElKKPoBsoCIRHO6REbn6lgVetibYrFLsMEk4+WQTtKll6ML36TPbOQTBp7/7
	KV/oxnMoS35d76g1qRoIsJt602+K+p80gNW97VrOqlpaxwHgZ4UtuUpA==
X-Received: by 2002:a17:90b:530b:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b9702ecdb3mr625329a91.54.1797489476659;
        Wed, 16 Dec 2026 22:37:56 -0800 (PST)
X-Received: by 2002:a17:90b:530b:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b9702ecdb3mr625299a91.54.1797489476138;
        Wed, 16 Dec 2026 22:37:56 -0800 (PST)
Received: from ?IPV6:2405:9800:b661:3f9:b526:2b7c:876d:edc6? ([2405:9800:b661:3f9:b526:2b7c:876d:edc6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531d3d9sm13901316a91.17.2026.12.16.22.37.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 22:37:55 -0800 (PST)
Message-ID: <e671314c-10f3-4f91-8cb2-63e509f9addb@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 07:37:49 +0100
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
Subject: Re: [PATCH v6 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
 hardware
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
 <20261215-qcom_spel_driver_upstream-v6-1-ba9d6842bd2c@oss.qualcomm.com>
 <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
 <4a844159-3d2e-49be-a834-af210e955d7b@oss.qualcomm.com>
Content-Language: en-US
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <4a844159-3d2e-49be-a834-af210e955d7b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: c26AULlB5YsckmJUyXtCOpZFiRa6pc60
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX93DYGF7F1uWe
 cFx7GXpfgPMYlGsU1+hmigg6Hb7bsA71npFyKkkjYsXPu9O1Nr4AcxAktfb+iylScD2HmAoP7hU
 alyadXMKTtp83amRs1GagOQxaUnUxT/6P4PW09QsKR4JMWVJtDyvIc4ub7PO8gGL3s6fCNDjTUl
 4X4rQAdBWel+v/yyeNtIdmLSzMlPw5iLJa0gAvhf3EgjpK6XUjmUNw2RUx07mrNvfLbow2aTHv/
 rdnC3MCC/lJXYjX4x66UiStxJ+TenZzh8Piv0D8XkHfEPxHF2weOkl+Ew0aMEMrCu6B+/0UTKJi
 yert+LjwSdKBE9yE8ZEru8hbcJNt+ps4WSn5V0VJwA9YdyQ7/1BBu15uxxPMT9fbzFU/nv9aLzL
 Mu3ULFpCqFxGmjZ/crL1thnMXYd7v38Ze9m9Wy+1uEhHE4Yn/kbLy4wMd56O7+O9++MkETMvfx0
 eCexbihe1Uh0Wf3UXyA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX4A0wnbUaOeiv
 mQnxAkYoIfd613qGnPfEXtDU+G5Bb3MSvvV0oDUm+CJRGFZ90ECRfHKXEwBQMzPt7cDkqukWTED
 dfl4NGOCN6FQYoFBgI4McPIw+amzFjs=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b238345 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=XtZBYczjblesILEFfuEA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: c26AULlB5YsckmJUyXtCOpZFiRa6pc60
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

On 16/12/2026 13:32, Daniel Lezcano wrote:
> 
> Hi Krzysztof,
> 
> On 12/16/26 08:43, Krzysztof Kozlowski wrote:
>> On 15/12/2026 16:13, Manaf Meethalavalappu Pallikunhi wrote:
>>> The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block
>>> that provides power monitoring and limiting capabilities for various
>>> power domains in Qualcomm SoCs.
>>>
>>> SPEL enforces power consumption limits to prevent thermal overload,
>>> maintain system stability, and comply with platform power budgets.
>>> It provides:
>>> - Hardware-enforced power capping with configurable power limits
>>> - Time window controls for power averaging
>>> - Energy counter monitoring for each power domain
>>> - Automatic throttling when power limits are exceeded
>>>
>>> The hardware supports multiple power domains including system (SYS), SoC,
>>> CPU clusters, GPU, memory, and peripheral subsystems, each with independent
>>> energy monitoring. Configurable power limits are currently supported on the
>>> SYS and SoC domains.
>>>
>>> Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.
>>>
>>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>>> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>>> Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
>>> Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
>>
>> Drop both.
>>
>> Please drop the tag, this did not happen.
> 
> make ARCH=arm64 -s -j 32 dtbs_check 
> DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
> 
> make dt_binding_check 
> DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
> 
> They are not applicable for the Tested-by ?

That's a build command, just like running 'make CC=llvm W=1
allyesconfig'. We do not add tested-by for compiler stuff, which is the
same here. We credit tested by for people who actually test on hardware.

Best regards,
Krzysztof
