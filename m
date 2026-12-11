Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002888;
	b=g/6aqgfShuq1yU8kHoHqwVaLoWItvYXAWqnIHc8NQ15O5sqQExL+yih7/Shi8N1MpwqX
	 CgWqKnVZdb5taqAgnnRbbG/fTk53kytT4liDVAxpE8WJtqTtADSDG3RySw/gc8FomlILA
	 LCpOSTSH5f/NCXUznHVZ54owHIBm+7HNRU5IsOV1mwL/KLQbf9UiQUa/cpfYkUgOSdKUj
	 NMNBzOMGkYteH44h1bV40c6MagCd0Q1TNVjRbed5C7TbmfxgJTuur+jqvyoxbGserKl3Q
	 R8APbHC3pGeRb8+fs05my1lWIVCFNMNU9YFlrsHJDEXICRe5joE+qCJZS8MaGEbRMXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002888;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=;
	b=BeB4T+04F+ysQDuLV/UM7orTD8VB39rswuIRcS45pZldLvKalc5bfNlDdP0LQ6ymGU6i
	 sS3u3+pmvPofF3nYLGd4inP6VXejgXBsB88Zbma4sL/rxPpcJN35f5WtZAhNzyHH1RwNm
	 Ut1xjiXynu3K+fUf6Y150UJLkt8YiUvzEDSS8lvvQz4Nfk3JNuEe3H8tzZzutB8ZHJkQj
	 n+YCv0+tBfQrKiTVN+0DEqjeWWDjx1v6by9AmsTaUpQyVWBWnAK0mrazX2Widmsa1l9Kr
	 DJ2rchTT4ApyjRL8sDLkMOl+RVrPTUtvVIoAlHq0RKr6/BBMS47TB3011UYnShJ8g9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dy6U0kNi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jpdUCQAh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B22606A329
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07B22606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dy6U0kNi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jpdUCQAh
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvP8Z511222
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:28:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=; b=Dy6U0kNiM+zvQJuX
	KUUMZnOkVRVG5mbH2k3UaRIzCgsOh5MdJTaZDWs2BQDx23tXfO1knMgH3q65NeGU
	DIt2xaR41tkMTZQZDxA39GaHt5GnQ4NL5BXOwqULpziv39U3rwrNWniU005Xpweh
	+je0zBpj/3PcrGpV3FPCXLihuqlSNnHhlAJk/2Wjn0Po/jHiimi5/e3m55Vk1oxT
	u7eNpZcbA/VXe8QYlA8UfYw0vagZnn2PqVPw/CscULjs+pa03D7IR0XVEidqrlWe
	3ZDcqmLsiv3sDG6aACYsXsr1Wd3y94zp2SM7geP2atT/twSMHqliXMElZ34VSRtC
	uRNGKA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1w1q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:28:07 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f040f23f98so354835e0c.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 07:28:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002886; cv=none;
        d=google.com; s=arc-20260327;
        b=VOjRLdBb/D8jGtN0j1HjoNXmI5b8DeYTXaa+XybF1oQ23uuQtdtd7NzVr854Lah0U8
         vvfzcfhH8D5WoCVNiuB09EsqRY40V0GEoUrJommhPyQj8eT+XAa7RxuQ76wV3VDq9dEu
         abIYUr/rXiuMO4/OauhPlGjHUHBBDJe57EkCP+ZG0Im2nU83SDRYWEWS6e72C7t/3D08
         SqV9nZVRYF0PWQaZ/TZsBy9pO17/L2Z5Q1FGMhQJkS605gwu3EYLUZOmXEzv/GhWSg1L
         nj2j08D4OqmIOEXptmJ3M5dwnmsnYyOeLtzeODQh18hJIO9znIoycItSvKu11fFiwBpT
         ASbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=;
        fh=QJNfq/yUwYvgnvACCLfvmgFPgESPxf2lNxFWfO1ij5A=;
        b=iQSTBowqIs0UShTjKfljfK9h4FYIe1cktIniWjz2xg06KpRu1yj0wP84PC57OuphgJ
         LnzdlXc+SKPqfvVzRD5F8KHsn+aWhVl/hXwBwHgJXR3SElyOmKs7s2hdp8aqNx44tlI1
         UBuXQVnWzqM0/hH5Ai47eWWcsohRveBrGngpefoFv2nRHlFkx7PcPq90xD5hub89O/Q/
         0KUaaibGdFc7+k9PTozI/9i4zzx5wBpuwGaxeq/gSx8fk40fSGrwQ+qlKVdwh6EKf67A
         VDYRHtVdUkIWpgcIeXupseo9H6kdY2ffsFjFm0iAHNIl9I4sBTNCeAmOhzaht8BJHJl0
         Yy0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002886; x=1797607686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=;
        b=jpdUCQAh48IyNTQbxtkQ6Y1K3eF/4fbFUvyOAwcDsrZ9Dir84e8P2cONh+zB1OnxZE
         8egm9v4TSjHCKtpkYofTlVX+s+ohQELJDdlyfZL2J/2HUtiHqL+aiU06LAvNJmtesYFc
         vhxXoooWeQ+AyYJFADJLQPoqocpxOPNVnZxevk/qCiOpdZoBb5n6t8QG4Nc0HMpADCvA
         DgFypGf+NhYdXwOjLa4KMrhI8Gqu2JLADeEFNE/gejfA+y2/kqvGodYpyGXh63Z6yCU5
         +1nhYWmr3g7wpSR0ZynWlGI3o+z+9YYtHbuEWqKFSdTnBQ7qqnzw+bPbfffaD6qymOHJ
         QfXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002886; x=1797607686;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/PhmwFMhVYKQUn21WatO1M8/pLVuIO6w3OBrhYgWJAM=;
        b=MvQOjr/KIiVPW6Puz7QkgYPgZ0cLnGgcMZrwSO53DbuYOa0fpUKBOrtczw1dZtAQIm
         1slwkqVoknFqQR2Ayd+nGcvpmbcoRLQu0/MCCdEKof6L+rTPAzHSohc/QxbSxu8LgvD9
         JEyhjj4w96vMR5GbIp4TdZHCiNqC/u23RmUjC63VcJueNxcMmw3RD77jGoML5qHq6Huh
         KpPBaiytvcSuH/G3c3oo/3SI+ZqHQgDjcJfoowDTe9Q7pyR1n2uovn9vC4c8njOOYB4S
         J1LncXpKWEASbyeQk5yVYz3cbJPJhSepQsAl8E9yEgPEwnM+fgXGI1bN2hcBxxfJTAKE
         fTfw==
