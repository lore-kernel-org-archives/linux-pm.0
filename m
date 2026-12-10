Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925624;
	b=0hu20bGBXAfv0dGp+stIa/dVgQfZVnjaLSzWelUFrvdVJc/RuWVynXD1b1Rm0jFfNM0v
	 Bn+hTAwjUY5UlP8seX4l3AclZlFEaUT2rB0WnikAuOEQfEF54jV5OY23L6oCLToActS5z
	 o3N5TGdRC1RmvkH+g4DtDDfhc7ZGpKv3VpxrrNKGJumyHE9RVfw9/O0z5vbqsrF69Hzie
	 JUGhNbitWPRY7Wy21UKmdKm1z+3MQQYW9AA/zyNOVLdOu9Qi4hnBnqx0lIKtHVd2f2ULk
	 JPwRBzJ4uViULSEslBvqUoZTHBe0ZXw3sr8noWm6VEoTdu28VWVlXnmKi9cl7AX1IJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925624;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=;
	b=RcXhWcBt7lB2sCVPT9R2BRVqIafNRavNvKqr5B5tvdH2d3GaNN7b+PEmGId84EXb5ty3
	 mkP3ZrGyyiig2ZFnqfMpuoKXwBAcMZZN56bH4l0PVc60QM7OQFlRe0Lbua8RoYLYnU8b1
	 9GWj1VIwV2d7uyZDywwu3oDV56DtrTDxlapHJ0q0R2AJnP7En47wpWMdfV3XqgXoRk9WJ
	 nOoMmCxBFH754yB3SB//PODhNpDMJai6LjWhu0aUg7669bw67JTcofLi3nQCmWqmA7N2Y
	 8+hdxLozkE5k1wH604AlAr8WRh6woEV4mAcaSiMDmwzXu8tEmx2qrPq0kpA9ACMQpiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hh6OteUp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bij0amyd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 342F5606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 342F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hh6OteUp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bij0amyd
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAH8nAe4013286
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=; b=Hh6OteUpkK2J+PN2
	97wcRKyxjs7ZM9/z+WTTK82+B1+ty1pzQG3Qheul0j0TN3PmbfbVZVsMUPl5mrGP
	GuRpnoXoPTbqKi30o5HyRDsEaIs+BZZ+qGIMykiVlDrDF3HYCRxzEwBU/zc13BpN
	8DqtLC+Es5XapN2W4bAG4SXdPrHCH9S3XdF3tFuvV+t6xvUuZDS66XgLDB/SkpIb
	6M8p7xzzmNsAqydo864bXZBtLf1qirx/Z3GTLvVo0X2t3UJ2DfLt4HG19WV05ag5
	2oqVYYlx73bR/L2dz7ozqLkLZDc+bY8QLbflOQL9u0BF+6o5RvvWYszdR9i+3Vhu
	lCvnyw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpjeb36y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:23 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd65070d3feso89153a12.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:00:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925623; cv=none;
        d=google.com; s=arc-20260327;
        b=EhpEtNnE5hZ2brSKlZ3k5nTKlnYx/LXx9F/ySxXXypDw53TAbIKwGh5tUoEG4oootf
         ihms+CDnAz8q8rVQoIzehlW2vKpmlZgkL8p+Q7JLz9Z2EozscaxMUGZGT7c7Czi15RHI
         KZZKb481iBFwDl57P80310s1x3EIf/MMve6NTEIRt4eUOxduN0WzE+R7SjfRMZULn0oj
         tRbD3IO3dwYVAdGoIgqKS27RpLszREtJ6j191+giO33PfboYzmSoL4sZ9r6A/SVG2NnR
         Zn9dJaZQPOw/3UR54U6RHMwiu+fns975mKztG3udgfjpuZyxEDdRsIlEvJ+IUl8Ggxqe
         rvww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=;
        fh=GYv9M+gSd420RgGla7g9iIT4pQ1LIoJNOJ4BbbiOXgI=;
        b=Uj6E3KJIKQ2y+JNvg7tPTGo5/Aj+Ifh1oJEc9rHqGorvPERC30Hg5y+j3fywk+Mpiz
         LTZLv+/311xXzWD2eW8dSvOfW8DCOWQm1C8od18VIkw4IVJEqXkzc+MHwrN4bZ26/3Jb
         jW08RXkXoI5KHImSSsV+G2DMtZE3pb6r/8LlKDUpHgrMAr461+eWgKGEyneRc1REVYom
         GhK/m7mr/KRHmkdWcJfpwsZI15OMmL4Cw/uF7SjGHilG9WJ8VWV+zJpu7Lk/3uGiM0eF
         2yQgZ+hVuxGHHLlQk9hOMWJ7sDee2vYSxdWq6YCjeCuSNlI5pRRAYd9+aV3ECcyu7x6C
         ajJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925623; x=1797530423; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=;
        b=Bij0amydlKJENcIxGsxb9K4ajRe9rOGFXVa781IwZBPF3ArI0LBW21nUx5BooSeQq+
         WZiKUGE7W9Au2OlLuqHh+saX32joaRaPp5pzlnEYwW6MU9aqn8P10LP0nnn/WW5CWWDq
         kAfCKA6uTF/bY4kPf/E3J/X8FNUANct5/VHU1TpoJS6M0UMoesDT7b3uktpDFETbBOqH
         B/sXO9RXH8ojuCSPTI1P8SYqqs+XXl59nct8/a+Ks2d2e4PmIsExu4Wb5AbTpaYGjng3
         dFNQYUOTu2UZohUuyD/cxAXQJzL90NB+vLJWpzrwpyf3SLqffUfMi+aVGTAsTVbXhyot
         2hFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925623; x=1797530423;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpvjyV6h4nABOdnX5JL/Z1xwhN/UgCKLhIWA4bIuS5E=;
        b=1YO7ZCqhjgmMQOFQ9sXkcu/QqqvSEKLSA8pFRI9trw8vRTlZcmUa6jTQbedfSFCx8n
         ptHJ00o9s2SCLCXaRAX/Hu9eJtYznc91cox7dFs3dxK6hjy0tBomgCoJcwPoYvx+GsXF
         sNW4eQWzj2GpGgtbbR++qSVUyanX2IGM6Co26CIpx2+9WHUK/6QQZwWteCkeX7U9e3cW
         shBmLCpOuKaUhEyrsZ5Qtb1pM5ZKQ25No2Q/AF1romOYHUIBaXktbqqUcHoWBDwVD4xk
         KBn8nBeRI4fjpEC7nUB4r1SXEIcLsxVC94p0VnTGIkbMDhubVtgFK/mslg8CuUycDau1
         erCQ==
