Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062271;
	b=lyDNL6+a8LRCmv6sjuohdmaIjhXd4OWIBDgk0CsPIUa1RBgy0kZ8+mOlzIYD3x4gzwxZ
	 xFDdQu7A+7wteDsH5kBnik79yLhlQ0ZVlsmztBWkRJJSA48taz6k0fsV9g4KdQpT11wg9
	 OjP/F0drQ/TtMotN1V7MOd9ncLT/0diJRmx7oD07k0JU1qOa9qDoUQso3Z0HpFPmGCc7E
	 TL9orGsN/Gh2Z291jCjs3dTMwCryMohRWkmE74LkhvWOmepvUroIDZBgzpm5F1dPNR7jL
	 LY0QgrFfLsnHiRc7DM36vzdzEgkh7mBDMdh3y5XZqMvvDfYqoPXItPQATI8sFU14FdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062271;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=b+QPSvYCIbKFbZhpbR3hiR8ThrmIl6zNngOi92XxVQ0=;
	b=s5asihOzGw4KVCrVM0yAi3i2kvS1XTkCNeUdSrmxffoNDbInuHf9wiQjx0q2oAjFWwft
	 wzbd6AdbQDXTgWaHG0LCUlBECDLvFYU84qE+ItH62dWzUbBsjk7Vnf/uGkptfuHSoonOg
	 pirlS54cG1Drjyoj+COmyIgUrE+XbwtGBZyvmFb3ezyFVzXBofF2S2XlGembrfxFqGauF
	 adA1hpQmm6YcxBT6l0JSW+b64im5vHleYbC2O9fQaUi1gPmN8Da8oj/SpdjBH1iYUwsmM
	 rl6LlivIbcAoTFCNg0YzdIkBaQaJ1Wr2AtEcl/je09wWTavVZd//PbtwtisLVqih17w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=EEnI0E2N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616BE606A31C;
	Mon, 30 Nov 2026 18:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 616BE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=EEnI0E2N
ARC-Seal: i=1; a=rsa-sha256; t=1796062234; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=H9Lr6YaNF8y94lnLKAIDrJpc9stxQrpio3aHIV3MExLKTTyY1j0DWcF5fhAsE/AMPvmGBs0Rad83GPdEoHzkeLlrx+yh1WgGemhW/zS/xmP+Qv+owYJggs/0xgkQPisLIEassit679Oq3jvBRuA4BX5O53lOIyFj33xu1QfCrsw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796062234; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=b+QPSvYCIbKFbZhpbR3hiR8ThrmIl6zNngOi92XxVQ0=; 
	b=gxY7lGnV064PQOklOQ578zz8hoHjn/IJCxk2tqTcpKFgbEsT/vhlPexfAAkXmQexEEEEP90Iihk1JH8y7012jwZqw0JTM6buxcN3C79Im/lCCSiQEEuYZhWQEc7/i0E8xS690f+ByfUn2tjRAHxzfnEAPNOWxnk/n1zIx5049U0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=EEnI0E2NFYzWiwUCKn7cXjiVRgWy6ECJzBC8GOJmZUuaFtsY1cJZrpLqYRmExyYPD7qpGJwKKPPfCoqDx2G1bC3+7fDMynS8em6BuRYhrpST5ZBhnCKofifLGcl2dh4drDjup70CT2gvBcX2ECsOWV76iSrqjEgbO6EVz3Z/8IY=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=b+QPSvYCIbKFbZhpbR3hiR8ThrmIl6zNngOi92XxVQ0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179606223281673.03778216551359;
	Mon, 30 Nov 2026 10:10:32 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id CFB91180BA6; Mon, 30 Nov 2026 19:10:28 +0100 (CET)
Date: Mon, 30 Nov 2026 19:10:28 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Armin Wolf <W_Armin@gmx.de>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, bifangknt@qq.com, 
	nicokessler@icloud.com, linux-pm@vger.kernel.org, wse@tuxedocomputers.com
Subject: Re: [PATCH v2 1/9] power: supply: core: Add
 power_supply_has_property_direct()
Message-ID: <aw279RWhAA-Qbh8l@venus>
References: <20261110165318.631010-1-W_Armin@gmx.de>
 <20261110165318.631010-2-W_Armin@gmx.de>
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
	protocol="application/pgp-signature"; boundary="qx7w34nbzubzqsao"
Content-Disposition: inline
In-Reply-To: <20261110165318.631010-2-W_Armin@gmx.de>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.42.99
X-ZohoMailClient: External


--qx7w34nbzubzqsao
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 1/9] power: supply: core: Add
 power_supply_has_property_direct()
MIME-Version: 1.0

Hi,

