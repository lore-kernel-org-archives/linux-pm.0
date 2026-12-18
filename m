Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605187;
	b=zAhjQPfWwzNPDFp2RxCvB4U7jbpONy4vkdvXkqhrJL8JqAD63LP94AdYrM5FwB4Ap9In
	 vn+fYD9mxOjDHFHYFkTBWsLntctMMU74tNLeQrlCt6W4Ry2uAHagLYus9p5mTwSJutwbM
	 DelY7ZS2XgmX4MoQ5MXfrO9epeKnE6/7NIgJL6p92r9hM8lB+XYIsoeAo5goLnN3lzNlq
	 Y8pYt9RdtMHBjwpej+Ueu4WWaRehlV0RprEioXWAd+mD0yV/uNutO/DKDoQnUdB+dJInF
	 aGOMPtYKGQynnanCyOh/FVeqDcLyqk6gJY6QUuejFIMaTuTErbOkvIKv4mfUcaB5F0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605187;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=;
	b=Q3h/2pAB+qCKVpG9jQkURJIppq+y+3QANxKBg0+YsfuZFuxMA5xQBgNa/QrGcgXRmvmH
	 k+7xy890RtkvliRWfU5JD2BcLm4CbzNfbTpQxWVei30Aa9QwG+7MMJxYuYhD3Am/i5Jed
	 HeJ72hr3ktR2uSs4VJq50Hl01LTAlrMDg3eg9eDQVOLrVtD0G2bSjrXghveBfrkn7Pyqr
	 74xRPK/F/bZgD+OvQ6Yx95x/Bc7bRiqxzXP5EdlpdMeGJT50PbDADrAGUCvI114VXLwfK
	 EM9Kmv2VsGHjvhwcnnIcHa47a+aXTk59ch3lXRj/H9EQoYOc3wgU0zRy7S1Z2KVrc6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HVkxQEXM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gMe0+ylv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEAAC606A32E
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEAAC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HVkxQEXM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gMe0+ylv
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEbvXa873658
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:46:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=; b=HVkxQEXMJMadIM0W
	N5PUsnwZETiElkqcxU04yzAlvPH1n8qiZw29N2A3wPm70rseGWsq08g4qjMUxAM8
	CZ/ipgzBwAlDn9h0xdpZAQ3hrq1hOHZGJ6SHPhtz6tJ9nPOQYpPiTQC0KbSF0JgV
	dDAAz4FgkD8YE3r1erbYKqi3w4hhSBR/fBop42OBJL4H/CVQDx99m7I89/xtu3v+
	Em02PQj7mHBBIdbXlBmpt0BVkwPenQD8raFo/dDVA1bUcGTBkDi5oeOlAo1v+QTC
	lApPsl8CkIU4DbSxy5UcEu2S67QIHJkbXfIHSdBtbJ5ruqihHVeHbKO6t1XmYR4h
	D/D8mQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpaen6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:46:26 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-73a1cf1638fso50165137.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 06:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797605185; x=1798209985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=;
        b=gMe0+ylvxI2U6gN03MmS4WAkStfLbzC3pk/RxETQ6UvAB5Z0kmSJi82y0mmdlylBku
         gy+70348lRJRr8wvan3PqpSqJPuxj/XAPJdZn7HJ044XuOid+woukP7hjq5/d1qnzZOD
         lynoBmzeyCesCBM8GEx1EGlVGOE0VlXaMhmAeRjb/mOD+TlZcSP9591PJbwqevjCkeKc
         sDCamIFASxglYYGyB1iIzyR6soaTeyxMs5OQ5t1XIKDrM3jpPVyjp/8r4muciPo8u9k6
         09Y5NW/yIQ8yYA3/HoSlgT054CKJuptvYcwOldin7i4B9cJhW5rgfrMZFKJAvSQGf3C3
         jMrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605185; x=1798209985;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=;
        b=ShEhnArXHzuJcpcT/hrKyQar2WfwRj3oru1Lh2ifezN4Br+fsG2eF7pczLABX9pBJu
         XhZAJlRdKyZpnZKF0v204A2QID64V5xppkraTmFxbUNB/jCaE4iUg8FlPR+2uXWsYOJk
         GHmBc+cEGXFrvuMjo7ZcmKFTGzUQEK7rPhxybu9HniePs96QmJ4CDnpppk5eyhSY3zfb
         7H5a0xQ/zDJPJ1fGPacBJKf7pWPK4/mo5m8g2oGAnLFTFwJgNwlBxMJ+Ey/FwPG9iuXm
         V9A4j+m6dNeA58d4tfDyYt3RRk7ngpLUcyCFVB8L3kYQnqltP4tp2764M0cTH9VUjjhu
         +kVw==
X-Forwarded-Encrypted: i=1; AL+hErHNZP6uKm7fm3VvrY/YANq8dkb3NygSjoOUrbgPMV9vR9pF6jLDpTyfGua8uu64A0GHlv4p/XZgjA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEApIkCFUbB209PnvVe4+QCGiBC/PwjaJZneWKSC7ZKalu450k1
	KeUWfCHzF9oEMrXqHPHbdzRWzomB8w5KvgMKMFoIvM+/XrXpxIjNcnVoCNg5oLgxyVVrtUwe9MY
	x/UNXOgbPPfvQZQoN0vc+HvxE2tF/FwjaF0MPDMEETM2AgINIQpHLzGQ2kx4Veg==
