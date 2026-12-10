Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925635;
	b=e9eFiuLolJF9AcK8p9hXPKk33gQ1k8I8x7QrzvR8j3x/3bHQReBr645oAPe6tZmfhrX9
	 TZ6vO0KZ0voLdNQrNwAS5rG2V0POlPtNuK4wZ5dy1NsbP4dhgmjjYajJ+51nJyNyWspeG
	 hLVoe8wMM4fANVtkcblJ1/kkZo8qzhalP8Y4Icdl9DWrnqslyQWA7UyaofrsGqB+OlGk0
	 3uAN6XrkpN97aTMOiFdnGfg+cwZA5UVSoKlz94q9icYrwvduAeNhZvwB3RO+6A80quZom
	 LZqsd9VipQpSIe/KXJ8lJStU7FUQMWPxlyNsvq+5/wfXeUTzIvp3O4YCIHBYQkNBkQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925635;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vR4weC8mNnJ2SimrBwNa+sx/r/WE5gVD2jD+WEglXic=;
	b=eFY6kc1JMToI79YG0k9E34w/6PufYlc6Q58KzO7Z9QtRr46/JIOD4S/p9cPcGReB/5m+
	 VzFXFjgeXgQYM9xLi4u5eFAoGBIqD3bQqJWAj5qcge2ds9RAnmWGC1zkT0OJVr+GRwnBt
	 5o9Ph1JQBD0mbfneQk+e51EH2Ht+dqBqK+dpViSjNftHL+vLrlXVzGxx6sFd0PMA5oAr8
	 XG6JRqhUGjRRG2rxVQ+QxYVftL2bWm5SC44PqCXSC6/NwPtJ7BFGRHDFrNrVwBkjUEqEc
	 N7cYLC5LjTSb8W8KUKyfhNjCKN5wrPUcPPcj1eWK00JnTuesF150w5E2wqDarfnSQVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IuSL9Slw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OWz91MaV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F385606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F385606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IuSL9Slw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OWz91MaV
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD6qTc3177846
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vR4weC8mNnJ2SimrBwNa+sx/r/WE5gVD2jD+WEglXic=; b=IuSL9Slwig6xL/Eo
	BHTjzxoZ2C3A1aFcz6sx79qGLKJBgSOhkYa+dixw8snkoq6dbqWnLGxoHC17ffB9
	s2WBjV+GQ1v6XciZY/zhtg84kXpPZJO5krpyX9htefcDxk1S1AqGheX4HptZsloO
	FbQUg2U26jhsKz+hR1iWoVTq5Rt+gArqntn4nwMsSi39JggzOEkPSABri3cIL3Jn
	bBNZxlOvtW1jeJiTSSUDMCKfigHI013+pBq/OcakGeV0FMd+LZenchffLeudUOVJ
	QpMcytB54X4vcyOe+JLSPKbQF1PY9GN473hqyrkFCj+ZrRjViRr23xaHmsOftNuQ
	6ZVuMg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8ju0h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:33 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so23682a91.3
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:00:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925633; cv=none;
        d=google.com; s=arc-20260327;
        b=rrx1P1C6hJ7YCB6Bc9eari9ZdoI0H6DEbphWB0HC1pgHowjem65HsSTcJ3T5yKwTr+
         cWcGTojJn0ew8v4jnZ6yovUKY56OTzE0I668L2OuMy/HyBq7NW61KpdKcp62k1RQKooQ
         8yOBP6ed5tB5QycdhidO6/FQ51SrLxSOAo/poPkWmqWu8YxtTvoP+nIgvQL4O4hu1UqO
         LMfKvcFarbVO0wDinNxl3LyuYkGyyDvtyer5RD1GeV5wBr5ETOgVdemda0W/LDjQPKVk
         LoGIoImDUPPPjxeS46VHbbkclh60ET2U5uMpsfd3BIDrjW9Chol4WB6tQuIrFf3YpfS9
         eBGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vR4weC8mNnJ2SimrBwNa+sx/r/WE5gVD2jD+WEglXic=;
        fh=kQG/FDcbCKCad2XqbCYfrCILZnRcECa2TOuxvBjs0TE=;
        b=COmhWLYAGouD9tk2jsv5LGK90t6kqvv8lXSh3PvK805BvhhvUYGXV5M0JCpGwFIM2g
         RP0griZcW2lrzvZKa9YzQFMUKlB63eBZIgoKnnCsUAwKBZn+wq64tnRQXs/Um2R2aeFY
         MYJa8yzGizOeOf6Ofl9o9yY4iJdCUctqcOTXdAbtpAGNfDiiuAJuqEeStj8nI2pv8z1d
         PNfDgE8RchuKk2B6JE7f4lZdrWiGnN9XMBBcwqBMrwzVIBopESbAmDxiSSXzBWEgylky
         FLJBKt4gMEoo7M0Pq/RfxCppQkRMsT+lVAgZZh0EBY+9uPYrzREOqWkbzHy17wAgUkTa
         u1JQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925633; x=1797530433; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vR4weC8mNnJ2SimrBwNa+sx/r/WE5gVD2jD+WEglXic=;
        b=OWz91MaVhA9HwAlKUvCpKruKpVfyJYUgGxqWm5nGQFCwa9NzvvNA2gv/3OPoUlHSkv
         Hg9tCNdxjmHJiyDef9dZ0j6r4DYxvSqXMy6RzvHHQDxGUT5EEX97Po9TeHPpXdD+ypMr
         hDRMPq8PyX+tUc9VJO3+GSeU1uGvIYYC74zuQ7clLIPt8z43usBcp2C/JTkwgjEp3kBl
         woxLFDqUGrhI5EjRF9RvQx7XpWN57ZhItrRSRx28qX2qRvQoUcIjwXjXS2WfPQosqILg
         zjZ8UZBGCKVVXbCbNRNfKPpcTJmBgJ5XrnqENNYO9cCArczZd8h0+ZFCk3o/MLViV/S3
         c9LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925633; x=1797530433;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vR4weC8mNnJ2SimrBwNa+sx/r/WE5gVD2jD+WEglXic=;
        b=kw4rhbp7AcJTBG/Cc49RZoyF7mCUQ/t+9sOUnXCNsYaykzP7NjbJdNCV8RhO2uulig
         R8tSSyjpEQiYzCiidcU+7TF6OgcQZFtCqmoyRjGRkr24HFldMcAxL55ECkI4u6Dfy3qg
         FZhCj3204Fbho9ijm00+cK7qSwnq3k3Xwo2FCFeYf17FeriKTLa1ax2566iPUQQSax/G
         svyA+EqQ/S79/57mC0mp1RPuHQ/TMl0JfJ1B3N8kb6/FT4l8hytE4ye6GoN5KRi7eALz
         xPIGI4dVoYmFKOMoxpEgXj5kQL0PbTsSk9v+nT7FWBMWmqmnGYsJHxomrFQSakbhj2So
         GDvA==
