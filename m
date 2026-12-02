Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796190363;
	b=zEwY/2Hvz+4vRU2fO8jBvLS7WZbPHKl3VTWn4blCT1I/mHevI+OHkFYXL3ySfhBXVglK
	 T9JGucBLkMfbbill5Lwy0bTCFlfikCH/NcB+sVaPukZZYVlpwccaZfHH793pMACUFqK+C
	 kQi03N8dOPze7Q3yYxhI6Pu/hYm7GkQ0XyNA94ULvjiANOmBR1NKH7WWgZLQF4MM9Z/WD
	 0lyUHUrWSVZTJDoPNgkY/aDf9PTCZMcSLtpLdQ0EMqlFHtKM0AdxcAddN10q3N1jN/ioY
	 IvdJF4JdUI4VuFJ0Beepn9atSoHymsNXSW4gclfKWj2fU0zA3mV9Uoy2nTYDNDnrwug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190363;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=6hW8ZNgl60VOGu71BiOoyZxJFLMzWKHVzTKohht3nYE=;
	b=cGlwjHaWB2ux1cA3ZlKp5Tf++0JxhC4IdEQdeuyrS2goqL9D49ex4uhusKvtHxx9zGFh
	 1ulpXv12EvJcfy57ur0FyHUkLqrPB+jsGEku6Z9kDBuSlRaVd71mMIDLclZTtyWRqUuVR
	 F4ZiR2tyXz0xmD8wRCyBIP0QKO/Hafp8bBJVNQsdgPsgdTI7tbiH2JugoPhOtW5fQjnYW
	 MLhNOomY5R2AWW2dHg5J+C079v8xV5+e4N/Rbct8rhNQ/tQiYb6kLlNfPXjIx/D0rwvPE
	 CJu5inzhsfJL/jc/Gwb6XtrYdzyWvgT7lKfVt9DK3rrY+3VJ89f+COM+xlDa7+DVE1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=b6g6LP4K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80B7606A688;
	Wed,  2 Dec 2026 05:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A80B7606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=b6g6LP4K
ARC-Seal: i=1; a=rsa-sha256; t=1796190352; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=BVkxHqSFgIOVA2u3/Z4KoaSFlCuENxjOHPTIhmmbDjR/0vjuQXBOtkJy0Blj8XZaaluGsgYsFQVRnKmJ0cLkbcS5Ka/MzFNA6hzYqPaYFX68ADCLj34XEGGfHmPLhSPwCsIeCS285w/qSRVAsZZPSJnmIuwTxa8zkjZfZeGws/o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796190352; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=6hW8ZNgl60VOGu71BiOoyZxJFLMzWKHVzTKohht3nYE=; 
	b=R/+T4w0il4g7bkelNdIwibR4gJZssstgZP3C37ninrK3JYmYZYLGzawpQ5XG4hKNah8oKxr0v8h7nVkl/feyRZ1bQwVCDdpoeY7dBa9tYXmTl1EPKaj49eJvv/YhjIwgc4WQIeeuLkRR3lXlr1PnVUs3+YGwg9QmiumRnl3mAZ4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=b6g6LP4KSedYPKV2Tv/r5W6X2LF3NnJhd48YEL2zeBJnojtA60zL6G8OpANL6pTHm+izJRAhzUG422Wjy5wWFsMHKuX9VMofcmVf/zn+x5vnj95UaQ6XTy471jJaNQis0nTsq/qyc4TWJGx5iSgqaN563ZoFM6VXn99Kp/j7kI0=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=6hW8ZNgl60VOGu71BiOoyZxJFLMzWKHVzTKohht3nYE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179619034934394.40378373396015;
	Tue, 1 Dec 2026 21:45:49 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id 8C4E918205B; Wed, 02 Dec 2026 04:03:30 +0100 (CET)
Date: Wed, 2 Dec 2026 04:03:30 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: emcp@enser.io
Cc: Casey Connolly <casey.connolly@linaro.org>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Robin Snyders <robin@snyders.xyz>, linux-pm@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] power: supply: qcom_smbx: Make the float voltage
 adjustable
Message-ID: <aw-KRMt72QwLtXti@venus>
References: <20261122-b4-smbx-ccv-v1-1-0ecc4217b58c@enser.io>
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
	protocol="application/pgp-signature"; boundary="ccfp6ipvvtjgdwb7"
Content-Disposition: inline
In-Reply-To: <20261122-b4-smbx-ccv-v1-1-0ecc4217b58c@enser.io>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.168.99
X-ZohoMailClient: External


--ccfp6ipvvtjgdwb7
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] power: supply: qcom_smbx: Make the float voltage
 adjustable
MIME-Version: 1.0

