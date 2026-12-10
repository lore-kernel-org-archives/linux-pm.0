Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925647;
	b=SOoLUxDTdBWlfsSRpycC5tZpMluDdRrdNdA2CLjBaUQGncCgM/QRWE6EeEmzKrh8tU0p
	 GfsxLWJP7U0x3QvX0f+6ekZRRmDuO9NkIOXYfKbk7EQgJO9nNRDX/ZQWoOrOhj/sjoRtZ
	 gZ3ng8cofuI+qqDyDMhyan0HAOXSPa2lRxGVxKjv0f7t+0Z23GoZbiNRuUwvPUUC6Mn8K
	 DHcRvo7q6U8m1Lev1Olv1Pt86q/x1pGuqCBys1Fdxk3pIov31dkUwRgtBG9NwXsOhd8qm
	 UezAYcWAYbSsM4mBkXYlJ4BMivd4tTeERXCCNaeMq2JAyvsiG7YJPyYt7dSFe3PRwJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925647;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v0oFcCtdsNbm1lD3JPHavTak4a8mc5cJeJk7RpikBHg=;
	b=NxCkYCH2v7Mw+50EMi/vk/EmPzkZ1BLfEdLXKzNyuAmJZ8BNK6XCtlqj3ZYGoKOnsFSw
	 W0cpR5yg0j8srubIWc6GRZjl/gtL1pGS1IOppSXSOTY2G9BMmLJAWbxUxves55y00HKlt
	 ppWlYDTh7ynXTyCcY75zJFZpkLyPpHRXxJT4mEnton+ieygFnkxOiz6JUEkh/uX0GzMJf
	 I+i48kZnfMguyBVNjT4mDGFUh0YcXaInTej2mdsK5LxlSJrehXXV5qhwYdHCnO9L9gvUg
	 kU3wr95XYeT4SvHhyo6RfSZV6fRVctFNuYdM7t2rxSYAzAc4gOB2a30YFtZDa0TTQuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bbNqBHWy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSxQCO9z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AF8606A329
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4AF8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bbNqBHWy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSxQCO9z
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEX2kG3228420
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v0oFcCtdsNbm1lD3JPHavTak4a8mc5cJeJk7RpikBHg=; b=bbNqBHWy1Uvp2UjB
	GTxDznr+C1wDKqTNWZlfnbOaBOZVwpV4nt7OXxt9zHsx+DItL/RclVwsvQ/REUr0
	OkTd2R0r9ca1lwxzHRVx/y2hmn3J2kYlllvEIVb6o4EwQtGt5U5l9FYUqtLf+qdH
	wtRTPyqQmDnIHplIY4mglT/YdTfwfc004aQBTeVjdPN25Uinpy1CHBqxmuLvD3FE
	S/N1UTDm6ZC7er+flG4GTKFyibLBGyWRXRj/DvFYRMVD5RaWZteb53LrVc6SpS83
	QxU6k/r2+o4oJVXU6G/ZjxviFDvrb+wnAmC6DMMWtMAfJY8glDrZgV/Tkk9FOb8J
	Y48lNg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg97hf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:45 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b930598cf0so174783b3a.1
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:00:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925645; cv=none;
        d=google.com; s=arc-20260327;
        b=pUbRBQcc5mA7CwNWkqN1HU6YG7YeapEx7YNung8xkdtiwYEL/PhDXzH1dxvd+RRUnz
         LMfLPgtkW2ahwBslMsKWB28Nui0iWEEd9+gfvLNEXm7MnZfCcIcFf/nBnCyJNkhjRIeC
         qSmhVaUkkjB45HnZlStBFlRm8FpdJ4jgnN/40c5B70HvWs/NYN1c2vImpdw/ITWwQ6za
         gqR4C4TjHapnFkOu6/Q0bKL6paNAcfg20n+nOCTPAxlWPtUnx0LCkDuIzDdwbaF4iIrE
         6PK6N7Hewb90ixfNMl6TFyptWrcxRB7gKYaGRCOB2/7svvMxkb54FpsMBt5AJk0mNRIc
         +XEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v0oFcCtdsNbm1lD3JPHavTak4a8mc5cJeJk7RpikBHg=;
        fh=ZaHcVvXjmDPXQfTpXeWs4kkdQW4IMNvtiUKL3fu3+rA=;
        b=ikeAMy2p0HiCLxWrXFoZQ5fAh/5e8gySjeCmCZ861tB+TH+UykLhX/xkar9CRHTIra
         PFa2SknSiXbAIzB7WvR6GHg/Fn/qT4oZnt0f8BJ3RtfSNMH3x1HowHSw9E7v0uT3B1NP
         z/W0geG/TyuXTpBU7hKVxyW+2p0LKhxSCrA8ng4wURWS1O/yoxNp8Xzlugk/OPEQwoA9
         +9R1kzYzbD2OlNjf03MkIZvFL9iIyC4VQyBAI5dKlf3bGFlo3+yFWDen13m0poF9raqm
         8UWgdM+vm1r7w3Ltn/CRztWx4V11U/yDeUCKBlu+vD3B2gdwZZoVB1CDavT7sA4Pa8Xi
         S7lg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925645; x=1797530445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v0oFcCtdsNbm1lD3JPHavTak4a8mc5cJeJk7RpikBHg=;
        b=gSxQCO9zxr8/vpgwg0W19squd9BHNJd4G0KW/PZQDIBdutRnp1p0oDQpR9ugIYued8
         hUaovEK3OJNT0DLNZDGRNQps2ppVm/v7oAhLTvWHmLIyeXnmuc2wgFmL8mDiXxIeulI3
         Hp2FYxRkjlJu5ofp2iPsQoD6+g9l2wjlhFPYqVqWGS1QIzEK0ZNppxe666UmS7IAf8hC
         QI0zZd1X0T0nUDSTB5auIWDkEqBNgrpxof6lp5HLPc7O9IW6aVFLlfv1GIea3zV2I0v9
         i1ypFo5+4uZQBL+D5OhM8zfZQdPKsP6mEcaGTgOWa4dZC4gnPkm0FolidtgxzuTvP+gc
         SOhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925645; x=1797530445;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v0oFcCtdsNbm1lD3JPHavTak4a8mc5cJeJk7RpikBHg=;
        b=pABPQoHXOHMZvU9tFZBzaqTITmrvTVcIxNAlbZQb4En1xDogMdbxA0GJFMS0MelnrE
         /BLHGzBH+nPfNQFiv1m/UT4ADj8yHlBpoeYfcIBtnwkbEk/V/BsjOlL/QHtNfQB3tdkt
         qTPdQlpwGAXdMTCdLp5Wbs5miPcS+FhST97Hord0AyByHwk8Nt7alGvjaiibdIBsOo6z
         fAiwlzVFLhO4wP8yskofIBCVbXiS40M2SBpP8djRL4aZ/Vj1/UtQslC6kpL38pOpIA4g
         YxsbDVpZ+sXp4V+kNAYn7jGl3/qQ/MD9ymcevd26qss06VWWFYRWflM2Qu3AgfEU4RwV
         UUtw==
