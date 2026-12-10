Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925639;
	b=kX5m09Fv29TcBCSoGph5341+l8G+8APjgrmW7XY9Rz8KapAOJZWmowxDNZIpNf+LkvQp
	 qVGWVgkX55eSwgRMHSeMuKEI/GgbQZeDddIa0De1kzbb0Gg8kgYpaDBdt2czzaryTFVTS
	 sdo5nPbN9XJneTxlkZJVjivdP+x/ARsWyYno1FRGqEnu+LezbUeg9z+yTa1n0mRefC8iY
	 MqaLN196GVgM1pc5BiXBt861nu/RbI424Mq8nBKUxpoKGADvDOJBi7RChaBiAdZyRp/L2
	 07HRE2M+0aGz36qTRb6Up1INIohVLw54GlzoPHae2yLdHDWjJjekKxaUYouOXqtlmig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925639;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=l9eBmkjRwt01daurRijUQtc09Rt5z856mEHjz0P97wg=;
	b=JzHNttvupQ/dAAooUuYqAHpHZKKjZYAc0eLnin9mkOc9XFPG3ts9Y2j+OTvNMfJa4ahB
	 MENIxG3BEqBOQ7H5+2+sZTIvuUnhgmkTU1dkuledF1zG6zHuBsH1Yx2/nMyvgA6u8xj4Z
	 ieGWkiqpjM7gNHoQkSkEjpJKpPLOZwyPhbfEuozkCjT0QFGPsdgYt0i+cTuvBScNGwSmA
	 fwOzJPmBVvvttCI+nupn+TPii9qTxrHdE8fTP+8Avw9O1jvNP6hQ0u5eg0hT5/ZAb1/5f
	 zALQQi8QJAxWjr7zTABxLdcXa9qXW6HZ+qv4AfIuXMTiqlzi5Ok6/FyxV080+Rfp4OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9TDmM74;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CuNDCVGv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B612606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B612606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9TDmM74;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CuNDCVGv
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFxXtB2667906
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	l9eBmkjRwt01daurRijUQtc09Rt5z856mEHjz0P97wg=; b=N9TDmM747nyzIIEo
	U9k+uiKiqObkasKjeq2jc6KRJva620jOz1Pf+MKDLvb5OAHKkCWy+eefxQDfMHLj
	2N97AI9ajhdK+X0odTU4rpxQHVrNfoh+Osi8ClYZ03xY0jOK/23tNj76BdwzBZpv
	7dbUBzzTp5rICEUBPyt9zF/41owRzb1Rx6EzlMZMs63cPI3BLSs1PW21B2yCJWNJ
	q1Ex6bLqasPvddG29/j1rKPuOvFCtBE0c0/kDKqycJH/B4q32zBSJji/pP05560m
	ewUikxi0mdYzma1EJhX8YRgW0MPaeXOR37u5JFH1nW6z55rBFnMS2WGbJTNpGCjy
	QGCHow==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s2699-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:38 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f20fbb4420so13145585ad.1
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:00:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925638; cv=none;
        d=google.com; s=arc-20260327;
        b=EI5VvHd4zFfaM2ubMxxh4qonoSoHsEWEDrp7QVvbpSUOLzyOxMPhHiR3h8yaXp8+nj
         oVpiaHKdjarHoPQskz7IxYaHcYTG/D/JivfQ+d4saraj6JpVvziYqdQ+nm0NcSSgYSqh
         THQP2TluYInJw2/hakA9PSdkEs5A6XykBkQvsrikrG7B5pal8daQv7UOnpN+aBzOcEp1
         NOt07JjDjX8CgjPgg9qpPQvhTpeOZxQXhQ+I/3RFpacEwywgPXJZnwGxHmk+ozTM1ckX
         kMm56Qz/c8wlHmM6BNCGAytnyvGo8xw+hEkuBUahiSPwETOWCzavcwxAXHqtSPYB6rql
         +dgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=l9eBmkjRwt01daurRijUQtc09Rt5z856mEHjz0P97wg=;
        fh=3bCioLYOmWU4n4OsOQqLkBIMmUDZpfsoIXJ/h3X+wbE=;
        b=PP9mY2n/p8yl6fc5KY497fxh9WVy1p5cE+qaYa65vEFBzGsGlohELQK/Qswo3Udq5M
         pkpYNA8ta0vSuGsnZ0s1zRhX5qQntELQL0ZbFDU67q9+4DRZ3VzS/9cGLKxOv2sdN7KD
         AcbUUSoAc2gb+niaLOtaxkhxJdcP11FCVgi1IY0OdAjWHHEVNRRqx3UcqJ2DCz3tAlPQ
         AiazZWzh1TUBqXR2nX6fi+lCmxaJVftJOARW74zhTg905qiwNKqTKY6TvRsAmukY3Hd6
         GFjGTZjHJ5n2W3IVNgUN8Bn1KJMVBs5YF3AoVeiq/AJ7SuHZvt2z0BX1kqCdu0H0WMlc
         /w5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925638; x=1797530438; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l9eBmkjRwt01daurRijUQtc09Rt5z856mEHjz0P97wg=;
        b=CuNDCVGv9EQ1FR+rsJiBkdXdYGI9mcojdFxjAgQE8EdrGSOwlkxluBMNa8kdqJ2rUH
         NtWm2yF9ePZ08/AvafaVwzHN+fWuI0DRJ2jmHAmJyVzE1wV5bFc1Vff17A4tkVQjhYWR
         2qfeSJfbcYewQK2tpecnQdtCFYZ0SrSQdqNIk2UcvnpY+gKqTRO3xbNcUA0ZpAeDRb+T
         O6bNdc2Zq1FIsHYNU/fn+AogpTamPLS/JGwyQMZ1dliIuODnYQJAACKoNWAqBX0fkRcx
         4LL975S1vjcAel7SFILNq3yEuI0WUSFJXATeTIaPE5xvSpVM6RZX1fOhIlU1ERo/hYLD
         gwqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925638; x=1797530438;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l9eBmkjRwt01daurRijUQtc09Rt5z856mEHjz0P97wg=;
        b=Meo57yNJgWNJ60VCUmlHqSSmlTEACQPWeGJN2czYAuQZpsZzZ6NPxU61yyyxx6Y8/U
         8SdxgOOWAxAqZXR9O97yepm1xmNSHXwznfscVMrdU/UImipYk2Q9YUQNbcPZG/eEWtvm
         7Q7+Dcn582uXpxQtXcjCXtg/MPl9fxxID6ADaqBB+2j1i7FZoVp8nqTHQE67SpWHE3Ur
         m6tM4W1l3cChq2L3CcyUEBPMfwwDZcTkdEM6yTUit+LzyjIIs7jgu74KUejU0R1ZOLnY
         q4fJZ/ieGA62Q3gWbHEo/9O57P02Z6+tt5X0Z0sBG+LWV1o1HGln5y9J9xmbPmndxiK9
         IM4A==
