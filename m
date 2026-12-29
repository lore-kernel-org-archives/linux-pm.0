Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548828;
	b=ugG0EmeeH3HdfhzAyZgJAq57TV/CMt4uh91kUuNByQIFZXncVJDPl42DoVRmfqPJaC66
	 ILgdhuEPJ77yxPbGB/ZNfU47V0JiNHGgpmmyo/BOZruhhHjZ7Ler2CB1kknjVNsJlDElo
	 Kwt169vjZddKg+tQJDZG3azSMJbMM1hwMMEH/Qv2AY+VjBCsq5VEfepCiMxUnhRiml+EQ
	 AwVg9lfbXyhRQSRo2NEIW2Mqd9odvxmsSPObhWBtmRYLvmTlGcuoKWO2FiYibwDKdCvfY
	 4E9zPMGPbid1ARY5PLY12/+DhAla+Lqsra6VvxuEE1MOCRfYhrZp94wW5uNs6lZlTKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
	b=cD6urToFaYIk663jyPf+68SXTFbAmBsbwIYYK6h+nMEVPABgYUYEcT5Fkqv4HyH36ktu
	 Vb0N7xyCIJZNL+OZ08ZUu7NLcKmfuR6VBqa29Qm3Xl5k5q3aiBzsiTiFt3qo2OjwKg60t
	 2pCdEKkG06lDQfmor1PztZfv+bbCb7ua9Do5dw9E0DMRQecyfyWnCEi6b7Pm0zvX0kBxT
	 1C4jP6u7rqAljFx7V8VuKBLF3Wd2aNklnK6Y9ae22aG0eIWE4drQAxZzh9NKr1lG3QE0L
	 3XYqrhVYkmoar6E7yNeXetzW4Qhweu2clzTA9o8pHyz4PFHu2YBDM9c4cjdMSgklsAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BL9/lGml";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXR5EdKG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4506606A692
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 12:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4506606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BL9/lGml;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXR5EdKG
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkvRi834997
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 12:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=; b=BL9/lGml4/oWgZ+v
	BCqsjtawE3Fdc5sA7brgstwyg0E1muz3PqpkMBr1VwB5OW8c0J2BeU6DzAPjvdKf
	LLRc8dku+eObq09TmneXFTb6m9FD6ve9g/HtOLBq3V5s8ioiPYwozOcYD/R5GyB2
	GsVz1qrgnLs0k8xbF814jT+NOf2KT49GBUr50r9W3VPiDaGEDxZDHgmIq5PMXO2e
	YqDJrLhjYmRVIWV7viHQTuW2lP59wTrTI7D4mtjV2NeLH3jBhmX8TPmHO9ZzoLof
	QS3tShhwLMryIQ99aZd4IKdgsOiHncmMzaEZzj3IJj0rp8OOvWu5nEZ3MPlyT0mv
	xNBDDw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs2ydh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 12:53:46 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bba79ca13cso5868980a91.1
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 04:53:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798548826; cv=none;
        d=google.com; s=arc-20260327;
        b=gpq8GK/I+ncHyRrEq6GAQtXZykPjVnKvxkGU7JeflwQT6C7RTLOxTlmkRm5dolJbis
         TFRinGexDoXIlCnaAPiHdRrTv5ZSH4dPLhrW7Bt6lrfBzos5jlFp/RbABzemx4Y4Qq7E
         f987I1KkR4ut5s1K2fOEdj8nD4jmlPErZ0A1FTQEPC4+4fj5Vdhs+Arm0lBG0bGOx/Zs
         SDYSMxmMlOhjkt7AnJ/wTg2ucgevymijX0/zcT8RuShhorlAumoXP1s3tVmvK5X1hA8G
         C70tRclcDG2mXdXszRvJuf8bbXsWpTZJXOTGnGS9tpPtIKonhFys8qgUR5BbsH6kWE7c
         k/hA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        fh=Kx2buAl7ZJfR9T7cJmFQD6G2djmlQLVz4OBO1SxOcRs=;
        b=NJvjdb1R8laJqcWZYp0OhBzfLCePUjF8Nvq5f19YtdxIV22gzauKnLRUGJ3aTfPNEx
         Yv259+NseMv+5C1UDtPmCY3nhFhPN4Om8JfGjyF22L6j7IRgerZkN0i0IpEb5ZEwXzyZ
         f9qN0KQgs7wtz0lK2F3NvwdjGV7iVP9UcfwitZfc17yjMQQXuVE7lqU/F8P/+ctE1N5i
         /Xvf1RaFv2A9/dZ1LhMw1Fo6TneMPC5PG7gx6qO7gdFWqoo8DzByj39kXXUKO6OsaSY+
         IdDQVAswtrY36YeoDNHTaMDmv2fvbEzZAz4oKoUFVsGahnsMN7DXkvzpPL0pG137FcaD
         h6qA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548826; x=1799153626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        b=XXR5EdKGP0Oyqn58IjcXpL8UT8TVaYDFvaCh1R88oiE5fMNXt7aLExXNPDoUYamYcK
         rHCoiB21EzaCqvLt0VdC79JiHfg/TcT5poYyUmaM8L5e3HkHklt/SOqNlTTMXgZ2VgNT
         zy/EXzQ6j5LvynGEsXpPw27nswBOtYPcXbSpDqlPMILoJ75lGccBqHlrUnxUkMk0NAuk
         1CJtxAQX2/V1fYVx4peSt0q0KjQbLLTFJncDXSsg7hJJjK9DItGw2Azbi94awHEffQaw
         Vw/7b2tC3bNJOfZIC8LPIcxLAPAtCU2KIoiI20qCWWE6L6pssEKjbDCzmK4D85oorq/I
         IIjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548826; x=1799153626;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        b=FycqLaifE9Bi8M3l7Kdh4FQ/sA1UxR0mR0IvhzU3m0LEG9t7EbxV6zkTgHeXWjmfGD
         bUeono75mQtvjpe+ejOwvSBD7sUeaOJPK3JMDQynzrgSXGcsDGSS8MCScKN69B4P3cLO
         90Ng6qrA5KnPirnLotHPj96bTy9Ehp7ltGpp9X7FA1sTHA0bfICm024DvPYnl6KMqVsW
         c3OoLlg3uxMOzt1YFC1l6Qv1qE0ZkjGXsXwt/rHWgCxlpeyH2t5G+2PXfXe0RCdo4WZt
         gt7ow2vvwbDu11eAsa+ZI0MWblwHcFr/FcfAwRwTRHyXasRJEag8+ZMZqcpgm/Ka/RKE
         x48Q==