Hi,

On Sun, Nov 22, 2026 at 05:13:31AM +0000, EMCP333 via B4 Relay wrote:
> From: EMCP333 <emcp@enser.io>
>=20
> Charging a lithium battery to a lower voltage is the usual way to make
> it last longer, and on PMI8998 and PM660 the float voltage is the
> register that sets that voltage. The driver programs it once at probe
> from the battery data, and userspace cannot change it.
>=20
> Expose it as POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE, writable, and
> the value probe left as CONSTANT_CHARGE_VOLTAGE_MAX. A write is clamped
> to the range between the lowest setting and that maximum, then rounded
> down to a 7.5 mV step, so userspace can charge the battery less than
> the battery data allows but never more. Without battery data, the
> maximum is whatever the boot firmware set.
>=20
> Tested on a OnePlus 6T (PMI8998) on a 6.18-based kernel, with this
> patch and a backport of commit 2a26d260e72a ("power: supply: qcom_smbx:
> fix float voltage selector"). constant_charge_voltage_max reads
> 4395000, and writes read back as below, with the selector read through
> regmap debugfs:
>=20
>   4100000 -> 4095000 (selector 81)
>   4500000 -> 4395000 (selector 121, the maximum)
>   3000000 -> 3487500 (selector 0, the lowest setting)
>=20
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.
>=20
> Signed-off-by: EMCP333 <emcp@enser.io>

The change looks okay to me, but you need to fix Author /
Signed-off-by :)

Greetings,

-- Sebastian

