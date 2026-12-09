Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827987;
	b=fmErp2mkdd7xSAlewDCKWap5Ot1pREveSqAXVyNp5bvSLL/tdcz40lFfdfpvCG8YXnfz
	 JwtO3tEVoI9hmfASA54qOgEsL+eKXmGWdfIUBUEgdu+Ef4dbw6eSbHSEwSRyGx/hoBDWO
	 AJSQ2sTkVUMekpOG5wbdPrxSJpF9fIwUM7SyjaeW+rYHnXcGBG9NsLVE0xVUugU/5aYpq
	 1tgGGkP4KOyBe5yBTjt+FhGUsfO+5UjTuXR68/CIPnarP8GKSElD4UWZuBD7zYQtRRcR5
	 71HgbM97jNV0j2fQPlxBGCm3n9fNbJ9+CyC3Z5kzcwClxxc01JqK+OLziE7Usxs1ndA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=;
	b=ONv/XLNpAQY0IU+wwOwksBsYKdlBwIp0X9rT6cMEkxh1ACkBxVfbar2s3MHgBdNKCMkO
	 fHrMgH0kjjXJqMQPBhBmKUL1hfiwTZMpp4DujWptrmjL6py6UXqaM/39vo4xnt9APvkeT
	 oi/CgufpUIG0CnYrg+s2RWTFkUv1tGsqWbl5nixxnfJk5s7UuEg0AiskBL/4iT3aDpX4d
	 DISUBYXaWRInoxaHxMW4Efij2EGpYAFX2n8bQfbXZO+2RZnGxBG0pqLiCTea1uhd5UJTe
	 tBQ8aPUnX/GBxPLPL4CXKNYZPvE3lauDwdZrleRFwjddOgn9ktLS06H+wGnCJMC/5jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYPzQs7G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7XrysON;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810BF606A6A2
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 14:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 810BF606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYPzQs7G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7XrysON
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASGAr1863736
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 14:53:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=; b=OYPzQs7GmHhzG1qU
	feBZlBFH8HQu5eaWiCHw8C/pUSmp0mnB2F1fEYi0f5ILnG4JNhluKiFdd3TM998e
	0urLFahKAyPNi0xyE8YjeRggSRnPlhFL/acLPjEn6kdBTHG631GTY4GWd26SUeAQ
	Pucn4EKUTjEuRg6ATufmhFMitMeU2Sji55fFe8lyIeuCP4MvNEflv1hX1IwDNkjC
	UQ68KjqI1lQdaMLvDq3tEQFh/BYX69knpvk2BRY36pTjIoRIujmZCEqqf7HQKbOM
	JsyxEkx0iUaCjbcI9QOb9CAUrbXd81ZGD7aty+cPLnwU2va6mlTSe1Dstqm5FIrN
	Ba7X/g==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererc32w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 14:53:06 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f04bdf4122so18933e0c.2
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 06:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827985; x=1797432785; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=;
        b=g7XrysONCd9DFAHli9H/bNofbCsXJs+fJSeu4Spbc+5IFkxLyOm0F3+naVoJRz13ee
         v+ixe+GZToLfQKNQFR4/vXmuQQejF+IdC0b0gcgZNrkJ2tBA61KrkoQxu27dDc2Ez4zr
         2BUaJv0sruPoOS+mB3eInLEUiuChTFFVD3ftJzuXjAVIrAeJlObFQ86qiKnpHh6peP1G
         HEuIRkTD0fM8ZFVdjLUg6iWBYMfYVP3zOePw+udmFXdLcwz/t4xPLiQiPtN73ihDDr7E
         9+B/p+wGvmDHb30YS6mlDcm+gIrhKY8GramhWI603P2bfVi5iuXE6JpTqR93x3o6APBp
         XEuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827985; x=1797432785;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=;
        b=2EL0VafxQ6LkSbhmtPqREsfzLjS2KIG1KiOsV+HFzoeLJqyARwPCmWoYLYswNs1TNX
         dtFWnxCasXPz4hRE89hrMKuyovs9oK1Yqhk83RfSdf2srUDPSfyGEVec4IZYS/0nAtvR
         1uTBwQgh4U0Ym2isJ/YWvVZAIEgpQ+N2ynDybrkTPc+1R0WgVTVonopBZfLV4s5Hnd7i
         bRzZwjrlUU46HVutEd8m9rIFg6GawK0ar0ow4pPZDdlR/r1R6HHakyHEciq+mAxhlVKC
         eJHikVzc3hLZeP5u6tZMH6ZWi6vVdWK5ugOxUAnyrrsUJfSxY4/HfE6w3/sgnnVtOD2r
         VKRg==
