Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002013;
	b=u5QxJC5qoMuNLyXw1OFxILtzkN9uD0FKFP6QObcfxAGpZS56z5fNmesNUtVPDBTkEaQS
	 mGcE05/EbPg9QdPSjNG9IyCgi4MvS85R2FZTcVBFFz8kn0Qa1PZ/+xk3u1NFxacVIpsbx
	 yPlAiEeQwGtS0FqRBWfZiZ7X2Li0NJvMsBNYgSgT5Gba815VcchvRMO3QY4itXtkIPTbz
	 nv+r2Dzo4yJVtzbgialLMhMkF4ecu9lbR8hQ5ZaWReOYgKiSMgh9CUIdVmxyzK6WLTuBI
	 sf0XNJDYE6YmcqF1MBo8K8qxmMl7bRdZk82NiB4vQ5FbTgcfJ/Bkm2fSMITvAY1xDEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002013;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dcsHcaLQG+8l/IiGugK+O15xAmMRGzzAMzg9cMmeW5o=;
	b=Lj0lfSabBUz7KCPO/KQsEcc6OVtiNPIgqEUhSwGHafoHegtMxNGJAqggfxe4oyhAzW+N
	 IcjNDsEMrE544ezRNGDWiKSYQleWF8zK4za9I267spOk+j2QCGNFJHvz50Z7Bjf1KlYoN
	 loLUHhR3lpnZVhvjUpASXwbHD1Ujy3pa8QRzOsVl9kSh1ut1Xju1RDHQajCkwvxDq+/q1
	 B76YT7Zr+tHbp3sYQje8YXhoy1UYX5S6Bp1QxsFrfMpuNHgiRIwaVPCImFEMYQkmVHVAH
	 oUQu8tlPiUqGBksCpWRscVaLZenHJ5Rk4b2CtMH/M+DX9CqkzVVeeYSjbbCcay34/Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XEXORsXK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FWe4My+O;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30205606A327
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30205606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XEXORsXK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FWe4My+O
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvamW2282559
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:13:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dcsHcaLQG+8l/IiGugK+O15xAmMRGzzAMzg9cMmeW5o=; b=XEXORsXKt8af/Cfw
	zMfYQMmjUycpBKbVLib5947BfdQUJmthze/jU73CK8WhEdRkBX856wiIbbwFYfaB
	NrojuKCUCFp/+YoGCCV3R5ZYjas4wIP3hAysedLtMUnCP5+Q7cs8yWCrI7O/Esrf
	n2Fuu7oMjBGAtjA0yp1bTlYegqY0PdvCjwRK9E5YYOtZQs24O7H1A59b+VSKjkly
	w7LFTjxTtENPb52MEJFO4pB2xFmjcV9T5XOeOsSGKH/XC8G0WgLD3VULmMgFxFRP
	XxMFjaLZ5azG+kLo4yjJwKqYxFx34b+6giMbn0jDo2bbKJ7RnRBAsnDVts8Ghy2O
	bOg++A==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1sbe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:13:31 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e0a790645so31571241.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 07:13:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002011; x=1797606811; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dcsHcaLQG+8l/IiGugK+O15xAmMRGzzAMzg9cMmeW5o=;
        b=FWe4My+OF8DuC1AAD8RjJ720m04yUNQvSFraJZl69RCrGJHD42juGTMjzlyUgkAPlo
         VDvIrDmk6LGadn6XHUb+PaH2jVSd6Fp2PIieKjlIa641eYpQ5+kpPDGKMzKAIelTN++f
         S+jz6bxFaCm1mqga8U6hUP4d7SbZtzMJU/82icz3w2gJEl3O/EvzgXfBTbLvB83cY/vv
         i2+zPX//21Iesf5fd+/BVOztmCUjmJBcjkJ/eDxvIOr86UvrxThC9T9F+CMi/NsvFidM
         +Qup2JBzb41Ak67w9k2kwOj197oNX+YpFUlf+37dUwMhKoFpyOiQNfYQ3RJr1Fyp5LXl
         D15Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002011; x=1797606811;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dcsHcaLQG+8l/IiGugK+O15xAmMRGzzAMzg9cMmeW5o=;
        b=GrIxDQ2DnvAuRA0jj4unN/g45XCuQHWrTmCGyAmDE1k4LjthTVnqLIZU+EPocLB/EE
         sGiRF/RruYSOYr4oNEFkfDXixH4EG0PvIWq5C83oORNsXOx8KhgJzGFS7p5naeOBMLb+
         JO6TCR7VOUDD5h7CzX5RcRUB7i8Ocy2Sb9Ml/SB1D6sj3jkk2LTKMsCmNJs6UNTjO/HD
         3oDMS70SNi4+W2NEu3KUBW81SdBptQRxW0NL4H6rB2zZfxemDVA2m0tflJnNIGAceLrv
         daA1A+XT6me6P46Vg6gHp/XZNx7GqrDFp8oKeYqrydb9qmKE2I5uOsJs8zrECR1peeqQ
         MyJQ==
X-Forwarded-Encrypted: i=1; AL+hErGYCdUp2Dt9Y7lv7IEGIgFEE1sX46N7qfOpJ5SwEyXLtdWpRifE/VIUa/oLh8JOUIQ9uA0MkDormw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEa5jDUABKyQagCkyi7Mw4+Pin9OZQ/4US8Wc7nQAwPVRqoybdo
	Lv2WBSMdZruJCeUyqWxEIfAE5eaRhzIcbp1vsIbUrrTKqAWZWU5BhxZBJRqyCCnmO/YowNrRvxr
	93fG2KOo4eCknZXVl/hJcrQtQncp3OY2wjWbjLot3ACWf6VQtpW9EfP4KB4yBEw==