> ---
> Also ran on v7.4-rc3 on the same phone, as this exact commit, with the
> charge daemon stopped: writing 4100000, 4500000 and 3000000 reads back
> 4095000, 4395000 and 3487500 (float voltage selectors 0x51, 0x79 and
> 0x00).
> ---
>  drivers/power/supply/qcom_smbx.c | 47 ++++++++++++++++++++++++++++++++++=
++++++
>  1 file changed, 47 insertions(+)
>=20
> diff --git a/drivers/power/supply/qcom_smbx.c b/drivers/power/supply/qcom=
_smbx.c
> index 8a2f635a6c..2d30c18671 100644
> --- a/drivers/power/supply/qcom_smbx.c
> +++ b/drivers/power/supply/qcom_smbx.c
> @@ -381,6 +381,7 @@ struct smb_init_register {
>   * @base:		Base address for smb registers
>   * @regmap:		Register map
>   * @batt_info:		Battery data from DT
> + * @float_voltage_max_uv: Highest float voltage userspace may set, in uV
>   * @initial_charge_enable: Charging enable state before hardware setup
>   * @status_change_work: Worker to handle plug/unplug events
>   * @cable_irq:		USB plugin IRQ
> @@ -395,6 +396,7 @@ struct smb_chip {
>  	unsigned int base;
>  	struct regmap *regmap;
>  	struct power_supply_battery_info *batt_info;
> +	int float_voltage_max_uv;
>  	u8 initial_charge_enable;
> =20
>  	struct delayed_work status_change_work;
> @@ -417,6 +419,8 @@ static enum power_supply_property smb_properties[] =
=3D {
>  	POWER_SUPPLY_PROP_HEALTH,
>  	POWER_SUPPLY_PROP_ONLINE,
>  	POWER_SUPPLY_PROP_USB_TYPE,
> +	POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE,
> +	POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX,
>  };
> =20
>  static int smb_get_prop_usb_online(struct smb_chip *chip, int *val)
> @@ -653,6 +657,32 @@ static int smb_get_prop_health(struct smb_chip *chip=
, int *val)
>  	return 0;
>  }
> =20
> +static int smb_get_float_voltage(struct smb_chip *chip, int *val)
> +{
> +	unsigned int sel;
> +	int rc;
> +
> +	rc =3D regmap_read(chip->regmap, chip->base + FLOAT_VOLTAGE_CFG, &sel);
> +	if (rc < 0)
> +		return rc;
> +
> +	*val =3D SMB2_FLOAT_VOLTAGE_MIN_UV +
> +	       (sel & FLOAT_VOLTAGE_SETTING_MASK) * SMB2_FLOAT_VOLTAGE_STEP_UV;
> +
> +	return 0;
> +}
> +
> +static int smb_set_float_voltage(struct smb_chip *chip, int val)
> +{
> +	unsigned int sel;
> +
> +	val =3D clamp(val, SMB2_FLOAT_VOLTAGE_MIN_UV, chip->float_voltage_max_u=
v);
> +	sel =3D (val - SMB2_FLOAT_VOLTAGE_MIN_UV) / SMB2_FLOAT_VOLTAGE_STEP_UV;
> +
> +	return regmap_update_bits(chip->regmap, chip->base + FLOAT_VOLTAGE_CFG,
> +				  FLOAT_VOLTAGE_SETTING_MASK, sel);
> +}
> +
>  static int smb_get_property(struct power_supply *psy,
>  			     enum power_supply_property psp,
>  			     union power_supply_propval *val)
> @@ -682,6 +712,11 @@ static int smb_get_property(struct power_supply *psy,
>  		return smb_get_prop_health(chip, &val->intval);
>  	case POWER_SUPPLY_PROP_USB_TYPE:
>  		return smb_apsd_get_charger_type(chip, &val->intval);
> +	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE:
> +		return smb_get_float_voltage(chip, &val->intval);
> +	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX:
> +		val->intval =3D chip->float_voltage_max_uv;
> +		return 0;
>  	default:
>  		dev_err(chip->dev, "invalid property: %d\n", psp);
>  		return -EINVAL;
> @@ -700,6 +735,8 @@ static int smb_set_property(struct power_supply *psy,
>  					  USBIN_SUSPEND_BIT, !val->intval);
>  	case POWER_SUPPLY_PROP_CURRENT_MAX:
>  		return smb_set_current_limit(chip, val->intval);
> +	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE:
> +		return smb_set_float_voltage(chip, val->intval);
>  	default:
>  		dev_err(chip->dev, "No setter for property: %d\n", psp);
>  		return -EINVAL;
> @@ -712,6 +749,7 @@ static int smb_property_is_writable(struct power_supp=
ly *psy,
>  	switch (psp) {
>  	case POWER_SUPPLY_PROP_STATUS:
>  	case POWER_SUPPLY_PROP_CURRENT_MAX:
> +	case POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE:
>  		return 1;
>  	default:
>  		return 0;
> @@ -1064,6 +1102,15 @@ static int smb_probe(struct platform_device *pdev)
>  		return dev_err_probe(chip->dev, rc, "Couldn't set vbat max\n");
> =20
>  skip_float_voltage:
> +	/*
> +	 * Userspace may lower the float voltage to charge the battery less,
> +	 * but not raise it above what is set now: the battery's voltage or,
> +	 * without battery data, the boot firmware's setting.
> +	 */
> +	rc =3D smb_get_float_voltage(chip, &chip->float_voltage_max_uv);
> +	if (rc < 0)
> +		return dev_err_probe(chip->dev, rc, "Couldn't read vbat max\n");
> +
>  	rc =3D smb_init_irq(chip, &irq, "bat-ov", smb_handle_batt_overvoltage);
>  	if (rc < 0)
>  		return rc;
>=20
> ---
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> change-id: 20261122-b4-smbx-ccv-f777df48db99
>=20
> Best regards,
> -- =20
> EMCP333 <emcp@enser.io>
>=20
>=20

--ccfp6ipvvtjgdwb7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsPioIACgkQ2O7X88g7
+pqzvw//R/LDxcH4GmQbdYqWsITfCviz81Q/pYOKemhoJrYOC7zaBrWae1syMzRt
3N4Heo2gObIksibac51pubiaPFroAymJ2YvQTXHrVNKQsr+kCWARgRyKCU13mGk7
7nx+EYiZP+qEvAcOlOg5WCyywn9/ITRA/uFh/eVKLLP1ZJbrJ6jq9jHxU1ZgIeNQ
XiWZ4qPIMlk/q7I1n6wEv9sHQU8dMzpytZeGaDbD5TvQMgfR8DE5n+v43d4OocIv
IhLdFCHF63MgDNI4cCQgNsZPhtPYoCV85vhmu66nsa2IPrkRhUNTc4BCcqG0Wo6L
VmdtPDzQeHvGFdNmPHPxepg/2Es356etlID22kZ65uEjvwv/ze8kWkRGXJPH5iuJ
hTje5cjTF7CX808ZDoAtOgLQVvU7c07UgNnLyZ3b2PeUs71PPpOZDVtD1AuFecFJ
deLisA2mBuU2zamOSM0fbwqmtqkLHVP65kapO46KHROso+r9IE8nz82CNzXGIEJa
rlBoDFYx0Kjzm4DGofReFOStIn/0arBzxVBRZOkeKLzZKB5S0orPAEZsoORLrN5G
Y9/kw+eCOn8kdn0TeBWbg+fJYfED3/luUMri4o1sd8y6eGAf1N3bE3vVM7KY/8pW
FYa5A2SzP0Z65KS7i3LupyORnQ4qmLJHOgIjG/uYJiGrITLUrOQ=
=iPJF
-----END PGP SIGNATURE-----

--ccfp6ipvvtjgdwb7--
