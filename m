Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925653;
	b=FVh6usUjzO8OuGgQK7sNPcHNbJXD2GzPWVKBGV77qRV9W/Go2f/vxvzX+A9ub9QRZRCA
	 N5mgK4+92Bh9dZ5oZJsoRCU2jB8+S9cww95mqo1vQ+Hxl4kmJIypn6GnllgTAgJjsg2rv
	 pGF5pEu/jQtCw6bx267hKTHtLH7Qkg9/b666zBCHH99KnVnx5hG95oV1WjMFHz+06Xd64
	 70S5F+F7HMwuq48sVF+xYphk8367pA/C+xjOSeHg0Ab8v8jVFTHSdtir5Gq97wUbF/GEE
	 IyJQpe8yVWzJ6+6n37FLyWZE3+V0zxWh3vCB4zhJRchp/wNCLpgM6Sp2yPlDM7MkI7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925653;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wOXu6qAO4hfCDG6/xRiR7uildVSQbK5Mcczfy/hbsDg=;
	b=26cOgPP0mO/E2zGKlsIO3IveJV4DEzBXi70mKwLe4LBYfEdd8+6SUQRCyE4S6uznIZpe
	 hqEhyX/roB78utKNnWm1BWtsODdtBjNbF4nwVTiCxd9uaTM7RUAD08MBYiVBvasSamXDt
	 dNBz+wC59FmRwpF8bXxaNnf/1o4q+dY33QAThgbgWms2n7eli3r7/6dZJqHBf/b4wFMPK
	 gtJKW3MGW97IbM756CmkFwzMI9fhzNkTThlKUBJCu+2KUJVda4346RyxMlLztPzY8SgOR
	 ee9b8RSzxsqN3B2L2v1UsEmadlaUk/msJpBUJcdb6JDwFpJQgv6bH22TiPiAHKLhxbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ByQvEWDv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S6pw+rWU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1B3606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A1B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ByQvEWDv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S6pw+rWU
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD4hNr097729
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wOXu6qAO4hfCDG6/xRiR7uildVSQbK5Mcczfy/hbsDg=; b=ByQvEWDv75PEBZPb
	J4MJn2Xgy0GIBk5wWEHNlFos3dE3aFrhnRoDjkFDREhy1P+26Oj2A27fudkn/NN6
	XO+HHyfmDVU7GJbU7d33x6V87H/Mq8laW4bxro/tCvkIkfYCi7jDO0cK8iJshHh8
	0SOkef8NZHCMOaca9n/rWFmBLMJ/vzyQh79uzvMbTnw5yGnGUxH6fF4Z7B4QPSFJ
	yY6dsyKn6NhUDepE6uA5pAOoNGP3r9lcSozK16KHWNCLLM/7YGo3cdzbUqdr8U6V
	nKSyUkXjrKH6AM4T7MtvfmUeBK5Xh0KE4uuZI/hHUS5WyRUuD9Ao7P4Fxt4xG996
	B8VKsA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqngjvrv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:51 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f05c68629cso21995315ad.1
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:00:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925650; cv=none;
        d=google.com; s=arc-20260327;
        b=VPUh0eRFR6rSHS1SOfaJxR6nPc8ek4u557AiP4XpsqlbO0bKIq8HlpW2xpt/iiaqjc
         Patn+6SFjTb1MpqB5rgc8GontVv6mwdKcPaRG6CEboCzLsba22E9rhjUmH9rS9NaD9Z2
         EMCy1cntkYeDWdq4To3HI4zJiTZQFLdVLZa24NPHLUMe5ZqMSiWDZ7udc6oq7NnNNMBj
         yPmQZHewJEVtniU86hOFMgp8roW6PKM3sI/Ealc7DyaJ/5SZSITa53fmEfFxCuhTIc53
         rxw6dkeWvHIXmIlxixeh2+5Y2jzizakPVxYrYgulGslwxiXk8QvNFCRC5Zf0O0FNF/TH
         CrrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wOXu6qAO4hfCDG6/xRiR7uildVSQbK5Mcczfy/hbsDg=;
        fh=eJ0WC7iXA+Q7m+A7Pk4zuKjGbszueURJ88O9VOxg35g=;
        b=TkoPUqSrSpXuWkgwgQQ+/olkLqMdh+rAmVZwwKmdbXPAIMiBDu/EGY3n7+6ZlvbIAL
         JZmk2hboaNAsqR3jjY1WDhByxvE0//6jMfr+Is3mDHe4a3uG4rmArEaQcqrVcNSQDCzz
         LNQPB3Y5ZPvUSrz0kXQaptGwHnv8gsJyITU4R1cSx4oJ1rNUpZ++gLher7bYTm8F6GVB
         LtZd/1cM2QpAEEZWSPDPfa8QGnqcYX+aAQbSDWZJGYhgplitCif9TpX5uOAeqKjnQy4y
         8BtnrKEyeKCKzhH7cNVoLJm3QphVfxS54LMyI+i5z0r2FewNILUR2cAfKJgXSPC3FmPw
         lDSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925650; x=1797530450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wOXu6qAO4hfCDG6/xRiR7uildVSQbK5Mcczfy/hbsDg=;
        b=S6pw+rWUu5JMJQnV8lnHc6O0qmr7TVoTHGMcQR/J1esRRGNG9INynrcD6vlYsp4Ja0
         d2zokNA0rAQictZdkGeVFb+VsfVibEiNOEBjfcopG1zu8YhHSOLblpfc0nmbDsMTO56A
         4fyj8ntfPF6iSKD/at14re18e7zYnxRHNTMjk4uK3g3JOuWvM47exx5cX0WYLdlUlP4Z
         9BufZX5z7hXH8dTqTOMa6AWZ+ERG2QNICSi/qnJwf4s7zdoHb6ZslzOucxKpUDplP3/B
         pDRpwTpoHuNlewdlBGdbfzGx82BRJMLCeMz2X2cNvpGlEFvqECuto5DNCYaI3GPuMkXT
         v6vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925650; x=1797530450;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wOXu6qAO4hfCDG6/xRiR7uildVSQbK5Mcczfy/hbsDg=;
        b=rEasJGFqGFSGOJOWBPgn6PXuI8t368LppB38PxDmJQkwN6Vaw7qy5gWEPsg1OIgv8U
         bO578eS43OSmxSrAbPPY5virO/1wq0qFOAxbbes6m/cakgNLd7swUwPA8Ui13fG7Tlfg
         M2XRuRX4auHRdKfRo0uSwQPD3aaD/Y5GKM34NjZ8VbcSYrPheZIybce3DAItqKMTqwAN
         ywrudGqYpm6rwzTtIONAJsytXan76DlhNWtNFAsTrO5yBAHelTlpK3WR5ZKhBB7Wbvcq
         8LRPE+RzUiQfv4vWhFD0N3GYY+XFJl80Q/ewBavFrVDNSgJ8hTRBJ/0edGjz7hHCNl+s
         1hWA==
