Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680942;
	b=OkUWgpDvY+NR3RI5c1i9Qv1yU1o7ZHucN9JXxdKDG6eIUZsW+3CTUmdY+YoJOBY3Q7sQ
	 RpXtW7D1yssxb6hX5HH7D8YvALThPxV0UVSmGeeMy3SVQBgyMJLipvgc0IraiX1hOl9kd
	 9oeJuKajhD3wcapltY139HXp40MR0Xd7swN/gmlKXWDBWwClcMLi+iAAsTNVrVfV37Blh
	 NBRjJqEEyssyEkCHQgQUL6K0BwPvr7ugZDOSi3WlecAoDC+5X9GULVMxOJZ+9vKVxwH4X
	 DGhAf6UW2efrythEOM2/Gg8QbCpmzqFbdWMrOYCw+r17wLD/0Qtq4SpyWXzrcVW3hIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680942;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3OGKRQlRozpmqjvYAGqhSCu1cFCLI/iMlevzoD7xxG4=;
	b=jgTpamzsanO0M6KjNTDkjrA9xByaSPNz3gGn1Tj8IeSu8wlK+0sb6iYok+20XUfXVfwG
	 gDO6Y7xDl66Fkvh0IO/RbLZPXLwu+d3ge6GbBVkUbpmf9x2OAFYeuhLopVdn6Bf86oxT5
	 hTVtAW62hrXXTItmEsqdn6Z32MfDjIV2t/Xbqwgh69GkQknle8YaG9EKxBPa1RnTaFgZE
	 CySScJpBv5De2SGGdXH+eyDxS+/kBdXlKYHhth7yVi/pthCrILz6140N+TNWArsZZDAtL
	 iUAKZ6alVJ0xmuvTCugyjeU6xi7eHW19cMMRnE0IGbPYSdBHg70US1uQAHDMSSseaIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QvY6194z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M6+ujlA4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C52606A32F
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 22:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C52606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QvY6194z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M6+ujlA4
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7L3Na72264071
	for <linux-pm@vger.kernel.org>; Mon, 7 Dec 2026 22:02:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3OGKRQlRozpmqjvYAGqhSCu1cFCLI/iMlevzoD7xxG4=; b=QvY6194zDOAG6vWC
	fWe4syZHrfVPKR0xQsV5COS2iH31gmMDIxkrbMparH2XjDxr/BkETRUZxpuO7+P/
	WnQuOHE+bRnzaVlOAsLJor9tg33cGu6wghMFmbcz3a3JQ/pveV3SLFhOVtSL25zs
	disfMuTjkMJhag6E7Ds/707fYLfYvnAJTM1U0edOZRb8nEudWOTCz8rbxWu4Nc6u
	rvpwomgfJul3s7wkINNx1onJ+N4zoDkF6UczUbB9C83p1AFCI6kGcgGwg9GHs9qs
	lUJZsj/UI+j2Q06Y9nXy00m+rG1e9mYOKnpFtJpKqu1eLBMQmEd8WK46iWdki29o
	qFoGlA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j38p0j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 22:02:20 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc48fbca26so712774137.3
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 14:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796680940; x=1797285740; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3OGKRQlRozpmqjvYAGqhSCu1cFCLI/iMlevzoD7xxG4=;
        b=M6+ujlA4TDKpmH+mfx3PGiUhVUaRrzHcdbsVdv4wnl2aMGZJzuiSr6YFWd7xoEdzyf
         KS1wfCLn+ojesA2VrEEW0fcuxrsUMSz8s87ygjhwXa4t/BvdZxL01TSL4exzybgBGJEB
         6ZVRxQxHsy9D7LXnQuzzmb/SwEBcnaBCkjOMDWAtkYbtWLYmuqB7EM2iEPGSbtzzaR9D
         J0xkawKkVr2SA4yaekaQwyo3eh9eUX8KRCNO0N4LqI1Yxd67thS8V9YBtQ+Tix8mqLZk
         iSDBm1veZa1btmvAaJn2cxPFphwP0tEykDC9xbiM4eSOKTV+RETaIb9yxQ/lqdXXux4N
         zKmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680940; x=1797285740;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3OGKRQlRozpmqjvYAGqhSCu1cFCLI/iMlevzoD7xxG4=;
        b=HRHlx5pBA65fierSioR9XIN0VH2WY/eHrk66Mh/+5tq93yc/36Q0tpwjvx+2wcQJyZ
         2aTlfFe4c64S6Nq8UNR/RZYXBYzWaRdf1qNQdSx0zv9U8OQ397j+gwnA5z0dzgzi+J3K
         rVPxd6/UBqmWuVN7iRDKnSgHOzmJWiNM60CfLYPO1xhgLJbvFCMXiyXqBWsQHOd0BcCH
         3PaW4NJwzBU1FhZxnayc56qQ2DpKnkOTht33uw5uuKNnCJ/KPKHFtcfvFTdve2K+Jzr/
         A9REyA7sMHaVe0mXD/6Xyi7wp4r0MWfnPc1LEF9RT6I/8ks/TPyqAjGsuPTWMRKi+frx
         YsJg==
