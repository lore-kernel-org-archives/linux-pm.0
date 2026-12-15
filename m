Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361198;
	b=fNGIEkrP/ksLkbE0oJWzGZJRUzxNyLUzJCKSgK/pb1foXUBveqUQY1gAdT/PDEVlfHHp
	 zk2LEKIpoQ8xYAEGCC1ZLh48ccM7vlvmuOxm8Jda02h2gh5VGfmEFVwLjxcM6G1BGKA+D
	 /wVSCAln6fGvR6Mem0N6H4YUjljoeQuq6EGebuBPL26k0qSkt1dB7AVhMD4rwpjiICvOI
	 PKFVPs2AKfGPOYH5sAbTITjsK2JU271yuQhRjBht/y+F3PQxDg3tDnwpewGSyQfCEwbBV
	 nEZAqHuFrGnGfIbmDXHnvezEpN9W8A9v3pGRVTNRqdCAtdz+DU0HCX/p1eqIp/Q538g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c6odQcBCyy11M1n9N/exDkjXFYH3Tnd1xmL6WaD7W18=;
	b=xBbWEvFKQGL/+Yocn4aygQ1BTVIL7otvCkfCC+4/J/QQBvgrpqtsHbgfRy8S7TYq0r3U
	 rG1MsEQumAf4Wi+j9TndAWHOgJFOOmCH86vDTNIXNUnghyuPmTIoVl/Wd0I1GnBlzVFv+
	 q+Th7Oyxdy3irtCdtiictqH7/RsGJoF0VTh9yQCpKWcQiyOWQ/r2/0tI9HWjxo0Gn8iqu
	 2iyLsBAkanY5ppZX5PHNMtySkK1fF18KSIPVHQjA5i4x0uLr9vDwRiNmCt1jd1e0bz/+F
	 RGsAdzFRfRawL8Dob3efufvFp3EsucIm4HSRUg9L0FPQFedZbZaGAD8gXnfS1hQectQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cKg+GyQ2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DRpg9q+N;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1DA606A31F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 18:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F1DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cKg+GyQ2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DRpg9q+N
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwOl9434508
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 18:59:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	c6odQcBCyy11M1n9N/exDkjXFYH3Tnd1xmL6WaD7W18=; b=cKg+GyQ2A9N4UFiW
	4lPYOJIPMPPcGh9vm9/qPwdqLwa12u+Fg1zh72yo27SQmj40SpnaAOyHocb2xv/m
	Avq60siCpgrUhXB3vzNAwSJbxfjigSRkyGWIHSFXyheJfwC7KwyMZEXmTXJA707C
	6QAMAtr2fr2Cg2S4Ts6TvWuUHlPI56ccqsYvpTYdmSiLG4qynG+dUOp3R0g3EM9c
	ffXqBqhSr9O74i+vtU42IRwg2YramoqBBInEcY9ciybT0hmN063WcJNVgTPdWq7N
	7hxr81Hu3xjit5l6l3+q70uux6lk1ofxxYASYOoT/8rLLaTdzCaaIl3BdaUMfu+r
	RcY16g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8s00e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 18:59:57 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dbf67a45dso13746441cf.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 10:59:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797361197; x=1797965997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c6odQcBCyy11M1n9N/exDkjXFYH3Tnd1xmL6WaD7W18=;
        b=DRpg9q+Nlsd87VRiWug/hHPxlqOo/3RwMcGrysqXKkQjyuhZy0NRcdrR4Tw4dQK4Mt
         iD36rf00ZZdfcEh4HyyhzEnq4gilkHQRzamF3Thjo6CF7dKkrtIzkFDQEqsorumtrXG8
         A+KNDye9uwBaoiZr6NkTlauoF8UOy2jWvW/9eb4NIsZiO5iW4TcecH03t8EvScNnLZDG
         +QBbHboqo4fq9TEgiGGlTEwUlJBjo2G1MRlOXR4326Ihv99h6wf+uL5kHWs2u264gh+U
         LL1reUC8N664Jnmy4sCFSKEemIYfpt++3zsEVgzOSBXBCUcjGQnSNe3zNu9wZbqIaZeM
         yrOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361197; x=1797965997;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c6odQcBCyy11M1n9N/exDkjXFYH3Tnd1xmL6WaD7W18=;
        b=ZzhOAl5LBWUCPrRNysxRURVu6QrW8HrxOpBQBZrMAs5YErr1xPyeA3p8rKhPPROEBr
         xq5ysrfc12WYm6nriXZLARdbmd2MEBwoQWnihbrm1Nx32/GtVevMJCpZKQ/cEK00NWsM
         MwhkUKni/Je7sL0ZDIiCXNvgZ6cA+qobrXr05arXmNJR6T8SAn8SyFpH/22CWq4U29er
         yPMSbCRxBVrA1XMzAJELVMQBDlPV+mNEDCbkhfC3+bM3VhxwQv0CAqKLklQOgFtGxwPi
         ZhF5qz6QhZs4hCQkniXn+YeuggyRaqnBfGfl/S2vgVpv5xd9/Ims7sCm8VwfFab8aply
         mcDQ==
X-Forwarded-Encrypted: i=1; AL+hErEFLZOrbF6oml3KwAF5WnprbBgfFNeNPOYxOphIRKICTRR+Ku2dqJ6c3tAkS+/i+tytKCbTEJFu5w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGzl6yfRd8bNYcfjdfM0wktPvcDeQQ/sx3tUJzfzgwoZZtP9xzg
	ULaukZM2SXe7ZKxVNamouWNwbcefOKlvNfr68iYOjRaNnBkouHGM3TeFycYo8glGoMtmBxAbW9W
	OoM7fWs14eLPHhEMZ14XPzjEHjw3EQAuf7a+rsQDkpkE4izYQ1PRvzN/Q8CppITgtCv+TyA==
