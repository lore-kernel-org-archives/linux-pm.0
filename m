Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925666;
	b=1Q8wj1kuaRclhqv1vp26lVpUpCTRuAbWwQo2mL3FGVy5u2wm2yfAyWaPC4cIwde9EbwK
	 j/w0eWnGHJvrNCAin9j1de2zVsV/ZR0RGQszt9p6804sP62qvdZUNVump1x2gKx0osqNE
	 ycDm7rAbIo5NNpoZMwEW9ILWJERDvSVR80ffe2bbmWXN3Jm1Ki89xmyMD1Tz/zEuetUVM
	 BA2j79CVLcy7HqtIQ51hOzHby/QEsBNnzIw+HjroZ8Jxxt092cj5u/xhftUaAj7VP4k3Y
	 V6hKnaYKuler1OZomUrCjGD8chf7EOPGi8+/GlA6+UGd1ySuSwZqLhw3IvK3VMQuAbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925666;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ESr2ha8a9qJnyLa8fLWRJVQ+Wep+rRsyOLDRHNd6KsQ=;
	b=DMloHeAptmCXippEAMvO4NtUqUZPzxrq0oM4xPOLyy2DB7fQNTIJDsISQOSLbMrVyPHs
	 bdU/N43vAWrEhzZTxse7rahLCly5H7vJEc4i4q6a+krm3nuMjqjFjCLdg930FKwLJDGYe
	 eEPqzeJJ4dVxmYLeTkC+JsU0/4KmB7FnnoedtsryUvOwnwRB7noLpzERWGDAeYbUFPY2D
	 AP62Hn/EVUh4qoGL7X782ejFaE+8kU3XUpnG5iE8qdMYXbZjgFuH8rqsKFdN/41GYYTFl
	 OdquyX+pQVy9loU4LsGJMhqNULdR2TXj6I9H0dM4Elm5VgS9mu6+Q6LEhNZ4oVEEwAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lqaitKYa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fAWB1YSq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA6E606A330
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CA6E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lqaitKYa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fAWB1YSq
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUhAD2509833
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:01:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ESr2ha8a9qJnyLa8fLWRJVQ+Wep+rRsyOLDRHNd6KsQ=; b=lqaitKYa5/YdAUkX
	OI2+cActCNklF2uRQJvw76tj1voDXLjcRV1LHpRx7HQjbIYe2u8vKRcomSOypFBj
	LPL0v3fv3PkwIVE/p/5tNitbKubv3K5HcyHQFF5TArF9mDZQo2DsxO1YNfPiIOHR
	vsVoX2dstA5gCjuPkBmP78uwK53NFBoP2r6gTLopjHTvgipkH4NAnh36zdZyh6vu
	BhqGUR9KCRu+MdTafSclSfGXNHJyTRAXwVGbA8QrU5m69oKIsg6x2zuR5iO1qEee
	SQtAGUX3fSy9S052K4BZviT+a4T71OVHDjLtaOkgVDe0J+UitocV+nPrZQX78W8l
	1Q2z1w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1ehf8f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:01:04 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f17334f36fso24367485ad.3
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:01:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925664; cv=none;
        d=google.com; s=arc-20260327;
        b=CNpwyQLpoa8hXXXMwAuDUl5j8MTEze+ks+Y+kFmu3OqNWt42jQobeEsTQ1OZAIxTJp
         Vzw/iR3/Gv/bf9mToG5mV4wZMKeKDLZs+PNnYh9LrldQydLf0LgmlwjCl6aZB9v/cyGn
         QR/jJYkiCpqG2Jz7Bo9QW73kzzAtowGVk4MFWoDndwwrnPYhZTZvodUoOYykmczWDeaJ
         S8IRVVNtUeewjB4pXH21te+I73IyTpDCi2f0R/qMtJBxhyj3WHzdHtvNiylRXEfBa+x0
         +yCSJ+T0DiqFWyhl5nJRShbFJOaWUlx979XsDt5OXM5lUf0VFTYEgQp8Vp0cMb5faaxj
         6gLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ESr2ha8a9qJnyLa8fLWRJVQ+Wep+rRsyOLDRHNd6KsQ=;
        fh=he8NSEagvCUMTorPTzCpB7WVWU1znRR48GMVDgKJYrI=;
        b=sdckHlJ83+jKk0OR+sta5DjjgU1HYrkUpak86TkIRN8vTM6dEzprpHBW4jIQe7grbh
         EZNjwICC8uE5G+jVDUrSloCi7wj+mfR/ehnmM7GyB+TZTyN+TOEgrDbyUUKiIs/TmKCA
         4XevExpLovRyKIUhPSK0QW3npse/8G6EKTYUGzYdMfKCARjQrsGWdlyIb/mSHXX6F1Aw
         kz2pj2r9/qlVpIc11C7gwWYSj4hp6qDVsuyMGcK5/LGgK0Ap9eabhVZatIeIgGaTE9eI
         qX1+yg8pXE9nEdnVNwUs7FTc5acr9HhQD91Sr/FeDXSQtJBIeVjQHLEi4xz/HIpc415e
         nDkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925664; x=1797530464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ESr2ha8a9qJnyLa8fLWRJVQ+Wep+rRsyOLDRHNd6KsQ=;
        b=fAWB1YSqRt3/VZ5FIjLdk+Gcs1CCuLm8fBCYOQI2fgEBI88fZf8YpBKleJvr1GpvgF
         CWPKEsd9cRQp9QccIhucl+E9EkLa3PvMUDyqUhHsEiUWBL7vQoIILh3YutVOJhvpO1P8
         NfexNvTm7AQkm6O/IK47k2/srcJ6xuNApYkLy1w1XCgre9b+qk+sqjYL97sCc8DrbWe9
         Gz23aULJLPyXMWKv8NcG/lfSal/PKlVP5kdAgBO4EazJhozb8NQFLVJXgeOHYTGUZIQI
         zWzq5e5CQuPPU+VLvFNHC9eQPNxs+YaTGBD/1JTvoaFu7KY+4R2rdw/4EiuH6Vd9OJOP
         gPbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925664; x=1797530464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ESr2ha8a9qJnyLa8fLWRJVQ+Wep+rRsyOLDRHNd6KsQ=;
        b=oXt96q+zLnn6e6OKPDqXqlFi9jL4TXX9RV9IgoXXK/rjUuoIKwTY4nFffmnOXWhIT1
         DP0FrPukYPRPehk6h6zCvUQDEM6yO4lFsPnvAf12nNZSBtz9KWRBIHMrLrRfk9NK3MGw
         BAqKLv/YdFzmHtr2t3YF0iVVaZODKr0NwuLFHeNHVNKtop9nHTA9xMKAah/jkxFFFeBN
         wc1G8Jdp0tBOGXjTXp6TD5iA5AdFV+Zu2vUONGZJLdnjMM3bUzZhCbE7UuWW9NRC78T9
         X45UaoSnia0FH5ie+sMelLlaf8GEWXsv46nKkToZJCoZ6o+ULshAwakKdLq+a+Pltvt1
         nGNA==