X-Gm-Gg: AZFdTZfIoewlb334B6+ABhrWN7DYgwVtxSsDkDLoXwilgmZDEoafSiRSn3ADh39q6zs
	BmpaC9TVvLYuu6YKkZ5rBBKLo/kcZrfhIv8YDvPxTv8VqDQkV7kS/EHcXND0sFCy/7zhLX0lyUD
	NqO/TyL+2HULycv98ni2EAZElM1iTNnbxib3gwsDoh7tbmt571Cft7LsN1Y3qcEFNtWZpN5arny
	9wg1ssQVdZUSwd4dv5jPqgbz6a7BdZTSmKF5jrJ2QhK1q9XGsky/mXeKuu62LxlhlLuD4w/wu32
	oMg91HZdKPwbdqR8JuuVxOLuBsRPZb/e/ZAq39+vIhlRg41NU7yJWMh0/2sAi8vVMvMTVFGtrpT
	Jyxqi4IlMrHZICwMStjxs6NyHOd/4N15nh8KmyR3SxmCpNZg8HdjzYW3QiNnFsWXldTy0uDV4Wo
	UjDvKqqA==
X-Received: by 2002:a05:6123:420f:10b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1bf8f6b7dmr2978824e0c.0.1797605185024;
        Fri, 18 Dec 2026 06:46:25 -0800 (PST)
X-Received: by 2002:a05:6123:420f:10b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1bf8f6b7dmr2978772e0c.0.1797605184513;
        Fri, 18 Dec 2026 06:46:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae302sm271541466b.6.2026.12.18.06.46.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:46:23 -0800 (PST)
Message-ID: <060c55de-344f-4adf-b58a-67004f57e4fe@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:46:18 +0100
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
Subject: Re: [PATCH v5 3/3] arm64: dts: qcom: lemans: Add PSCRR NVMEM recorder
 node
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Wim Van Sebroeck <wim@linux-watchdog.org>,
        Guenter Roeck
 <linux@roeck-us.net>,
        Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-watchdog@vger.kernel.org, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        =?UTF-8?Q?S=C3=B8ren_Andersen?= <san@skov.dk>,
        Guenter Roeck <groeck@chromium.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        Ahmad Fatoum <a.fatoum@pengutronix.de>,
        Andrew Morton <akpm@linux-foundation.org>,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261214-pscrr-provider-v5-0-cbb8a18272e5@oss.qualcomm.com>
 <20261214-pscrr-provider-v5-3-cbb8a18272e5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-pscrr-provider-v5-3-cbb8a18272e5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1OCBTYWx0ZWRfX60IBjxwdLyjO
 HzkELBqBf/vDjPidD2d9nJxZ4VKYe1LkMYJXALWxQXjIq1jPzYTZmZylMTX6antZqHPmdPN5Hsw
 2WxhLb4yHZ7UtCIH+HjAl/DpTqYiu+U=
X-Proofpoint-GUID: ZvXdBB06gDOCTlZ4Y7eylA2n523g4Eys
X-Proofpoint-ORIG-GUID: ZvXdBB06gDOCTlZ4Y7eylA2n523g4Eys
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b254742 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Edih3973kiYwO-0ptdgA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1OCBTYWx0ZWRfX+8eS21y4vMTC
 1I08eWUxZsue74yptHlDUgK9cYGNhR7uu7QkBrRiY9I5b0uroOAMIqe1fXc3bRsyrKl60pqdohO
 Xs0gqjpAfnQ0GBg7tN5JsJEC6VHF75m/zczjurkcdATZkc0SUPI06YfIMrcKdKWmGR6Dqo+Ele4
 IvfuRbq3uCDgeuGCcD7s3/Gwi7+oNeokilRpt18bpYvJ10vhwIgubUc8/qYG4ghpKafF4uqzfWV
 cU8wtIzQTcpBtM123W90exnBJRD6MNAfrFZdaW7/7s5mBFxPT7CwXSRH0FEnpSRA2S+BG7GBWIz
 Di6b7eNVOMlxcncUQeHKnBWHWs9v/9JJG0pyGEaRge+yrUZ0zx4kOgqKLyeWLAL90VfIz4GrYd+
 jeUktwp/q+3FZ1175ZisIqempZoWCYpGz19FF1IPtVy07611BGS6LTMQZivJnz69lAuerCVnLi8
 K3vnkVXheda6v5A7Hgg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180058

On 12/14/26 10:21 AM, Faruque Ansari wrote:
> The PSCRR NVMEM recorder needs a persistent storage cell to save the
> power state change reason before shutdown or reset. Without a described
> NVMEM cell, the recorder has no platform storage where it can preserve
> that reason for the next boot.
> 
> Add a pscrr-nvmem layout under the PMIC SDAM and describe a one-byte
> cell at offset 0x49. The recorder uses the lower six bits of this cell
> to persist the power state change reason across resets.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
