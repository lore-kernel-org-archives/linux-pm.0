Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796098436;
	b=SKUW4QPfxiZ/r05C/bMdPoqVuAx0YqGuvV2f+lBZDKjkJu49uvzFNq/jWg+72pxnSvQU
	 AZO/FsIF/Ei4DhOsKCjQ4OhGG9G2P71/2kUa8KNtXhJCpxdlo6zimSbdfuZ6yfc06it5F
	 IMUyAaXT6XhH3L7G/KhhFZhNKMD3iC7un538NrTlY0gkGYwwOAKYzpzc1a6E/2p2fcijV
	 NJydD83qyq6efdVKt4xUCtFZKMshZJw0jzI6R2XD1N95uScza/NWO+G4ZOmznYWMCqSxs
	 jNEM5Eg4UhQKZCv7wPrAm6wj+WuFv1UYNXz4LhKsi7fyg72OC8v61kYJ5JRqRLXEbWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098436;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=3GsYlNUP1C685ALBzU1p/2ejCyt6bvOgPLwT+UAnXoU=;
	b=Ea21QodZBf9x3kLmCYd5CTDdF24IrRr+xQ9tLgOvjY6fBlQbmEsA956fm3Ub0v7T4FPC
	 eqUy1Vdkzxn9O+jkJVPm8XtDOkg+7GcMdYvlOp7PDCAVZOJ3DxdtwSXKkwmMD9vh9v0Wj
	 VTen12s/J0E8K6Xz/kz6wgqvPvlu+HtpAwbcanyz1/wFLQAyBW2ejHeMxofvR4eUGbOdS
	 ndQ9M4EZDD4F8C2nMSxVs2WitxzUcRYASeTBsghXFAgYBM4Kh4qTsm11+WTmftku1NN91
	 lODCiOhwsfgT/n5fq1sokSeDqOH1oZ4+dE9MGF+YGreuNL1/RubRYUikPFVZUga2www==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=CKAvGhrq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5020A606A31A;
	Tue,  1 Dec 2026 04:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5020A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=CKAvGhrq
ARC-Seal: i=1; a=rsa-sha256; t=1796098430; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=kBSkehKvw4MeiHp4evT286kZuKRsC5J/nxyNLnImg+zLWEOLbBZOy9oq7kQEJKmeuBmTjVwDWpG203phIdxY5bOeOPzj27qmbbZMavcQUUxcFL9LxTLMY0Pkxv68KSVKKMVd6c4TYVfJ8aN4GxmASKqRRVrthPzBefZOqPwNzeU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796098430; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=3GsYlNUP1C685ALBzU1p/2ejCyt6bvOgPLwT+UAnXoU=; 
	b=oBT/8kvDkh/kjMKLUFBAdZqPXNRUHsBvUb2uTBAwSEZzaR0Bx5h6MYQi6czmyjkoLS103CalCkiZwQ0xT/lTA6nEx7X1DWcorFgcbLC1f4hdVLsxVXhxv+kD+nHok32BnamTUoof9r5lxoguwhsc/0ApuYouw2reMw3Mw/PN1gk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=CKAvGhrqHKqlPp57heIT7SngZj0LZPZwmV9SBg5ddGVzNekzhGFmTzaJhuEGT5bQdTf992qCSbFuCAedEh9SVV0MYYwcia62z/uZRGEcoQy/EN9VyV/Rw0mtYwr1pg8+AcuPcCmOnQGylkazmVEne3+aGPGyx3fR7RYglGpbBs0=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=3GsYlNUP1C685ALBzU1p/2ejCyt6bvOgPLwT+UAnXoU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796098427823748.5624962707572;
	Mon, 30 Nov 2026 20:13:47 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id DE147180BA9; Tue, 01 Dec 2026 01:12:19 +0100 (CET)
Date: Tue, 1 Dec 2026 01:12:19 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Olivier Louvignes <olivier@mgcrea.io>
Cc: Lee Jones <lee@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/7] power: supply: axp20x_usb_power: Add support for
 the AXP2101
Message-ID: <aw4Qv7CvUm7MudX5@venus>
References: <20261115171150.64431-1-olivier@mgcrea.io>
 <20261115171150.64431-6-olivier@mgcrea.io>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="2jlcuukuwmtgplbq"
Content-Disposition: inline
In-Reply-To: <20261115171150.64431-6-olivier@mgcrea.io>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.93.39
X-ZohoMailClient: External


--2jlcuukuwmtgplbq
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 5/7] power: supply: axp20x_usb_power: Add support for
 the AXP2101
MIME-Version: 1.0

Hi,

