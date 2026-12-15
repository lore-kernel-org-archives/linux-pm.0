Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326777;
	b=AAY8L9+vgWI9lO1oq7PsUD0dpH5ucQZgBA5oSTvorhNQyYVj62iWiwdO03G7sfwtCrQR
	 Fzku3Yx37XdN8t5UmXLAWrj2V1RMsq3N1Oxx2LAS5KWQECbfqtD0ev+C5GQ/ACSmJLnyT
	 PpbU+fkhq7feMSkZatl7/GQ4b4E9K30c2Z6T3cd88tVtCvifKCsmMZ8iMWC4FLibJ8O+0
	 Ibd7lZNEVjuRea0q9NmfdkGM5vQ2z6NlpFX9Son/GNZSKTDXLe5NLSL/gH9mRexH1JGMI
	 /FjyzszX3VixLR/DGvpnv4fqlIyanY2XGla62sT1DXwZdPXeJO91//mGKeWMwNatosw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326777;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=;
	b=BBvbqyn0HZFHh9n283aPLayw0VT5XsoHo4nH8RR8Ay18N59hadofS5qNWjuXL492Dtzn
	 RmciUB+rwrixYugg0ydKwBHBNFkHy3mavnCJ26IMHaCKSxVHfiKk0MEA07oQgGFYeicTU
	 d7ggtSQ2YXeSct5jJP/8KaH41gu2GjPalUhcpLiqmVQt0b5cPKgGbzzyZWvk55wwF2wfA
	 NfRBzmhe8sOK1WyrPa1YwIQub9zAEOOdwCq4Bwfv1s2y2i8TsOrpt6rtUuCWwg5qDJeoN
	 gNY/fihUQQswk5USX1wdwsgFgMRnu4dZ6KY+AS9JH+OjIpyzk1uhQxsuFFfZG7wGfUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E2n9lkm7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VykhzHnt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E756606A69D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E756606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E2n9lkm7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VykhzHnt
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53qYi145788
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:26:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=; b=E2n9lkm7+MYLS4nD
	q4y9z3N7nUkrl1m5S5pjwglzVBUjL4jMrzO3Tli0vN7N8Z9GiQkmqVorqQnvBbqI
	MhDkEsEAme4KoV5v9+j38Q/Lq9zOiZpP9wjFcNIFK0eX1O5WBguJ+7YvjX5jFCVP
	BurYwvXsLX/ZCi46lGiRnlmwhwB0lcM1iZ1SLk/r6q/bcAt6YkgTPbWthWDI5ewd
	AaQD3ejg2s9BslmpeFJJ2lbMuGu/JaKOXc1O6YNx/WfV5NKTDkpxX6mHCZT//+5z
	GpOVwDzrLMOagw9EPURdtP/pLkfz2ymwhGOtVSQ0VoYG4wYoFRkHNsQ0kvS28kKS
	FkIkRA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mh1n2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:26:16 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53635fe2335so1052031cf.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 01:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326776; x=1797931576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=;
        b=VykhzHntdCzgBeQUDFkj5zWh/86Yj+aCQn+L0OJdPHJiYdFIo5A+akl3q13zVeBEda
         l1XQ8GA0tn3A1LKy5J9x1G0kNcPTiw8yYV07TPBcTXUyf5s01exi777tbJ57Q8QrEdhp
         FGYGS7iMvQiDN6AFigdTsQXg0u7jd+jsySK0uFETtT0XQ8kV4459+gMwTMueTqU3V7VT
         puwOeZMsL8eB6j457oMMGqnwR2LKPLSCy4fHUUXBLCM5/pxEwHJQcRmKCA9zWsfU2Xva
         eXJIfIaFls7fy4/qNgCWpf0pPwgsMy+joHeldXxay2U2+KvYiz51ztATVdi02heeH1fq
         C/Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326776; x=1797931576;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BgH+iDCIVFicUr1QsaTojvuAasTEX7DHawKJGUprs3I=;
        b=B7Gh1z22DK4e5SCD1oxufVlzwx/BHcajT9KpR59jskgWxqubD/lmw+r/5cpzInbS25
         27syB+ZkeRidHSu1LOGwo/a9oC0aDF7H8o7eN8327KGQ1T+tGan7xY5IQZgi85f6EMy+
         dGFD3LdCj0ilsGk2dYuv0LBnWv9vt0gSfSuGaziFlMFZTuwXmwwv4baGrg6efQ935xzV
         Hy3iySTUiIERpraXo2KuQjIob0QIKBJn4rPywOAGne5EKahH1IUL6zUM4o79pSZUyf+v
         iTArIlWBHXrRogTzOEULBAit/Hi1uzuxI94hdrTMo6Nyj2Sg1bf3W7fpUc3qPG8HQFQW
         Vg6w==
