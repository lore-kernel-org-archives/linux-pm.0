Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558655;
	b=VTeoH40Il9ZbA6lSwVvsIfH2dGEaJbq/Cl3R+D2MNEHZ6BADnqrMEZ8CNZWEtewNTfWd
	 BTTxtC2Rw4tcwljfpsovKf2BNdcZA6gm3EGugUijAq+2LIZ2tH7UYh9v5t+Gqx0nD+Ejz
	 3qlCU/wuhtFpFmFyB+Abdhxi8xSAOqHw7Qcm+qti4HLWPqr/LMpOohPFHDP9+V+104Vmv
	 voPWac3QB1a5z8POzdHBPIUl2cpIJFpM24Pob3BqO5J0FjFXhcwtO8fpyav5U2dzNBXwJ
	 kQczVvk5qU7bRE5lkdz3ZCqh58S+sQjD/qdtqvS59YEUZyl1yyisLDGPxAjJPAYQHQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558655;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
	b=z1N7EwYSrjCK6taFjrkD7lNo0ddvlOUU/yQjDM9xFHcvf5i7OeFXEcYtuv/snEQsyPrd
	 mVRSbBVBzR6bO8Qnm+m2AdapZeTiHcalxx1zrRhi4JP4/R2AmeMvMAP4/WejFckmuKoPE
	 /6XwuIH7yAod/bL9ch1fJqyklG7cVrm0mpb4AZu4ScaxNVFqQidIAxYfQoKZa35Wei0iF
	 05MXzc7owgkO819hpSoy1jg0Jm66PC0wv/fzHw9AywXRWSYJuJ/zMr/2jCYlvFlwn8CIk
	 PPXt/GYCjATSioU47jZjzcGmQTWTurLvbdJcQ2aZgn88pbK5Yqa7LeQw0emVwlmCP9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="krQ+l/o2";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gTfR9Qub;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB64606A683
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 15:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB64606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=krQ+l/o2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gTfR9Qub
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFVdXG098044
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 15:37:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=; b=krQ+l/o232M5hwHF
	73PQmUeRnIBZzK5vG//vuZb9WQnJbfZFCEwJEDmLEZA892dXCFd+vtwP/byTenij
	6QtCM01WdLZNYs0uUFGJcHrJmIy6QkKhfmD0j5hobnHVpoggrd36QN6R7TFm/gol
	YOKySHr7puihUNtyXVgfy4f/FgvbyvEctQtk4LpzZkzKnU+n/rz34H73g/6DX44V
	EvZd2pBdlns7kZ3lyUrcevrNLHs/+57Ip+1qNXxF1uijXnt1KJtAmpis7aHICaY9
	tgoCOVkmtcX7qRNJF//u/5xdLvmkg8/KdszTKbDqi5yHp/M8KWBPlCaIW3o2xsbC
	9Dstxw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kp9dre-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 15:37:33 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f69fa74768so64451225ad.2
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 07:37:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558653; cv=none;
        d=google.com; s=arc-20260327;
        b=iMbjCyp2s+bWPq22TVGS4KatFpEQLkxQXY430jcarYnA3NuzE3e8YhH4Vt00b4Akhm
         N2kOGzD7P7ha0PrJoyKumV6e+Hyudw3u5W+pCCOcMllB2qQ1A48P0szGo6J+BEKMyS8G
         contV44DFbmbUMhm3zasr0SLtCXS0ohOn75arXJyUbZywwuWI1RYcWoZW2A3jNUSvZpF
         GacWnGMjDsQdG+gkZm0uXKM9+39uVts22T8iOS0QruxRVjyEHBA8CriHj6zHaV9Iabas
         U96s68moQDJ5c8J4m4pBB+eRtrOf1Sn2E3iFeLumYzbC6lEaaXcyHbgaxSByhTUmmYEY
         Ldbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        fh=tcg8ftdUH3sVuN/KrZMegTuERLKuxWIxMjs0HVpCvuA=;
        b=eTXna6A3NA37l7h+6U+Gc6Y1MNzS/99t5ZMHkz0GEG2q+WlU4fIcVrUF/EXpUi8xTy
         TdRMuzMKZlKI5AgzgBKwPAKV0ye9Zk255dkkhAg0QtUob4oUfqSCnPdnM21vbA9Y+P4h
         F5nUN6G9Gk/jJkxNn31EXfWjYLHDchEfJBEF1tj/iIFxin4NrWOjmHWi7XXC9WjZKuAF
         Dg1OcQXJZaTK3VwP6rp7oxbpD57Pgzzy4nfh4FFUQm2rpLTf+WUvj39l2C4LbH6Q5dtM
         KSREYzD3oe0A51SUGVacyLtOR9CuZEZpDKudvjr9LcsfP4Cjb56y6n7R359RRFyY9RCo
         0ibA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558653; x=1799163453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        b=gTfR9QubLLI18fN91LAJa1qaWM3MRe+sHCD8r/gagwfYhxKpouj9U2S/VuT5s3p2ak
         PpyQv0pRAHNqKiQ+4pytICbT5vE7GUB3RXpdvsdG4M093eilzXzlycuW91ENNvf6N8cT
         JdnRQTwgxaZaDwMIeA/c3CrUb7jGtQ2na4GK7HRdAiYo+HKYod49a7E0CbImm9G02A3N
         UT8/6pxcHaTch+AlSiwuk6TCWZsMSPPvhO/jREPaC8SrVupixHIAXvhACKcZHRmRnVgL
         s2EvHiJjElAYmP1X8rpNaSdzXHZolDGUsgIQRU9/acNK7XZ0uIHY/QuUhSeyePOArZVd
         DiQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558653; x=1799163453;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        b=qmygXiGwBSZyOD87hckeecZNURGZNrJdyALrZWgxZzXXGo03QJ5Qp4QrrEnDzgUgIg
         Ha3foWoGykLbrqXoqnn6UDnw+odNPFBnbNKJNnaxbmj7z5Nh+uhd6GBup5K5Db28pEPK
         RA/Lx867uqHaMUZ5kxq9iHUHtlyLd8dynfO9m4sw4Jo3bJLQkSOGnUH1pHA9BDq2IVW2
         gtFK39o0MWo+BejmvKAhzHsG6F3nDt51owehHhrFC/zoeSZeS3z8TjDM4+hKHmxnHzpJ
         aPDUr0FMgwcdxFVSMmqvIPqR1BPZcWXBSdJZyFa7ogj5LsksJmixoH7oaJ21/VfWH0gA
         +B3Q==
