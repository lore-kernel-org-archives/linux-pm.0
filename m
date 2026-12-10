Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925650;
	b=mp42MSE5a0mb2PvwcvgW2SK2NuSch7Gkzd+PilcbEGOIV1R9JHOIJg1CE/ZsqVzh4FpB
	 kaxtu4DifPXUtuInQaUIQC/SwY3pnRl0jweFzMC3K/y7sx0gCtsdvnExpJ2n5O/fyCs96
	 DAEc786KSvvXP0RaO2W5JxnZqFrUH+hB0TzI4QtPlFR+RvlhtCmW7AjbgX3rUg+19xHIn
	 Xjf45ODK/AEukSCyXmP2agIigRnwOmbjdZDkv7U/CvQaVYORDIJ/Olr96AkEppyEpb5BZ
	 W1HccTpIBFt1BQkCGKgA6EoT1P1cIw2tFbPJqBvjkBRDpkZaIfFuLJeratPmy7hYcXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925650;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tU+tAO2xF3ldJAMAjhpbK2ER1qI7nuiAgwIi0gnN0f8=;
	b=LeidHx5XN2g1TeCAf6EkL9MIVeW8QqGhYRHy5FWP8sQtkOrl69Hj1DHlM53Nm/zQzS3P
	 +CXecb3NSqKdhWg+bq2nU5BlflExE+frLt7Kaa3KNhShkqxIe/UM3Jc7EO1z7EycVZBtK
	 CQbjMrfO+n11SB0VqtNHYQtNXvpWx5fvl6n5ATD86qJcnoUuUlgwBKMdI7/ZEV3mwJIaa
	 8c0TFlhreiOqcgg+vUEjrQkwQ06R4+qKzFdigCa5qc6m1f7D9MTyblauKOKwJ0ShgwUcp
	 YP3CBn0tEC6Sz0QRp3gxitKlexJVcOcHZ9Sm2CLWIFhDWhvdaOzFix5tVoT50Z7jdrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G8WehJg2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AzoFJ+x1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0814606A334
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0814606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G8WehJg2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AzoFJ+x1
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAHS05W4012860
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tU+tAO2xF3ldJAMAjhpbK2ER1qI7nuiAgwIi0gnN0f8=; b=G8WehJg2pzGaGzFy
	uocnchfnOWGi4rWRtzapdhocOJyiR11ZQCF6IJlDlHAMtQ1ZFOXpJCQQ0jB7oudA
	YhWpqqiC9FMc5FHnZDJdzPt4lUVS6XFtacZi2S84mLHFSjMMNL4Vu9QH42Zc58oq
	UeKDCZdRirgogwsWCn1q7uQW2R5MgzHCzJXk+DkXy35XOqInhk2QFyRlC4wj4Z2O
	8+qHgQfmpnbUb7tHU2wI+e/GZMpDZUV0zXly0mXl8uI01OX3HKjv5n0mYlI/JXJw
	f3gp24SBvJiMIHuUY+QuUbK4UjltlCXakFaZAMXg581tvnyUqHFwd8Wt1dpamF5e
	KLd9cg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpjeb39u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:48 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso36160a91.1
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:00:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925648; cv=none;
        d=google.com; s=arc-20260327;
        b=Om9lgecRbksA/+aWUGtowMg+qljMhRhJZja7mW97qppyikc3DydDRzeBKJWagw3+K0
         9PLQA0YZdMLxDC7q5t4RnIFV24Jr8SMsOx6bmTf6c1HFeSPSACnD+//TMVQv3XqaFfjL
         aNsfXflubS2OAu6S2S1wI2+15JiKFOmZk1u4xYFvg3KmU/f13cbxHS4TFcClquFcMkab
         zgjwLimT2Q8YMcjKeHssy0Eq06VcZ9zbFF13owGt8jrGrwFFPgXYQbXADaHwiJCFlzZM
         eZUKL0e9Z/FJWfekC00SYlol9U4zUSHCbZkhQoVyN+5YLmy6VpFPU4m/VX+io/ebwTWo
         aV6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tU+tAO2xF3ldJAMAjhpbK2ER1qI7nuiAgwIi0gnN0f8=;
        fh=dgs8oAzVmAIp9ujzE8srsSBqgvwyDq1gZfe3b3sH7JA=;
        b=YP7sUjcmKQEd4zDW5ZPfRct9ipxce3kLjTAZT/nzF457fONrlZRp4zbHPLP190NGun
         /g7ZyKFWYzXrRuQyf4NGo/sLfDVRciLJIpE5dt9iKFoe+e0QoXhwjShQcgg6RFL6xJON
         k4jrlXO64QqxaCD4uaIsYxDQe4eVeg5SUTZoA6GtwMU6ueGpDxx2PbQtvaaZvWQYX2Nh
         W/Vkeb1+6MnAo9G5Y2XH8RheyQsoL43zwq1BOBKZbkak5CAnz5eOYkT5Hd7mB1R0nOX1
         wt/kXxKDlVPYBCKGJk/lXgRxzH2C90Z6x6mF6MTO17JZCyQ1vne4AXi3lE19i5H8NfaT
         /hMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925648; x=1797530448; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tU+tAO2xF3ldJAMAjhpbK2ER1qI7nuiAgwIi0gnN0f8=;
        b=AzoFJ+x1XEZbIlQLz1SYDLjCPlxsQzN8Vsq8DbgxqEzJHJ/UPDqCy1H6v1IfRyp7W4
         UxNMOKfIXEyEfK+WMBswGyZueRUATEkCh1GdIqZiY8Xp/XIO4J0QOMCDOKUeSLa+jUJZ
         nE2iV4mVcQzSkXEQ7NTgAKU6OQ3x8WrLJF7BA018I4T9bXYefXT2L3GXpFdS1hvPkzpK
         ze5qDKCC3wGWwaOkyys3OXkmaUqZff6Y+GgIf9+boErA/waQHOBMfRQ4tI1vot9oLjs4
         JV+921u9txTLS4seNxTi3eg7jtGRK3CTWlmThP1Mg7Z/47JNj6Tfip3f5+cznXTKPYDN
         n9Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925648; x=1797530448;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tU+tAO2xF3ldJAMAjhpbK2ER1qI7nuiAgwIi0gnN0f8=;
        b=YBZ6L+44QAoxpL2fHmjDTiUcRKWFd2xs4Ta5XVkAytGahNLUwutmNs0+xa49Xfr0/9
         VRke18b6rBDzqX3Auy6E4pk6xbp9OlqnB5u30e6O8ogtfuxtIkOrhdwYlfPulzKauO5R
         6Zt5x4Kb2u/g8iy85FPHZkwamTnAyrlQcHp1OJxJ54s2/TtQzUPefktqRX5f2KT8uTtm
         rV3yWivS3rxD6ii0ABqIdCzw2BeoJMEEJe/8P1WhYpIiiD3qOnlP1GaAfSslgrvYw2rM
         382rRn5CJlMAhO9kxhuL7WB5U8FqwUDn1qLuvlnpn+CdBylDnsdX6i7aomYIVIipH4bW
         FqXw==