X-Forwarded-Encrypted: i=1; AL+hErG+fM2OGCSfVIWNrTXkPKPevIAXds6fzrIX9VcsrwbpUBpDk75DWf6Ngs04BClhY+tkNlkQuhYItQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z82drnRc/BhZ7qGXCbijsunLuRzTEqfUt8rtqS1A9y9Y9mNjk9g
	isdq8iP7QBtf7by2ulExv3pThX2I7bkgy3k5kQtLU6F7iN2qrRshWIDTiXSYbTGJaHIuoOzwzQ9
	dg64hXu8sIgekoTUoQ4IAJCyN/1eU9hU5kddv9IX/Q/S48Exq8GVoIKo9PnB1AQ==
X-Gm-Gg: AZFdTZcDgb3HicqWDRSjCrw6eFhY0O85VSA2RGzUFetD5xKqRsiRkqLh6wY8MIR3Uhx
	NaiCQf/YyqB+lZsrxjWN74sEZkW1hhC9nrnZ0uIND9lQyY2jl/3541SQGM8aSwFB6+QwDjGuYcd
	DdY4kCTYofSn9/4+oK0JO58zrlMLWd/zsKxr9Ul72Gk7OmeALQHJ+LOzqx9BM5+mIRZFNo/X2G4
	u7H8B3WWQu4m/W5zS1HL4PKxDZ0HDfniiXc8S7vKt9KkOn7OBCKCCRsnevKFTM4PzkGb0YCR80M
	EfCnCSkDI5bZ4mAbrEq8AEzUNLPxzJ2eXdDCC7apQTQYyXNa+iRLtjDj7fvZS9OxIdSakEYU1ve
	0fs2sgqm+0F4g0CtLfYplO31rgufqoJvcHSAYEod16RX/MuQGRrC7rw3apQytAT7rmdcQytQ=
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr31895451cf.4.1797326775668;
        Tue, 15 Dec 2026 01:26:15 -0800 (PST)
X-Received: by 2002:a05:622a:a7ce:b0:55e:d23e:834f with SMTP id d75a77b69052e-56030290345mr31895041cf.4.1797326775083;
        Tue, 15 Dec 2026 01:26:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed40sm36128166b.38.2026.12.15.01.26.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:26:14 -0800 (PST)
Message-ID: <8a1293b2-5088-4390-ad2c-7f62f6173f42@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:26:12 +0100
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
Subject: Re: [PATCH 08/10] arm64: dts: qcom: sdm845-lg-judyln: Enable fuel
 gauge
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-8-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-8-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: mILfn0NZPTUxMHmZKhaLo7NCr7a_psAV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX/3i+L1DbHhCt
 hJGT+RH1Kob0Ti/9W99xT73OohIi/DZJWxTopJ87Qh4Mj2yp4tn1uCyQLzVnhw043afIQa8Strj
 kdUntjhYFSSTPTDjcDUI5Y5au3b/zTlILQU8RWiB1sUoBD9nrjpW/8i6RlAmENn7PKBZY4waWzQ
 4HwVSI62LRW+nt4/8sQX4EbWQo1AXb931sVN1WiW25pTdDZLZwLog7LBANDMlIpkHHryX1dy9Hw
 P1CPmg0Fso+zeb/1NBYEN2dZAb6SAMxQVmPX2URtN8q47Ot4EYJup+IsELrwfLPIBZBaV8KoTMC
 aqXiaV9AQLxnB4zNrH3IMD1tm+QvSqvsSIbbzTbZ+Hpbdn5nsuSh4nwhS0KKvEi5Ud0T/Yw9tXD
 e0Y/rv9MwdbS3+lFg9AMC/XenzVIgjf+EFWHprQRoMwUn62W3BzvE3dcTUmX1mllBmZi3EQRSaW
 nrxLWH74KWpXXwhqAnQ==
X-Proofpoint-ORIG-GUID: mILfn0NZPTUxMHmZKhaLo7NCr7a_psAV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX5Ii6q0w26zAS
 6zr5F4cJhvefrba9cWpco2gD3Y3lIQw0a7xBlqyeuz7C48coLDXm3S1yFfMepBiqVQkHq2/QacJ
 y52tLg9BiHUSoY0Y1fCsu05fwxD2KSU=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2107b8 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=H5PGPPoHJ4rsCDFBmSgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Enable the PMI8998 fuel gauge on LG G7 ThinQ (judyln) and configure
> single-charger BATFET current sensing matching the board hardware.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
