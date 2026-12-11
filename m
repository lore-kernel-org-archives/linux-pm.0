Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999804;
	b=nTMSa5KPYRFqThsonoB/ZPxGVJmSW7+z9Yx1P1wj/i8LwCGPb4j8SzeWqUqwFOGpBeGI
	 IEcmCsdHR0yFYh8isOD2U3OSnj9Ii5fpMlHIqMCh4K1CEd8paoPRRJwnele1VQx90oevp
	 CRigokaVOHpxLIqZVgGO2a/EPovR1qntcc5Qj0ND1ukl8RRAZfbKy1N0DRyTZ46Gzcowl
	 I/IbeG2Ie4xpu7r5WIn/vbpoTEReKi5Tb+r6T6YwkVnVHIm4A5drOBhxHLL4tWcAvyw9o
	 A6dztXYksT5rhY9XTJQp2oiFZTMzvhOsZTjxKpN9pkJKf0TQ0Wz2L5m6Xsn++6CrxPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
	b=uw2FGSMyMEWqPFPa7RdDa3mdW+kXqEuyZZWNPn8TUk/PoGJ2scVcgRY9qivlHdx1lZRX
	 b3u3fhQ7odLqiysO8AEMprNGt1HojnlgSRrXn/lpY/Y76xvGZGnJyVseputmGTxBjSRNd
	 cKYhp6n7Ydvui6LYh7VboAT3JHa4buIZYmnM6a9DEzOEwuWjWc1yAAj4G9qHL0Eyxa8a0
	 Yv85dU0iYWrSgfTZvZBC2Al3PvHHfAqpugfKfjUZ4nq83N0+H0BL/soMfoJt5Xw0/RvUf
	 viNfhfp9whydLzqb8yg14YmppUfCzzvRQ/xkAx8nMP+lv8BOZz92XFHDkY1aaogx0YQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BYNuD8/a";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFVMFqpB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 221C8606A335
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 221C8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYNuD8/a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFVMFqpB
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p6XG130765
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:36:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=; b=BYNuD8/aon/EoxKO
	1KbNfd6yeehYddGmcvcgbifH4B6dXjG8kXjKVrlI0KlDZb9FRetg8NRvuYSw+0z8
	rEyOl+Wtwvzcv0eW8z92PTqPikAfGhcqQMY8ue0DD1ZtfIcHb+9tB2MwOmC8ZK2O
	cmaBmS35hJAk1NKDW0Gn2Y3MrveW5I54RMEqsjOsVGSQjaknd/dnaOLiy1x8pXep
	hiG51PaWy/60HMaa78h8/rybu/Mt1T8KEEf+axbjzEWPfHMSrZ+lOCgtgCt8US+Y
	BAcIwAkJoZFa92ywYenAl8OyE886KYVi4JD2akTimfOnQ2LeHNLYsfIufHJu0oCB
	VQAF8g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hnk9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 14:36:41 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f053f95aadso8836285ad.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 06:36:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796999800; cv=none;
        d=google.com; s=arc-20260327;
        b=pUlDFnE7lwqZCYdXO8HNPPLeec8868cvOAowLrGKRfpW6qw0xH/fhooDoP0dIyqVcP
         FFdGtXND+oMEH+BYIb6rZ6IDHp0988Is+4+Ohx0OnsX4TuLj/qZEJSOWNv6Y3dzpvuV7
         RscFLahip86QRtmE1Zb1v5pMwOuWgBhGaZNlDAGsMTBIT2FGVIqWzr5IuZ2x10Fo6iT8
         /SfTC16f6aHDMOyk/7WA2FENs7BE+XLkFOqv4pbpU1snkbyrjdYMFFLaqLHvKY18rRXs
         Js0S8lHBrHJm03z0lIWWPHd06gOZKj80E8q6v8+7WNv5Mq6qh/n+jxkIABWcA+8RAbVw
         L+Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
        fh=k6OVgE15N+sFawMGWD9sfervUys47ebwYa/rQqTCSwk=;
        b=eQczKRgONQu3Ev22rANnOUjbzqdlEyUtMX5pqgeSTtAOd/qPx2Hgw+bVD1hsbmwOyA
         aLW3zeT6OQtuo0pkvYEBAjkwZ4p2TeMYgtVCnesMdYO3dkl1wU+bOS5KrX6dp4uEv40w
         SLQu7ubOcEXiSwYBtZUWw/YnR+3DRc4g3fXqSnWl0G4UbNKUNAqT9mG9MBuGNJ18qVXp
         3IMzVs+RCQGFiPpCGgYfyZi/uMmqXudM2pRAbyyhpzyrTs6DpbYlGq+GOS/UlbzZR7NK
         776cQjndONwblbSMgxw8dRr/y5Vp3Di2zzwu9+cnkaDvM5aTvnGT9iTmmE6d8xTPBr+F
         CS2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999800; x=1797604600; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
        b=YFVMFqpBHdj6LH2WX9X9/DZghi0hXE10u7jyhrGpM5sa6LFBtjb0Z3ensAJEgsfUvh
         xsGJVGMPw7dBEaF9GJWQn8wDh0o4tDLXishcdt1chXNuoVvB9chfJJ9fqOaWcPdoH1qi
         tzXL7RJ/bA81Ju3EQzz3YPRKox4tqHeffKgvx4nu8QQbAJkVV1xVzIpwVGpkTGtTU2tU
         1ABxXpI+llMsCTS4kVb70+tSteKfsU2CVxl2iot7mWcwocMxAJwpQe51G/lekoTyWr8H
         QocullvSxgI2+ZjlXihzIxLK+ztqjmeGR59wHEMuFmDVfbPjtYO+7NsBnZeieEUm5fa1
         Q4GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999800; x=1797604600;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
        b=puoryUeTWKeohN+ZQJGL63hnb6FMxnXF9Su46PhVMRbAH5I7twnEWc0TwwopSOv7NB
         /bz+ArdeWhIFXXmr/pShg3ucRSmHCS6Q5EanRnQcCS4dcCrzM+t9mthhz/3hnDrs3rzt
         Chd5k/ctiBvEVAFyqTkkVix/aCjMCGXJGO11R0btEOl8pDzScKE1h3hTGXL45NSn0PtV
         dotldsjBaAZ4C/3gdmMejypLWDxJV3vyRhjqpH+foTpg54K77N2qZ+2xjO5Mw1OlFnZR
         I9tTLgKR63ICYXTQZ5rckX9iZejO2W7VLtDbh2BNuCTCge4BMBTDLqh2zEqQk+M+BYyX
         5Gww==