X-Forwarded-Encrypted: i=1; AL+hErE7GXKb6yRIxnfBdyVD03BSs/iSQr62U5d5ClLeuSOFuEPkNpVRbbLEO3+ISnQ8PnAFvmYSvpkT1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGD0qpXLwHyjsTyF1mwGCd/CuUfkbppxGhoQBL91WF8r4Pp+PoV
	xF/YiddPczjMlQUz0YMICQlDciJLUTuWULdGOYbGbFrCWNoNUS+3ZwRwSCfEtrN9p9IJQ/UCen0
	Gg9A8zP4yYoaevSdHq4CszleeJ1muVBt9/FufRJKV1MAnjPYnA6RYx10DC5lrJhJ9/uVdLp5PNi
	G7EfZApXU5xXNRZ2xujo49W0ZvO6AR+kx1Tsp3
X-Gm-Gg: AZFdTZejjN6uKJgO6zZh1NtPWlPBoUz1eiLZd7rgoE7cptG563KgsUZXLxsPG9NZVPl
	Qg+FzMP6+KEsGzXfzpv15dimBUy6w9jGhDilwV2eQZBzmbKjw7hQEXth1s/mQA1iC1hqR/I+GUE
	RDYrOxoaGxY51SxCG8S0tSxv1JGdnD0gU35yQKSTmWAd8rmCO4ev1dNa52yYQZD1RBWWJM
X-Received: by 2002:a17:903:178e:b0:2f8:c96:1800 with SMTP id d9443c01a7336-2f80c961b7emr63969505ad.38.1798558652986;
        Tue, 29 Dec 2026 07:37:32 -0800 (PST)
X-Received: by 2002:a17:903:178e:b0:2f8:c96:1800 with SMTP id
 d9443c01a7336-2f80c961b7emr63969115ad.38.1798558652507; Tue, 29 Dec 2026
 07:37:32 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:37:20 +0100
