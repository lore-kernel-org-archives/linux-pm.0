Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925664;
	b=Ae1B39tSFIlj89mUnVTQ3DEeHnt5I4tCVpEP+V5sttWIxhCrLcWNNsf6TPUHUHX9IZdM
	 65vq+BdNzHa23UX21acxG7CFCjX4gFhzfkt+B2Ymr6PQ0ZFx/O4ZQ/edrFw66BuME/s0m
	 dGIHia1n019nMmEa10GRe5+7aTlVYpqMyrtThBiLTXIIRGa1i76k7Q9GF6uAENy7iqKQz
	 tyXPByfxzYtVEkUZdBzy7BB3gaPV6h/Ma8E0FIOpAsGGtHXMmUd98VzNg1RdQ2DS/Mi5Y
	 DTQOZ9eMLfuWNxGOTN4y062uvcS5ijZaECbV1vytjzmiV2/I+DsJd1Fig96Om3xKzzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925664;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k5oHItR+3ZQoSlyOFpdn5PKSBNB8p7qUSYCLrGYuBH0=;
	b=cjXgzIIOl4ROIxscDp3tSmJC4l5rADNTKHgwAMAIpAs20TMDTot80Rm/OsohG2L4OEII
	 5rC2+Pt/RzBt8PqAuqJMuw5fcQGlEBMuGEkYp9dRBV5df97YSukIZ/DXyODkzpRkSvFGv
	 Q8uCxzDUeiS8YE59YsjKg7FDIh5MiU2NnZRQA42UgvZDxRVKsuObRyScQAM0MQtagszH1
	 Icjdw9LWeJLbxaFf4zjsTiACITcvY1doTFT0d9/n3YMrZAoTHplOy7EtDDsWw6XyA3Be4
	 FXKoTnhXMiLeXJUbWFZrKf6I06ExRpdO7ZVKm00500LW8GeYR03CAx3CALwtMbuVYlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aqAmLICm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="KiPUs/Lt";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A4B606A32D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A4B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aqAmLICm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KiPUs/Lt
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAGEvTN2396914
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:01:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k5oHItR+3ZQoSlyOFpdn5PKSBNB8p7qUSYCLrGYuBH0=; b=aqAmLICm3TeGMU+K
	eSQ5g27DbMYHc50u56EyxiGf3nEKqyTD+WTj4Lpp+eouIfcKWU4dnRQmVqWo50SV
	/8qWnWbV5wEQXhSHbgc5hhMe5odVx6RyDAql1SxwLoVll+I22sIMYNg2aY3OZXMs
	Zb0qWBwctxJNktUPs7uMPKnSQ9w/ZisM6fcGhKigrOkSwSxBrr9C+N/ENjbOHU9Q
	MzkfCxcdKV46SnkumBfKjkq6MTEpkICsNYFKVEPPmFjX0wfr/yWcZtFxvMNhZPo6
	EtsyWGZTM0ym+HZiw+SeJ+ZPy13ZmvIfM/Zh9uYzo3PXfjjHwV4N6O1rsRRSHyqe
	opY7qQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2nbc7d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:01:01 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso48934a91.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:01:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925661; cv=none;
        d=google.com; s=arc-20260327;
        b=Bo9RBoSBFvtbbkllLxUVPIgj2PUN63BdiF3B9iMb6Rd4nocrx0K6nCjaIctIpU6lZ/
         EBo8d4zuiQ1XcOhqrXdESngXVnx7YG6b6v8qmO+PFHTNdBW1A/3RY5pxLC/nG8e+9HmC
         neqhMv+2JRzoUmmaabKHyu12IXIIz0kLspOQjiMpiSHORclG6erhsGWsxc9bJWOmM5Yx
         jTzgh6qPrHmULA904gdGAI5sjjuxH3xW8RUeNi1Nj4wdY2TID/CFgk0xXaCXk3V/AwHl
         Kq7a4xPYGH3B0zNd60pjPxm/SSP2OPbOPsLb9vUUBKocxCAIEf8zSRcwIeNNlFfcXkmM
         yrfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k5oHItR+3ZQoSlyOFpdn5PKSBNB8p7qUSYCLrGYuBH0=;
        fh=XmEeBuCkGywBVRZ8tkoTNYXR9XqLV7F6LhLuAbfPbWY=;
        b=OBcrXJULcjXxQSvlFkzJcPJzvXogq34tQutyXnBKAE1cHWDbES4wED+eN1Ahu3v01s
         4zZyrn5TB9BIWNRP48vfB792rogUcCsS6GIKDzWm8eSliqsjQEjzKVR83DTpUBsWas+a
         BTSxsF5zXHIVDoLT/irawvvWPUO6sCOyrHOKMrdkY7BsrCCVjZUZ81oe8YG+SkBSC+8t
         jIsdmkR29As7iY718gvEYDBsfpv/iK/uc+B6GOrnytxRnUqLYahqBv+pXqVJuJlcbtIU
         +SiqXvHc2nAnkDfSXqS66+mReX7XeUIJbsjSRakBuihstGgTc7AF/lpnrKWpKBrraX3G
         IzXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925661; x=1797530461; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k5oHItR+3ZQoSlyOFpdn5PKSBNB8p7qUSYCLrGYuBH0=;
        b=KiPUs/LtrwJAfg6ZzGOtK5sappD3WUc1/aHO8n+sSC0Jufjyonvo9GhIYdEwNZY9oP
         S3dFtoA4W3DtVCH9zQuD6LphqqsVxQ0M4cl0CsGvsONTUF10gsEkwlkFDImeLelOFdAt
         itnQE/UNHfUviYR3sbP7B5Zfpo6sLPfFx96r5AtZXsEafdLRVnApFjB820SYX4m9oldh
         gqR5bMivnYH/8HuMZrwYqGEQx2UN9Zs4TUKVuFRVkt79vXOGkbtu4xhOxSEZkym5QASH
         YENfKuAxyVmjfjHNP93iwPYlqSASdoltIGM6xcqkk2TCYJ6U8bDRW8qCnXtxRMRzPDfC
         /gEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925661; x=1797530461;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5oHItR+3ZQoSlyOFpdn5PKSBNB8p7qUSYCLrGYuBH0=;
        b=CpjnIsfAj+zLY21ocfh1Bkb3PjAcnyXxlwLcab5tFcX2yrfKdm+1h19ZENuGIN5gIp
         dG2szUtM9KNlPcn++erEnEJ561pXGO0Y9u8tajqJpwBCKUc1Dm9tEMA1vUF2xn2lvfES
         N9sMRVGaJE4uAeMhvsb4lUuk97OW3kVAsT0bYUOwXVNKHZdRvYzy8lHOIxpT5R8sEkPS
         Von3tn4rsZhGs0vjjjLbI9K6CGIYSvu5s0D+Fa4e4wQugVTFrQ42Rmv+b8i9IEzVaH6/
         HIS39Utr63bfAvXcmJ3jgEzOhqWFeZcTPUbXNfSw2YFUtgx7MzKckIUg3nEFmrb33kHV
         ogPQ==