X-Forwarded-Encrypted: i=1; AL+hErFYNtYJQlaOnUMjrsepku+pk51+9PVWg/HixUEQhGIYdzDkH1iNllwd64h5ALXQALBZt0E7l0LyXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH1PwXs1XU81vS0BdXjutcvyljk1CCGQIQooXETIlyi15RvatXr
	c/emQOCwny0pF0o6/Muzfh6CCjFrkxmI4efzwapls/uFhZNl+r5kHcq24tYaEvE8GNA5ZKE0BsT
	FKwHRIDPZQtYjPce05O30I2GetxkibDHS9MbHKk4ZWKYZPmMwgX0JQOP9muissb6IY3aFRHqV46
	dwHhg0HTygPoLwOLJupoxXiy5Zd8s5cG2/h/9r
X-Gm-Gg: AZFdTZf+7VLY88/T50WRCsM8IiqvqvjsdddjgYDAOCZa/hg+WBLuEfTpQ0Hie3J83jn
	AgANyEOgWGhX16huRPTQYcObpgmrHYnsGPB/2OPWKgmoJzw5Gt5isvqXNeogdrtNk3l3d4t3KDa
	YcF9MCNHwe3LsrRP+xvcm2kzyrmXLDC3zieHjaX/lwnpMyMUYLb404ThEjaw==
X-Received: by 2002:a17:902:f64c:b0:2f0:d40a:cc21 with SMTP id d9443c01a7336-2f4573bf5d8mr26562885ad.22.1796925636517;
        Thu, 10 Dec 2026 10:00:36 -0800 (PST)
X-Received: by 2002:a17:902:f64c:b0:2f0:d40a:cc21 with SMTP id
 d9443c01a7336-2f4573bf5d8mr26562595ad.22.1796925636032; Thu, 10 Dec 2026
 10:00:36 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201140216.3318420-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261201140216.3318420-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:24 +0100