X-Forwarded-Encrypted: i=1; AL+hErGf3M3huqW6Rqn3nJRNOlmgDzoX40pSbBjw6WByUjBx9dQMF/0DWpoHwFyaH0jgFkOfOeEiIvCM4g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHhBvDCIMIqiC7kdA8jESNrGQYoVae+B59c0l5wBBGHDtS/Ox/V
	AE9HAoSsBv9CQvVQuTxrQCwiV6nvcDj8lGGJ0kpQb3nDLQkipMY91HwYbF9sqobEtNrbDOZ4207
	4iZRHnCsE2AJhDh87ToXL/EcewwpDxRLzEBqXULDVkLiHS6pCif6uxlCqe+QrDRn1eSS7e7KBY3
	BnDFv38wIz2MQA3ucNPY3uMbjQC9JHeqWe+oMQ5OYDFPPR
X-Gm-Gg: AZFdTZfAEInUIL44FGTYmBPIiaUGhdkntjmEMuuPtMgLxDMp1ccb9LyXUf3c4rik7P3
	g73uz0DamffTTfApE/bjrVRYlntYhjuOizGqO/mN/alUuYeniRxo9I9T8cayhMxlyt7dFtzCLti
	V2P4J/XUHlQueHTa0JFTy77Dt/LYbKMf6UpioKa2Yq5F2BIB9qSq16gIQ2LQ==
