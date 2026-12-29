Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570638;
	b=mtKcABfionXza9OTNWt+isnTB9womSKqqw33gOu/T6gSTm+AUhROewxWiheP574kZZuy
	 l0xTXEHIXmzsL3x65ZC7lasX4OcHg1JiNWshLrMqZgl7yD3BP0vp/CXgi1X3HZ/gT2FGk
	 sl7YQU2lFZU2JYzi3yT0f4KEW4Q5VLoOQ5D/1COKlpYAJ+r2nSEio+Yp6EVf7efifFpXK
	 tD29IgclAzMKa36qH4w7nRCPrf2A8JoUxoLJO0uxmKlODeYksL+9F9jIXuhr9tSzYtd7/
	 YvdcCT+zwHgoskQvLYvcDnl4k6PinRU3EKnTqdCb7aXWto5ysECinN6PK31ShTuQnjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=b/Nvec9UoqTqH1h/m2z5UtraSVWNU3accubroG8GYWs=;
	b=FwLjqvmEcCJXtFXipYjBHd9twQcOEShcmHUQreXoR1WIozFTfmInK/ILttbX7Ng18I0F
	 2MKfiqfMqqdbMBT+7VdBz5gmo5ejMiJEqRppTIdB/peqsToRaLxyWc7u5VCJb3qZk3bai
	 HcRrGS1W2Jk4d59yHnF/vvEdM+p1d2u4BPKdGLZvhh0H8qqjOScjCR7oejZnLUiVxzlwE
	 xtdVKMruaC53nqnCV6zquoYjuXD3IDDtRzKv0ubUt3idQWq4oSo12XQ8I9VeZ8H5k3B4W
	 yGS4CAfiCkf73aso+iPJOuFCMbzd0a/OW1Dyw/mv7r5Raif9fFHyMDn3jiuXuYGWbXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ELgntrM6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ia/NNWUk";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A41606A335
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 18:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A41606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ELgntrM6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ia/NNWUk
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBMIN659620
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 18:57:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=b/Nvec9UoqTqH1h/m2z5Utra
	SVWNU3accubroG8GYWs=; b=ELgntrM6eXeo39XUTEvGf8GLVw19E8uR8ZNHF5lV
	ytRfE4CSTyU3ANGkU9r1YWlGTCZIp0OmchSU6rdnDynxRgj7egFfOUHR4RoqGoOt
	BIRZuxXSGStftvFJU1z2fLaEHql9MuvmFJrZmhLdBAej6TvYrhY/MyUciHC3EvYt
	C7yZbScl3TCL9KIE0LzxrUiWa5V1y+GmufMK78HM0b2w6mFtTEMvHT82TVVv5QkZ
	TbWGn5nKt1E/if7V49F1DO+MkxE4qjPONvB7l6PT3zJT7HG4YugnsoZKve8z5ewh
	NQw30iYkOL5B1aU3h4fXKDj04abUPUDpye6FGZhA4YZDLw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jve9x8v6c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 18:57:15 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95275a70b81so1205478285a.0
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 10:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798570635; x=1799175435; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b/Nvec9UoqTqH1h/m2z5UtraSVWNU3accubroG8GYWs=;
        b=Ia/NNWUkdvUIUeMcpNN+i96ijMQT3yiGgixH14Bm4mnLChp7dB0f83FMH5AGl1pdVw
         ronsjZUpFjp5wr4KAg2vpu0VsWZlGxzDz6rGNsse53mzrC9Tpvms1EqJbASbddjuQ4pU
         Wb4QimeF8McBxVkSAoLP9UwSREkwn6xLJ31XrfXSteGvQgRJqPZZHUCEs/hb8E1aH6lN
         gkEcsDPPjIapvzK8+CLyLjshP+7tBbtH0nC+JnHOGyyk5K+zSS0jpqvRwAc2kUjpa052
         inb3gpnLUlGax7UqKjkGWsK7fTQhNfC9sKEqVeRMOX6jvCO5eXX71Fy5/vpBogYkscl1
         ETig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570635; x=1799175435;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/Nvec9UoqTqH1h/m2z5UtraSVWNU3accubroG8GYWs=;
        b=S+NIEkHQ0Chy9sjryqsOguTf5PurxqJsPUWZ3IPVouj0gOTrexFIzu0J0wXTvRrLSw
         V8eskGRNn2zi4aqtIgwBKIP7Fp5WhRN+LN+lT0+DlwqHhgqir0Rnj+NpSVr3QktZEYWC
         Tfs4coSyxALc5Gyns7qUet+bIX9JO2e2idy0HOsZvfYMJTX38e6Y4fb7B0kBvtMOd55d
         yc+eqInoettWbfDR+Yg4pVqX1/QT67JqoJVx1VdJs6J4alSnRGUXEemyfjI7cxV9XuPc
         gGDovN95ye1/lmOieE22fJ02FemRFVCxZ06iyGd8BQ7ihY5YJkbmb9HIvUcSVOmpZqPR
         nQMg==
X-Forwarded-Encrypted: i=1; AL+hErF81ldVfwzI1RDxXV1gWqmmn/L2wTq+CnsPhYba9X3o8qOzRDuacHAyj+gM45YzKuZpIgLbZWUY+A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGNhI1M5RgxcKIrMsliPZk3eALmEiGxbIGv0PNH72Eg6xXv/ky5
	IjXuSfiDmQQi50TzMFVG0r17qOqW5u0RBsXA9wdKinT7OekXKHRwReJbxNXx22iI1TIaZNNDZQP
	G0I3ahhhvrfkHevBMnCCfiNOY8xefs0kfjkfsiVXTmmAW/GRb8xZu1SEkMWHJJA==