X-Forwarded-Encrypted: i=1; AL+hErEj9LUU2Ol/LH8YSt648OgsKxVW1Gaf+h8NLFOw2lkU0nji071jJbnorFujrvM9EbpBzaSIyFW9Hw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGWDA5wOgBXCA20rQWBtScgvE2UYXJV5h/q0+KxUln8aTzaaDNM
	MdOGGtGkStuj59ulA6QueZS1MsE+65v/GHA+mz0iZjn3J3/hnKHiI5EEuDHczKXTTa4X7hHvC3Q
	Kvc/WshGsrCA3aa9FKIeDXnEI5FNkU4149w+NhUfvJmJ+mLfRoMBd2HaxO+VEdFgvww73XO5HSL
	/dFSIH9QgLs+jc0kdMd+3mqoFav3G7OSb2iZCj
X-Gm-Gg: AZFdTZf8oC20Ip+5gUGAm5yHSVe9eCWSPNJ4Zbj2flmSCgonRd1OUvMeDqfrdpufUS6
	XMCZq2xa5w//vV1rk/JET+NjTCPjf2rtClsW1I3IiKyRD02+M0yTljC0HbDhPbBhBM44/KsWibp
	Xd2FtqxzwvMGmTcoGjxI0oEAK08O9p8PjSY7YsefD/clQJbK2rIKU/w2rv9w==
X-Received: by 2002:a17:903:4410:b0:2f0:943:118c with SMTP id d9443c01a7336-2f47b8f4614mr1830445ad.25.1796925650052;
        Thu, 10 Dec 2026 10:00:50 -0800 (PST)
X-Received: by 2002:a17:903:4410:b0:2f0:943:118c with SMTP id
 d9443c01a7336-2f47b8f4614mr1829995ad.25.1796925649500; Thu, 10 Dec 2026
 10:00:49 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129094734.1691703-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261129094734.1691703-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:37 +0100