X-Forwarded-Encrypted: i=1; AL+hErFz+cDknftFiddaFYzlalROaQzeShwGsBNA2OV8sX5KPnxesELUJxdehCoelNCurD+AAsoGxvg0ag==@vger.kernel.org
X-Gm-Message-State: AB4q+uEbt5V7e0/8jRTsS4XYgeoQAi6z8pBTPlyW9cswjt0yf9wmBS5x
	cyfdRur3aZhUNLu20GDA3oXsRxVAydBawCHO35Ktq02hHeJfiwizOyUyFC8YH61JIKi0FvIeNCe
	1cSBPcvoBSTqvH8d62BxPDcU4wfCsKPxS9YsgMU70bPp7xnmZCrRTQpBnvuB1ngrjRtB+mC8FnJ
	fU+Ok70RClWla3SdjBmLaqEL0nECYmuuD50l84
X-Gm-Gg: AZFdTZf+BZ5mhOSsdgByE3C+mVMYfyxz7D2XJ8KMaXtmXA5DeEnpBAN5pV+J7dU/7LL
	rlEfjBiu7HqTi134tEHeS7lh1xzRcLBWrMzoByr/SadD2EDT1lDO/j7Oxza96Atey7oQPtotIVW
	ykb0VPyrHaOs/x7ZKAA0biKPc84lzIVazk7W3wAs8d35Rtp5wsTeU4ZMVcqAIpRFVHi6Vq
X-Received: by 2002:a17:902:e5c9:b0:2dd:ad73:5b6c with SMTP id d9443c01a7336-2f47bc32f35mr29221005ad.28.1796999800497;
        Fri, 11 Dec 2026 06:36:40 -0800 (PST)
X-Received: by 2002:a17:902:e5c9:b0:2dd:ad73:5b6c with SMTP id
 d9443c01a7336-2f47bc32f35mr29220625ad.28.1796999799879; Fri, 11 Dec 2026
 06:36:39 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr> <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:36:28 +0100
X-Gm-Features: Aa3M54r3fSdbZdQXFJMx8ooA1oXuNvTQ5sS4KOPOxfnnW2TdUTdcAThe0_NQ8lM
Message-ID: <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com>
Subject: Re: [PATCH v6 07/13] pmdomain: amlogic: meson-ee-pwrc: power up
 memories for boot-enabled domains
To: Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel-dev@aliel.fr
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
        linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX/Mlwg/h8Lzs9
 6TwjqHDa/Ptyk0AlXzfMIJFj5rgU8ZQWoEvBI+JuKlLPHxzbeZlyBS0JZ0eHUrsCl6G42FMtZt9
 vvGhvWvYKCrGp3EptbWHP/K0EJwNEm9ulacAnv6e2yPiGorZ+NdVfoZRmU389XjB+3ZRDMtuuM3
 BVSVROHtWrwEMCcFt4egtFkxmHN1cUtEMGcuReuG0H1chD5jCjvuPbpNZr/RFG+r0aoGhwvIKTN
 UDFCOjmDtm4JsyqxoGvrhgsq4DYdNey5lv/LFUfV3HsKrNNZVktaXpS+OSs5sbAiCa1EbKwuqw0
 kZ/uNAmtYz5wFgDziR6TWtJ9dtmIspyhsxnwOscS1HSEnZnQlU+X6bGZROXN4FhUrLrA0kGxkVR
 HKEiH0Iq4j7WE24DZuR7SPrZAicfkVWOX4EhWVCaxAdNx/P6d0TMXOFoxnUNDaLtBi8AH0NtL68
 fEmJS8s3LRkBQD3faKA==