X-Gm-Features: Aa3M54rUKg1KDZym8WouohKDGoU6Gbw2JJmiyQZ_-kwrG2DC5SCRDC2f0xtd4dw
Message-ID: <CAPx+jO-pULVyQ4ZBEq8pNJ0Qu6eNWma44Q8Js8a5icoi6cyUtg@mail.gmail.com>
Subject: Re: [PATCH v4 7/9] pmdomain: core: use dev_shared_sync_state instead
 of genpd_sync_state
To: Brian Masney <bmasney@redhat.com>
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Russell King <linux@armlinux.org.uk>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        =?UTF-8?B?QXJ0dXIgxZp3aWdvxYQ=?= <a.swigon@samsung.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Maxime Ripard <mripard@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: v-eZES59OzjXEmGG8QsN7Un0hfv6-kqw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX0+tSCHEw5Goj
 aDY+fjjCqBG3BaUMvHrkzaWAa0x7y9druxQrjN+7L20+eyg5TJXFRmSef/ZbRpz1+DNZgEQC5f7
 JFaHC4gwi8vafUGTxB2+Tk+4+UW2ayI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX9SY2TbFDRIPF
 oNtDBJbGJiN7BvpCwshvPWziFmoE/2SP1rFxDQcsUAOGY8bBhpZEP7vdZoHdbWrMi5Bm3oMGt8S
 Oy5OFxwoU1+4exr+IELp4o60tBdVORwiVofkL96JxxOaGsyIvxeEE5L5UcTSZx7ZecPq6JKeDeg
 5mlL99HLiD4F74e5Fgpzr6+eAW37b0ikH8k4TicLeOO8V16hmBY5bVHVOWct90FCXR9iynK+uZD
 vsWonYH0f5g/rdjMbPPWqNui0hucezY5BTxTaqdAJ5k9p9zvgxWfqLSAjPiRJR3Xr274D+Ob03m
 HHDRr2Pkyrwe84t9p+eY2CjIdJbmjp6KRC751wpfLR/ExSQEbvkm7JGjFtsFC7UVBgEPQeV+3Ym
 /ghTc18NTPOriaciRRrWLEwzdqdApAdiDuk13r+1k12ibRTXGCEneWkDMD06LVB25hz8b7TipbZ
 yBU5Dtt+pGCGcjqco1g==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b33d3bd cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=20KFwNOVAAAA:8 a=MEap7TFmD-h8dawPTwQA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: v-eZES59OzjXEmGG8QsN7Un0hfv6-kqw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290062

On Mon, Dec 7, 2026 at 2:51=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> Set in the core pmdomain framework a sync_state callback of
> dev_shared_sync_state() instead of genpd_sync_state() for all pmdomain
> drivers once all consumers of that device have probed.
>
> dev_shared_sync_state() is used instead of genpd_sync_state() since a
> single device node can be a provider for several kinds of resources at
> once (clocks, interconnects, power domains, ...), but the driver core onl=
y
> allows a single sync_state callback per device. Rather than have each
> framework install its own (mutually exclusive) callback, the clk, icc and
> genpd subsystems all use this one shared callback.
>
> Signed-off-by: Brian Masney <bmasney@redhat.com>

FYI, this looks good to me!

Kind regards
Uffe

> ---
>  drivers/pmdomain/core.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index fb40827895df..737ee89f849b 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2816,7 +2816,7 @@ int of_genpd_add_provider_simple(struct device_node=
 *np,
>                 genpd->sync_state =3D GENPD_SYNC_STATE_SIMPLE;
>                 device_set_node(&genpd->dev, fwnode);
>         } else {
> -               dev_set_drv_sync_state(dev, genpd_sync_state);
> +               dev_set_drv_sync_state(dev, dev_shared_sync_state);
>         }
>
>         put_device(dev);
> @@ -2890,7 +2890,7 @@ int of_genpd_add_provider_onecell(struct device_nod=
e *np,
>         if (!dev)
>                 sync_state =3D true;
>         else
> -               dev_set_drv_sync_state(dev, genpd_sync_state);
> +               dev_set_drv_sync_state(dev, dev_shared_sync_state);
>
>         put_device(dev);
>
>
> --
> 2.56.1
>