X-Forwarded-Encrypted: i=1; AL+hErFFsLc+kyMD104wHxRfm2WNrIhfAd7fCOm2ZqGniXddpZ8J/z3ceKNOBw5LaJiBCECs2tx5zsfn7Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXvn6Bp3jn6BjuB0s/V4GwM2CH4uU7QG/dyf97sLoshrRY4bzc
	5SwR/aGaBj9r1fzkgLdo5xx4iEdW4XtPdy/Zumo/6ZNfY5jqcvRqr9Z9ug/jhT7lGrjiK1iRbmz
	NThbpc+Dth7GmbPYPp5SY15GM6CqxF97jV6niLq+BVIe53r0vMl6NOi01xS91njtGYqAPebzQW9
	kYuGH1C+oFgjSt/o2pcyhW2LuJjcSor4Vzydba
X-Gm-Gg: AZFdTZfTlB94IuZYpxk5csVjALQ8Hax88xAJUx1w05EOUoLtQ9lretMEynZ96A8qK87
	kfkq4qudwvaC8aezx/PFek1lz4LoUuInvNjwBatgL7FjiSFGw/N9W/8KURJkBDtuqhOP0NlAmcq
	dYkKa7LWIYs7Iq10d6YM6ncaA07Etgc8pox29Wu01eChU0mNgE+z47tGpZVA==
