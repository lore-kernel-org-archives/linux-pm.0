Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184284;
	b=LHBnni4xPnWXLEWxOsS4jPgN9xeE71GvPjXKaaWq4EmXLhoJg2focICDYM4rOBoK/ovF
	 YCYSooB7u62RjS3uPAu6v8ZsAZpUJuhublASGYMKdGXtd9Nf9S2pHJuHsEdYJ2418WNgg
	 G66IznT1aT6No1qeL9dlAIfqcawumQoQjsI8os45dAIPfDnt5HiipxTs8G/ou6jH4x+au
	 UkrvLiwnJJG29iIXWqzAJzNwkUpmN+J/1AokqgU/VUYcSSQzSnxw1uRNWxImSz3oXjdJp
	 naKQJ6qtLTgicq9HQZDawl9eFmOQ9XJdEJIUCNmeuxCEi2VWp2RHWkBbs5zSAfa7gtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184284;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bc2v/yhqVI++3ioPc8dIpSVL+L5LIoDSaAKYOgW/wu0=;
	b=Uy4s0KzPnkMVCOLFLiE3OFHbTM1U1cgPCCaycjYLsYZQNiaYUYTFsqcAbebrenizPzH1
	 mo/GBHZARnr/sgxLd3wQ+/lu9jdF70vlW+eT5Bced+uU3Oqx6S0TuIUlKeV/w5Uhb7AXv
	 hgRSCekr4YbA91xvJFS3yF0om06zGYBHmjv1SYA8S//1Su37IKgQYl+gZKvVknk000IxY
	 JR69/QUyksIJF6+pQ6WnWB6gZj66VWf5gvV6RvD5B/IBn7d0y9Y1ph0nfS8/jhHgtvG5T
	 tUobzVeKD+bMXltgMQa5qJ9G5o1kYCyPSX9EemCo8/NU9uBeOXTVjTijxH1aYRfn6SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p4fbpeV4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SekMkScW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190E0606A688
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 17:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 190E0606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p4fbpeV4;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SekMkScW
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDEKFW01707459
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 17:51:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bc2v/yhqVI++3ioPc8dIpSVL+L5LIoDSaAKYOgW/wu0=; b=p4fbpeV4338jcio1
	mAsxyMBEFnV658+dwiFd+RrGlR02hWJzHgiMGE03CQ9YV6EprhHshwh/oqUfj3Aq
	uigH2DoXeFKdG9R6UZVhAA18vRgmKVgsoT8IrNfShCF8j8LjE3oPNYdO1CHaVaVT
	tiZDSXqRxnG6ID0b9IE3G8ec7hl0ubObfh/D7UPjZI3cGRk9rva6KlggFUgt2iEU
	GUMYULp70DSddjQriO3a8sLX5XXgac/8aa6R9fRMX2lxY1jKFRw3Dlyw2apRzOPF
	nBNyuzguZmWjyp1Lm/eDfv3z611TpATVeLyGm3nsqCB4Ywj9Am+4lo4amH8p0cM7
	iBADYA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk635e5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 17:51:22 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55effa881b1so8083861cf.0
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 09:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797184282; x=1797789082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bc2v/yhqVI++3ioPc8dIpSVL+L5LIoDSaAKYOgW/wu0=;
        b=SekMkScWlAuowpwDaaGA9w2FhQmFj+OukOGsuRrW9tX/nIe3m8tzBNZJrSGrUquE5f
         7yVrVx1X2MvlEIdSz248spdBNTMZEfj3k+lXXDETSMESI3NHt97W2ktd3a80ZtoEAHhH
         Ke/pD90Z+Mq9SSZZvJAlHZN3IME+S5jYZcOsy7mvhegu9ogHvL3XBB5f9b4NmY2oKgAF
         q0yUtYKs78EIOiYKSRylx+yiunRS013Mo6QRc9wVSnkSha07tGKzCmqrJSaxFJhKFwpc
         kyVan7dW003yoM9Lkl64NRfiLh29l5uGKhSzdyA3bF/bwZR2UeUttBEYyPN8JhA5jYtj
         rvrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797184282; x=1797789082;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bc2v/yhqVI++3ioPc8dIpSVL+L5LIoDSaAKYOgW/wu0=;
        b=LoqQ8IxhL/TPyyqP0BW1F2BhS31gBEkPABpq4zEdkN0PG71ksMiDL76h2vXJnhm7nN
         NZKRsOc/iCESpHeSp0H3eoDPk25iqAOdnGEx/nW4dToFUlb1OuDiWI/ja84a5r+wtT0p
         D+NCQTu5SEd7kGmDQb2yonGaQYsRtdPKx2bHSfj8vAPx7+mThxvce8qd2LvLgsIjZFpl
         mAiosO1rvVGaY4v9btmjzdR5b6C42B19lhFSFc/6XUBNTzH/X12DbNpMIDtpC4jO37wp
         wei5CnaGIKfy5Rc1+uaBaCXI/JFiWM2Ja2r1etLXeMQCJxd8hPhKn6umBjSWUBZs3rjp
         dgxQ==