X-Received: by 2002:a17:902:da89:b0:2ef:e864:e0fe with SMTP id d9443c01a7336-2f47b7f33e2mr1567455ad.25.1796925663376;
        Thu, 10 Dec 2026 10:01:03 -0800 (PST)
X-Received: by 2002:a17:902:da89:b0:2ef:e864:e0fe with SMTP id
 d9443c01a7336-2f47b7f33e2mr1566845ad.25.1796925662844; Thu, 10 Dec 2026
 10:01:02 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179598034233.2.15063208684049946861.pattern-ext-127.22@gmail.com>
In-Reply-To: <179598034233.2.15063208684049946861.pattern-ext-127.22@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:49 +0100
X-Gm-Features: Aa3M54pg-IepLPLDh-SoOo3lFTf9QAad_IYSGL9Dl1mxTiE5LZfL97jsBe3-Tb0
Message-ID: <CAPx+jO8b9YibiANafkVurFTMZxfuVv8Kw1MOzeJr8cC6fz5JYQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: imx: gpc: Abort power-on on reset clock failure
To: Jiawen Liu <liu1298662399@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1ae8e0 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=pGLkceISAAAA:8 a=5tpE74kzeM99d_dEk50A:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX6/tU9hYHnnPD
 kSk9NV22N5l5GMx+AUUJUrl53AxFYe1/movOz07+m14W+Z4YjGRtPqYKF5mtopf/T0vko9Jhflu
 BOU/Fkw9fO3jO+JZRsQvxMFyWjGVD3A=
X-Proofpoint-ORIG-GUID: GF3TbFQah_7kMo00hSIBvIiEb60vi19Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX5UUeGnP42kvJ
 L5/pRCXwtMoqj9EyAgCgfinI8gxd5aBsahCgktv0zi/+qsFFQeyOSQDBdjeWpXJ9yxSYsvv56TO
 LnoEnn8g4wQo2SOLFdxRNN9xM7CtmPkbabcEkFG2f6poDiAVBrDw6du0pnjRzACdczx/G0nc16r
 yYar5MOE0SEbq6mBtR+HFISmdyPcGzt/o09rTeB/RFUbeSGZ0Oy9cZPQupvHVJvhnJOFGj+jm8n
 mln0y0anKhalkKVXAYmju+xctnCRTT4LAtO/smGDs7zD9b37SguJyP+i1UYQHPmsCL48jfcf4He
 BiM0BPaqwXviAkquvuIT9frOWAvEHKrzX/vDwsrpbOaPyN8kXq0d0Cn6HmfZP1gSAKwHd1ZDFUw
 2fywxP6ILiqpGdW1pGAFV3usp+pUnbA5xzjTZxbx+LW6/1NqwDOIOhi3U9unXhiYpEa0ONhEIb2
 FvMCtN2iX7H1XLUkZwQ==