X-Gm-Gg: AZFdTZfyugaNbPyLT57Non2N7X7M74J4OE0AKl//kCrRJvbOF0ICuQFjgZyjTFLLAIz
	2DqZ6jGayIACr74T9WTlZhqu3SgptsXVjDrvyU+Qefj3vj7LT8u1Cj2juTYVgetSeeZcDTiDnFw
	KEZyN18iNxocm+wbFyRt34wUfD7dkmOFfgmwaKtDpcJUM7Pm1WkLtVZYYGMXwCeMOyV9TlK1gE4
	ugt8mq0JkiC7R8KTvbce1Rwzl8Mw4AUPQ055rxyAefbto53zB1MkBnQqoWNcc7T0i9W5Ofl0W03
	c49ERb7NzCV7RPeHjL7H30UOr4P8XxRT5Bc0dpiLf+wkvSpXqyFI8syxuAQUWwun1qIJ5a8qxaV
	ICn4NkUZWGRHqs8yMbQst54YR9zcwt2aDfWvpsn7PkYZtu2ndT0strCJwzJAoNvotVW/7tMPg4v
	GWgPK1bDBmhWGwwz0mL8x1eh3Gul28HAdbJMjEcm2Xa2rqzZBmAFFO4A0K0hNHtk8OBc5c7QqX
X-Received: by 2002:a05:620a:44c5:b0:94a:7620:2b7d with SMTP id af79cd13be357-955a29245d4mr3834584785a.33.1798570635341;
        Tue, 29 Dec 2026 10:57:15 -0800 (PST)
X-Received: by 2002:a05:620a:44c5:b0:94a:7620:2b7d with SMTP id af79cd13be357-955a29245d4mr3834581385a.33.1798570634908;
        Tue, 29 Dec 2026 10:57:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c49db3ec7bsm43876571fa.31.2026.12.29.10.57.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:57:12 -0800 (PST)
Date: Tue, 29 Dec 2026 20:57:09 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: arapaille@atlr-engineering.com
Cc: Georgi Djakov <djakov@kernel.org>, Brian Masney <bmasney@redhat.com>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org
Subject: Re: [PATCH] interconnect: qcom: msm8974: Don't send RPM votes that
 are refused
Message-ID: <xnm4gcmd4lzutslfpabkf34ah2owzbs722r4fponjmzutsnj6n@lz5xkhvtsicn>
References: <20261229-msm8974-icc-ap-owned-v1-1-d28ed9935973@atlr-engineering.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229-msm8974-icc-ap-owned-v1-1-d28ed9935973@atlr-engineering.com>
X-Proofpoint-GUID: FrxV5cpGa0Jgh9Lwz-r6YgopSzWlPBQm
X-Proofpoint-ORIG-GUID: FrxV5cpGa0Jgh9Lwz-r6YgopSzWlPBQm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfXwVpnJCQa7wkM
 UQcL7V4Vq5A/DUq1lMGGHRP8/zUBgEWH3SvXz1k1j0NsmxB6dbps/ajg6O+duuhDPI0vB8H/FDl
 TOF8S4im2s2eh8ZyV5mEHYz1iKrCTOScLhKgXTSXmobqlv6GvHpy1JPg8fk6fubH4wcxIdrH1q7
 bnoIUnga64W8k8J2fHN54Bs/PCDd/MkOV7ApwLBbER0gIDXoDNaeQu9Gz66bpooJ2X2iY3vyVkJ
 rx69ZUlVtZfN2aBihwtrkUUs62hwLhXCslQUHJvrQWRtSdjvK1TgkXgBvZb0tRHNC0HE4uDPgZQ
 euJ6BQIMpN2RkB6IfFSzAJDSDvHHQNXt1zLOlrtBj9H9Hg1TRnQjU49umE5a3139hh0H8b6Sv18
 nZjSfgQi/XxkJ30NDfn/AOpGo9Y82v+B8ZPjjiGTatAtlz1pkr1q61+owTJsnZ1f4EviqtG9mIV
 62UsXhTTQ6+frk9QLJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfX2fkPocQ28NGV
 CkmgyzPMgYS06b8ZJtpSepf8HBksIvqsuur3agGwThwcp7oJptnfv33meiSIUSHIq70chmPYdOn
 i1fm0Q1764lY2Dwtbw/k5u6Y6AGdtEo=
X-Authority-Analysis: v=2.4 cv=KYxHIgYD c=1 sm=1 tr=0 ts=6b34028c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=Knk3v0qlAAAA:8
 a=EUspDBNiAAAA:8 a=hSarwZp9rJfgMnnStmwA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290075

On Tue, Dec 29, 2026 at 11:54:53AM +0100, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> The RPM of the Fairphone 2 refuses the bandwidth votes of some nodes.
> Each one logs an error, 20 lines with the GPU enabled:
> 
>   qcom_icc_rpm_smd_send mas 6 error -6
> 
> Most of them are programmed by the CPU downstream. Mark them as AP owned,
> so no vote is sent. The others are on the OCMEM path, drop their refused
> IDs.
> 
> QoS is still not programmed.
> 
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

I'll send QoS later on.

-- 
With best wishes
Dmitry
