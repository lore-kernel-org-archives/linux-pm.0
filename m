Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796490784;
	b=v744AtT6sE9IoLnJbDP3X7mSb6RBiRI/nWHG7b4Y3pWyrsNxbZUXsXCHscPhvAKbdzhs
	 DtaPqAwc76DP8ipmQwYGgZhK5d0MQ7ZCnR4yMpLZwIgGuEepx+2TX6nsZsMIXMIRcPpgI
	 Yu2rCANC4I5rao0rDKf0keDPm9LxSIKKMHF2ifxk1HbRfGsYfe9zIf68F+YCPI0obZWmw
	 uc+0TTr5ZrB3rU61JCS9F9dbgJuBMEEO/DQ5D3kTLrM5wh2YMn5OH3q7Vv7JpDRM0L23d
	 He8B2ZPnMrpwkvEXOtOjNflShfWQb/8x2REH5MTVAbp5L6rgLEX7Ksks1vi+IAhQTkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490784;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=MZ4mn4uClO4dgSa0yOKPSOYZ8VjqXBQjnV9fYN3ZulM=;
	b=FMofbsV+4GnuY9EE/IZ8d0GJ/lwFaGeZIstuh/5iCmGKbWMYwhIPKBC4xfXKeBqxj2yW
	 /zqrXBP9qNw9+xKzXAGQrUp7G1ZheHXABFHh23Es+Pcib0GT5VC5z1apMIsfpWxgtBBtK
	 DiRtEUrWOTMKfciqoH1uxgJXby199z0wZRo0AsmkBfZSp6Hx1F/7CVzsCCzWlqgxwG2d1
	 QmPz3xnfOHIS5hugHOyi8NDzvHgbWs0CvR/tSe3Bn3gZyNNscgTwNmeRq/T3nE/4+dddF
	 qqkYFeFwNgkMj5lku3OtBoOyWYEFau9p/wjrnrDCPs+IuMMQ3cipsnZTp7v/H6vXdmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=FNem+ZpV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE64F606A31F;
	Sat,  5 Dec 2026 17:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE64F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=FNem+ZpV
ARC-Seal: i=1; a=rsa-sha256; t=1796490775; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=aVCFMJcW6U1TdJ9RrWJTFEUgmQB/KufLWivTA3Ld/TDLUboxN5V2vlwvGOA/9hk5iftYqno+HSbWheNj0hdkTEHcB3f2hyYiLUf2U26bLvwOi95aO6oDayeqimLbrRekPCbKuJSsgwwdZ1vRNu4IybPMpawY6m6TTx0VWtY+Uvk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796490775; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=MZ4mn4uClO4dgSa0yOKPSOYZ8VjqXBQjnV9fYN3ZulM=; 
	b=YflHatZtMlhiSiYSgR7Tz4vR0u+qdDGi3DiyFHyNiW/lqGPkkzf6tbQn9USV//rwmuHDEiUwfv/7ApKTAX+6ZtuZCxG2mkV/YfQWKv+nu3Xrv7wRgmdwFbWjrFFJ2+Z6wP39MLvAaK4YRJ2pnSFfiWxu7O4XsIIGVTD9B8kIArc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=FNem+ZpV9/R983ziG2gISuNTAYS1KCKL6Hhzq2vnYPigT6jCJr+KNCphuxrNakvRlaOjxMHU7x3owtKjVls92mPh6j2bXG70eUx2gaimBd5QTJ6dyP2UOwHToDVsKm12QJxB8ZuUq8i1B8CUbOQ0aHfNE1TgTOqTi1MYQSA1ZCQ=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=MZ4mn4uClO4dgSa0yOKPSOYZ8VjqXBQjnV9fYN3ZulM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796490773098825.92937900426;
	Sat, 5 Dec 2026 09:12:53 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id C1D4818205E; Sat, 05 Dec 2026 18:12:49 +0100 (CET)
Date: Sat, 5 Dec 2026 18:12:49 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Sumeet Pawnikar <sumeet4linux@gmail.com>
Cc: wens@kernel.org, t.schramm@manjaro.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] power: supply: Use dev_err_probe() for probe errors
Message-ID: <axRFQCXwMb_ljvny@venus>
References: <20261205152626.720455-1-sumeet4linux@gmail.com>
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
	protocol="application/pgp-signature"; boundary="jlakg2ox6vqxkgiw"
