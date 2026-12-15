Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346983;
	b=Hzzanlv9oj+tN6HvzhexcluiqyYC+geqhyoFTpYlw9tIa9X7igDJ6g/ih/pqt312xI07
	 qKQjcBWtgrPeHVxrTmbvrvd9riELDNtt8vWXkTePTTTC7MQa+/uuSZXqjpe+dozkDU+St
	 39Mr+alNFmNk5GkIbqQnEmQ1fcDxKrAo5sQ2ZIJQ/4TpEbZeWtRzXDKjxDia6+ZbAzNQ9
	 SzKxjDOcR5S4PFaGWLrsjMZOte0BCCxlxQiMNOe515oD9ye454pIsFoCt2qzII5cZVd4B
	 0wKAWjBqROpVkKD+aoPbaLx1UG33bJvrTje2g+riMxORRLbYrczeFxn3u/Q93sFF3mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346983;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nc6dfUphQWtHoj8hBTP9wJ9FOaz8CDhYonZmhnZ2EnA=;
	b=yT2tsJimTp0va3D0QytH75Y9DqACkaZv8fqovT8XCZFNKzdaMQc28IEkzW5QlJxqvI9/
	 96B4FFNiwZf1ENl1oUQ8DV0MocbSjaXG3SkWddB84wBvaEqbEJzf6ehe/jV/VAFscvcjZ
	 b4LEVZ+A2c1659MGDPn39zNA4XQ+9u85f0bvh63bAYyflQnjSyEn+Caltbf3dcmn0+1+b
	 1Oijs23mAgZqdFMMGbbLqTHpHjtQWzCjvtpMUIx/YDIB60PYdj2WRMEiU9Z6yMYii7zHW
	 AQBggGBYHyWzR4Xy75W6C/EWGSg9wKbqxF4ZzWekLfRYjhZdudY8IHr4LAKfvgu8iRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8q5++13;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cU8SDqrO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5CC606A321
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 15:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA5CC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8q5++13;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cU8SDqrO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD27sV2573159
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 15:03:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nc6dfUphQWtHoj8hBTP9wJ9FOaz8CDhYonZmhnZ2EnA=; b=j8q5++1379I6sIpi
	rbBm646YYAsIoT4lCZtFtKxK76Fgjj/YN90DYbe14VbuRVBVpXdkeLmZUsQJ9V5Z
	acU1bDaRj8X/5Q+hB7A0H73TKGT2ZnW5DLguwQHa1DXApgR+XbKDkTmDnWVb6klI
	2f3/+maqZ+/ta4NSb0OTrm1Ed204B8PF6nE7FCToOmXubsnj2GXlAwVY95KcAD/f
	L+LCRFCCNDUmbG5sLkt6IkwvIsjJTn7QPhrdQ8V5y75RpoRAbu6HdLXCoxMjVvxq
	0x6sFXy83ihhERq6hVXUK0h0I6FHFzMdzdtbWsTWMTqDaPUREAiGwRFvTXPz53Tf
	WQYhGQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy42hdc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 15:03:01 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso1089769b3a.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 07:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797346981; x=1797951781; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nc6dfUphQWtHoj8hBTP9wJ9FOaz8CDhYonZmhnZ2EnA=;
        b=cU8SDqrOuycm3VRqSh1dJH6u5u5IL4bMhkSv8JXTD4RU2Q6cUXb7VZRmCF6l82zcu8
         NXIWSgXqt5DGh8B5g+cyx/oCv8NEPSGpHySvJgxzCwe+NtymjbVXxAQiuT4ssTxQb26K
         2Urhqh+yxg3RxaKKok/W4H/pLZw1707DwyvLodcq7qMjQB1xNuK9iky79UjlW9ysmvHs
         NhcG6QaF0DWs2aDCNQrRrxdBOz2EmvpqWYyB/D+hk4uiK11XB2XanaMJwpLaETkvqjRW
         QhhL8aUPFlsj9Gi8mqsUGUFLLwh6Hqye1FTDgP54RNmW8QRn5pGX7Vly9DXe5I00smhU
         egBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346981; x=1797951781;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nc6dfUphQWtHoj8hBTP9wJ9FOaz8CDhYonZmhnZ2EnA=;
        b=ynvPLytDgjCj2l5tTdNzSiakmb5BdCITxOrkxywTv/L5rBWXlrZXfB+ZIrCGGGqmIE
         SDkEIInLCBQsp0ZFPN/N+7neWV0DMHiysInWvDlsONx1fAzYa5ZgVON01tS8Q2jljF8h
         ZnJG8nWQVbVAqdT6MOTdYfsxM0dYSmaAv3gIIGHrtyieV0URbLfrXet0N4QP2gOJtDBb
         rpv+2ZD0HGc2uQvTyS7YGAllG/36G5E3ufoyIozLrqa7DS0bSkb0Flp+x0LyUzgpx3xc
         3XkfGzOf9II9nUKnA9GobT4Co6RtuG8YEh9zpRrbKAdecz+ZU6f3fHyU5OzjaDaMA0tw
         ALWw==