X-Proofpoint-ORIG-GUID: FyMxw_WdKAlONqI_VWnKhQKuBjgQVJI1
X-Proofpoint-GUID: FyMxw_WdKAlONqI_VWnKhQKuBjgQVJI1
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c0a79 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=zH7TnIvAWWhA1n-d4cAA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX/qM189gGUrYT
 f7RjIGObGLAI62GpLe6gRbIk5uXFWzzjsTVhcuduZxIpx/8tAaQfJxTMI1yHe3xs87RvPAiq2pb
 sf68ymjczGn4nMuM1nY8OZkxkzwl5r8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110058

On Tue, Dec 1, 2026 at 9:14=E2=80=AFPM Ronald Claveau via B4 Relay
<devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>
> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>
> When a power domain is found already powered on at probe time (typically
> the VPU domain left enabled by the bootloader), the driver registers the
> genpd in the ON state with GENPD_FLAG_ALWAYS_ON and never calls
> meson_ee_pwrc_on(). As a result, the memory power-down bits of the domain
> are not touched.
>
> pwrc_ee_is_powered_off() only checks the top-level sleep bit, so a
> bootloader that enabled the VPU without waking every memory block
> leaves those memories powered down, and nothing in the genpd framework
> will wake them since pm_runtime_resume_and_get() is a no-op for an
> always-on domain.
>
> This is a preparatory change: a following patch drops the explicit
> HHI_MEM_PD_REG0 write from the meson_dw_hdmi driver, which relies on the
> power domain to power the HDMITX memory.
>
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>

This looks like a standalone improvement for the pmdomain driver that
I could pick up for v7.5? Please let me know if you want me to queue
this.

Kind regards
Uffe


> ---
>  drivers/pmdomain/amlogic/meson-ee-pwrc.c | 19 ++++++++++++++-----
>  1 file changed, 14 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/pmdomain/amlogic/meson-ee-pwrc.c b/drivers/pmdomain/=
amlogic/meson-ee-pwrc.c
> index 338f70d77bf0..b3ae5cd7bea8 100644
> --- a/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> +++ b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> @@ -392,11 +392,21 @@ static int meson_ee_pwrc_off(struct generic_pm_doma=
in *domain)
>         return 0;
>  }
>
> +static void meson_ee_pwrc_mem_power_up(struct meson_ee_pwrc_domain *dom)
> +{
> +       int i;
> +
> +       for (i =3D 0; i < dom->desc.mem_pd_count; i++)
> +               regmap_update_bits(dom->pwrc->regmap_hhi,
> +                                  dom->desc.mem_pd[i].reg,
> +                                  dom->desc.mem_pd[i].mask, 0);
> +}
> +
>  static int meson_ee_pwrc_on(struct generic_pm_domain *domain)
>  {
>         struct meson_ee_pwrc_domain *pwrc_domain =3D
>                 container_of(domain, struct meson_ee_pwrc_domain, base);
> -       int i, ret;
> +       int ret;
>
>         if (pwrc_domain->desc.top_pd)
>                 regmap_update_bits(pwrc_domain->pwrc->regmap_ao,
> @@ -404,10 +414,7 @@ static int meson_ee_pwrc_on(struct generic_pm_domain=
 *domain)
>                                    pwrc_domain->desc.top_pd->sleep_mask, =
0);
>         udelay(20);
>
> -       for (i =3D 0 ; i < pwrc_domain->desc.mem_pd_count ; ++i)
> -               regmap_update_bits(pwrc_domain->pwrc->regmap_hhi,
> -                                  pwrc_domain->desc.mem_pd[i].reg,
> -                                  pwrc_domain->desc.mem_pd[i].mask, 0);
> +       meson_ee_pwrc_mem_power_up(pwrc_domain);
>
>         udelay(20);
>
> @@ -478,6 +485,8 @@ static int meson_ee_pwrc_init_domain(struct platform_=
device *pdev,
>           * prepare/enable counters won't be in sync.
>           */
>         if (dom->num_clks && dom->desc.is_powered_off && !dom->desc.is_po=
wered_off(dom)) {
> +               meson_ee_pwrc_mem_power_up(dom);
> +
>                 ret =3D clk_bulk_prepare_enable(dom->num_clks, dom->clks)=
;
>                 if (ret)
>                         return ret;
>
> --
> 2.56.1
>
>