X-Forwarded-Encrypted: i=1; AL+hErFsYDGltK0XvD7r3nD5SR/z4vhPre1dG54ICV4LMl696oXDm/GtlYKdeQpN8PZVlyjPx8tbFJCQTA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFUu04gnEBbQyyx73EmCp2dpApCLRRgxcAQ1cpSOXaIdK+9GmhL
	zcHnbDf9KDIZQiM34QlJ+YuTrNWijJ5EOPpKz6OGknj7JYFCs4+ouZH74VZzQK6TqttZ+6xZ9ii
	dx9hYYjiGszB27Bofc/0CFvUNVWv7rnUS0qsNdwqBSDonyAgqbxbigsKTXxSig5RB5F460VfQIJ
	bbanWxlN/Osk9puMoY0aszQYn4UFdIplp1InHQ
X-Gm-Gg: AZFdTZe5dNdogzE+V82pWXOgzo/3ZCtfvRndwOR1WEhL6ZI7ljvnhX/ANuoxQDEkVQn
	Tk6UyaPbNbbuCg3fM4frfJs+lX0l1xJ+pOmAO4VycDDrjZOaqIej00XQGPfmeWIWV+MY21ACrl5
	+H+5hxX+uegQ24cMT3Z2LCGa4+iZpEGi6jN1hGdXvynHq3Jc9dTb0+WNEU4Y7drutPVR3N
