Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988255;
	b=zANUJKJqG+oW5mqwUEKOAH6+HUK/p9iyH7AVDVE6dLN92Ib8+WgDoxjcb+xsOnwbS9rs
	 zLlQikRDjbq3w53atJolWrWPw/Ftfeo0Ob2U3yeAl9fTaSYZBSBIhbAQojEn3qI+c+lQN
	 d2e+otKKo2Fpuu0bVm4EkBWSe9fIiDDWQ4hOzDCpkN3x9bEBRoO1aC2FpHSALAeD7Agnf
	 JEYZRwZ3mHwhlZi/DtmVLU+abNynz366DT5BgBiCR+jR5O7BWie+gmgTkLsAXYkna/Suj
	 if8kMrV0gwGnF8xYFV8D8WuexADq2qsgnVigzo4J5P7py1GbYFxIn23Cd0d3ZtpYhNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988255;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NFaCaE40doOEgZ0AKoO+BYnTsl2b7yCa48RoF3H2Zw4=;
	b=szbba/1EV/hx7wsXXOipvkCQUKGiOYf2M5peeHCpi05IDo1V7nGFz3ILFA+5dWr6egEu
	 LRAjYsRXrk0qmDLOtkO5dpw6LWWTC2w6xQoyQFgbKtce2GcAYB53r203lwPJkubzER17O
	 vanrYx37BiTOYjb6uq3XYBFMJkcaIqp44DuIie4jIt+VnyfJ0b4esTy9LJ1pgzfwVPRDp
	 Z/qEawvZuokoceeSgTqOYtuXTT+5+iPRmtW3YdJQ/QhJlyc1NWb71L9p3kzBpctkztRBv
	 twSR5j9A8kdw/2yGW6yg/HiShkaXxH/k02T0813Hr/fV6vQeHp/7RDJbRMRpogCMPcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZNomY67L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SNrV26VX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E0D9606A325
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 11:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E0D9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZNomY67L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SNrV26VX
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pAv8074106
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 11:24:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NFaCaE40doOEgZ0AKoO+BYnTsl2b7yCa48RoF3H2Zw4=; b=ZNomY67LAVf88NQP
	gDyV9/5Qy2DgPR/HKvo5tu7MZyiMsHqrvzLYFk8zWiHgDPEXlwSOQFqmJhA9iRWD
	5Er/SMOqpZMERLOyt14PSA4Y5T+E+S6mpjcl7b00SHZljsxBGZJfCEw+3fhbptIx
	fPGJafYcJGIxtNoUrmZNJpQXMdgSyrIKQqTGDLv7gCEoadxesLzKafVsQ8uFFGqr
	OKAzfC2GyztoTpjIdXEix9Jy6R3p7aeJ8b5+QxANKAE0a0TZPO9CBp2sW/BYn7dL
	NT02jMTQIL/SOiCS7hdLtBbHDll4ZjjDw4DW5aPIAfPBS3okmF/rncXh/vDoH5YD
	vuFnKA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt913dv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 11:24:13 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dc6fc65ebso1330751cf.3
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 03:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796988253; x=1797593053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NFaCaE40doOEgZ0AKoO+BYnTsl2b7yCa48RoF3H2Zw4=;
        b=SNrV26VX4zxL0hKCrDwu3qozrfHaPRxa0Uym4G2J+jXOV0oky823HTD/M5oUbwxquY
         rqYvGoEDnumn4xH5qMO0D7VY0FK/zNa8bhetQy4qFwNuZsskwQS4LY85pyPzPJvkMzHT
         zIn/efav6afuvbwwnn8ggx9wMWNQTKpZVIWloDw7OTXr4s18+bHapTRlGma9t9hDy1lw
         ecOVObTWDEiReV7De+7tu2tIFmE5zJPseYKOUz3VAGDgYACiQ+xH4G+dvWhxP+cPTFJ2
         oVhAq+AqV6jPyeLNo49LcPwT4hPhczAcXFqjNLqlPOs7LQdPc4ONv+BnpMbHCJ7Ze6oK
         s/Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988253; x=1797593053;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NFaCaE40doOEgZ0AKoO+BYnTsl2b7yCa48RoF3H2Zw4=;
        b=vACa/08Uifcw5bsG+qU8IG7AfxCQyCmB9yOVLO3UfBgxu2fEwzKghxEFWwvrhdklvN
         U6aPLaimkavBWl1AhKrSvZKQEHlRmyC4CjxvgLZvy1FW4Q+fQuTQfsD1uJ8ZJUyj8rIZ
         kEprK2OmHH0ykq96uuPkSeJFmLvhbtDfV7AbGiieCAjDs8qULhr3YH9RnYf6d6fuJnCb
         D2p+8flUoWar4mVB9WicEUo9usBDgu0D3Z+C9A7j50jVnVhngCOlHIk2pugmTdjLQsVC
         bgl9ah/4QLsj4NnRA+fGS89MQSto1jUcfV+LsOx3eyRR1214wbsN/qgUa1QNJDGkr5As
         DCTQ==
X-Forwarded-Encrypted: i=1; AL+hErHgJgUQugo6+Swq+FN9aBx4qVZR/zKgb99TpaK7GkIqZsn1Fc314rCf0tcEiuWqz2GiSWFrg/kHew==@vger.kernel.org
X-Gm-Message-State: APuU4Z/syyheFh9DlvMsW7yYMNc5rA8trMD4rlSMLOL3ViCl/FhHdK4B
	Ne1N7gMlTcLODLguPPiKK27wZX4v6gbV3nvDsi3sxLmaw9wbP3O8TZMUL7vQX3yh4Wgcs8e1XRW
	89lEeg4fFVgnamYj/wYns6zbnHLEDf6MAYXotvpfMDLXfu18m13FufAflXCjGnw==