X-Gm-Message-State: AB4q+uFEUii9/69isT0tdn60x1+u1RdIXMIZJnKVL6eMvTIMISWDG0oB
	kyY4d04Op3sgjcw7xq1AswVTWtoFtDrGU6bCEcZOvw/AxXRjs8g2JkpoivG6r56W45/PCFaFTHD
	MNiAY2ZGditZhLfiviscGZsgcrSKsVhKfUeWkEd5QT7lurK8IDJxvOZZx22+6QA==
X-Gm-Gg: AZFdTZchnYk46/7jXG14g3IIZ+Pu8kiQO3PEEbP0AZP2QtcdXMIfFvg5ZXxwD2TnUvQ
	iWBuU2TyO3LXw5s6RHcPQCMiwB3k+Y5P80X4ZsjFIqKDYizxaU93i/i7H2L691iVUCb1bpRRw+e
	J0IvmzlKUv2fo/n7kxQ0w8MB5+7DuiZW5w6MXYJpLrviCPgsZzaH7uIfHXG95eoQf1nM9rZqgM1
	SVTRNWs4tMszE5VvI0I/sDPn5sR/TIaT0SntJDSZxSwU/iemXKt/p/CBvEy2NM7l/16v65XuEI0
	LhT8fi7ttpslZt/7gA8oIvO64KJ+uMQFuL8BE6Cwo2ocY4A1qYMnLKSPZoYFqo6FHRAN9rZ0uoA
	hnqZ+ChxflQ7dAxhhmpI1wjJvZHgGpPSll8LSMraokVh42iwRpHLj7MqdcrmQi4Q7mLMhTGYl8Q
	of5UtJ7ntSFmyyyvyVcZ6TN5gnrccMiRYWAw==
X-Received: by 2002:a05:6102:4194:b0:7db:2009:e9c7 with SMTP id ada2fe7eead31-7db2009ef9emr3364446137.9.1796680939679;
        Mon, 07 Dec 2026 14:02:19 -0800 (PST)