On Tue, Nov 10, 2026 at 05:50:02PM +0100, Armin Wolf wrote:
> Providers of power supply extensions might want to check if a given
> power supply supports a given property in order to select a suitable
> extension to load.
>=20
> Add power_supply_has_property_direct() to enable such use cases.
>=20
> Signed-off-by: Armin Wolf <W_Armin@gmx.de>
> ---

Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>

Greetings,

-- Sebastian

>  drivers/power/supply/power_supply_core.c | 26 ++++++++++++++++++++----
>  include/linux/power_supply.h             |  1 +
>  2 files changed, 23 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/sup=
ply/power_supply_core.c
> index 1cc203f2780b..75b53aec5db4 100644
> --- a/drivers/power/supply/power_supply_core.c
> +++ b/drivers/power/supply/power_supply_core.c
> @@ -1367,17 +1367,35 @@ bool power_supply_ext_has_property(const struct p=
ower_supply_ext *psy_ext,
>  	return false;
>  }
> =20
> -bool power_supply_has_property(struct power_supply *psy,
> -			       enum power_supply_property psp)
> +/**
> + * power_supply_has_property_direct - Check if a power supply property e=
xists without checking
> + *				      for extensions
> + * @psy: The power supply
> + * @psp: The power supply property to check
> + *
> + * Check if a given power supply support a given power supply property w=
ithout taking into account
> + * any power supply extesions registered on said power supply. This is m=
ostly useful for determining
> + * if a power supply extension should be registered for the power supply=
 or not.
> + */
> +bool power_supply_has_property_direct(struct power_supply *psy, enum pow=
er_supply_property psp)
>  {
> -	struct power_supply_ext_registration *reg;
> -
>  	if (psy_desc_has_property(psy->desc, psp))
>  		return true;
> =20
>  	if (power_supply_battery_info_has_prop(psy->battery_info, psp))
>  		return true;
> =20
> +	return false;
> +}
> +EXPORT_SYMBOL_GPL(power_supply_has_property_direct);
> +
> +bool power_supply_has_property(struct power_supply *psy, enum power_supp=
ly_property psp)
> +{
> +	struct power_supply_ext_registration *reg;
> +
> +	if (power_supply_has_property_direct(psy, psp))
> +		return true;
> +
>  	power_supply_for_each_extension(reg, psy) {
>  		if (power_supply_ext_has_property(reg->ext, psp))
>  			return true;
> diff --git a/include/linux/power_supply.h b/include/linux/power_supply.h
> index cce61137aef4..73bcb127d0fc 100644
> --- a/include/linux/power_supply.h
> +++ b/include/linux/power_supply.h
> @@ -934,6 +934,7 @@ extern int power_supply_is_system_supplied(void);
>  static inline int power_supply_is_system_supplied(void) { return -ENOSYS=
; }
>  #endif
> =20
> +bool power_supply_has_property_direct(struct power_supply *psy, enum pow=
er_supply_property psp);
>  extern int power_supply_get_property(struct power_supply *psy,
>  			    enum power_supply_property psp,
>  			    union power_supply_propval *val);
> --=20
> 2.56.0
>=20
>=20

--qx7w34nbzubzqsao
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsNvAwACgkQ2O7X88g7
+pqK5Q/8DCvRd3eIXp71z0ja4Y8281ICDLpJkSCP+/O+5Raxk1PsvgXwkoYwN47r
WC+PwPNrgIwyy2lnQuh4sTSSwASxnwXkuLCmzk51+4qYVCEYKoteSX/U6gr+VTVR
6QZQl+NrVNCK/09vL1+c2kN5J1VA/eg2y/qQv5LPLRPvGr4l4nC2oVSqXW1tjpX0
zijQ0jRhwxQUzuBhfcJy4ymjJpvWK+Iivk9BqvauY7/++vVSHXQEM3Y4jjtotxpz
kOTDvMBhYGlIvXMClq2w8uSihqk+HnEtmb5bsVQAefG4IA7nSh6eEp/ef08FMNfh
6+9zfPIX7LGVIcvs3B701Yc1o9qHW6cTK8UFt1D/NY/HDQTD2cPNWVHwlX3L72Ln
VRScioW6v7RB8dTqc5BeO+7GTtyXO7rfjlaqMRaxuycP1V2KyL1j07GP1Qf4/zWM
EOebP282fMTB139EoqlbvLc3bQM8EXbCJsSCKZKL8xtIxFkq5Bzo6TLulR1WfEpY
TzgtBCirQsc7tojBDFFu/hMQztULIpd2odVDiv0lqZkVpxgmp21/mVV9CVQ6CHMO
Oy5tMkkMd7qkhU3OgMPAV+5MtMcpwFbpWIC7ZKYLW1NmdOygYnHxdcXJiqvt+0HF
gRviecTguIBH8UE0vnXgy0LVvzhSmerp4Gf1kgN6/CU8H9DzVI0=
=oPYS
-----END PGP SIGNATURE-----

--qx7w34nbzubzqsao--