X-Forwarded-Encrypted: i=1; AL+hErFAcEU1kD8hT1Y71a/oZgGfk49D201hKsyk4Akdo2GWmAyt8PX+n1rcgg6NNMDg7Tqh80U7/whShA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGiMUheovfXCmb48GcYYfWnxVeZf6AozFAS7V6bvP9vIDMPBAZw
	fspGgUZ4NRjDCqr7euuR4L/4BEc2kAXA1PK/Vdh92VFMb2KtAiuZwiX2yhMTmB0YGEirTKCULnc
	pBsIgEY2s9LjYPfkZ4ze3A+k92YJnqelbP+sORAi9LDMg9lB0saFwz+pyCk2M4USegTlOWSs5ma
	KbVgir/9OEipoqQtdvnrjGggFmsx+NAt1L+/jr
X-Gm-Gg: AZFdTZcnIxc5fHzhXu/LxnJ1Bm2wXKJJbT4xxbPSHT+HE/zjHPdoLsyAQ4qDLi2cnkH
	jSwBmAyG9VdbXOUbe59HsNUda7MeNJBfS9xu36rcmrFG+g/D7lb/lkgN+OrqTPXVpoLhWt41mPF
	ubGwPstYxSAj9PwL8y8dytGlpzPw3y6bpYPi/q+Tf4tE9Zw33slNpEO8D/a2ETl+8DOmkl
X-Received: by 2002:a05:6122:e169:b0:5c9:66f7:2f23 with SMTP id 71dfb90a1353d-5f067486912mr2454287e0c.2.1797002886299;
        Fri, 11 Dec 2026 07:28:06 -0800 (PST)
X-Received: by 2002:a05:6122:e169:b0:5c9:66f7:2f23 with SMTP id
 71dfb90a1353d-5f067486912mr2454261e0c.2.1797002885847; Fri, 11 Dec 2026
 07:28:05 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202131826.1333736-1-stefan.ghetu@nxp.com>