X-Forwarded-Encrypted: i=1; AL+hErHp8o/N87lxsOai6WCR0puHoINNJG7TOCDK/2bcmd1dtTlvHP/UB3AbyuwUOSnWnVKXrmhIfh4hZg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGqOjp+0E3zJunFtIIrHLre9RdQVlq7MqV3wXA+Z29fcrYDDvhH
	f2rzxX96GM8TzyRkJbrMhtYGL+Llx4YtFSx2eTb/Gm2tRp9p/SloDmwnStrM8MzIkKMV+2kgsiV
	jDcMtnA5Obkzs3iKpbYvm7hbaBWmcAdTf6c/sQOkkuf/5XbyDTtgb9vPlHCsY+dcZRuQAwvtCFb
	VUVrNM+f/v/tNb5dJpdnaMlnbsjA3bqCQrEI34
X-Gm-Gg: AZFdTZf+h+NTNLdCd34aLys/+l326FEWwPHV/Lpiu6t5y24jVeCH8rsc2KJ7zcmqyW8
	huLR/8/LohaAGSJmD0V2KJcNtyRMKiE5E3wV4LYexK2didRUTkL9oRrw3IzKYDES2OlDoDK+3rb
	JZDCzaEM4Uchm2tQo/dceQuj59JnNoSKCPP5jUL0j7vGixPE+ol0161XM6gg==
