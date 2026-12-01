Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119702;
	b=5Hcn5uVIpVDoP75ohkH6xs9jmcpXDmip52uqjL6Rs0ymLfEdIilyUogiqdywWmpLNXU5
	 gEpwcVTXXoJMkmotoOd65+nkxRAxdY7xHkH9VjDweGib4jxifS4HI2XlirC4CSxs6+Iee
	 jjb9I6z8uUs9ShgU/aPiKymgSOy5Oi0s2scjaEB2V48NdebCp6HQnk/NJxAmsGqtEz/BG
	 n32+tbrdWCvyILOjVTdOT4bgeIsVwJOW9KH+REzl42PdHMI+7a4FnF6xeezYuXAN/TuWz
	 KC8MSk8xIC6zhdCq/am2GWtWwyRjgquprPY2zf4Jz7iKHPRFNvm4Pv3GZyQ0Tz9I/pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=;
	b=kCBx+Cswp0tmyb2Oq5JOb2+RoE19w/mekrdsVXhQ3PTk5O1th4p6Y4TzdxmYttCd3dKR
	 spm1W0VJXxoQzu1geuqdpZ0m4kTFgyrbIn4BbnkBrThcSEmI52m493LUGrhPK7Y0SQU3c
	 b57G4vlheyyGjh3vW/JctqzJIwGdgkgszVl5LoZxT/C1bMMYHBzwFytMUEQy5r1Ic12Ln
	 Cr8UK2AxAnQykUcRTp05ZKOfX4ZTKHYwM85Hff8SHNTmY8PqFu4yBVFSHikzu/B825zs+
	 L9ZNWs+43vSx7cRt7M+/sC/LW7vxNXByK1BRQF3oKJrAwhvO1/3U2TvfcXyblZx1gOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BVzVCguv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZfIyG2yV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C87CC606A329
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 10:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C87CC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BVzVCguv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZfIyG2yV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18LQCF3573211
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 10:08:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=; b=BVzVCguvFCURx19O
	yKDysWg4mF+/Ta54/doQHLNjbGcAm+qKLXAADFVYKisKciEalOfGfBPn5UMJr8Xp
	+02LC3xl9jDrQxwqVxdyOVEq+tyfWEjqTmcFuXNJh2GgvqhSjBpvCseMxLssWR9a
	X+GgkXwdFG9J+W9DtuOhJtZfJ1tbpcP0f0p/mE5k2bZMZiXcraF5oSlvXrw/fOph
	47lm6SPDAfbo47DALsF4KF7tjrufWZlNEslym8J1l3RZ8sdPNuFjuGVuLDiVa4iB
	OCQFThf0uOCApAnTyUvXmjYJW+ngWrG682WzcAER3cMtaK/14K2JR7/sB1Br0yx+
	G3NJCQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng0gek-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 10:08:20 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc081f3066so437787137.1
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 02:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119700; x=1796724500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=;
        b=ZfIyG2yVPDl4UkJuSqhhV3j/wsMSC4x/xnyxGIGCY6LjvKq+n1/+xifj5h+2jqBGwB
         Gt+xKivGd1Bgr3bcn3BWk3Hv3H+X/mAKnLS6EIRnjzTbvBVJk5nJJ46J+26FvMsqzvIK
         d/elwDNH5vgQgj9uciTx9NTVbrTz3apehmBJyvdYnDHnTJ/8Xs05ZHBUkUYDAO8q6N1V
         40b1t/rEvEV8gTgTShZJUC37M8UJGtM8G+CWG4RqmNwLHs4qOCtmqSLYPRiJlTDz/ndK
         n7Cix16czYFdwJEbNfCWBMbYsVQ9kt2X3jzOwsbU5ehVyRHdlZZTp/FmSuw2NywpPG9I
         Fbbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119700; x=1796724500;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=;
        b=w4Hp6VdJRiBhYz3ywTlrluf+SWfa3rTTVBDTa9deVQWnzpfuMJXcQrZdYCoqBVMdE9
         VvO0SSTY3e6iB3LLVpuF4eycAuRjyCE03ChocroVdIaKyOuOlgCaazAJ3fDbX0St7hbY
         Gw9iElhlw6su38BxA+p+2LsWW1+Ls155n0RhrBoeyS94V6KVXFE6qP5fBvR7OGnhQPuQ
         U6zvKW/iVrhoo75M+jVvbW7q8fLY9BLYQqirzlfLsLubNVVC0uwtNAnpuJPozzFz+04r
         Ui8ohEGdtSEPY1536l+abmGtE/JnchQ+gPbg4ku6UMRLpBIuEo4/aFvzRSiw4MaXQ5D6
         K8Mg==