X-Forwarded-Encrypted: i=1; AL+hErGZytLnmz/vub6gDJn5wWygFkQVgdDTFZyzeaLPNWkW573n4BCr8Z8Lw/1QHZ5rlfIGsTv26BDiUQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8L0F698tsBi+wvn3JeOHJQF91XXGJbu/rcd7+9RCF5CqESux6R
	CV2gsZkdRiq2tDjvfwHPy7DT5Ff03jEN05k8DOnZMiZGES1AiLq6fSA2i3r6pIIDBLFErnZYMNP
	12dKn0psiXbkPM99nB6VRzvVo2VAX3M+kU6i1a/vyLJ6bsa5reWcxsZ6AhxkKBA==
X-Gm-Gg: AZFdTZfGiDAAqfR8v9qVUOtv68YD4Zb61uaBj7azmLDyZTE8mv2T7Fb5EBRrOl7x/6B
	h5bU1sk5c/qW1kswYaMjEggLoIhz4Pwq9sOjP//at0S+iHKGa7x/seJyxU8LS3w2pElaYaoaNRI
	WPNmHjrV/whK6gJiLOw+e3xWY6D6fwIFIj21PqjGqLezEJeH7JHOn1qm7B+oF2/TjxQ2afszp61
	Wt8c3Cyx54xhyLo1PL8QmYxyG31XF8JHV6hSOy0zWg5PwZK2K9VYP+PWaccjoJFs+GjaYOEWh/j
	yx0DaJ53KI4DZXErwCDWDu/q7j+gTScmMVoZ+4k71r9bck3Y4tVttSYtU8yCyMx8JFUe7KWqKeQ
	69qpG0twJQko3Q3buMjFZecE82USdiBL4hBt6sIa84E/q0mD9nNXpMsvqqQu+yq9TW4UYmZwQkM
	Z0fcCHxudznrtThgGaHcBdccExZqiHn23ml5s=
X-Received: by 2002:ac8:5989:0:b0:536:9743:791d with SMTP id d75a77b69052e-55ea9daed21mr87890081cf.44.1797184282316;
        Sun, 13 Dec 2026 09:51:22 -0800 (PST)
X-Received: by 2002:ac8:5989:0:b0:536:9743:791d with SMTP id d75a77b69052e-55ea9daed21mr87889741cf.44.1797184281884;
        Sun, 13 Dec 2026 09:51:21 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7? ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc29f65e3bsm195683895e9.0.2026.12.13.09.51.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 09:51:21 -0800 (PST)
Message-ID: <f85877be-4e87-4a3e-8434-71596af653a1@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 18:51:20 +0100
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
To: Troels Vognbjerg <hekatombe@gmail.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
 <ax5K6IAd_gZAVVxU@hekasnap.home.hekalab.eu>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <ax5K6IAd_gZAVVxU@hekasnap.home.hekalab.eu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA3MCBTYWx0ZWRfXx7cTBFbqhkP7
 RfunBuZhOz8YSeHtJv6OxsBsiwcarKfZHFMCfv7ip7fE8VabAsc7fiDi+KXSDh+sglnI5wnxXs/
 7ozVx5Cw4e63/Y4FRg5/743IT10HuDghySUSv4LewSQaQj9+jfefM0V/YhBQwPN9jMjr5wIo/Hs
 yDiYuYF9cY5HU0XYh9jntsOKO4al7U4qH6pzkUT01zhUP9nWONJJ1e38kcoo1OJD0Wx09CeAi6u
 TYfBQCu0+5AQAb8EOKP94ywL9Gr6oFs06vN4UA+A2IsRetPw+HTCPq8CCddQX8yzNvPBkeL7HX+
 b3Sg3PS+a1/9wMx59jfI6229fyXzHQOxDtlAvCFgiSYHgCgIdLdPRg3tBR39xZP/RSxVT6rRVxf
 LHDlFcJiVwUgCKEt7MtNsLRBxnqekMkKRkK8Fg+rWhuYiOBXXDGrca9d4zWyJfW/Gu1aRhs2k+D
 Syk3PY0v2Da8piZt5sQ==
X-Proofpoint-GUID: D4k0jpKDHz896GjaiUsovxhtbgrK6WXk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA3MCBTYWx0ZWRfXwvZPy+MKOLzP
 RFTwrrpRZVRMH2SwgbS9/E5FcyUbw4sIbYCgo9ffFQB6+II/5kaAZexqE7wDmjCdpvHV+FiwusK
 mcBeCftsk2yWmHU+NYwP0aehxEHIav8=
X-Proofpoint-ORIG-GUID: D4k0jpKDHz896GjaiUsovxhtbgrK6WXk
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1edb1a cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=hOVMkT-L9p9rTQopddcA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130070

On 12/13/26 08:57, Troels Vognbjerg wrote:
> On Fri, Dec 11, 2026 at 19:48:46 +0530, Manaf Meethalavalappu Pallikunhi wrote:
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
> Hi,
> I was trying out this patch set on Asus Zenbook A16 laptop (UX3607OA - Glymur) and the
> wlan power readings seems high to me.
> What is covered by the "wlan" power zone?
> Are the numbers I am seeing expected?

Yes I also noticed a high wlan power on the Zenbook A16. When unplugging 
the power supply, the power is reduced.

However on other Glymur based platforms, the wlan power is normal. So at 
the first glance, it does not seem related to the driver itself but with 
the platform.
