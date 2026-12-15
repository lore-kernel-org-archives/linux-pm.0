Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345744;
	b=pOHFF8b/oRxCovyZlN+ybDSuIwxIN0wSu64KOLy61ihn+e7C9OlJk7BBHUYs/wcZfw0o
	 6caFh+R0FTIv2jdC1qnyBfc1tzhMM7vY3bpQcSFnsUgw/a8rZz82WSQwPREZWmEpltUoL
	 heKhdq1Vv10TpguYEj1QYFI3EBiSs7kaKu6v6sRkb5BsepDZwSBhTIIEYKMdQ13Beb5Uq
	 dGofVzOFFsZm5C23UXep46h5kY1Eto1MZxuHF2En1ebyaPBU8yJej/21PHFkIkTEnXo8F
	 Yh5ISNRaAfwbGSLjpaQFT8HXdeiXyOjhHrgNBLWJTMSKeC4nPclqUK9FU9Z2m6GrjHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gfdcRrknGMHLYJecgY7tI7rf8vQddTW3OeRQtGLddlg=;
	b=u8/grdRadw78FY9ilZOBg0fQtCsSJNWAEc7saOEE9i29bNTSs50X8EoKaW9lc6XVNFg1
	 /E2ZI8L/YSvQuzCcLlicKRXwcnIApsiSlf2+yLeUKpMu8tCfgAfoxYPUtuhtOOHQ3cac9
	 T8lF5R1Ye4eHfB4OrhjXuCYd3b7dawdfC8P1T41u0HIxhiiiBEeN0G2GHpG9Yyc1Pc1TV
	 5ABHAH/j94Mz67dbdKIe0s56OO9gVeZKk4KqcV8He4SZ9hSzpJrFbHf8IY2lOsNAcSEVu
	 rtq0JXrB/yfVpFmKY0PV6ILD+6yD2SZkAvoLyJOFj8s+T/akxDINdwLTeAVpNx1CalQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7+H6g2Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jtlYPrUF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3A0606A326
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E3A0606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7+H6g2Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jtlYPrUF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1T6w065257
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:42:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gfdcRrknGMHLYJecgY7tI7rf8vQddTW3OeRQtGLddlg=; b=B7+H6g2YHiMfwNSn
	JK8j4T++Ms8UtKUq/WyVGdslGejB+P1rCXEF5NSd9xbKPZtgZmSmxpPGEUYH51yG
	H3GeEKwA2HJL+JCLrJY59zmsCmRp3k4DVKraNmUC7WhCglP6f26VEjchw6kruBvJ
	E52yhp4QYtvM3tlMZocDhdxUowT/dJ8U0cm24DvAsnZo1fOqiE5eIFQStgeS4UwZ
	0rcNX229IMf50mdGNxdOTYbN9gLo/9Kf8UpYcP67j0Pe+sQ9IQ3EPOGYx6K6paeA
	pPmf+fsKFcgAzLxg6NUd+R+kZ8Bm6Wulru/F0Vx3DTZgoQFvTYCPm8z4Dp+p+pm7
	lPuHAQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52sqa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:42:22 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2dffa1186so56534137.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 06:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345742; x=1797950542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gfdcRrknGMHLYJecgY7tI7rf8vQddTW3OeRQtGLddlg=;
        b=jtlYPrUFKR0h6WFktcgMkGc/sW/xl0WlQLmGz7dVNLx2ihqXDtgxNnG8LEaq+8TFqH
         y8YZjEXCoTjzeyNggDMougukT51438h0Jb5qIyh3bzpOKaAqyfwIE5osR9ZOs7LX9Orh
         S5PV7S+A40gIC2k3aAppB2VIGZCN12rOy+LChz6RWNUuG2VMlVnjkn28iQAOCGZzt734
         7SRMygHBBtp4n/wpKCA5NA9F3Dg4yFEZiuk1Ch39R6YX9j9e3VMuo8GvI77rv+pWPUAk
         JJDhgDtpJLJwO4QZJHpCH8ueAJ2bgAfcidGalR6xyACdKbkty8w0MNtG7LraIGUkUDZz
         Wtrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345742; x=1797950542;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gfdcRrknGMHLYJecgY7tI7rf8vQddTW3OeRQtGLddlg=;
        b=07POtye9z4dFipxgkKxJEaFDGA70GMqh4vNUBBRcNHL/XYh4sv9t0FYE4pim9+xg3i
         zT5lK1/tMJZuL7d/5zPLMgvhhplJREOgDgDKzPS/1rZUcShKSpOFN282oBMAADslPeks
         yTk1XvIhQXl184VImMst0Cp029Pt1SznHKD4xEXxLmlJegxztqF9ZCalmYPLpa410Ll5
         a6wnfEaCt6zKdQ0C5ZirHBodF+SGvWeTOF5ShLNwNmXUj14D1KtSUR52+rTUEe55z9mj
         oS4IvvHxrjXwPTqn8j1CW5AtpWoXvZi3aK3/JpEBbwDL+sF9EZvWXD0wlujNJCfg2WIa
         1yFw==