X-Forwarded-Encrypted: i=1; AL+hErF2S6ifCQ2bgzp9OFO22wPdNjomcJ7cnmJ40n1fFwYPcU+89ie1CjHXS7LHVwlrnTYRrkumoF8WPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEM/ElFJJukIwRT934C3vOU0MIK5U5kT6670HuDoNZPHnYEn5ye
	I18WMgTdH+aLDQ4Zq1lIrFD9/rsuRkfROwfBP7jViZDeMtLJAMlfHE8zLDrx64lM/8B25neDkhq
	E9v09Rzf31kZUWT6T3hlogwjd8GDLTQPlgMyzkgYPa20Ao5AwGDciKpEYIRtcdi/DZ8fnr+JPpS
	VRr/TE3bdwzgmSGtaBOH+N7Kfz0oC+ac+pF2iW
X-Gm-Gg: AZFdTZe+PSi/EZhSeoxxsRIKv8iWdvqoaWSY+3/2QkmFCHcA41Nb/Ib1AjjtbvxrEDK
	azSShp5lk8qVL9TggQayXbHDpWCoWfLL2tHZ5R1oTwe8T68yfUUZOwgUI1ukjJJNibD+OtCCPjh
	TP0VnWygLE1cKLc6Zlot2TVYRUWN0laumD8Nyk5ju+6r94l8VJcX41uq5Y8w==
X-Received: by 2002:a17:90a:1650:b0:3b8:b7ac:c945 with SMTP id 98e67ed59e1d1-3b8b7bc185emr240194a91.62.1796925632974;
        Thu, 10 Dec 2026 10:00:32 -0800 (PST)
X-Received: by 2002:a17:90a:1650:b0:3b8:b7ac:c945 with SMTP id
 98e67ed59e1d1-3b8b7bc185emr240167a91.62.1796925632408; Thu, 10 Dec 2026
 10:00:32 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201140217.3318442-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261201140217.3318442-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:20 +0100