X-Received: by 2002:a17:90b:1846:b0:3ab:e588:c295 with SMTP id 98e67ed59e1d1-3b86f72732fmr6801014a91.42.1796925660950;
        Thu, 10 Dec 2026 10:01:00 -0800 (PST)
X-Received: by 2002:a17:90b:1846:b0:3ab:e588:c295 with SMTP id
 98e67ed59e1d1-3b86f72732fmr6800960a91.42.1796925660107; Thu, 10 Dec 2026
 10:01:00 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-seca-pm-domains-v1-0-013c28eafc5f@oss.qualcomm.com>
In-Reply-To: <20261127-seca-pm-domains-v1-0-013c28eafc5f@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:46 +0100
X-Gm-Features: Aa3M54p-5BEptCOgNPzynbaRRi_ON1-6FLcOL4tgaXyujKwrmlcYiB-_L_xF-ck
Message-ID: <CAPx+jO98RxO2y54u4R6K-uCw_830jigLKYhMgxNNdtPeqqp_pA@mail.gmail.com>
Subject: Re: [PATCH 0/2] pmdomain: qcom: rpmhpd: add RPMh power domains for Seca
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org, Tyler Baker <tyler.baker@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX8517ZZhiT8mQ
 Y6h7N/8hIzIvOwngfPP0XH0irJToTmnulV5WFNPwsuc54zSX0KvGlgtF0TEHx7F2mmekrs0jZsp
 LBju8aVRj7B/9DpziyetlQukX7pvrt0a3A3IWZiU7WmxTNZZR2ojCH+M5aW73aEMTRrHQKL8roq
 zyBnOayQHsGYlvYao6m5OiYfKGvVZiiVUFa93gVT3hG1NR5oy1uVgbCZpb+57KZ9SVcO0wLNiRN
 r65kL/DGQWhHOOH33CFpvNwWal5w2UYqVFSIgr7jBsDegy1VpuNvzFu2BjX50L3wQmRgkrnoKTm
 adWI02GYxD9nEK7kTLc+gFtX5ApV4/wwvpQazGzhm3V7bRzXaa1YyzRXB/gEMKQe+oUtR7Ymvbe
 MD7fGbtDnStPKRdhecS3bmROIKt3y9ePzeWNwbxBofg+VW3USQZHwxOvXfC4zAA3lY0Lf6eSNKf
 3dkdUd3jl8avc/V/Srw==
X-Proofpoint-ORIG-GUID: Y3T22RAz7QOnBiHD7UDN2wnWOeIPVj_N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX9biI6A1nSqhz
 i1F5KHJUR4wZh07EH/BBpMUGEUQ0Z35c7/IR9wwu2cOIKlId4IcCHU5WCm3UTrfR9ReZU6mmA/3
 SDnvBb81qanHuSUGPWlgbFxzLDDsVUQ=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1ae8dd cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8 a=XZVk_FM2k_sRIF7Rx1kA:9
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: Y3T22RAz7QOnBiHD7UDN2wnWOeIPVj_N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Fri, Nov 27, 2026 at 12:43=E2=80=AFPM Bartosz Golaszewski
<bartosz.golaszewski@oss.qualcomm.com> wrote:
>
> Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
> slightly less powerful cousin of the Nord SoC.
>
> Document the RPMh power domains for this platform.
>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
> Bartosz Golaszewski (2):
>       dt-bindings: power: qcom,rpmpd: document the RPMh power domains for=
 Seca
>       pmdomain: qcom: rpmhpd: add RPMh power domains for Seca
>
>  .../devicetree/bindings/power/qcom,rpmpd.yaml      |  1 +
>  drivers/pmdomain/qcom/rpmhpd.c                     | 24 ++++++++++++++++=
++++++
>  2 files changed, 25 insertions(+)
> ---
> base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
> change-id: 20261126-seca-pm-domains-ef3383cddd25
>
> Best regards,
> --
> Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
>

Applied for next (dt patch on the immutable dt branch as well), thanks!

Kind regards
Uffe