X-Forwarded-Encrypted: i=1; AL+hErHM4Ge5AS0czV83wi2xlXBU/Sr9llDqeKObzQgH8mzaO2JyzgW/APuNrPqVN8SmPVryN2FLrlQkKQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEswHxTYUB/Ir3uTFRVEUEDl2ipWCAjEwEcmlIFk2eKuwDoSRNN
	aFs5HM5AzfjMcH2VNe+if9/72vUAJtbYLh6isD073pjsVXAgSCgI6x2+PQ9Kz0kWr4qR6kAaPT+
	XbAruJE7jt0YPQIMStl2PcR+libuC4exVvenwDY4gdJECjPO0B/Zz+YYvbhnuUydK8AXrVoAKhb
	7smYebVB8YMf0RP2x+cNzDPTOZ/1CcATpYjFrH
X-Gm-Gg: AZFdTZdL2kdMgsbvxxbNlXoFUEj1oU38Qo6igtSxpJOj1ngOtY3Z1gYuILY5InnS3nM
	qjfmVAbnLq81OrMq5vc8rYmaY+B+uDEua5fLxIaZZjecze5zuKsXR9W3dWWAL43N74/Rwdc8F9e
	XlJ76m4bLojrbZ8ZasOUaWighKK+zhuOpDDM4SiXNcN3cK80ysahVS1EfM0w==