X-Proofpoint-GUID: GF3TbFQah_7kMo00hSIBvIiEb60vi19Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Sun, Nov 29, 2026 at 8:38=E2=80=AFPM Jiawen Liu <liu1298662399@gmail.com=
> wrote:
>
> The i.MX6 GPC needs the domain's reset clocks running during power-up
> so reset can propagate to its peripherals. On i.MX6SX, the PU domain's
> GPU clock can fail to prepare when it uses a PLL3-derived parent and
> PLL3 times out waiting for lock on first prepare. The driver still
> requests power-up, disables and unprepares the failed clock, and reports
> success. The unmatched cleanup can trigger clock framework warnings.
>
> Abort before issuing the GPC request if clk_prepare_enable() fails.
> Unwind the previously enabled clocks in reverse order, call
> regulator_disable() if the domain supply was enabled, and return the
> original error. Have both DT initialization paths release their clock
> handles and return the error before initializing or registering the
> domain.
>
> The tool traced the error paths,
> ran git diff --check and checkpatch, and built the ARM i.MX6 GPC object
> with generic PM domains enabled and with PM disabled. Runtime and
> hardware reproduction were not performed.
>
> Fixes: 00eb60a8b4f7 ("ARM: imx6: gpc: Add PU power domain for GPU/VPU")
> Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/imx/gpc.c | 28 +++++++++++++++++++++++-----
>  1 file changed, 23 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/pmdomain/imx/gpc.c b/drivers/pmdomain/imx/gpc.c
> index abca5f449a226..d881e4d61a40f 100644
> --- a/drivers/pmdomain/imx/gpc.c
> +++ b/drivers/pmdomain/imx/gpc.c
> @@ -101,8 +101,11 @@ static int imx6_pm_domain_power_on(struct generic_pm=
_domain *genpd)
>         }
>
>         /* Enable reset clocks for all devices in the domain */
> -       for (i =3D 0; i < pd->num_clks; i++)
> -               clk_prepare_enable(pd->clk[i]);
> +       for (i =3D 0; i < pd->num_clks; i++) {
> +               ret =3D clk_prepare_enable(pd->clk[i]);
> +               if (ret)
> +                       goto disable_clks;
> +       }
>
>         /* Gate off domain when powered down */
>         regmap_update_bits(pd->regmap, pd->reg_offs + GPC_PGC_CTRL_OFFS,
> @@ -126,6 +129,14 @@ static int imx6_pm_domain_power_on(struct generic_pm=
_domain *genpd)
>                 clk_disable_unprepare(pd->clk[i]);
>
>         return 0;
> +
> +disable_clks:
> +       while (i--)
> +               clk_disable_unprepare(pd->clk[i]);
> +       if (pd->supply)
> +               regulator_disable(pd->supply);
> +
> +       return ret;
>  }
>
>  static int imx_pgc_get_clocks(struct device *dev, struct imx_pm_domain *=
domain)
> @@ -191,8 +202,11 @@ static int imx_pgc_power_domain_probe(struct platfor=
m_device *pdev)
>         }
>
>         /* initially power on the domain */
> -       if (domain->base.power_on)
> -               domain->base.power_on(&domain->base);
> +       if (domain->base.power_on) {
> +               ret =3D domain->base.power_on(&domain->base);
> +               if (ret)
> +                       goto put_clocks;
> +       }
>
>         if (IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)) {
>                 pm_genpd_init(&domain->base, NULL, false);
> @@ -207,6 +221,7 @@ static int imx_pgc_power_domain_probe(struct platform=
_device *pdev)
>
>  genpd_err:
>         pm_genpd_remove(&domain->base);
> +put_clocks:
>         imx_pgc_put_clocks(domain);
>
>         return ret;
> @@ -375,7 +390,9 @@ static int imx_gpc_old_dt_init(struct device *dev, st=
ruct regmap *regmap,
>                         if (ret)
>                                 goto clk_err;
>
> -                       domain->base.power_on(&domain->base);
> +                       ret =3D domain->base.power_on(&domain->base);
> +                       if (ret)
> +                               goto put_clocks;
>                 }
>         }
>
> @@ -394,6 +411,7 @@ static int imx_gpc_old_dt_init(struct device *dev, st=
ruct regmap *regmap,
>  genpd_err:
>         for (i =3D 0; i < num_domains; i++)
>                 pm_genpd_remove(&imx_gpc_domains[i].base);
> +put_clocks:
>         imx_pgc_put_clocks(&imx_gpc_domains[GPC_PGC_DOMAIN_PU]);
>  clk_err:
>         return ret;
> --
> 2.34.1