X-Forwarded-Encrypted: i=1; AL+hErFH3VwGNiA4THrE4O3CqxRDvgW1Jw+QBC/pxY0St5yF/RrDbXLTiAYvIDXkYtnh4iBiwbk+4cfHMA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE9zSQFwqbEgSbBlswio4I4zdHauRCiHiHkSOYP1Ay4QGb7k1zj
	R+O0aVMo/riohkuC638K2Ru37haM77+w0cZVSiQ94b03DTtW+idJzoRjvB/hY/5T3+rkgFglGyH
	xHKKyXi5Q3Hz9DRXQwR3TRhds32opiA8pgg01rrQ1X1Htbddy00dEWi4PtkyN29bfjI4ZbvOQkm
	taKY6/GZM08f47Gneoe5FJbGpr5xqfG39WXOHE
X-Gm-Gg: AZFdTZcQhiXfx/WyDAAqI373K/ui7L3ISNtUI/04lPbZewm6MgNl0m/M2zMRwGapFQt
	DsQnnhC7ojzjEJOcC56aqlEhP1E+elPxJUEgmy3fOTl+yETscfWuO5KwXItaLp2U0lA8wCqcO2m
	0c7znTRx38fxXwOL8NbfQq4RLP6AkUYbDG2OmokyN2mXw=
X-Received: by 2002:a17:90a:2ca5:b0:3b8:95c9:c467 with SMTP id 98e67ed59e1d1-3b895c9c73cmr2880311a91.42.1796925644495;
        Thu, 10 Dec 2026 10:00:44 -0800 (PST)
X-Received: by 2002:a17:90a:2ca5:b0:3b8:95c9:c467 with SMTP id
 98e67ed59e1d1-3b895c9c73cmr2880270a91.42.1796925643713; Thu, 10 Dec 2026
 10:00:43 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128110222.875356-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261128110222.875356-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:30 +0100