X-Received: by 2002:a17:90b:50:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b89d056cdfmr1972350a91.39.1796925622820;
        Thu, 10 Dec 2026 10:00:22 -0800 (PST)
X-Received: by 2002:a17:90b:50:b0:3ac:9ad9:6afe with SMTP id
 98e67ed59e1d1-3b89d056cdfmr1972301a91.39.1796925621675; Thu, 10 Dec 2026
 10:00:21 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-pmdomain-rockchip-v4-1-c793cbec970a@gmail.com>
In-Reply-To: <20261126-pmdomain-rockchip-v4-1-c793cbec970a@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:09 +0100
X-Gm-Features: Aa3M54oY3G4aqrg2Dr39BpULJwJ2z3Gu6ikyOns3445SSZkHQrrHFSwR2fr-838
Message-ID: <CAPx+jO_WYCfODxTDoyHaQ5SA6uYsWMdraa54TN9Yge4gvFAyjA@mail.gmail.com>
Subject: Re: [PATCH v4] pmdomain: rockchip: remove subdomain links before the
 domains on error
To: aiyengar1990@gmail.com
Cc: Ulf Hansson <ulfh@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        Kevin Hilman <khilman@linaro.org>, Caesar Wang <wxt@rock-chips.com>,
        Elaine Zhang <zhangqing@rock-chips.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
        Yao Zi <me@ziyao.cc>, Igor Pecovnik <igor@armbian.com>,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1ae8b7 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=bC-a23v3AAAA:8 a=pGLkceISAAAA:8 a=VwQbUJbxAAAA:8
 a=AoSjsy3fDKdT2xN3wboA:9 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: 2Y1vS9WLc04n3jxI8c0zElQi9siLSK2H
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXxUsk2paFgqZF
 f20envVczbSL6OPtT5YfRY9k1xYWM65EPK5Ki8iJQ40JStt7/8PiNugl5FqiWOvYJEr3VfY+D/D
 p2vOW6G/uoAZjp0R21sdwXYF6v9TTQfz/ufznquoV2UaJLbPWklztyZZxT+TZmjGftl6KNt9xvV
 SviqjaiTcufewln80v6H5iph94ViiEZRlf/6qiLzRt8ZQUKQ++SwDQDXFlmSolLv9RZFcJIMEUu
 aGJ6MAJnZs5Nt2rBQMC2qO4xCJ/VrjU4gMTNO8EzItx5ulauIu4CdPo9Vgo4JnqcaFWWHMpJVg+
 a2n+TnJJfKbgcwH5glSWbAOBkqjTkPUfvXDd2rdxS15BA1/4VznDvhN8f+QBaGXMO59aWi38O36
 ID2VYcOd9gzlLZQtr989HqN5p+LZSVJI42570pXPnJQhZKpZUvNpYOe/PQI/cuuyZ4k3KB4/12x
 j9gTQYwIJBnK6ez4FCw==
X-Proofpoint-GUID: 2Y1vS9WLc04n3jxI8c0zElQi9siLSK2H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfXx5Myju/vop+B
 7koTYTKte1pwHReNQSqb7izYILAPNwcAaokhDzWAB11HJNdhrQ2DLffviR0fL1DYmlwMyrJv6ZA
 2wy7hNS98Z5sAp98bj7yuLjSVZcS7eQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Thu, Nov 26, 2026 at 11:01=E2=80=AFAM Arun Iyengar via B4 Relay