X-Gm-Gg: AZFdTZd3/P9yRLkQSGri/NcTYlZrVjpGW9iHGfss3r3XOMi1LIWD64tagMT+j2x637p
	njFil5h5kL+fKqVIDk2RULVhM2UNpCO12kbLTnumTt+udQZbp53L+q72b6u2pdoSUd8l21KHCsF
	0lFQsO9N4x72eN+71ObOcc+MP88V5/1dsj4TqPbvtfVsltvMVb9HDchpjhanLeQgcuDXQQpeGLb
	MvChMJmEeTSbhEeqPLsNXkQlJX8fhLMFmjZCcGpVt+ke471QLrPn+if4f0rxuPcWOQsGGPrFLYi
	6TSySVgM4XtGhxHgdA8mOJDwPfcBW3L9xLedfcSMfnyJ75c1qmOleZM7pWwcdprjMTCyPGLP85u
	gZOH5zsl/0H1VZ9HyKjqdYVlsYO3zTlhYE0H7+CjIlkSIL2YmXLVZnXq5vVtUKjtj8J7JgzA=
X-Received: by 2002:a05:622a:681a:10b0:55d:36b1:9291 with SMTP id d75a77b69052e-55e98f760b1mr39299821cf.0.1796988253225;
        Fri, 11 Dec 2026 03:24:13 -0800 (PST)
X-Received: by 2002:a05:622a:681a:10b0:55d:36b1:9291 with SMTP id d75a77b69052e-55e98f760b1mr39299491cf.0.1796988252726;
        Fri, 11 Dec 2026 03:24:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aae9e9sm67891466b.57.2026.12.11.03.24.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:24:11 -0800 (PST)
Message-ID: <86e0a74e-4c04-4685-8d87-42742560ba4d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:24:10 +0100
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
Subject: Re: qcom_smbx: APSD reruns keep the charger type detection from
 finishing
To: Andrey Derkach <gabin278@gmail.com>,
        Casey Connolly <casey.connolly@linaro.org>,
        Sebastian Reichel <sre@kernel.org>
Cc: David Heidelberg <david@ixit.cz>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261211003057.668785-1-gabin278@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211003057.668785-1-gabin278@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX5+LQbWL3XMGd
 8igrqr/iT3VRfA27MgzOFnvKP1E90Hm7BmRKRPJH1Tep+5VrqFCHm2ePX8lP4vTcoO8KAu4vHjU
 Mdzp+ZuIxQJSdo3unmi58ICSEAPC+U0=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bdd5d cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=ykuZrFIUkL6_njbmE3AA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: IwaXin8A_brBfBaZWFCT2NjZdyUaQdOi
X-Proofpoint-ORIG-GUID: IwaXin8A_brBfBaZWFCT2NjZdyUaQdOi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfX8cIW1oiU9Ojy
 jBZx1DTXENjBXOGmvg097hfDQb4tmBujimiHTjMPHX5D9hyDt+hTor32ynBJBCi4zw2bqulLtGk
 Q6GQJJEqWzfkeDIszdONCIh9+rWgp3GDhUDzfjcdmRNmqp3FBzZBoI6MUwBUhI6EVEXuCf+W9xq
 jSP4I1KhdxDH0e2pu0YIUu2mEUwTrCp3blMFtKL17phcXVQM7XrAUZqfCXv0ZcIJqsk8GHWgEgF
 uZAyx7yel/ZCM6FanlC1HlOqSO8QPyNEbGlud869RISNcMr8HOWth6RbfCr6I9Qysv/cWHBR6DP
 8tlJUu5QONwAXsdSoFPckNl+MBMH9jVdcinZGqgTeJ2YTiNVR1J4Gc2px53JuqjRp5U+BseeNpt
 GOFxioc05sHLOMVKhzTzevXhwrmRGCNU2bpSm2shyXoJE5ZMmNUPKPZDSaPD/2Hcb/eEurcBxge
 xQz1JpU4k+gMzxZi65Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110045

On 12/11/26 1:30 AM, Andrey Derkach wrote:
> Hi,
> 
> On a PM660 (Xiaomi Mi 9 SE, SDM712) connected to a PC, qcom_smbx can
> rerun APSD every 1.3 s indefinitely: usb_type returns -EAGAIN and the
> input current limit is never set from the charger type.
> 
> When smb_status_change_work() finds APSD not done (three reads 100 ms
> apart), it sets APSD_RERUN_BIT and schedules itself again a second
> later, rerunning each time. A rerun starts the detection over, and on a
> PC port the detection takes about 1.4 s, longer than the 1.3 s between
> two reruns. So once the work runs while a detection is under way, the
> detection never finishes. I logged one rerun every 1.34 s with
> APSD_STATUS at 0x00, and usb_type still returned -EAGAIN 20 minutes
> after boot.
> 
> I hit it while testing David's PM660 Type-C RFC [1]. TCPM's port reset
> at registration opens CC for about a second, the PM660 starts its
> detection over when CC comes back (APSD_START_ON_CC is set here), and
> in my setup the charger probed in that window: it takes the Type-C
> port's power supply as its supplier, so it probes after the port. Any
> run of the status work during a detection should do the same.

Please keep such reports as replies to a specific patchset in that
case

Konrad