X-Gm-Features: Aa3M54pTUIDrOzAHBeVJ7VxA09vl_WDAfrJ3mYPP078HVNF1RoesPbg8NOE5zUk
Message-ID: <CAPx+jO9otLAbvSYUmAmVsCGLVQaNkqg0EBV8PHddxMdvm456tg@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: sunxi: Unregister D1 PPU domains on driver removal
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: ulfh@kernel.org, wens@kernel.org, jernej.skrabec@gmail.com,
        samuel@sholland.org, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
        liguangshuo@mail.sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXzeqzs9Kw5HzP
 tbqRb859Kb3p8oZvwCBS6TqM0cOneAtb3R+6WC3eKbfHc72wXt8P8/NITIJIS7P0EAYpvyVZOpY
 CiueVpHF04oGKxN7THWmDLQg7zeHRUPEeo4F4EFqBNMZ8qL4T3r0bDgCUQCa1F8J24WsHt4MtUG
 UJdD+9AtY7zkdXgmdFgxrWbVi28ZvDmMtV+C+X7Bkb/f+qELgw8AcjlH3DA9r9rb+h6EgVNMZ8D
 FW3YK7XhWQAtLbm3JxB65S/7+55uexdF6246w2MbcLdmwChGrIo5FoZu48zpMP9O6K6WdvOECHj
 AnWb/wuE+iDAaUnigtw3kxPg7ZqlVP/2k9JeOt9K2TN2LaO7h3E/Dpx9sUbOQfQUN8n1sbRNvs+
 lIEb0n4ef3icMpDNPTuYyXgYT/ojMgUsWoRG22N7hu/AwZEWscZNitDei+LtVJFsktQeV/PLLK5
 6iDDHfNRNd0IcYyngsA==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1ae8cd cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=4u3zqU_lj7E6APEg09oA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: GAsaAygWAkc4n97kqqX_rVmAtuMvOo95
X-Proofpoint-GUID: GAsaAygWAkc4n97kqqX_rVmAtuMvOo95
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX4Co4NE7hj/+C
 D26K9LZusHhd9p8kRjimnIoCq4gWUvmn/efFDADP6/jjxukTCnxD7xlDCFIyhXqWeoxpCb/ntn0
 hj3Q3WiHkLKDSiLjMOrW2w97Tx13P/k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Sat, Nov 28, 2026 at 12:02=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:
>
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> The D1 PPU driver leaves its provider and power domains registered on
> module unload. Delete the provider and remove each domain that was
> initialized. Also unwind these domains if provider registration fails.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 0e30ca5ab0a8 ("soc: sunxi: Add Allwinner D1 PPU driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/sunxi/sun20i-ppu.c | 20 ++++++++++++++++++--
>  1 file changed, 18 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/sunxi/sun20i-ppu.c b/drivers/pmdomain/sunxi=
/sun20i-ppu.c
> index 6af1dcad4a76..7a539e09f614 100644
> --- a/drivers/pmdomain/sunxi/sun20i-ppu.c
> +++ b/drivers/pmdomain/sunxi/sun20i-ppu.c
> @@ -99,6 +99,19 @@ static int sun20i_ppu_pd_power_off(struct generic_pm_d=
omain *genpd)
>         return sun20i_ppu_pd_set_power(pd, false);
>  }
>
> +static void sun20i_ppu_remove_domains(struct genpd_onecell_data *ppu)
> +{
> +       for (unsigned int i =3D 0; i < ppu->num_domains; i++)
> +               if (ppu->domains[i])
> +                       pm_genpd_remove(ppu->domains[i]);
> +}
> +
> +static void sun20i_ppu_remove(struct platform_device *pdev)
> +{
> +       of_genpd_del_provider(pdev->dev.of_node);
> +       sun20i_ppu_remove_domains(platform_get_drvdata(pdev));
> +}
> +
>  static int sun20i_ppu_probe(struct platform_device *pdev)
>  {
>         const struct sun20i_ppu_desc *desc;
> @@ -164,10 +177,12 @@ static int sun20i_ppu_probe(struct platform_device =
*pdev)
>         }
>
>         ret =3D of_genpd_add_provider_onecell(dev->of_node, ppu);
> -       if (ret)
> +       if (ret) {
>                 dev_warn(dev, "Failed to add provider: %d\n", ret);
> +               sun20i_ppu_remove_domains(ppu);
> +       }
>
> -       return 0;
> +       return ret;
>  }
>
>  static const char *const sun20i_d1_ppu_pd_names[] =3D {
> @@ -224,6 +239,7 @@ MODULE_DEVICE_TABLE(of, sun20i_ppu_of_match);
>
>  static struct platform_driver sun20i_ppu_driver =3D {
>         .probe  =3D sun20i_ppu_probe,
> +       .remove =3D sun20i_ppu_remove,
>         .driver =3D {
>                 .name                   =3D "sun20i-ppu",
>                 .of_match_table         =3D sun20i_ppu_of_match,
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.43.0
>
