Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680737;
	b=Yp6HwG80VbX8Htxb2KUUk3U9fqtTC53S4iwu6qty4mO6xQEWkrtrUX3yLjg8PbTEAuQd
	 xvu4htjZbsWXL7bkzYUdB+gm+XxOh3M65zXqClfZGizTpuOtthBgSF5tmkicbRiJx77Z6
	 Q8J4Zsw/q2DViQGOGRLswgjI2UMBv3LR7CrhMC+EPoYK+COUE5SbQMVceQYlq69b5QKZN
	 Hhq9UkNzif5Fsamyxnbx3rZsFaqA7yYsJeLSZFfUBT4biDL0Xzp6W1reL0RVDOD1FiXO2
	 TvHD30V8rPtt8h5n0JK7SoaV0wNrWCoB0fbcsrvEp3mwmldXremPFfCS9EXjHI1WPIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680737;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=arT2+HkFgFDO8XiEMY28Tkp0bn4pGXySukEIqDly7TA=;
	b=wGiPEytOE1b17pE9dqTnjZJNHIm9TVG+onmog1Ud/oIsvRnB/m41oSyJe68Z7lJZeUwq
	 C38ZRO3UKGmk626TFxNLVpxCiO3NARz5w6+gGkVRdBIlDzw+ElhqQJFOV49YBbqUzo8X9
	 bDu+tN4UE/Uei434j/b3XlcSHo8nl19ANswRHibyPPMtIVfKmhZoADn9TxO56u26AoPMd
	 xMc7n8NRXqesanUBojWVBRVY2A0zf6gfg9sUzdMLBEYDCt0l4oltvOxmerpcD3ltsbEq8
	 c5Yk53h/oF4T8ljZq5dhJPFjH3q6C2Nb4PdJsi6dZdoJaMv+Ydj8mfLWODFsjs8QDaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=xwSVUY7w;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F364606A32F;
	Mon,  7 Dec 2026 21:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F364606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=xwSVUY7w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=arT2+HkFgFDO8XiEMY28Tkp0bn4pGXySukEIqDly7TA=; b=xwSVUY7wqcemlPrZsxY/A2+Kc9
	yVjf0dgHlK0IajW+QX8vsvcQolbS/egOQOwDI8QOaBMI1Gve5vj8eu/Mkny9kJX2BcNn76FXbtlpH
	x+AILBTR9FBIzKId5m0NMgnDwCaQVP4pQcx+YMGBJ6cM/9uRl+L3n2n3hUrJRt4F6Jesm3mILK9OR
	pcabhzdkmQX0dXVhdW534BWwuz19BLUXWJr1HvermbBBZMnqbiOOAgAIwC9heGJV5ni3SqQDERz12
	3qgU7dhiemT88xBxHbf8lY0oSruEAb9B/RFCUNU0o7PQT5wlT/Y9ht5UqLP8vBTd3E3o/cDN+UsBm
	2L0hBTWw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 1579567540@qq.com
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Cunhao Lu <1579567540@qq.com>
Subject: Re: [PATCH v2 2/2] thermal: rockchip: Add RK3572 support
Date: Mon, 07 Dec 2026 22:58:52 +0100
Message-ID: <xc07HWytR_yE7Z2AD0kHZw@sntech.de>
In-Reply-To: <20261203-add-board-ok3572-c-thermal-v2-2-2f1032e09890@qq.com>
References:
 <20261203-add-board-ok3572-c-thermal-v2-0-2f1032e09890@qq.com>
 <20261203-add-board-ok3572-c-thermal-v2-2-2f1032e09890@qq.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Donnerstag, 3. Dezember 2026, 08:10:27 Mitteleurop=C3=A4ische Normalzeit=
 schrieb Cunhao Lu via B4 Relay:
> From: Cunhao Lu <1579567540@qq.com>
>=20
> Add support for the five TSADC channels on the RK3572: center, GPU/NPU,
> DDR, little CPU cores and big CPU cores.
>=20
> Signed-off-by: Cunhao Lu <1579567540@qq.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>


>  drivers/thermal/rockchip_thermal.c | 28 ++++++++++++++++++++++++++++
>  1 file changed, 28 insertions(+)
>=20
> diff --git a/drivers/thermal/rockchip_thermal.c b/drivers/thermal/rockchi=
p_thermal.c
> index 5e32703960ba..e762daab5b01 100644
> --- a/drivers/thermal/rockchip_thermal.c
> +++ b/drivers/thermal/rockchip_thermal.c
> @@ -1303,6 +1303,31 @@ static const struct rockchip_tsadc_chip rk3568_tsa=
dc_data =3D {
>  	},
>  };
> =20
> +static const struct rockchip_tsadc_chip rk3572_tsadc_data =3D {
> +	/* center, gpu_npu, ddr, little_core, big_core */
> +	.chn_offset =3D 0,
> +	.chn_num =3D 5, /* five channels for tsadc */
> +	.grf_required =3D false,
> +	.tshut_mode =3D TSHUT_MODE_GPIO, /* default TSHUT via GPIO give PMIC */
> +	.tshut_polarity =3D TSHUT_LOW_ACTIVE, /* default TSHUT LOW ACTIVE */
> +	.tshut_temp =3D 95000,
> +	.initialize =3D rk_tsadcv8_initialize,
> +	.irq_ack =3D rk_tsadcv4_irq_ack,
> +	.control =3D rk_tsadcv4_control,
> +	.get_temp =3D rk_tsadcv4_get_temp,
> +	.set_alarm_temp =3D rk_tsadcv3_alarm_temp,
> +	.set_tshut_temp =3D rk_tsadcv3_tshut_temp,
> +	.set_tshut_mode =3D rk_tsadcv4_tshut_mode,
> +	.get_trim_code =3D rk_tsadcv2_get_trim_code,
> +	.trim_slope =3D 923,
> +	.table =3D {
> +		.id =3D rk3588_code_table,
> +		.length =3D ARRAY_SIZE(rk3588_code_table),
> +		.data_mask =3D TSADCV4_DATA_MASK,
> +		.mode =3D ADC_INCREMENT,
> +	},
> +};
> +
>  static const struct rockchip_tsadc_chip rk3576_tsadc_data =3D {
>  	/* top, big_core, little_core, ddr, npu, gpu */
>  	.chn_offset =3D 0,
> @@ -1388,6 +1413,9 @@ static const struct of_device_id of_rockchip_therma=
l_match[] =3D {
>  		.data =3D (void *)&rk3568_tsadc_data,
>  	},
>  	{
> +		.compatible =3D "rockchip,rk3572-tsadc",
> +		.data =3D &rk3572_tsadc_data,
> +	}, {
>  		.compatible =3D "rockchip,rk3576-tsadc",
>  		.data =3D (void *)&rk3576_tsadc_data,
>  	},
>=20
>=20