X-Gm-Gg: AZFdTZc/EUf96pP6slUnn7FI36Ej3Xk++wlYpw9CzYbnzCKZdGIkh4YB1dLS2PpuRTZ
	ZeqoWHGjslajL1Lwjx8GnyV69kso65e3TKC0QKi5OOX/iKemUc9USCJuqdECnaxcCTVeuFKUQHM
	J1Pe++IQbPCna9z62DYPywQhcCuTSY1kGq1mspqcdJ4zk/BRBsNznTmgQ688hKMSzCVsC7DrVfW
	/ufH38VZMn+eYbM6YUgno+Tc9BkseTkfB4LpzxDid+hx2ax5XqfHWpPAgZc0OujDDDDzGfpw0Nq
	cTUbvMQbrmYNbWpT+0cDYH9SakMpkuFLL0d6AX+iduO3uHtdl0xdqnbV0SPDOmn4c43SADQxCyJ
	WAQTEpn15igxfwKfN4bjOUUDXc7EPDhpEgH0Ta2jHqTJqkq5PV1rf04/Rl+oz0I6aiHSe12E=
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2313992e0c.0.1797002010765;
        Fri, 11 Dec 2026 07:13:30 -0800 (PST)
X-Received: by 2002:ac5:cb51:0:b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f06735d776mr2313948e0c.0.1797002010184;
        Fri, 11 Dec 2026 07:13:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656a69sm91164966b.6.2026.12.11.07.13.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:13:29 -0800 (PST)
Message-ID: <3de93398-02be-4e57-8855-f095153e8f33@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:13:26 +0100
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
Subject: Re: [PATCH v2] power: supply: qcom_battmgr: treat a start threshold
 of 0 as none
To: Brandon Williams <turbine.bmw@gmail.com>,
        Sebastian Reichel <sre@kernel.org>, linux-pm@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, Val Packett <val@packett.cool>,
        Fenglin Wu <fenglin.wu@oss.qualcomm.com>
References: <20261202122952.592981-1-turbine.bmw@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202122952.592981-1-turbine.bmw@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX9o4Ovc3UblES
 Cyy5MRHcXK/HPARDziOSBfYmjUwr0F6sR+k3Qmi9AZ+1ivpB8zvcCNEv/WXB/SilMTM25tEhKEs
 r2iyZ0OL4k0FEAXzQQRDTB3Gpok2/a8=
X-Proofpoint-ORIG-GUID: smGUcCfvGZsjCVQmQXuhZefvU8LS5ZV4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX9Zpj/NTQzZZo
 ExQyPsuN8IppDrYna0MSMsNmAZUrj4PKk7xTYFqAm5dkg5lbuyO6HgDfUlpEUWRla7w1uATwuaY
 7ckZoYR0Dqro1HT5+xEwjBxamTeIWPyBKHheW/wItWbINOJOEbnhbphIu64UV+544ZpNjI7X5Sp
 eYnCsAKM+ArA2+fOZniAxSXIsvlmmw7/L1XCwVvav/uefQA0ZFT/8UF5zFmVct0DFUxOwbb5RON
 PSlxeO7pzbfhvZn6NAPFPOzE6vAIShcLL0hhluw6tNXhtWHXoNJxD3po03icrYBC5ChWA8sHjPl
 yWrJvQpxkS8eLAlW+c+HKaeobnVdHHBD30UsFKg4HVupk+l/yu6BVHz2JI6nU/T75iSNbe+/z+z
 XE6YnA+diHNbWguqhK4QsV9gqq9wSI0NL+F6gKte95M3WEz4bM82UnPeMU1sKghoMT6VYP67UMc
 4RblfYb0RcOaaz6NkhQ==
X-Proofpoint-GUID: smGUcCfvGZsjCVQmQXuhZefvU8LS5ZV4
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c131b cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=e5mUnYsNAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=Sa6U8paltRs5JwPoaREA:9
 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110060

On 12/2/26 1:29 PM, Brandon Williams wrote:
> UPower turns a charge limit off by writing 0 to
> charge_control_start_threshold and 100 to charge_control_end_threshold.
> Since commit 8809980fdc8a ("power: supply: qcom_battmgr: clamp charge
> control thresholds") the driver raises the 0 to
> CHARGE_CTRL_START_THR_MIN, so the firmware is told to charge to 100%
> but resume only below 50%. A battery that the limit had stopped at its
> end threshold, say 80%, then stays at "Not charging" until it drains
> below 50%, and turning the limit off appears to do nothing.
> 
> Disabling charge control through the request's enable bit was tried
> and reverted, as the firmware did not behave as expected with it.
> Instead, take a start threshold of 0 to mean that there is none: keep
> the end threshold and use the smallest step, CHARGE_CTRL_DELTA_SOC, so
> that charging resumes as soon as the level drops below it. The start
> sent to the firmware stays within [50, 95], as the end threshold is at
> least 55. The start is remembered as 0, so a following end threshold
> write keeps the small step, whichever order userspace writes them in.
> 
> Tested on a Microsoft Surface Pro 11 (X1E80100) with UPower 1.91.5: with
> the battery held at 80% on a 75-80 window, turning the limit off set
> 95-100 and the battery charged at once; turning it back on restored
> 75-80.
> 
> Link: https://gitlab.freedesktop.org/upower/upower/-/issues/327
> Fixes: 8809980fdc8a ("power: supply: qcom_battmgr: clamp charge control thresholds")
> Cc: Val Packett <val@packett.cool>
> Cc: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Brandon Williams <turbine.bmw@gmail.com>
> ---

I think this looks right, but I wouldn't mind some tested-bys

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