Content-Disposition: inline
In-Reply-To: <20261205152626.720455-1-sumeet4linux@gmail.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.485.94
X-ZohoMailClient: External


--jlakg2ox6vqxkgiw
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] power: supply: Use dev_err_probe() for probe errors
MIME-Version: 1.0

Hi,

On Sat, Dec 05, 2026 at 08:56:26PM +0530, Sumeet Pawnikar wrote:
> Use dev_err_probe() when registering the power supply in the
> AXP20x battery driver and when initializing the CW2015 regmap.
>=20
> This preserves the returned error while avoiding printing a raw
> error pointer with %ld and handles deferred probing consistently.
>=20
> Signed-off-by: Sumeet Pawnikar <sumeet4linux@gmail.com>
> ---
>  drivers/power/supply/axp20x_battery.c | 8 +++-----
>  drivers/power/supply/cw2015_battery.c | 8 +++-----
>  2 files changed, 6 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/power/supply/cw2015_battery.c b/drivers/power/supply=
/cw2015_battery.c
> index 9fab56756dcf..f618c76cc55c 100644
> --- a/drivers/power/supply/cw2015_battery.c
> +++ b/drivers/power/supply/cw2015_battery.c
> @@ -657,11 +657,9 @@ static int cw_bat_probe(struct i2c_client *client)
>  	}
> =20
>  	cw_bat->regmap =3D devm_regmap_init_i2c(client, &cw2015_regmap_config);
> -	if (IS_ERR(cw_bat->regmap)) {
> -		dev_err(cw_bat->dev, "Failed to allocate regmap: %ld\n",
> -			PTR_ERR(cw_bat->regmap));
> -		return PTR_ERR(cw_bat->regmap);
> -	}
> +	if (IS_ERR(cw_bat->regmap))
> +		return dev_err_probe(cw_bat->dev, PTR_ERR(cw_bat->regmap),
> +				     "Failed to allocate regmap\n");

-ENOMEM shouldn't print anything, just drop this error message. Also
split this into two patches.

Greetings,

-- Sebastian

--jlakg2ox6vqxkgiw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsURg0ACgkQ2O7X88g7
+pq1WRAAid5y/5zvIzqT2xoeFSTr0zOr9q3FiaXe6ZLxTrVOQIAYzbNbnjBAKGIm
xV+VqbmXppq1vVs2rSPpvnSYCW43pGZkycnQgEPMeXM001B5OPQ4Op/7K5WrpxLz
AKmeuSPYCiASNyXhrndUofH4+xo/DyUVsFLrZeO7wrHCtUx34W/DgWsMs3kwKNVy
cTuwKYdFrY7454fvAlLeiz/pStybLG+z+uzVcBlBqkg4YUN8uw8e6TxznrrI6dCG
A5VFLfMqcndwSVBlWMZ4hh6wqTa9dWFxzX4Wmu3AhY0L12fP9puI8MNS067P+16i
NWjJ/FjGUnIUEgyz8t0y9smtx0IVjbJiwSP906GUFfje+YE4wL0QEMTdlvRXWefP
Eixg7YMQN6emD8F7te2TTv3M37zIw4viC3sv0fEN/r1cgzrvcJSF4jPzVhgNO2ku
eAmu5AOSUqKZHIRLGja5pfdV2ymsZrS/YPTQnOTeMGCsBdbW0SN6Y1g3IeuQcYjB
Yykx2IADLKgzveVTYyvD71l4dap5xvULVAEA7PvDYinVhvTPo9WPWBWzQFX/ubRw
7zN9Dk2HaQ2nbwBl2A5MSGsvOlKj96W/ORAz8Luupxnag22cJVNBvgY6QlcN0Y6i
LtPYHOJwucHcPNd9fFZLtaXKsFFM9unEHU8G3K4mCbULsNh2WKQ=
=L6QK
-----END PGP SIGNATURE-----

--jlakg2ox6vqxkgiw--