X-Received: by 2002:a17:90b:1a8b:b0:3b9:ba01:b91d with SMTP id 98e67ed59e1d1-3bbbaed1824mr14867456a91.1.1798548826156;
        Tue, 29 Dec 2026 04:53:46 -0800 (PST)
X-Received: by 2002:a17:90b:1a8b:b0:3b9:ba01:b91d with SMTP id
 98e67ed59e1d1-3bbbaed1824mr14867437a91.1.1798548825657; Tue, 29 Dec 2026
 04:53:45 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 13:53:34 +0100
X-Gm-Features: Aa3M54q958zRL9DSI1W4-KgUD6lECfLxSati-5axsD65XxwXzNUXDGwOI4A7yyo
Message-ID: <CAPx+jO_-TgrvuSm3E743ZiG+k5s-GyvMgtLOXJZ3bem2LtS9ig@mail.gmail.com>
Subject: Re: [PATCH v4 2/9] pmdomain: core: export genpd_sync_state()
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MSBTYWx0ZWRfX0xV52Kp77TNg
 0qz14v5RIpAJKWb6GsA7bFkoTeWVEJQ5KoY6AasTW70h/cSwzoHQYiEUEOgZW7xl6TS4GbeUfbx
 0qeykjTnpFP2eJ26S6cK9/PrqBc+AT4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MSBTYWx0ZWRfX3EsbA55DSf30
 yUctMssL2mLkT8pZ2USZ7paq0wXi1QhqRVOSFr6HGgpgtFNqoqBFAk+QDobwWfUdDi6lc13vKGp
 khSMUndlHxNS/pq460vLRlHjn+ymwZ8qMG9nqrnEaXJUbj4OQZb2RTfOT1j/QdIH4ZvDFOroyDp
 DIFtg3vz3+7w63WM+CHLxVF6KydryKEo5Kkjc9HOMEwHMzvRuGco1JxgyN7bfs/FVZ7z+gwArtt
 yZ7ykQs3OV3LDOo9vtzhp9fGCSMFiwGoelhb9las7hc4dekEhWxJAGaZ/1UX7DpbRMAtkTQFrHQ
 FL9I/qoQo4cUoNHpX8ZwoOV/UAAg9i5Hjpj9OAuZ8KIAGzEuFCQagQQcJgYApLgn5963o7SyU+t
 9fbGFRP/aj3nP0WuiRWVembi6VGs0zF6DoXbCvm6vBkv3PLeRZbF7FhpGI0b5omyj7eSrw9eo1N
 rhZj/ZV3Hm/IqZ14bWA==
X-Proofpoint-GUID: DbGGLbIN2T9u2bXbxSr_EX-2gEgdl2ae
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b33ad5a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=20KFwNOVAAAA:8 a=LhkHyE_8kmBUCWTFjpAA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: DbGGLbIN2T9u2bXbxSr_EX-2gEgdl2ae
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290051

On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> A single device node can be a provider for several kinds of resources
> (clocks, power domains, interconnects, ...) at once, but the driver
> core only allows a single sync_state callback per device. In preparation
> for allowing a shared sync_state callback to be installed, export
> genpd_sync_state().
>
> Signed-off-by: Brian Masney <bmasney@redhat.com>
> ---
>  drivers/pmdomain/core.c   | 3 ++-
>  include/linux/pm_domain.h | 3 +++
>  2 files changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index 964e44c2f78f..fb40827895df 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2780,10 +2780,11 @@ static bool genpd_present(const struct generic_pm=
_domain *genpd)
>         return ret;
>  }
>
> -static void genpd_sync_state(struct device *dev)
> +void genpd_sync_state(struct device *dev)
>  {
>         return of_genpd_sync_state(dev->of_node);
>  }
> +EXPORT_SYMBOL_GPL(genpd_sync_state);

For now, I suggest we keep using of_genpd_sync_state() as it's already
exported and does the job. We can discuss if we want to change that
later on.

[...]

Kind regards
Uffe