X-Gm-Gg: AZFdTZe8bLuDVZaZVSRh+Qy3P2GT0rSgYMDby1+GHQBJ0oRKbO3uf6nbCCAr+M4ih1m
	gg8aUiBFH1lh0IsvA+b3rYPfieIiXUFXWmLyQyXTxllS4DQdDNUiihqplHIdRTS9fSmfPV2GxqS
	22U8ylPt7aDtAV92rNjHv6+grZ49C+ixEyf/+GZN9YEP6hXn0POQ1Vp4wX3RbwVldDkRCGlTRb/
	vK5fCQndTQ5q0y1ukduR9y3wFGYG2hL6VLnLTn5ui3Zn0f6inAah50dOzejWrv1pVzsOWEWvkwb
	P4saG/rCJNFndk1EwJyJ5lBbymmX27cPFoF//Y4j+iUqWo1ENbOvi6pxlOsDhfqNyMFYAsPIkON
	oJjE3EwD1+JM9aOPIdI00fWfxYg0k174Mm+aYQgNn6GhDmi8rywoTJvbcf7P1hfOUrCYypXm0No
	XTLAGIbyawilmXcB9LC15iFH1lKT24Ow==
X-Received: by 2002:a05:622a:d18:b0:55e:9e4f:d1c0 with SMTP id d75a77b69052e-5603dd193a4mr5018261cf.63.1797361196477;
        Tue, 15 Dec 2026 10:59:56 -0800 (PST)
X-Received: by 2002:a05:622a:d18:b0:55e:9e4f:d1c0 with SMTP id d75a77b69052e-5603dd193a4mr5017741cf.63.1797361195913;
        Tue, 15 Dec 2026 10:59:55 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:b6e7:fb2:3099:32c? ([2a05:6e02:1041:c10:b6e7:fb2:3099:32c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm85005425e9.15.2026.12.15.10.59.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 10:59:55 -0800 (PST)
Message-ID: <b99d1650-b6e1-4550-907c-0bdef341b606@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:59:54 +0100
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
Subject: Re: [PATCH v6 0/3] Add Qualcomm SPEL powercap driver
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Troels Vognbjerg <hekatombe@gmail.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b218e2d cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lP0EbZA4Ddx5CK89afcA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: R6suUdmffRWhmuxGqKJHfxYe8M18Bai9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX3Nlqxwh0FvHw
 bAFI40udarOYULTSYUUCn2r4oCwhIwLk2ZRFDmg7bVcIqVFRfRJ7Z/qMeh71QqCo8TrSBVDijCp
 BoKa7s5NFCrcz6dUcGKCeZfh2hUmZe8=
X-Proofpoint-ORIG-GUID: R6suUdmffRWhmuxGqKJHfxYe8M18Bai9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX7Yh4uofVKjyJ
 JhZ/eMpI3N8gmLh0kVmyhckfcVv3p7l93iiTjpEl9FAjhq4daBRSVM8I0cpaqp3r+KDe7lQm0OU
 zJ0lHS2U2HqUpjnu/GqIqLA7xL0OPSGurCsP9EAFPOQQLg61bYH762DgjGOoQm9st67t2jYXmwk
 OvMZz8Rq+DTBNkTrZpEpcgMw6UpvfYNOxgwz+k++HY+347uTJp+Zqgmqz7l6jFJJVFUSWslzfwo
 8CFRUTUbCZsf5KI2VmHZC/H7V3+UUmlbVpmy7uH5OoBQzvn/ACnI2sWkVSIuSEje7pU7916+YPs
 2f2RUMBholhk7KutRnjC8xrz66cASgyM1RDPAmf5qJzwKflYEZXO7ArcE6DQ64DOjCnRAu1KdYX
 sreQ00sP2zOyihY4K32MrYl5q64ZeInCX7btzhDglhT9QH0PuRzZ1c23yIcyZvZ6Jf6mPZs6yAC
 4TZs05D583AicmZedfw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150075


Hi Rafael,

On 12/15/26 16:13, Manaf Meethalavalappu Pallikunhi wrote:
> This patch series introduces support for Qualcomm's SPEL (SoC Power
> and Electrical Limits) hardware, which provides power monitoring and
> limiting capabilities for various power domains in Qualcomm SoCs.
> 
> The SPEL hardware enables:
> - Real-time energy consumption monitoring across multiple power domains
> - Hardware-enforced power limits with configurable time windows
> - Support for up to 4 power limits (PL1-PL4) per domain
> - Hierarchical power domain organization (SYS -> SOC -> subsystems)
> 
> The driver integrates with the Linux powercap framework, exposing SPEL
> capabilities through standard sysfs interfaces. This allows userspace
> applications and thermal management daemons to monitor energy consumption
> and configure power limits for optimal power/performance balance.
> 
> This series is based on top of the powercap hierarchy patchset [1], which
> is already part of linux-next.
> 
> [1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com
> 
> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
> ---

Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>

Would it be possible to take this series?

It has been tested on several platforms over the past few months.

I realize we are late in the development cycle, but this is a new driver 
targeting a limited subset of Qualcomm platforms (Glymur), for which 
upstream enablement is still ongoing. As such, its inclusion should not 
introduce any regressions on existing platforms.

Getting this series merged in the current cycle is important to us, as 
it is required for proper thermal management support on these platforms.

If you prefer, I can send you a pull request, but I would need to base 
it on your linux-pm/linux-next branch since the series depends on the 
powercap hierarchy creation API.