X-Forwarded-Encrypted: i=1; AL+hErG0btkmFZaqoTfXBGM7KF4ma3SRoCEI5ztXR+aQhjYBjPDZqx9RC22JGWTJCILMIfCaQqZUyXUuhg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVYLWFea/JvszXKy4NeWGMV8VWT7IvVOpCpaUaYzOC1CLYhiu6
	GoNDdemWcrQfaK2qp9zY5ZvD/1adOs/utaFKcDQWHq8r/LFFvZMZIDzL+IkBQeI4LiNnmqoLK7H
	n4JNr2jh20dAWWEXYoycrxrtzvbpxPtpsQ3oCrNhwyZuPiZpoXs8brChVC+U7GxEguUZvVA==
X-Gm-Gg: AZFdTZdO5dT2jsU/W54Rhr6afPn8GoUVx4TKa9uoKsnWPmiCeLC+bI9dok2EaQakZAB
	Q9HKhFIdfmwfnI1q5hAE0HktIifwnNtkSWSXiYu2JJy8JPQtAWVIhmCottSPjSjQu82cFruODec
	FH9x3NViRESn+knMgM+OE07K82ApQTlErKkcck+XdwueEJ1nnAG0oGfbafAY00/F4DYTGGvA+CK
	FbqSvnvt0uW2fzS+GKfVUAIJvlLUX37+NADI6CEtge1PHfrUsSkNvpkrKWrXJ/jSO0ihEMb1E2G
	IaK1y/lUGxPZUxisMZinvqi+HMHigar963c9Vs4RFSMak3bWNkWEQUGubrjy+/U2WsxnCDEkYBV
	nbT6zbUxgCXQ0VaFxBnmWx+Xcs4ImbD7qlsCfw/Erz6a+Ott/UwOXj2BWwckV6b/Zl+B1bacVa0
	OH6f0x6g==
X-Received: by 2002:a05:6a00:1d8e:b0:8b7:a925:6f with SMTP id d2e1a72fcca58-8ef3c886104mr1743282b3a.15.1797346979564;
        Tue, 15 Dec 2026 07:02:59 -0800 (PST)
X-Received: by 2002:a05:6a00:1d8e:b0:8b7:a925:6f with SMTP id d2e1a72fcca58-8ef3c886104mr1743163b3a.15.1797346977111;
        Tue, 15 Dec 2026 07:02:57 -0800 (PST)
Received: from [10.218.37.21] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f03e7d273esm221175b3a.52.2026.12.15.07.02.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:02:56 -0800 (PST)
Message-ID: <029226b5-2df3-4b77-81da-0ee5aefdab3d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:32:51 +0530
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
Subject: Re: [PATCH v5 0/3] Add Qualcomm SPEL powercap driver
To: Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
 <ob3igj6zwau4ktbae5sdmxb5b4rx73bdhbafevaeovfd5vs6tc@e7npn6muwroh>