On Sun, Nov 15, 2026 at 06:11:48PM +0100, Olivier Louvignes wrote:
> Report whether VBUS is present (bit 5 of the first status register) and
> the input current limit (100 mA to 2 A, in IIN_LIM), and update on the
> VBUS plug-in and removal interrupts. Nothing is written: the AXP2101's
> VBUS input needs no set-up for that.
>=20
> Tested on a HiBy R1: unplugging and replugging the cable gives one
> VBUS_REMOVAL and one VBUS_PLUGIN interrupt, and "online" goes 1, 0, 1.
>=20
> Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
> ---

Acked-by: Sebastian Reichel <sebastian.reichel@collabora.com>

Greetings,

-- Sebastian

>  drivers/power/supply/axp20x_usb_power.c | 86 +++++++++++++++++++++++++
>  1 file changed, 86 insertions(+)
>=20
> diff --git a/drivers/power/supply/axp20x_usb_power.c b/drivers/power/supp=
ly/axp20x_usb_power.c
> index 7625366104bc..926f9c3f1239 100644
> --- a/drivers/power/supply/axp20x_usb_power.c
> +++ b/drivers/power/supply/axp20x_usb_power.c
> @@ -31,6 +31,7 @@
>  #define AXP20X_PWR_STATUS_VBUS_USED	BIT(4)
> =20
>  #define AXP717_PWR_STATUS_VBUS_GOOD	BIT(5)
> +#define AXP2101_PWR_STATUS_VBUS_GOOD	BIT(5)
> =20
>  #define AXP20X_USB_STATUS_VBUS_VALID	BIT(2)
> =20
> @@ -172,6 +173,24 @@ static void axp717_usb_power_poll_vbus(struct work_s=
truct *work)
>  	power->old_status =3D val;
>  }
> =20
> +static void axp2101_usb_power_poll_vbus(struct work_struct *work)
> +{
> +	struct axp20x_usb_power *power =3D
> +		container_of(work, struct axp20x_usb_power, vbus_detect.work);
> +	unsigned int val;
> +	int ret;
> +
> +	ret =3D regmap_read(power->regmap, AXP2101_PMU_STATUS_1, &val);
> +	if (ret)
> +		return;
> +
> +	val &=3D AXP2101_PWR_STATUS_VBUS_GOOD;
> +	if (val !=3D power->old_status)
> +		power_supply_changed(power->supply);
> +
> +	power->old_status =3D val;
> +}
> +
>  static int axp20x_get_usb_type(struct axp20x_usb_power *power,
>  			       union power_supply_propval *val)
>  {
> @@ -315,6 +334,42 @@ static int axp20x_usb_power_get_property(struct powe=
r_supply *psy,
>  	return 0;
>  }
> =20
> +/* Input current limits of AXP2101_IIN_LIM; 6 and 7 are reserved. */
> +static const int axp2101_usb_curr_lim_table[] =3D {
> +	100000, 500000, 900000, 1000000, 1500000, 2000000,
> +};
> +
> +static int axp2101_usb_power_get_property(struct power_supply *psy,
> +					  enum power_supply_property psp,
> +					  union power_supply_propval *val)
> +{
> +	struct axp20x_usb_power *power =3D power_supply_get_drvdata(psy);
> +	unsigned int v;
> +	int ret;
> +
> +	switch (psp) {
> +	case POWER_SUPPLY_PROP_INPUT_CURRENT_LIMIT:
> +		ret =3D regmap_field_read(power->curr_lim_fld, &v);
> +		if (ret)
> +			return ret;
> +		if (v >=3D ARRAY_SIZE(axp2101_usb_curr_lim_table))
> +			return -EINVAL;
> +		val->intval =3D axp2101_usb_curr_lim_table[v];
> +		break;
> +	case POWER_SUPPLY_PROP_ONLINE:
> +	case POWER_SUPPLY_PROP_PRESENT:
> +		ret =3D regmap_read(power->regmap, AXP2101_PMU_STATUS_1, &v);
> +		if (ret)
> +			return ret;
> +		val->intval =3D !!(v & AXP2101_PWR_STATUS_VBUS_GOOD);
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}
> +
>  static int axp717_usb_power_get_property(struct power_supply *psy,
>  	enum power_supply_property psp, union power_supply_propval *val)
>  {
> @@ -643,6 +698,12 @@ static enum power_supply_property axp22x_usb_power_p=
roperties[] =3D {
>  	POWER_SUPPLY_PROP_INPUT_CURRENT_LIMIT,
>  };
> =20
> +static enum power_supply_property axp2101_usb_power_properties[] =3D {
> +	POWER_SUPPLY_PROP_INPUT_CURRENT_LIMIT,
> +	POWER_SUPPLY_PROP_ONLINE,
> +	POWER_SUPPLY_PROP_PRESENT,
> +};
> +
>  static enum power_supply_property axp717_usb_power_properties[] =3D {
>  	POWER_SUPPLY_PROP_HEALTH,
>  	POWER_SUPPLY_PROP_INPUT_CURRENT_LIMIT,
> @@ -682,6 +743,14 @@ static const struct power_supply_desc axp22x_usb_pow=
er_desc =3D {
>  	.set_property =3D axp20x_usb_power_set_property,
>  };
> =20
> +static const struct power_supply_desc axp2101_usb_power_desc =3D {
> +	.name =3D "axp20x-usb",
> +	.type =3D POWER_SUPPLY_TYPE_USB,
> +	.properties =3D axp2101_usb_power_properties,
> +	.num_properties =3D ARRAY_SIZE(axp2101_usb_power_properties),
> +	.get_property =3D axp2101_usb_power_get_property,
> +};
> +
>  static const struct power_supply_desc axp717_usb_power_desc =3D {
>  	.name =3D "axp20x-usb",
>  	.type =3D POWER_SUPPLY_TYPE_USB,
> @@ -722,6 +791,11 @@ static const char * const axp22x_irq_names[] =3D {
>  	"VBUS_REMOVAL",
>  };
> =20
> +static const char * const axp2101_irq_names[] =3D {
> +	"VBUS_PLUGIN",
> +	"VBUS_REMOVAL",
> +};
> +
>  static const char * const axp717_irq_names[] =3D {
>  	"VBUS_PLUGIN",
>  	"VBUS_REMOVAL",
> @@ -815,6 +889,15 @@ static const struct axp_data axp223_data =3D {
>  	.axp20x_cfg_adc_reg =3D axp20x_configure_adc_registers,
>  };
> =20
> +static const struct axp_data axp2101_data =3D {
> +	.power_desc	=3D &axp2101_usb_power_desc,
> +	.irq_names	=3D axp2101_irq_names,
> +	.num_irq_names	=3D ARRAY_SIZE(axp2101_irq_names),
> +	.curr_lim_fld	=3D REG_FIELD(AXP2101_IIN_LIM, 0, 2),
> +	.vbus_needs_polling =3D false,
> +	.axp20x_read_vbus =3D &axp2101_usb_power_poll_vbus,
> +};
> +
>  static const struct axp_data axp717_data =3D {
>  	.power_desc     =3D &axp717_usb_power_desc,
>  	.irq_names      =3D axp717_irq_names,
> @@ -1056,6 +1139,9 @@ static const struct of_device_id axp20x_usb_power_m=
atch[] =3D {
>  	}, {
>  		.compatible =3D "x-powers,axp717-usb-power-supply",
>  		.data =3D &axp717_data,
> +	}, {
> +		.compatible =3D "x-powers,axp2101-usb-power-supply",
> +		.data =3D &axp2101_data,
>  	}, {
>  		.compatible =3D "x-powers,axp813-usb-power-supply",
>  		.data =3D &axp813_data,
> --=20
> 2.39.5
>=20

--2jlcuukuwmtgplbq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsOEOMACgkQ2O7X88g7
+pr3WhAAkfcOIVeg9oA3Y++jQ9JB2PH6M5a1rOE7giU1REM96eqEIYjMkrFHozrc
zcyYN0aCbOhbEyQm3gyhg6YLLWqphalCO6T3NVUdoWuE8GL971fDrJBFkiGd6Cif
LJX2TWh7dDpKvGa1idE/RizMlS7ybHerWjv6PMqOYXR0ztSPeH58aem0Uugjo613
XEaikt4w4ziWXSsyiFI7pOs1Ewq10NtV85GRqX9lp3VgB5CcdK0G9J+9SZeR5zbu
wokx6AsxcOhWRmKmZy4qY/CsBwI+Vxi0jXfUm92zXG330yLWxoFuM7PojIGoOMkB
P+nw6CzOEnUgG4WmbwFVb8+yWGPc/YMOzckXkUFycetJLPvOnb8u8CI2mUabBgPB
lHGRace/BLExfYDV+vMgrGHCnhnnPeiF7JQ3oknsGDcTKEqUC9+0xWgwU0s9LJo8
bXh0J1ijyZYEHCiQbS3379Wx6nz8sDUB3BQ7BAq3NMF2t9b7KzeBrAzOHBL3m8Nu
uwmNk1Q/W/tKlMJoyOcAIA8sC66bNR42mbxMqaQ4TQZcSCFV726He1pJ3IK3pUDM
uFgkkuV9yR8nRx1X/uxW3BMSF0pZVSpA4vejbKj0l728XPeQKC1+NqVAykyWqGZh
5iOEbiB7mKxVOgvZCNBGpn3Dpat7yzbeDHM7D7ol8ZOfTYy+IHs=
=cI0X
-----END PGP SIGNATURE-----

--2jlcuukuwmtgplbq--
