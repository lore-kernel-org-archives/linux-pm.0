Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045552;
	b=1ioEw59673f0RPeJ2qcJuH04y0hp/sAEX7HW/4ZYOoFm3Ap/uo+pysCn17Zrw0uIW2L0
	 9iRaNJ/1FBsNhUf5471UWxRTpBCW6TLMp8EcLV0qCGwZKPKY4PYAkKVmXf40VrUGqQzog
	 zTRkv0s/Z3lnau7O+/SQ+i5yGVQ2ju/MVPRLygEROVPJZn+crKvdzzdOzf2nQHah2lu6U
	 oVIvyWGOJQ5gOekfcKM//Ouo7tummssMKsLMBEApetm1RtXAx0qRSKNZPeLYagd+YdTTP
	 aQ/1sMIkGVZRs3x2gOoNsEz2QYuJJkYnuOpZHWzgOEm5bImRSNQV+2xFXXWiArSxbCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045552;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=olgJYgesxUBZyTa4CSRBxPFsdjB2F0ePbVPkSd8uUgc=;
	b=EgFtFWJa1BtGl4ON6bhCpqKyHCwafcBqxm/J2BiraxSpsc/ye8J0fNspdsY9GHWMh0iM
	 hPDGKjdArVfOieYGmqJ93G+tix6gC8yIgDZsK2ILPJIDRNvY5MTkBCP2yv23rm4jtZL1B
	 qyf8SMpw+Wtb+KGNzn0IsWpqG65UZca/hkUeIfxqWYPdlWzLpdoun/ar2O5NIrt3vNjbY
	 jLLfccj5/ly4B1xXucD4/ovqkwrj1UJnfdwZd2hvYUE2qiY15Mv9QT2/E6fTcDGxQc2ve
	 wJT90+9w/6IMDI8n8vkylDUXAMyoIWHEC3FOvQfxMr1mFrj0NWqbp8k9tL/bYNr4a2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HEANbqF4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dok0C5CH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 095CB606A325
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:32:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 095CB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HEANbqF4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dok0C5CH
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD9aa5220630
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:32:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	olgJYgesxUBZyTa4CSRBxPFsdjB2F0ePbVPkSd8uUgc=; b=HEANbqF4Llsu2ITe
	9CRPw06xbTZuU3+rlYMqYP22xFnQ5Ej28DwlorRtjte4LbdZOwKg5MjJYgrejcwx
	xV7ZXunOleigXpnngr8dH40oVGBK+KTFaiMRKavkpR3U46ccYt6/ICSbwU/i923M
	TUXYukEptF8YrzuSRUPNOe9odUIUoEL46Pc2dodltcDjqI6W3Z9qZBbPc5VCr+ap
	a/9guPd1VP6J36RAbzBpphQR4sDWYgmXXP1iTWf7vxsevcaW06acQDw2BeER9cp0
	vs56AgZwbEEQnJjUqSY6HJ41E19calgY2TDeD6nVLfyzbxzq3j3K10FGFbZzV2H2
	qKM1Hw==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyk134-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:32:26 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-6b1cff8f48fso358972eaf.2
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 05:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796045545; x=1796650345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=olgJYgesxUBZyTa4CSRBxPFsdjB2F0ePbVPkSd8uUgc=;
        b=Dok0C5CH/kuCke9O3FUOx3vcumR2fNitKnmFfTIO00EuFI3jBpwfe872grsO7srMG1
         xbhQTytFi1iYeTDKoKmD8LZM0k7H0zjzbT2wxoiLvA98QoxSGnfyHlIBmJ/QtKAY9iAe
         Wdd16hUJQsr0mqg72AM1trhPFFdlbeCTcXhAuYNSE8ifXZIvyjsHTi6gXYQp/Cmt6tmN
         kEve+IKtwu5ilhoyeCIBuWmTK+B5R92HJD7hlwvwJbB7tWvyBHokOS8GOAQMlnyqCn+W
         1BPLmzwsdc68Nf/WWAsVsgtXDJEllpw5SDn+e2Jcyk9yUbBHn4ZBj0x5pW1ypDQ+6ZG2
         SVJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045545; x=1796650345;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=olgJYgesxUBZyTa4CSRBxPFsdjB2F0ePbVPkSd8uUgc=;
        b=uMnqFF8l8TjnJnw8WJgCO1XySBrlxnDfDV0TqO6Km/cP4iGTuNZZQO4MsszV2rgcUp
         vQjKR33jzE+RpGOMyLp1wAkz4f+Bl9Ut+A23UF56W2t4OvHH9HtJHz1mXLGtUgEP6cVj
         /C7EfAz9YkbaY+ln6zwHPthvUAGzC4PwEkrxpW3oeOxoMFDfXZGFzmXR3BkPsbTaQbFN
         V0BMzukfCNwpTOv19PFYTbLA+S/0n3jbzOTAwFlilVxF6n0b9Qo5/FZEc79PRJpgwndp
         UCFUd6HhlahujAfI6DWjkMs/9odpwJq/+qO6Q8OuBjFuf0SkuKHwCcfULDeVnLioxJ6V
         m4Cg==