X-Gm-Features: Aa3M54riPsJF9QdUHgjknCALLgjDQOkbactgTH3zjJU-IoZURAKNTcwMVT7p2q8
Message-ID: <CAPx+jO-SL+rm0RB1jO=HOf12WRyjuBMBY0zeP8bDS2m5PS+wug@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: ti: Unregister TI SCI power domains on removal
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: nm@ti.com, kristo@kernel.org, ssantosh@kernel.org, ulfh@kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org,
        liguangshuo@mail.sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: 3XQowrTfBu3o8XpT50v8pDOaldwBE2aq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX9s1AdXqMxWW/
 nfBuLi4LkDt6M9bt3OcM6JWjVgvm3Ie3FDP0g2s1EcCr+YANYl+rPtwaaq4Q6VLyqsQ3bBR6/GH
 j3n/Dp9N93PHtNqjGbWm2J5sdg7wsVAHgjNDUB8KVRLe5nIrDKMxxJPyNLgLg5mW77v/BO7aQII
 ZUuiESVRK4FYeIvTY9Vw6ALPA1jkRyyVfA9hqYAHqsYPl1lx/9+YxbJ9s8hhl34ArQjAs/z8mgI
 enRm8nhHRBdaoF/WJuZ1PP8PSOhNEPJUpxELaP/n5eAQ5LHqCP20yQf4fXUWEXTnpZmjysD4ued
 ulof/fJRwgjavcJjIwf2aE7wfrd7hL91yisyYMrlZIWdTPeSiIxWsWzFBcsba4DeMX0IwZB8mbr
 NHjB09F+vPAPvjwC6xookgGQSc2A6cow+hDv3/CCwcc7Kuq9Ctyy9IfR8E4k96FEB+Ld2HgPC1A
 4uEmmutrNrJkEX0S6kg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX7KIq7LHvD6cA
 dH5w5qBjmTWcIB+Cl05I3SdbmmuKZJlXA/hUzVn0GBIqF2DlUeR/sy22KI4ehhOrX3b+3WWCdOm
 y9f0atPJpk72UomvQBRqTls3TEn/Oa0=
X-Proofpoint-GUID: 3XQowrTfBu3o8XpT50v8pDOaldwBE2aq
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1ae8d3 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=vBZ0TJFtYGkSUW7XupAA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Sun, Nov 29, 2026 at 10:47=E2=80=AFAM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:
>
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> The TI SCI OF provider and power domains outlive their managed storage
> on removal. Remove the provider first and pair each successful domain
> initialization with a cleanup action that also runs on probe failure.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: efa5c01cd7ee ("soc: ti: ti_sci_pm_domains: switch to use multiple =
genpds instead of one")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/ti/ti_sci_pm_domains.c | 22 ++++++++++++++++++++--
>  1 file changed, 20 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/ti/ti_sci_pm_domains.c b/drivers/pmdomain/t=
i/ti_sci_pm_domains.c
> index 50898dc43310..efff66bf6917 100644
> --- a/drivers/pmdomain/ti/ti_sci_pm_domains.c
> +++ b/drivers/pmdomain/ti/ti_sci_pm_domains.c
> @@ -218,6 +218,16 @@ static bool ti_sci_pm_pd_is_on(struct ti_sci_genpd_p=
rovider *pd_provider,
>         return is_on;
>  }
>
> +static void ti_sci_pm_remove_domain(void *data)
> +{
> +       pm_genpd_remove(data);
> +}
> +
> +static void ti_sci_pm_domain_remove(struct platform_device *pdev)
> +{
> +       of_genpd_del_provider(pdev->dev.of_node);
> +}
> +
>  static int ti_sci_pm_domain_probe(struct platform_device *pdev)
>  {
>         struct device *dev =3D &pdev->dev;
> @@ -226,7 +236,7 @@ static int ti_sci_pm_domain_probe(struct platform_dev=
ice *pdev)
>         struct device_node *np __free(device_node) =3D NULL;
>         struct of_phandle_args args;
>         u32 max_id =3D 0;
> -       int index;
> +       int index, ret;
>
>         pd_provider =3D devm_kzalloc_obj(dev, *pd_provider);
>         if (!pd_provider)
> @@ -287,7 +297,14 @@ static int ti_sci_pm_domain_probe(struct platform_de=
vice *pdev)
>                                 is_on =3D ti_sci_pm_pd_is_on(pd_provider,
>                                                            pd->idx);
>
> -                               pm_genpd_init(&pd->pd, NULL, !is_on);
> +                               ret =3D pm_genpd_init(&pd->pd, NULL, !is_=
on);
> +                               if (ret)
> +                                       return ret;
> +
> +                               ret =3D devm_add_action_or_reset(dev, ti_=
sci_pm_remove_domain,
> +                                                              &pd->pd);
> +                               if (ret)
> +                                       return ret;
>
>                                 list_add(&pd->node, &pd_provider->pd_list=
);
>                         } else {
> @@ -314,6 +331,7 @@ static int ti_sci_pm_domain_probe(struct platform_dev=
ice *pdev)
>
>  static struct platform_driver ti_sci_pm_domains_driver =3D {
>         .probe =3D ti_sci_pm_domain_probe,
> +       .remove =3D ti_sci_pm_domain_remove,
>         .driver =3D {
>                 .name =3D "ti_sci_pm_domains",
>                 .of_match_table =3D ti_sci_pm_domain_matches,
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.43.0
>