In-Reply-To: <20261202131826.1333736-1-stefan.ghetu@nxp.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:52 +0100
X-Gm-Features: Aa3M54qPycbs0rtmelWtWLuhtMMtmR1ItcpfZYAeLFs02dyCgcRI-QPcFNTdFHk
Message-ID: <CAPx+jO9aCjLKWy4ePQ0eUHCineW67Wka_37QyHvz5LHQFZ4reQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: imx: scu-pd: Drop unused IMX_SC_R_MLB_0 domain
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, Peng Fan <peng.fan@nxp.com>,
        Dong Aisheng <aisheng.dong@nxp.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        LnxRevLi@nxp.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: Y3J9wMQlBqaLY98UOHHQcilhU_0A7ECk
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c1687 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=8AirrxEcAAAA:8 a=4369U8d5dLiIK6wLjN4A:9
 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX/TFGY6K3uP5B
 R1X/5rc1OVv41UCrrRknpZ7Yr/QG4Hp4zprzoDaQo+49XN7BAFN/BGYumpEyXfYAzm4xSV1pyHg
 PoYh+6RtwQCc5raTPiiGi/Vm6yev84KTdoH5eoVonWFT/ZII6gHm+oqWBlDsxvOUSpMiOhCUpVL
 wbXVjhZ/Ht6AApzTLuHqbVzzpmL/HsDN7YCqRwyCKEtb1LZxuVBwo/ryiAxIrlCq9CT9tvwcPc2
 mwygkbYyfXE2yEFRS1Pua1iLHYPKW4X6ug1k8+oQeGJ/s83QQH5fuF3wdN4lGsAjV0J4gDJL8F9
 7cX1Jo3bKNH8+LNa0pvbNrjH4XgfCXxeu8q8+1CKKMZbdd5HR8KlS/f5FcX8T/wZsvAWqrAvaj8
 hLEl6nA/wR3STl3LO9Dibhp/1qjTtfHOG5d9bJvzhtb0bENez7KpoZ4sRk27abbu7Xnplodhl2p
 hxkpgkkw99pNdejiTSw==
X-Proofpoint-ORIG-GUID: Y3J9wMQlBqaLY98UOHHQcilhU_0A7ECk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX/fKH2dsGJXxJ
 KZOokm6G1KNvfzotj33jp+qRf+ajNf51mWIYpKE22OXdwhKN0d3ZDXgH8a5GnV08DZPTrYGdbNq
 Hr0URRjmiynmuorxRByc1PWtnBgzQD8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110061

On Wed, Dec 2, 2026 at 2:18=E2=80=AFPM Stefan Ghetu <stefan.ghetu@nxp.com> =
wrote:
>
> From: Dong Aisheng <aisheng.dong@nxp.com>
>
> The MLB (Media Local Bus) resource is no longer supported by the SCU
> firmware, and no device tree references IMX_SC_R_MLB_0 as a power
> domain.
>
> Since imx_scu_add_pm_domain() skips resources that are not owned by
> the current partition, this entry only results in an extra SCU RPC
> call during probe. Drop it from the i.MX8QXP power domain table.
>
> Signed-off-by: Dong Aisheng <aisheng.dong@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/imx/scu-pd.c | 1 -
>  1 file changed, 1 deletion(-)
>
> diff --git a/drivers/pmdomain/imx/scu-pd.c b/drivers/pmdomain/imx/scu-pd.=
c
> index 32864dd7d17de..d02941db1c181 100644
> --- a/drivers/pmdomain/imx/scu-pd.c
> +++ b/drivers/pmdomain/imx/scu-pd.c
> @@ -139,7 +139,6 @@ static const struct imx_sc_pd_range imx8qxp_scu_pd_ra=
nges[] =3D {
>         { "sdhc", IMX_SC_R_SDHC_0, 3, true, 0 },
>         { "enet", IMX_SC_R_ENET_0, 2, true, 0 },
>         { "nand", IMX_SC_R_NAND, 1, false, 0 },
> -       { "mlb", IMX_SC_R_MLB_0, 1, true, 0 },
>
>         /* AUDIO SS */
>         { "audio-pll0", IMX_SC_R_AUDIO_PLL_0, 1, false, 0 },
>
> base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
> --
> 2.53.0
>