X-Forwarded-Encrypted: i=1; AL+hErEEBCNHoxiCh7BEO4XubmhXmQj8ml3Z6/niGTLJSAzH4xeW+TUb4WnQtJROwFnFbH4n5fgJekwztg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/hwKoi7R8et83eIp/2NeaVcIsjq6aXQErWbIuU/8Q6yNxmqmT9
	H5LvwT9e0PZtVCE1lctxbXmJoHZy2TFk2CRlntiymvKFv1+wenCynRf8mqbl4pW5ptI1Z9kgMzi
	YLxBr9r5pg1wRR1u8pbh2Gze3usAdD12dvNw18P5QSl/3+0e5kwSk9V8s3d6tS9zwN0/8vg==
X-Gm-Gg: AZFdTZchsygSCqnFCGv9nRPkB6zJQRnX4UHLnDTK4WB9Zwo9X91d0QS/VN5Za9xMdhB
	MHwWIchlEhoqKTNO0tUjxgWC5aBxmhUvP6iYPtWbbZO9qRlEQlJN47A9jt/Ch6a1y2kWPzRxj0G
	X6NaV7okzUUUvJoCyDqpde0kgYlo+EJwatLzTKLqIfpu+wniU63OuJXLcd/vykiajEKljEIuAVx
	Eb7TXjVOyH59vWRUJGYgV4kOMPnY4fEROOLcSzkxa8eNO+9H1F5wfpK+448bkVtraJDCFXBdyfz
	dQY7zsovpF/Qp+LPZz1OOlsrSmoQdKNZvC7A8rxRDZdbmIRA3qhYvFxRLfQP9XnHzP0m/sZqMZ7
	AcLtp3aqa/8mbFHCAMUQKiC7CKBP6J3UZEtRo00lKl2nppoPSCUbYNoMG2iwhhiljGEgogEQ=
X-Received: by 2002:a05:6820:8599:10b0:70d:73e2:ff02 with SMTP id 006d021491bc7-71b3932ca28mr31426396eaf.1.1796045545284;
        Mon, 30 Nov 2026 05:32:25 -0800 (PST)
X-Received: by 2002:a05:6820:8599:10b0:70d:73e2:ff02 with SMTP id 006d021491bc7-71b3932ca28mr31426332eaf.1.1796045544740;
        Mon, 30 Nov 2026 05:32:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afed607sm1146272566b.77.2026.11.30.05.32.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:32:23 -0800 (PST)
Message-ID: <6b5a059b-51c4-4f8c-aa62-d93c82c1f019@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:32:21 +0100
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
Subject: Re: [PATCH] thermal: qcom: tsens: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>, amitk@kernel.org
Cc: thara.gopinath@gmail.com, rafael@kernel.org, daniel.lezcano@kernel.org,
        rui.zhang@intel.com, lukasz.luba@arm.com,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130131553.81434-1-hppiscas@163.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130131553.81434-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX3GzzoxiKn5SP
 spWyRq8l20A+Y+xYuB7xXsXQiTMPfrmS/N+j2eUWcswBxUZB8zlm+AMs6vl051AIIq6UYDCsppy
 3ZLJI3PsATlRoGEGYunfNUacjigPluNHmvjfQQIhDP1sM7uDFvFQy+ETzyaqa9Bv46iIB5RMPj+
 INwfZtgR5I+Zm7POzSjPsvEkQ6M2A+N/fzMz7d3OZWmVTp75KkwkzMFEmx28VtcYcNxDGTGrQVI
 I45Is9aLX76VqXDw6mBI88XbclBAGQfsQAoQTIFv/unzL/Sr40xksclx3FcjVdpE+5DWhOrtBqo
 aCMR226sQdgciKqtwJBBF4hyT1YTaxXs9dUqRX9It127JXZWRyecV9UEfZGPpgxIU3qQnrSmdiU
 bI+ldPHy3vU/7Sc0BXKWujNULGrNFIGhIlw7cT2MwTnmUSuWLch866QTMaNOkn5CmpbSksxKwWJ
 HpJzvrdOTP2ZA3g74YA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX5NxPrmAUV0ri
 qC9W0WMmE1Rtw6p5vwdUUzbzdsCJyj7Ka4EHp1oshR/EIIvqJKIJmio4VfgMJpY28KLvkoY2Cid
 No+zgC7eQiTxqXq5WKlLmtRBAltj7L0=
X-Proofpoint-ORIG-GUID: iQOcLU_uKrpxLnQUCD5UcK4q2G1crr-0
X-Proofpoint-GUID: iQOcLU_uKrpxLnQUCD5UcK4q2G1crr-0
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d7aea cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=QQHpjBfj-xLNFNq_BjkA:9 a=QEXdDO2ut3YA:10
 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300053

On 11/30/26 2:15 PM, Pengpeng Hou wrote:
> tsens.c initializes an MMIO regmap using devm_regmap_init_mmio(),
> but QCOM_TSENS does not select REGMAP_MMIO. The driver can therefore
> be enabled without the required register-transport implementation
> and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 9066073c6c27 ("thermal: qcom: tsens: Add a skeletal TSENS drivers")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