X-Forwarded-Encrypted: i=1; AL+hErG6BXlvi2WweOXbDlHDnyYRWZOWd15mcsHvtlP7rYF03LOH3bOYxz2NLh07j3ealKSGrsU6xl7YZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG1HCuUcRbDM+nGfiYVOvzn7W6Z26+7KC1IrLL0s39zXbw49pKT
	PSk+bQ6kU4VRcLs5O9sf5iH9T6ngl5MSlmSzzp0Bdf+TfIONXQTsczKi+7KO4tkdzw+Cg8uan7D
	ufLYptquo675yY9YIaAzav9kC8ipN+wkfdXHEoBBvvGTB17cyeH8mZDH/VB5mig==
X-Gm-Gg: AZFdTZdol4EfvR3V2HLv0T/tAH+CSYrRLYSj7y0zUKMW78mMHmb2iJ1U+Ef9gmP38qV
	mBAkq3T34x+gsZCFXAZsPBUlKi0ZjK3wf5g2CZWLbchU0JYFJdF2VVBe0Dghfii77eyR/HLe8w8
	WGRsDoJuQfHp85mtLt3mKvm5DGpJsFUQfe/qe6hL9tYLZbADFBVMejQYappjHGLxM0w5GGEBaLS
	EodWy87QRtC5vm7Or7KdtbC1YUQHgLOdnV2Swdlq9RMuc4CeMOGaY1o2rijZJBjCqsod2QVrjtK
	EXHtdgnip+L4OS1p1YjunG7OAt3xl5EsAgr0i7q/fAa70SzZzhFaGhZGp4G7A+6PbSMm7r/9tay
	X+73jJqMemBOxXZKPgvnE54fGpwWdbx1fwo0/Y0TeA2uOloaVJX564eBuMxdOhNj9qbUd0wHYEi
	qJh81xxOJlxa3aKkp/JAvS4hMh7N+NqLd/vIo=
X-Received: by 2002:a05:6102:390a:b0:7be:37d8:1567 with SMTP id ada2fe7eead31-7db8e1889f3mr4462504137.10.1797345742197;
        Tue, 15 Dec 2026 06:42:22 -0800 (PST)
X-Received: by 2002:a05:6102:390a:b0:7be:37d8:1567 with SMTP id ada2fe7eead31-7db8e1889f3mr4462484137.10.1797345741674;
        Tue, 15 Dec 2026 06:42:21 -0800 (PST)
Received: from [192.168.10.120] (146725694.box.freepro.com. [130.180.211.218])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e8f59f5sm3897593f8f.29.2026.12.15.06.42.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 06:42:21 -0800 (PST)
Message-ID: <152f0fb3-817a-4498-aff2-3a5594117d9e@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:42:20 +0100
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
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2151ce cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=uw/3876vWhRnNVL35W6mqQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=PRzqslDV_4ahnDttGUIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfXx5DYP81O2lDj
 eC93Z8LUdyQiEjSNWsNvieAcu0d0hnJ96pzSUHQMM16hm8dG8EviqFjZHbRr9ODsRIMqMnepZnu
 IRpm9d5OqMzETsRtskkEZFpf8BbL5sbxONceDEafsRXsin/eh2rxWzHgI2x0unxhmH3f7hjjb2Y
 qaXlN7h4jLj3OfYUyLPeYiez8V6RPIMKgP38IqW5PFMq8t6+EF7LjEpxcHBpatJIPUjHTaY3utR
 lsWKeZ6lCL5N7IO5ofjDMKJ1MmSyIvm6uDeh5CvJJ9rHxtkrQh9v0W2AbtX7HgmgNasmjejI2Jw
 KEOY+BA+NJYm8cCuGMUMmd8wghAaqchPBZ51CdJjUg3h+QzX+5KAybFjTgWT85iOxFPDK25kKgN
 nRZX0ikdFGkuXuqK2KGwAP2vh8JULxymvd50Mu38fi4p8ZfHSp1kKMyIqoWDsRKzidwTuIn/hEq
 bEVfK23z/BxEU378IMw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX29uocn3bQWbv
 sjzPWJrCQRJCPF5S0o4Hno18GljYHJHBMprvvajP3bXYlBpdkJtYrHkSxi+WtxJHz18wv/yB/rX
 KWzNQRZ4QTFlo+dEKALizrSc23l+NUk=
X-Proofpoint-ORIG-GUID: RL9jWIk-XI0BEzG4DnnAI9cnRQitvh-2
X-Proofpoint-GUID: RL9jWIk-XI0BEzG4DnnAI9cnRQitvh-2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150058



Le 11/12/2026 à 15:18, Manaf Meethalavalappu Pallikunhi a écrit :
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
Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