X-Forwarded-Encrypted: i=1; AL+hErEGeehNA2te0AdK6X5DEb2g9uDq1i14j3OwDb7Eoba0mptb4x1kfpbzkXmXI6EzD5M/kIL+MLwRog==@vger.kernel.org
X-Gm-Message-State: APuU4Z/AflnH3RoNkU7yQBxFyGDS1Lz7WGuYHF0adIQ13UjI3kP1O2mf
	PbrBk28XszhGipP7XEG7qd6TiLSE1Brwdceg44gaL4gb44SH+j+bzJ2slIlJZfBjWu2XZX7HYGC
	FmxEixb2BvZJHnUwS1JSbSyeUwz/gffUu3F4D3eopHOKfxNOs2ED7KuKd0/HsCg==
X-Gm-Gg: AZFdTZeq7P/bemI3WnTbyp2qJlb+x6FkEFepHcEfq8fkDIiA9PcO86bkG5ykE11XpG3
	UMqdAsINgk9uGAkTGNt6AxfSvFJcmwepR2HXJ3FSV18FshpO6m09eo/lWgiF4pGZQMTV7+UjH3M
	2Iv/J4LaRIsAyQeFm0CrGprv6GUiJ++FYthYtkPTyoLygDF6lcHc+JQJWuaGykbaoepgGFh/uHL
	TfBTiRLZibcOjwayI6OZ8Vwurz5YRnxz2BmSi9krnrLIoxqRzOoWcgrZfBxMVSCUxN6iCQo70YE
	OVbojkiavvVhlqxfjCnvRhXplBI8WLQe68qOnAswrKkxiSHFesV1bvawca0h5yhrCxlHnEJVDd8
	L+lv/P6b45GJOxPbYXU4ag3Z8QZZlmakFqUpCmdvG+Zhfh1UkFgf0rXXl/XhA1mZ4KpxfRA==
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr28049071e0c.1.1796119699897;
        Tue, 01 Dec 2026 02:08:19 -0800 (PST)
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr28049063e0c.1.1796119699484;
        Tue, 01 Dec 2026 02:08:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc42bbsm1218929066b.61.2026.12.01.02.08.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:08:18 -0800 (PST)
Message-ID: <9cec8dc0-72eb-42c8-8d03-6231b44f2883@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:08:15 +0100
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
Subject: Re: [PATCH v3 5/5] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 battery temperature node
To: Luca Weiss <luca.weiss@fairphone.com>,
        Jonathan Cameron
 <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Laxman Dewangan <ldewangan@nvidia.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Hans de Goede <hansg@kernel.org>, Jens Reidel <adrian@mainlining.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Val Packett <val@packett.cool>,
        Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-iio@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261113-bat-temp-adc-v3-0-743979a8fd90@fairphone.com>
 <20261113-bat-temp-adc-v3-5-743979a8fd90@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-bat-temp-adc-v3-5-743979a8fd90@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: KWTE64ddt77fB6FPchgT5C7ryX0qkp7W
X-Proofpoint-GUID: KWTE64ddt77fB6FPchgT5C7ryX0qkp7W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX57vycFWFfEQ3
 B0by4CSJu3VHERgIfxbZIpvXlQrrIPCnD9wIfMfdZK8PwSRGLWwM8EdQxTnPWIXZcoN4W2TsbB4
 QB1chpiVbZq65mtdzkfj8P7Ket50Cl9AP6QiAP4n5lY4dMO6gghzIYAZYsZecokjGQcHV0TmyfD
 /okp1m+Xc/yC89o5fFZ7nhwC76kk3ugWEhLzqaZKc8LxupBDE5dIEaxxycI3KmYUBbmGe3ZABPc
 aWgM8wNoiLfPu58egbDkEnCcUufYAnN8RZafBrJuR8b4zSwB20ySMaeQ/KWEJbqhRnPnxEFrKwe
 rEWVQMNGdEbogXeQ3d1AwrPKqr3wH6QhilSpqDt6swPbmyIGBX6xjpp/+MVsafcbuwguAUODNN7
 +iuGJiwOuctkWJhcDFPuOBb6FcHcRNmM6ePxQxBQbQYi0TxxVdmcsydzRHbmXV0RJYVFbd+el1I
 KPhkUWeA8mOfEe7zpDA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfXzS6HE3fqFU/F
 2lywv2gh65ephwrgLhVLBuoIWCWAUZ50KnxdnOr6F54TdWXCL41XWXsjhGjzf1q8wpEY6OBhzRJ
 AjFC0ss6qeJLH5hOaXY2xG+N4GeOAr0=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0e9c95 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=lHOzC1Qmorwl0DmwTLYA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010040

On 11/13/26 4:56 PM, Luca Weiss wrote:
> Add a generic-adc-thermal node to convert the voltage read by the
> battery temperature ADC into degree Celsius using the provided lookup
> table.
> 
> This will later be used as input for the fuel gauge node (QGauge on the
> PM7250B).
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