<devnull+aiyengar1990.gmail.com@kernel.org> wrote:
>
> From: Arun Iyengar <aiyengar1990@gmail.com>
>
> When probe fails after some domains were registered, the cleanup calls
> pm_genpd_remove() in domain id order. That fails with -EBUSY for every
> domain that is still a parent. Reversing the order does not help: on
> RK3588 RKVDEC0/1 have a parent with a lower and one with a higher id.
> devm then frees those domains while they are still on gpd_list.
>
> Remove the parent/child links first, depth first over the DT nodes.
>
> Fixes: 79d12b7a7f22 ("soc: rockchip: power-domain: use pm_genpd_remove in=
 error cleanup")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Applied for fixes, thanks!

Kind regards
Uffe



> ---
> Tested as v1 (same code) on an Orange Pi 5 (RK3588S), v7.3 based
> kernel, with a test device tree that makes the PD_FEC clock appear late:
> no freed domain left on gpd_list, and the controller binds later with
> all 26 domains. The rebase is build-tested only.
>
> Developed with Claude (Anthropic), which wrote the code and the commit
> messages. I reviewed every change.
> ---
> Changes in v4:
> - Rebased on the pmdomain fixes branch
> - Fix only; the pm_qos error code and dev_err_probe() changes go to next
>   separately
> - Dropped "don't report probe deferral as an error": Yao Zi's patch in
>   next covers part of it, the cleanup series the rest
> - Link to v3: https://patch.msgid.link/20261113-pmdomain-rockchip-v3-0-b7=
039ca30b87@gmail.com
> ---
>  drivers/pmdomain/rockchip/pm-domains.c | 33 ++++++++++++++++++++++++++++=
+++++
>  1 file changed, 33 insertions(+)
>
> diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/ro=
ckchip/pm-domains.c
> index 563614a7bf66..81a9163b43cc 100644
> --- a/drivers/pmdomain/rockchip/pm-domains.c
> +++ b/drivers/pmdomain/rockchip/pm-domains.c
> @@ -993,12 +993,45 @@ static void rockchip_pm_remove_one_domain(struct ro=
ckchip_pm_domain *pd)
>         /* devm will free our memory */
>  }
>
> +static struct generic_pm_domain *
> +rockchip_pm_node_to_genpd(struct rockchip_pmu *pmu, struct device_node *=
node)
> +{
> +       u32 id;
> +
> +       if (of_property_read_u32(node, "reg", &id) ||
> +           id >=3D pmu->genpd_data.num_domains)
> +               return NULL;
> +
> +       return pmu->genpd_data.domains[id];
> +}
> +
> +/* Remove the links depth first, so each child has no subdomains left. *=
/
> +static void rockchip_pm_remove_subdomains(struct rockchip_pmu *pmu,
> +                                         struct device_node *parent)
> +{
> +       struct generic_pm_domain *parent_domain, *child_domain;
> +
> +       parent_domain =3D rockchip_pm_node_to_genpd(pmu, parent);
> +
> +       for_each_child_of_node_scoped(parent, np) {
> +               rockchip_pm_remove_subdomains(pmu, np);
> +
> +               child_domain =3D rockchip_pm_node_to_genpd(pmu, np);
> +               if (parent_domain && child_domain)
> +                       pm_genpd_remove_subdomain(parent_domain, child_do=
main);
> +       }
> +}
> +
>  static void rockchip_pm_domain_cleanup(struct rockchip_pmu *pmu)
>  {
>         struct generic_pm_domain *genpd;
>         struct rockchip_pm_domain *pd;
>         int i;
>
> +       /* pm_genpd_remove() refuses a domain that still has subdomains *=
/
> +       for_each_available_child_of_node_scoped(pmu->dev->of_node, np)
> +               rockchip_pm_remove_subdomains(pmu, np);
> +
>         for (i =3D 0; i < pmu->genpd_data.num_domains; i++) {
>                 genpd =3D pmu->genpd_data.domains[i];
>                 if (genpd) {
>
> ---
> base-commit: faa6cd23f6269990b09ec63849239aae5cdb238b
> change-id: 20261110-pmdomain-rockchip-3497a2e7fdf5
>
> Best regards,
> --
> Arun Iyengar <aiyengar1990@gmail.com>
>
>