X-Received: by 2002:a17:90b:270e:b0:3a4:945e:bc33 with SMTP id 98e67ed59e1d1-3b86f34ad0dmr6987850a91.47.1796925647747;
        Thu, 10 Dec 2026 10:00:47 -0800 (PST)
X-Received: by 2002:a17:90b:270e:b0:3a4:945e:bc33 with SMTP id
 98e67ed59e1d1-3b86f34ad0dmr6987817a91.47.1796925647163; Thu, 10 Dec 2026
 10:00:47 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128110220.875342-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261128110220.875342-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:33 +0100
X-Gm-Features: Aa3M54q1uZMQOayedpjaQv4ADtgqbyECY7uEkPv3O62oQscPb-wAK6MFUlA1KhE
Message-ID: <CAPx+jO_uT3=JcjCp4Ys1MtsvU27G4tm2RHCGN4ev1QZzUOU36Q@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: arm: Unregister SCPI domains on removal
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: sudeep.holla@kernel.org, ulfh@kernel.org, khilman@baylibre.com,
        tixy@linaro.org, cristian.marussi@arm.com, arm-scmi@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org,
        liguangshuo@mail.sdu.edu.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1ae8d0 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=YZ_AWoMlEqyV6u2cfi8A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: 1RmmQGALSSIBfe_fEbbWnbSjt8V4W7n4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX3qc7bRXK5el/
 02HgM2n0YeDEFNAVNk08UwQD3pUL9BoxCg0HuiDHsB+11+W2sOaW1m5nSuJfd3S5uVKksv50Vpx
 v5xW5Ziw4Dd9Eqchc870YJFBfjKchLtjSHHyzUcd+b4JNlKj42785yEXjuf5oAARUbvHCbs4EdH
 9w3z0YWnt9INkTAaMpz4TqWa7tpFsq8Nl7NmLP22hM0AgA4ypXKxhWhGEwMfmOeM4JdfAEKwP/G
 FpuJCbwQ+de+1F5U+EpKQvkJYycg8ddX9I4X0cxpTgV9oohEf9QtRTxRXu6okhRcUlFLho1qfxE
 SSiOdIReiLHYgDiKdslRiz/NG8Fw0KVQvgPtdJx12b0I/xbEATHqazgYt29yHiPiACF7uI13Jgk
 +XM+Pv4z+02ddxHDtPic+ctCtRYmoBHOM5ixBhe/dI2OnHIc8tJ+NPUT5Wbbo0dbIpvFVgXi79o
 8RgmEfS4WGEHi6YS95A==
X-Proofpoint-GUID: 1RmmQGALSSIBfe_fEbbWnbSjt8V4W7n4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX9QWt/WmH26Pj
 QRKz3bdjpQIuwUNj8q+2nidy5SHLf4fctLPylSg31NtpQkU9L1sQAB3N2f/5AH7tgZtPAW8y34U
 FoTWRhHFsSQBFrao2jWpDGrACM75kZY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Sat, Nov 28, 2026 at 12:02=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:
>
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> The SCPI driver releases its domain storage on removal without
> unregistering the provider or domains. Remove the provider before
> freeing its domains and unwind previously initialized domains if probe
> fails.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 8bec4337ad40 ("firmware: scpi: add device power domain support usi=
ng genpd")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/arm/scpi_pm_domain.c | 41 +++++++++++++++++++++------
>  1 file changed, 33 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/pmdomain/arm/scpi_pm_domain.c b/drivers/pmdomain/arm=
/scpi_pm_domain.c
> index 1d55a9e548e0..d9fa5ef7c1ec 100644
> --- a/drivers/pmdomain/arm/scpi_pm_domain.c
> +++ b/drivers/pmdomain/arm/scpi_pm_domain.c
> @@ -62,6 +62,21 @@ static int scpi_pd_power_off(struct generic_pm_domain =
*domain)
>         return scpi_pd_power(pd, false);
>  }
>
> +static void scpi_pm_remove_domains(struct genpd_onecell_data *data)
> +{
> +       int i;
> +
> +       for (i =3D data->num_domains - 1; i >=3D 0; i--)
> +               if (data->domains[i])
> +                       pm_genpd_remove(data->domains[i]);
> +}
> +
> +static void scpi_pm_domain_remove(struct platform_device *pdev)
> +{
> +       of_genpd_del_provider(pdev->dev.of_node);
> +       scpi_pm_remove_domains(platform_get_drvdata(pdev));
> +}
> +
>  static int scpi_pm_domain_probe(struct platform_device *pdev)
>  {
>         struct device *dev =3D &pdev->dev;
> @@ -105,9 +120,10 @@ static int scpi_pm_domain_probe(struct platform_devi=
ce *pdev)
>         if (!domains)
>                 return -ENOMEM;
>
> -       for (i =3D 0; i < num_domains; i++, scpi_pd++) {
> -               domains[i] =3D &scpi_pd->genpd;
> +       scpi_pd_data->domains =3D domains;
> +       scpi_pd_data->num_domains =3D num_domains;
>
> +       for (i =3D 0; i < num_domains; i++, scpi_pd++) {
>                 scpi_pd->domain =3D i;
>                 scpi_pd->ops =3D scpi_ops;
>                 scpi_pd->genpd.name =3D devm_kasprintf(dev, GFP_KERNEL,
> @@ -115,7 +131,8 @@ static int scpi_pm_domain_probe(struct platform_devic=
e *pdev)
>                 if (!scpi_pd->genpd.name) {
>                         dev_err(dev, "Failed to allocate genpd name:%pOFn=
.%d\n",
>                                 np, i);
> -                       continue;
> +                       ret =3D -ENOMEM;
> +                       goto err_remove_domains;
>                 }
>                 scpi_pd->genpd.power_off =3D scpi_pd_power_off;
>                 scpi_pd->genpd.power_on =3D scpi_pd_power_on;
> @@ -126,15 +143,22 @@ static int scpi_pm_domain_probe(struct platform_dev=
ice *pdev)
>                  * The SCP firmware itself may have switched on some doma=
ins,
>                  * but for reference counting purpose, keep it this way.
>                  */
> -               pm_genpd_init(&scpi_pd->genpd, NULL, true);
> +               ret =3D pm_genpd_init(&scpi_pd->genpd, NULL, true);
> +               if (ret)
> +                       goto err_remove_domains;
> +               domains[i] =3D &scpi_pd->genpd;
>         }
>
> -       scpi_pd_data->domains =3D domains;
> -       scpi_pd_data->num_domains =3D num_domains;
> -
> -       of_genpd_add_provider_onecell(np, scpi_pd_data);
> +       ret =3D of_genpd_add_provider_onecell(np, scpi_pd_data);
> +       if (ret)
> +               goto err_remove_domains;
>
> +       platform_set_drvdata(pdev, scpi_pd_data);
>         return 0;
> +
> +err_remove_domains:
> +       scpi_pm_remove_domains(scpi_pd_data);
> +       return ret;
>  }
>
>  static const struct of_device_id scpi_power_domain_ids[] =3D {
> @@ -149,6 +173,7 @@ static struct platform_driver scpi_power_domain_drive=
r =3D {
>                 .of_match_table =3D scpi_power_domain_ids,
>         },
>         .probe =3D scpi_pm_domain_probe,
> +       .remove =3D scpi_pm_domain_remove,
>  };
>  module_platform_driver(scpi_power_domain_driver);
>
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.43.0
>
