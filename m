Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324745;
	b=5LYXgC1HS8g2LyxkyAbNYtEMiMJvcBDjZiRqHr3hXw3BLaMZVg2E190EL+ssvwGxevft
	 wqATdoBSirhJzvqPul/hy3Icxj7L0Vq+Gr2QanSimCkYdg7Z7Ccanapf0Ztw9m6N9skXC
	 h1LCNocE9fLDQ6SIsEiMN4TaTB2E9mJkyOVqeqhrwzqGwIxKvM/0r/AQSeYjlWAuGA7SF
	 xswXo4hcSfLdbr+WuXp6809oHwnWkmtu9E11EaO5PKJXod6WnAYON7JRVcJG8d0ubHG4l
	 x6rRUH2OQwJ8aeHHjXP0hMqW3/lkqUfX6pz9+JhIfaHoT7v4lMEYTsCourh2/NdbtAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324745;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ggr21Ezm8z/gaZ63sry+A9wIz0f82950d3n8g3E6Jr4=;
	b=zrbrJNWO0IpW18BBTjeVs5XLDTWyeimZIRPKks8GoYSjKpNNX8guVLkIdi91+1zexrzR
	 WQlqEmbIeMapRb0JnwE5JjaPyOSx6XQ2HVMuNBbPU6r3ikT5+EWrkhORBl9921c3BsQcM
	 wgcJgrY+CdadxWs4ZmQNhZtVLV7SD2SxnulkjxH0yjgZJVbhKLQmeWTriIs8rdWq3Mu2l
	 t0hOkQAlWxSKf1YSXmmqAlbNUykucNyvZYpFn/a6uAOgyEIlH1Ex0Aao8/Otv6y7eHs8M
	 Ct4f45JmFfEnDx7Arz5IKB/TUVIdcK6XkYdxOOd9Kop7PDeusuu3oBrp941T/Rus1Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DOT1rATc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihA08Hwv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAAB606A31F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABAAB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DOT1rATc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihA08Hwv
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tsEa1465320
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:52:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ggr21Ezm8z/gaZ63sry+A9wIz0f82950d3n8g3E6Jr4=; b=DOT1rATc1S7js4NM
	UKuBAdQ9B1rrvMy5GVpQRY6a4830a3ISQsmyI2ybc38bTP85iVfUUfK5tk9cxRoc
	Ch2ax7qJBn1oBzz8+wyR7T8d+FUAIEHjlrdOpDRE+Cv1RWxB2Q81qvXTHfEvIqC1
	8m2nC48nqF3ujohDv11g7kWvtuT46qnpW9qKI5r2gf+PzH8hSizVdCTYo0nAGhoA
	vCRNEfC04plX+gXJjgCsUzqVb1hI9/7h61mNDhapPwDev/S6fpQ34/m8yBnm0hHS
	4wDNRrPWUhIrJHZZP700v7Fr1V59Rv7klu4bqB7FtKygR/wktKD2zKJ4UkFRKJUS
	GVZfEg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy40v71-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:52:23 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536540909e5so1129731cf.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 00:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324743; x=1797929543; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ggr21Ezm8z/gaZ63sry+A9wIz0f82950d3n8g3E6Jr4=;
        b=ihA08HwvAFAfTfxYKFKWcVUbeb79gHCsE1T+UXMwFKkL9EmmDhIEGlG1ueXzmSK4fa
         xQwD4XlN4V3UWHBLxvlP6mlp3Okb3JFEWhkjdi3KR6WuwTeJESK19QXlOXk6Qjs1UuDC
         bLRaOePdDMJRX8r3LKgnytB+ivq66GfsbR9UigXPWdaBXKi0IR53+buJjcG62RjXtNVc
         YKe44jhL1qLu9h/PUktoOdIukdQLH6mcby23+j6b8W0HqVlSZIAhL6dXm7cQnSug6/R+
         7OcRTuhm96leX8fJ5idVSSsaqZnvveHc2xyQoJVo7F4Vx6m2DA6YWsXmn6p30TLKSacD
         PmKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324743; x=1797929543;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ggr21Ezm8z/gaZ63sry+A9wIz0f82950d3n8g3E6Jr4=;
        b=rx/9hq9dnf+JOkG8rqu4NUXyX57m39K5CnBF16Wy6x8PKPed0CVjIdHUY/kZ9ivwlA
         mXJRVBo+eOCNiIhlnpq68iTai8C0FbAvDIaLTFsmEMzx0/P7ZPCOJ+hMNLOm+jBRKIdB
         aB/XQFRz+ngmMs/YB3hpLNlKQUk2vv0PJaeRHWhYEwvLvVlDI/7pUL7bnEJg6k4WPD0L
         B42l4sl3zikV6bJoSAf5RAf5SaD/3IzfGzYLUoyQNLJnRa6DPxZsBoNo/awlVOD4odyH
         n+0qwTFA7t5kcdbUiw8RJtgawnTirrR/+I+oTQSfmFmp/5bzIfl5h+pZ+0Ky2VifD+Fz
         gtaA==