X-Gm-Features: Aa3M54orwbMwI7DJE0nZ-Q7GSFAawDrqaHkZkpcfOy0XvpFIRsvxHlxzw3Fpx2M
Message-ID: <CAPx+jO9VgP-K1_AMdRy=qendzQ8YS-yqM298S9BR2sORqNfUfQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: starfive: Fix potential stale domains on probe failure
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: walker.chen@starfivetech.com, changhuang.liang@starfivetech.com,
        ulfh@kernel.org, conor.dooley@microchip.com, heiko@sntech.de,
        linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1ae8c1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=8BuImIMGimk3TlxpiscA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: 7fwAVOFz9wWWaEr7AvINGBz4Nzpe5sau
X-Proofpoint-ORIG-GUID: 7fwAVOFz9wWWaEr7AvINGBz4Nzpe5sau
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX/QXqeL5g+lbk
 qZWvvaS8+BuQ0o+xJwiP05aUF/tyj6LSjcwCRFLVgcNa7NNLqkI2r7UMBQRIPwalH0o1J6xNvE5
 0KKF1SEbnPKpKqIH6694/aB+hPdpYeJGxER42gEXmzRlGVFxy3Ap7XHBFw7lJWx7VqoONBqhAGk
 yc5OiOvj7pcJXCNpKc2Hk5lAImzLt6pziTo1yWC4DeBi/YEyL2yEF7HSVCbbUyU7LM4UBZkcILD
 Ou9jY8pSE5KYAE+H7AR71Jm/ZueJw7bBFM9VWdsy0hAMcTf3U158ibzXRfgohBbce4EJzlXPFC3
 UHRavb+LFVFFVMLSnzz9vYzCfp4DxHBIuJnR/VzUD7JOBMXI6CUUqf1F0hlevuQcygrc4UNMI1t
 HhaugqL/0MCZzppxtD3s2znrnBDEgSwaPw6OlMSZssdaE+GsqLhPWJ2qNIA6mZ1sIlwC+ohiBhj
 jXj6rXlYgDG7X/x2v5g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX8WT/J1ltk26b
 HAara/wTkG+gaXGVB4Xj2aJ/s1aYwr/ndGvpYUx8Px65SBFQwKiR+3QM3NhnQ4BIH1cfYV8pD6O
 q0T3BB5A+I4jhBj4cJK6Kml6SZB3lH8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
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
> Fixes: 08b9a94e8654 ("soc: starfive: Add StarFive JH71XX pmu driver")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Applied for fixes, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/starfive/jh71xx-pmu.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/pmdomain/starfive/jh71xx-pmu.c b/drivers/pmdomain/st=
arfive/jh71xx-pmu.c
> index c48fadfd412a..78fd33a4dc92 100644
> --- a/drivers/pmdomain/starfive/jh71xx-pmu.c
> +++ b/drivers/pmdomain/starfive/jh71xx-pmu.c
> @@ -309,7 +309,9 @@ static int jh71xx_pmu_init_domain(struct jh71xx_pmu *=
pmu, int index)
>
>         pmd->genpd.power_on =3D jh71xx_pmu_on;
>         pmd->genpd.power_off =3D jh71xx_pmu_off;
> -       pm_genpd_init(&pmd->genpd, NULL, !is_on);
> +       ret =3D pm_genpd_init(&pmd->genpd, NULL, !is_on);
> +       if (ret)
> +               return ret;
>
>         pmu->genpd_data.domains[index] =3D &pmd->genpd;
>
> @@ -361,19 +363,24 @@ static int jh71xx_pmu_probe(struct platform_device =
*pdev)
>                 ret =3D jh71xx_pmu_init_domain(pmu, i);
>                 if (ret) {
>                         dev_err(dev, "failed to initialize power domain\n=
");
> -                       return ret;
> +                       goto remove_domains;
>                 }
>         }
>
>         ret =3D of_genpd_add_provider_onecell(np, &pmu->genpd_data);
>         if (ret) {
>                 dev_err(dev, "failed to register genpd driver: %d\n", ret=
);
> -               return ret;
> +               goto remove_domains;
>         }
>
>         dev_dbg(dev, "registered %u power domains\n", i);
>
>         return 0;
> +
> +remove_domains:
> +       while (i--)
> +               pm_genpd_remove(pmu->genpd_data.domains[i]);
> +       return ret;
>  }
>
>  static const struct jh71xx_domain_info jh7110_power_domains[] =3D {
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