X-Gm-Features: Aa3M54rP1gwMniYkuyLEEfSyBMuP38-30rRl933j1IHj3IqUuPmOuJQxANMQQmM
Message-ID: <CAPx+jO_5t0PhsPyLyZxA0WEt0c1o96FoJubdRsZiONLnOnWMgw@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: actions: Fix potential stale domains on probe failure
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: ulfh@kernel.org, afaerber@suse.de, mani@kernel.org,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-actions@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX8Wfdiedy9N9K
 iSge3snr9UcN4Wx+AfODT5cwii99KXdPa2gcGNMMg6qojx6K0HnjZ8QMM8NUzHyAZUfug/gLUAq
 d8guc8WUOCcNTAP+RYX0fVxLa5/zooCR9jRk6kQdLEOY4imDtXGtg+9Rx2WrgtWkzNlMYdH6t4s
 zedIJeWbQ/YjiCYhxkwy7HffZbpzvUP9uZyaSGFumfjLp/5mCeoS3wtxwlwr74mD28a70e+225t
 GUzwartDzw/GZSGokG7evXBCZIuSqDkk5mZoSqoGp4b6fwkLQzxMAN9Z75q6CtO+vmt0+/EE2kd
 4clh0aW83C830t7Obnhpu/344ei42w4o+4rI6NSInc6w+ZgVqJTYjxGGIIm/fenXnYwT2KPuvoP
 EAkqcTBcLremiyoaBt2O+h4W35VA3qcKSlO+ziV2AzWV0tVs+ia7KdYQom/7tpBgtkGc6wy7sSx
 DdUC4hMsEIzIOHBRjLA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX2rqo+6al9y7X
 6hernUomKXwgJRGwbzE7M+LCtFX1F1yaGZrB0jJM0Ug5arr5oXLen52cbNohph4D+k2nDjB5mi1
 9HpavKOfq0FinoMtlw2uBqAXn4xr2Uc=
X-Proofpoint-ORIG-GUID: jFe6vI0SfX0eXmK0NznL3oW3qJokii_c
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1ae8c6 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=XeljMY5nIGWU7ru-jekA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: jFe6vI0SfX0eXmK0NznL3oW3qJokii_c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Tue, Dec 1, 2026 at 3:02=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:
>
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> If initializing a later domain or registering the provider fails, probe
> cleanup frees domains already linked into the generic power-domain list.
> A later domain-list traversal can then access freed memory.
>
> Check domain initialization errors and remove successfully initialized
> domains before returning a probe error.
>
> Fixes: aa9f800ded78 ("soc: actions: Add Owl SPS")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/actions/owl-sps.c | 14 +++++++++++---
>  1 file changed, 11 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/pmdomain/actions/owl-sps.c b/drivers/pmdomain/action=
s/owl-sps.c
> index 793c63f30635..48d32c114804 100644
> --- a/drivers/pmdomain/actions/owl-sps.c
> +++ b/drivers/pmdomain/actions/owl-sps.c
> @@ -76,6 +76,7 @@ static int owl_sps_power_off(struct generic_pm_domain *=
domain)
>  static int owl_sps_init_domain(struct owl_sps *sps, int index)
>  {
>         struct owl_sps_domain *pd;
> +       int ret;
>
>         pd =3D devm_kzalloc_obj(sps->dev, *pd);
>         if (!pd)
> @@ -88,7 +89,9 @@ static int owl_sps_init_domain(struct owl_sps *sps, int=
 index)
>         pd->genpd.power_on =3D owl_sps_power_on;
>         pd->genpd.power_off =3D owl_sps_power_off;
>         pd->genpd.flags =3D pd->info->genpd_flags;
> -       pm_genpd_init(&pd->genpd, NULL, false);
> +       ret =3D pm_genpd_init(&pd->genpd, NULL, false);
> +       if (ret)
> +               return ret;
>
>         sps->genpd_data.domains[index] =3D &pd->genpd;
>
> @@ -126,16 +129,21 @@ static int owl_sps_probe(struct platform_device *pd=
ev)
>         for (i =3D 0; i < sps_info->num_domains; i++) {
>                 ret =3D owl_sps_init_domain(sps, i);
>                 if (ret)
> -                       return ret;
> +                       goto remove_domains;
>         }
>
>         ret =3D of_genpd_add_provider_onecell(pdev->dev.of_node, &sps->ge=
npd_data);
>         if (ret) {
>                 dev_err(&pdev->dev, "failed to add provider (%d)", ret);
> -               return ret;
> +               goto remove_domains;
>         }
>
>         return 0;
> +
> +remove_domains:
> +       while (i--)
> +               pm_genpd_remove(sps->genpd_data.domains[i]);
> +       return ret;
>  }
>
>  static const struct owl_sps_domain_info s500_sps_domains[] =3D {
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