X-Received: by 2002:a05:6102:4194:b0:7db:2009:e9c7 with SMTP id ada2fe7eead31-7db2009ef9emr3364414137.9.1796680939206;
        Mon, 07 Dec 2026 14:02:19 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:959e:9be1:6523:696a? ([2a05:6e02:1041:c10:959e:9be1:6523:696a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm27478600f8f.3.2026.12.07.14.02.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 14:02:18 -0800 (PST)
Message-ID: <bbd46f5a-35f6-4d53-8e62-7352639f68ad@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 23:02:17 +0100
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
Subject: Re: [PATCH v2 0/2] thermal: rockchip: Add RK3572 support
To: 1579567540@qq.com, "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
References: <20261203-add-board-ok3572-c-thermal-v2-0-2f1032e09890@qq.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261203-add-board-ok3572-c-thermal-v2-0-2f1032e09890@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfX3yM/7/mMmy8M
 6/72LwQUUhnJKChatoscnF05Uz4slkeZr+xQ+LLh/gQAtUJOpS5W+oKkLk1OHPaw/GUYWLUyqi+
 SlE2nX6yo17C2a3mirScXmdJ2qa8Yyx9LtJ06tY0TuMldMItg45h3JslR2Usa78Hmf0K+rKsmQr
 DrgHvSzXc/gzEdirF/Hpj08+Y/xuCj1P+GbAr1XVylj1kgEFmU3fOIGKsvNmpYpxRA8AzyBMQWU
 w74KYjix05G43A3JCeb0mvz2dMn43YwIZPrx1mX+z2v2lFOIVkLsHl4MJIaB0uT9DfdoO0CS2MU
 WSYvDp84eG89sZ7dFATkctazt1xmy+MB94S4A2HLNkjX7jVC9et+4lN8kT/pwRfL95HCeMnu7Ru
 gre/W2zU1HWwSvVdlvy57pusLuoIdsTs1BQHQRGyvwtQNJ+ilKwid8lmj4dU3+GUHV1bi+K1rVo
 dwf/7wJrWZ1Cf58Qn1g==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b172cec cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=7CQSdrXTAAAA:8 a=JfrnYn6hAAAA:8 a=dZbOZ2KzAAAA:8
 a=yN63g6Q-IRW1ODs2ZiMA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
 a=a-qgeE7W1pNrGK8U0ZQC:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-ORIG-GUID: gcTqYOm87outtosi76ya8mA9OAX8XXKw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3NyBTYWx0ZWRfXwRsOM20IVLkU
 YSYFxVLlqmXt2K0BLSH30xXcp9ICBT6WumaWMQ/AHs8h0vuXbQKuhw46h3xjSIJGkTlFwc2s2mu
 t8LlDUUgmF6g4C5Y/u1LcXXDyYLkOow=
X-Proofpoint-GUID: gcTqYOm87outtosi76ya8mA9OAX8XXKw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070077

On 12/3/26 08:10, Cunhao Lu via B4 Relay wrote:
> This is one of the subsystem submissions for RK3572 support.
> 
> This series documents the RK3572 TSADC compatible and enables temperature
> monitoring for its five sensor channels.
> 
> The RK3572 SoC has eight CPU cores: two Cortex-A73 cores and six
> Cortex-A53 cores. It also integrates an Arm Mali-G310V2 MC1 GPU.
> The OK3572-C board provides two Gigabit Ethernet ports, three USB3 Type-A
> ports, a Type-C dual-role port, eMMC, microSD, and UART.
> 
> Testing was performed with Debian 13 minimal and Linux 7.3 on the
> OK3572-C with the FET3572-C module.
> 
> Some files in this series are derived from the Forlinx OK3572-C BSP
> Alpha1. Thanks to Forlinx for their support.
> Thanks also to Rockchip's David Wu, Elaine Zhang, Finley Xiao, Frank
> Wang, William Wu, and Ye Zhang for providing the driver source files.
> 
> Raw dmesg: see the v1 cover letter.
> 
> To: "Rafael J. Wysocki" <rafael@kernel.org>
> To: Daniel Lezcano <daniel.lezcano@kernel.org>
> To: Zhang Rui <rui.zhang@intel.com>
> To: Lukasz Luba <lukasz.luba@arm.com>
> To: Rob Herring <robh@kernel.org>
> To: Krzysztof Kozlowski <krzk+dt@kernel.org>
> To: Conor Dooley <conor+dt@kernel.org>
> To: Heiko Stuebner <heiko@sntech.de>
> Cc: linux-pm@vger.kernel.org
> Cc: devicetree@vger.kernel.org
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-rockchip@lists.infradead.org
> 
> Signed-off-by: Cunhao Lu <1579567540@qq.com>
> ---
Applied, thanks !