X-Forwarded-Encrypted: i=1; AL+hErE0wlQqXlJcnfWBOnVY7rE03tRIwPZbN0xgP/0HHoAJVq/o+S4zwUolqbvuE6/nzKn8e+O8qeNt7w==@vger.kernel.org
X-Gm-Message-State: AB4q+uE8wqQ0NVWCed2hK3uGNlETLJKYl3bFAdr9p1dKx1fKlIdFlCL4
	aoLQexTh04X331duQXvHTzR+GQK4W7vmn1bxlNf9P6BndU22MRMkBKS3LCQuCbBvPSc2K2TV4kS
	1GUV+uErYBjdO7p6VoebvIGIKHavuurABQ7YjPlmEuUZ+I7TloE2DXP6fGcMADQ==
X-Gm-Gg: AZFdTZf/Fj0MhFsiB+iYluzq8KmbJp2rA/UYN3yJt/1sokaj9ZGDxIZQekLy2XtweQ2
	G/kycYalDhYgaFRoSdodQAzHEaNzZt8mhQq+8zJSWHYAvyUu/wV06RNeDdL5mbZThc1RplUgeoZ
	VHww55xgKWlF8Lm7/Q/cjwrwVSQvf5tWlMDHi79ZZm6c346DDpMqsip/IM7JAlJcBu2fGINDgpv
	05oIIi8qe58/snBBExGF4GhK8CYMCSe8B2JPOUwt//mFqI/LstAlb6+pYqO4Fnvqa6cmM89jjhL
	Gm1EKdGHAo3YwSDKronZbpEtxaCXctH2H1otCQKJDz2NOeYFFyR2gL5wONRjginCY43qMrkDuOW
	kaU4Eij7eQCcDqYvx113eg61bVPg0naOMxJ93gFJphkhEoHy0T4Z7cYUnBegoaWTUWKg1Jw==
X-Received: by 2002:a05:6122:3b16:b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f056693277mr663147e0c.3.1796827985431;
        Wed, 09 Dec 2026 06:53:05 -0800 (PST)
X-Received: by 2002:a05:6122:3b16:b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f056693277mr663113e0c.3.1796827984998;
        Wed, 09 Dec 2026 06:53:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798102csm87064766b.3.2026.12.09.06.53.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:53:04 -0800 (PST)
Message-ID: <1adc096d-9735-4929-a3b2-90929e8f9bc1@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:53:00 +0100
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
Subject: Re: [PATCH v4 5/5] arm64: dts: qcom: sm7225-fairphone-fp4: Add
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
References: <20261117-bat-temp-adc-v4-0-14d5d309ebfa@fairphone.com>
 <20261117-bat-temp-adc-v4-5-14d5d309ebfa@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261117-bat-temp-adc-v4-5-14d5d309ebfa@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXyyeFvFi8RmUk
 oMUPU+L7wui1MegcH+1Exgu5EiE7+F8kKzKwvg/kiIIUlF2gG7EZOSoJxb4J7nVTbeQo2QSpTRq
 SwTMrnlggEyL7IUIXI5+3L995QMgP/uU1tj89y2hXJ//cU0AAeGW/+Oll2sgVlfbkGi6dA9Q5Qn
 judQrRoGWLvmV2k/Kb67auCX0QbP6geQkxW3hJrdt7M1guRGJFNLCl7ULLNhEE49YUSlEVQ1s53
 WNdudWQViq2uM8xvOJtTk8Lkyrlh6xCOG8OKz/M0IrYZ27nJTDxcN6BumifdP1/2xPsbeMg99TB
 Z8y3h9wBMrT311xAAdEKfBlWQ7vQmaMT0J7wYkIfj0ZWBQKdYn5sFRiTk8naAh4AWmzNvxpm0xS
 ymygc5E3iUfgWgak5hcqDv0SnZOubFoQz86p4m8mpS3/nlg1NfQe6/MAEAtePYkX9o7M0zRca2+
 NqeSDiUib7f2kqhic7A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXyFLtxJ8koPVX
 PfryREiHBdnbVmPheQl4i/jAVNDZcespKLg8umEfAZKo/ubCBzJ2+c+IA8gYIscNybnNjzdxlb+
 fTnRCC7d0T4PNEJIsbuUS6Ht0ZSIn8M=
X-Proofpoint-ORIG-GUID: yvVdFeTmWu-wN2nXyV_KkTpbJaCBFqzZ
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b196b52 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=SXzkmgPmAAAA:8 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=n0UiGyqFXKWOzHnssRgA:9
 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22 a=EWLf6cg6Bh5aS0AxDgDu:22
 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: yvVdFeTmWu-wN2nXyV_KkTpbJaCBFqzZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

On 11/17/26 9:23 AM, Luca Weiss wrote:
> Add a generic-adc-thermal node to convert the voltage (in millivolt)
> read by the battery temperature ADC into degree Celsius (in
> millicelsius) using the provided lookup table.
> 
> This will later be used as input for the fuel gauge node (QGauge on the
> PM7250B).
> 
> The lookup table is generated using a Python script:
> https://codeberg.org/lucaweiss/batt-ntc-calc
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