X-Forwarded-Encrypted: i=1; AL+hErHQArsQETyTeN0TfC483P85eNbmRBQ1hbdWDp9P90qH9QI0gzbzbzaaswRRjOlYYMKXSqvl3iP/+A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9s6Sk/Gus+x49B4ZyyJStVJxSYvzgramoQKwvN1VmX9x1CDkUt
	3LGz1GwuCKKuZpxA4WbxPUkJZcl6dgIyoKZT6VE8gm/w3Pqigk2rLBlVmGU6iV9j+dz85uLBQA4
	Yz+N5lraTJDLMXrXrCgjMScV5VltaS+t90+YN8sFxne2N03+4rSZg0G7hM/qYJA==
X-Gm-Gg: AZFdTZfrC6jG9fKF0rusVsVCV5vwuBUol6Es/oCJsz3Iu8hW6WXadUFD5sdB2axIaOI
	pdJH79sNqfojLwmvrSmGhBycPK3kJBL0EPbSkv+xvGIuiYKuoCX9qTtoa3edvxGaXp2mZRO7M1d
	j/Y5yyZOJr1GFVHPg/DMpbMTiD+DcXUuyZoNC3+I1ZKsb8fZDzOBg6Bg7qdGe9wO9sTny04n061
	IkETrVBl1lc65yYAQ7w1llgareB6+d+89ETpYzdHa/ZVTE5xZ49RAMe/SvU4aP1IFzWBuet34FJ
	DpJhCVKdxJ6m3MI1damtJDUqbRNAHnrD/dv0861qvNVmPDsOMWPCOefbWaxa2MULd+Q4tlExA5u
	F5qIl/UZ3pm50K9JLNMDfOj/V7Z3X1BLCCtePVkUbucyjHQyP5xw5A+tiKLQ0ovqWcxkKdcg=
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr22818881cf.2.1797324742794;
        Tue, 15 Dec 2026 00:52:22 -0800 (PST)
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr22818551cf.2.1797324742385;
        Tue, 15 Dec 2026 00:52:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm34892066b.7.2026.12.15.00.52.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:52:21 -0800 (PST)
Message-ID: <59c806da-2dfc-4aba-832d-baa455a7b95b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:52:18 +0100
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
Subject: Re: [PATCH v3 04/12] power: supply: qcom_smbx: Stop clearing software
 control select
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Markus Rathgeb <maggu2810@mailbox.org>, Rob Herring <robh@kernel.org>,
        Robin Snyders <robin@snyders.xyz>, Sebastian Reichel <sre@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261121-pmi8998-vbus-v3-0-91ba2e61a877@ixit.cz>
 <20261121-pmi8998-vbus-v3-4-91ba2e61a877@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261121-pmi8998-vbus-v3-4-91ba2e61a877@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b20ffc7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=AfndTa7sbLGRw6YUi0cA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: h8yopetaIzZwumGfPybKmqDNDaI8oaAr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX9JiSOrMSbGRF
 sTf+bQgoK0Ckc6cm/LXz7WQ3/5vxsOIvzoZF0wz2U7BYOmX1VeUx4oWNMuuyngH0+IMj3T6sOTZ
 +bZ6xYQ8FQzBI9vD07tDkbat7H0D55A111CzujDj9oH15EsXHMzoo6mzgAwyKp04ibFNbi5pH6q
 Bn2e//Uz05R6OvWsgLe9W194i18G54BLB65NS6XzlgwsVpR0aMtJfMivAABLRW/0oZ+2voswMxr
 qlwOmUowYuKkM3PlliKmlm5OSD0Pw7axT6551IqOmR/uDhefGsXvbiCLkpR2FBdQJDzDVFOqft6
 iHeGNixb5tjaQDwp9m/gLrD0bToAOm7Pimcuer38xF3EdWcnIKRMmmRNvFXeu28n4kNvUiRo4rc
 El5VnN196g5tWVj1Q0KwGx0C7d6lleAKKxIXnLTjwKLM0VykQ4VrcclnYAxlXwdZUCk8EPiKtPl
 Qkv0AMpoa2MRjouGUrw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX4rhc/jZNQbOg
 Ql3ru8QyLjRoGPCO3QIeTrbPzXiw6pQAC+rDEtD9yOqbWodKtR0BeikHgvABM4Jm50VCG6EfsXZ
 fhmWl4vzg0IY+7Kmaoed1YPevBr/lzo=
X-Proofpoint-GUID: h8yopetaIzZwumGfPybKmqDNDaI8oaAr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150035

On 11/21/26 11:37 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Charger should not touch OTG block registers now handled by the vbus
> driver. This change stops clearing OTG_EN_SRC_CFG_BIT (software control
> select).
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