Content-Language: en-US
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
In-Reply-To: <ob3igj6zwau4ktbae5sdmxb5b4rx73bdhbafevaeovfd5vs6tc@e7npn6muwroh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2156a5 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KEZy3PHDGEmtLbLSZy4A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: 4jLGD7FfIYzRFul9WrYtxtovoumd19CH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX/mQnDTHyxMJz
 Hbja8oVysQ9gKeDNX0ZB3FyOvXF01MFoRvjXg5k7gtFcIRxq0Zt2uasj3+WbWBZe8ptkBKnYxaV
 TzWXBF0ZNrJGKlxX8R+DIeTeZNlLfSDjG6HBACAd9sayWc2cfwAEve9/1MJHw55LBRC2kRPj6t9
 RRh2fEWFcVXKZACaQ3+CgsG3Ahv5JnRF25qdzQeb84Es4ATQ68xpW8I7yKCnU0+3Azg8kvGaLTV
 2moBy42ZpvbhVyYY4/ovgZLNVcHo5Dwe+E0SL1dXTAGyIW5Fe0uf3H7O67octuAZwQEomcbXRNZ
 +GQKHsQXhd2EFmgD5fmqq5xpBwC7Z/vFJzGqc4TSjvtWcHMNvPOoPz7usGaXHDOonr4NwHMAt+n
 iYYik9Q/z07owu38Nfi5O5fa82OysRolp7KmCPD0yYJ0y7lmsUP0AU+zEEB83Far13z7CQeLdXs
 DEat0EAPILJ8EFQBLqA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfXzWcoA2BXFQwQ
 ezUks8LpgKCuUs1+XeU7OcnEkvIGN+kkxKJQULaYPoSBwU3BDd9jb8gAkVt6D/yXVO35uvRZGLQ
 2WncczG6Op6CU47ug7RZu1ln5sElcKU=
X-Proofpoint-GUID: 4jLGD7FfIYzRFul9WrYtxtovoumd19CH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

Hi Abel,


On 12/14/2026 6:20 PM, Abel Vesa wrote:
> On 26-12-11 19:48:46, Manaf Meethalavalappu Pallikunhi wrote:
>> This patch series introduces support for Qualcomm's SPEL (SoC Power
>> and Electrical Limits) hardware, which provides power monitoring and
>> limiting capabilities for various power domains in Qualcomm SoCs.
>>
>> The SPEL hardware enables:
>> - Real-time energy consumption monitoring across multiple power domains
>> - Hardware-enforced power limits with configurable time windows
>> - Support for up to 4 power limits (PL1-PL4) per domain
>> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
>>
>> The driver integrates with the Linux powercap framework, exposing SPEL
>> capabilities through standard sysfs interfaces. This allows userspace
>> applications and thermal management daemons to monitor energy consumption
>> and configure power limits for optimal power/performance balance.
>>
>> This series is based on top of the powercap hierarchy patchset [1], which
>> is already part of linux-next.
>>
>> [1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
>>
>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> 
> Tested on Lenovo ThinkPad T14s Gen 7 (X2 Elite, Mahua, 22A8S0070W), v7.4-rc6 based, SPEL as
> module. All 13 zones register and read fine; cl2/nsp/mdm/dgpu read 0 as expected on Mahua.
> 
> Same wlan observation as Troels/Daniel, idle, Wi-Fi associated @5.5 GHz (10x 1 s averages):
> 
> ┌──────┬───────┬─────────┐
> │      │ AC    │ battery │
> ├──────┼───────┼─────────┤
> │ sys  │ 9.7 W │ 6.7 W   │
> ├──────┼───────┼─────────┤
> │ soc  │ 2.2 W │ 1.4 W   │
> ├──────┼───────┼─────────┤
> │ wlan │ 5.0 W │ 3.4 W   │
> └──────┴───────┴─────────┘
> 
> On battery, qcom-battmgr power_now reports 5.8–6.1 W for the whole laptop (display included),
> which is less than SPEL's sys alone, so the wlan (and sys) energy looks overestimated rather
> than real WCN785x consumption.
> 
> Also: max_energy_range_uj reads -1 on all zones, and reading wlan's constraint_0_power_limit_uw
> returns -ENODATA.

Thanks for testing it, looks like these issues are in older version of 
series. It is already fixed in V5.

Thanks,
Manaf

> 
> Tested-by: Abel Vesa abel.vesa@oss.qualcomm.com # ThinkPad T14s Gen 7

