Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796527610;
	b=Lws/zgLaqYL/+yU0pXDbYbRhioHvWR+29cL8CgJ0Q8gQYAalD/EDVRQo4uIudvduMPI6
	 sPmw+Ef0aFG1Me5Q0QsT4es9kU4Ai8Fa4+0ceK+6tnvqPaAps358LhlEB2/h+N2ZrtSSC
	 7wHLD9ZtC630G7GpzsBX5+eY3wV0EEf1HJy/0StcWn1UzV/14zDdkVV7XT1SjpT2qGHmG
	 YxgFiw1qKc7S/zF6JsdDbvffYkJuHeSpF4TGgRADKEwepcdjZI9Wbok6g3NxN428Hp6nM
	 olamcvQ6XGZ+dWLBRbUtiGXH3XfDNs0F0Bqn8HiIMsgoAZ/Wwd+2qqWDDRORcrvE0sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796527610;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=J+i8yUMWc9/39vMTvnHiynALF1N37srWTPpYNn+pPss=;
	b=0a7joyPYfA0A98E63fdrCo5nntuRz9oaaVnJ5+zXwXLD5opUCK0mgr5lWFSMN0OXfVgS
	 ePED5alCd+P/2k+xOgHAEVzKHzYrL721GjwyfytCCTCFuoaY86K8GlZBac5wVGdAOg+KN
	 bFM+V/DXuL6gJagDWiUx5J0OxtF2u+zXTIQFXY5a1HitzHAtrHPjJIbQu3NX2bC/Fd4Og
	 NUU1XzifQW80NSQPrxGfNb0EV1yK65hKKE25dSfOfnMrUUDB3olN5HxNDrZotDfrmN2W0
	 DjMbKCByIAqyKhDxj/9fip7azadZdBQM1u1Sa+EMebEzkSGWKTIQa2pKze43s+VaumQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=YdvOIa1N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70CE7606A31F;
	Sun,  6 Dec 2026 03:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70CE7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=YdvOIa1N
ARC-Seal: i=1; a=rsa-sha256; t=1796527597; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=LQ5iramLMlzU5deJwa8ayBdviov7si9ELRd/uQ03DffJ3/8BD4/AgApUxhOzLsUHWsJyd0+cuYFHEvuWPkqAaZEuCgs0WEvyIdilXRE1XAQeo3BaUfcogQYRzDOzkd0d5g5qRcaUD0oLeIAbukE6iYhI3DFYVBvuvv8e1qKaheE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796527597; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=J+i8yUMWc9/39vMTvnHiynALF1N37srWTPpYNn+pPss=; 
	b=jG6+mFQg+URQe+JFBzrzjM1s9cKtohsJGUfsHVYtxbDyetbQ2t9Kz/osGxk+1+F0fQ6hzv30KmpSIEn6c39O+IAjhheJ7QY7ANkf+Q6D/Fy3RvAHx3bl9bpbZL9isKE0rJLG34fhkor2cy9/5U8Zi3D0pY9lY7mNHxGIzjxUZ+k=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=YdvOIa1Ni0SCwBRnVSQ75SX2ZwmsgOBtrkWD0Diqfi6AfcNtES9zLh1O1jpR6nwxd2Eo675x/1BaMrfvtNVHCz40b8oBoHkmioikYe4SLvbiOZzY/gIKZCWlVW5SIe0VTG4ub0VsDKL7IDTrf8yqOiRV6phMZTVg/4pMkuTrXrA=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=J+i8yUMWc9/39vMTvnHiynALF1N37srWTPpYNn+pPss=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796527593850995.210769418929;
	Sat, 5 Dec 2026 19:26:33 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id 28EA618205E; Sun, 06 Dec 2026 04:26:31 +0100 (CET)
Date: Sun, 6 Dec 2026 04:26:31 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Lee Jones <lee@kernel.org>
Cc: Anton Vorontsov <cbou@mail.ru>, Ian Molton <spyro@f2s.com>, 
	Rhyland Klein <rklein@nvidia.com>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH 06/10] power: supply: core: Pack supplied_from densely
 and bound writes
Message-ID: <axTVfs1IignOsho9@venus>
References: <20261203161316.319090-1-lee@kernel.org>
 <20261203161316.319090-7-lee@kernel.org>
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
	protocol="application/pgp-signature"; boundary="bz73pmcrlw4xino7"
Content-Disposition: inline
In-Reply-To: <20261203161316.319090-7-lee@kernel.org>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.511.11
X-ZohoMailClient: External


--bz73pmcrlw4xino7
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 06/10] power: supply: core: Pack supplied_from densely
 and bound writes
MIME-Version: 1.0

Hi,

On Thu, Dec 03, 2026 at 04:12:27PM +0000, Lee Jones wrote:
> __power_supply_populate_supplied_from() stores matched supplier names at
> the sparse firmware reference index (i - 1) while independently
> incrementing psy->num_supplies.  If an earlier referenced supply
> unregisters concurrently, psy->supplied_from[0] remains NULL while
> psy->num_supplies is non-zero, causing __power_supply_is_supplied_by()
> to dereference NULL in strcmp().  Furthermore, multiple supplies sharing
> the same fwnode can increment num_supplies past the allocated array.
>=20
> Pass the allocated slot count to power_supply_populate_supplied_from(),
> pack entries densely at psy->supplied_from[psy->num_supplies++], and
> stop before exceeding the allocation.
>=20
> Fixes: f6e0b081fb30 ("power_supply: Populate supplied_from hierarchy from=
 the device tree")
> Closes: https://sashiko.dev/#/bug/linux-a0295e92-ec18-42a6-9e66-607927926=
13b
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

This one conflicts with the following patch:

https://patch.msgid.link/20261126-psy-core-supplier-fixes-v1-1-33de6aa53cd8=
@linaro.org

Greetings,

-- Sebastian

>  drivers/power/supply/power_supply_core.c | 27 ++++++++++++++++++------
>  1 file changed, 20 insertions(+), 7 deletions(-)
>=20
> diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/sup=
ply/power_supply_core.c
> index de15314ef954..7488c7b94f40 100644
> --- a/drivers/power/supply/power_supply_core.c
> +++ b/drivers/power/supply/power_supply_core.c
> @@ -219,10 +219,16 @@ static int power_supply_check_supplies_by_name(stru=
ct power_supply *psy)
>  	return 0;
>  }
> =20
> +struct psy_populate_supplied_from_data {
> +	struct power_supply *psy;
> +	int max_supplies;
> +};
> +
>  static int __power_supply_populate_supplied_from(struct power_supply *ep=
sy,
>  						 void *data)
>  {
> -	struct power_supply *psy =3D data;
> +	struct psy_populate_supplied_from_data *ctx =3D data;
> +	struct power_supply *psy =3D ctx->psy;
>  	struct fwnode_handle *np;
>  	int i =3D 0;
> =20
> @@ -232,11 +238,13 @@ static int __power_supply_populate_supplied_from(st=
ruct power_supply *epsy,
>  			break;
> =20
>  		if (np =3D=3D epsy->dev.fwnode) {
> +			fwnode_handle_put(np);
> +			if (psy->num_supplies >=3D ctx->max_supplies)
> +				break;
>  			dev_dbg(&psy->dev, "%s: Found supply : %s\n",
>  				psy->desc->name, epsy->desc->name);
> -			psy->supplied_from[i-1] =3D (char *)epsy->desc->name;
> -			psy->num_supplies++;
> -			fwnode_handle_put(np);
> +			psy->supplied_from[psy->num_supplies++] =3D
> +				(char *)epsy->desc->name;
>  			break;
>  		}
>  		fwnode_handle_put(np);
> @@ -245,11 +253,16 @@ static int __power_supply_populate_supplied_from(st=
ruct power_supply *epsy,
>  	return 0;
>  }
> =20
> -static int power_supply_populate_supplied_from(struct power_supply *psy)
> +static int power_supply_populate_supplied_from(struct power_supply *psy,
> +					       int max_supplies)
>  {
> +	struct psy_populate_supplied_from_data data =3D {
> +		.psy =3D psy,
> +		.max_supplies =3D max_supplies,
> +	};
>  	int error;
> =20
> -	error =3D power_supply_for_each_psy(psy, __power_supply_populate_suppli=
ed_from);
> +	error =3D power_supply_for_each_psy(&data, __power_supply_populate_supp=
lied_from);
> =20
>  	dev_dbg(&psy->dev, "%s %d\n", __func__, error);
> =20
> @@ -326,7 +339,7 @@ static int power_supply_check_supplies(struct power_s=
upply *psy)
>  	if (!psy->supplied_from)
>  		return -ENOMEM;
> =20
> -	return power_supply_populate_supplied_from(psy);
> +	return power_supply_populate_supplied_from(psy, cnt);
>  }
> =20
>  struct psy_am_i_supplied_data {
> --=20
> 2.56.1.911.g883d8bcb20-goog
>=20

--bz73pmcrlw4xino7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsU1eAACgkQ2O7X88g7
+pqPUA//U07uhPqPJrnZ1HqJuwZQr23f2xXCJlbYhf/9/yF5/Hv3QH8l1f4fuOn/
y616pp9WkuW4kCCzJDOJrVzsDMiu4U3u618J0XIkZZa/iS1J/v1wTyRkOn9A5QuF
xyFrCwcsuMjY/C5HK0ECsG1T6fMSZVzN9ZWAmZ8s+dFPlja4IkgIekoppQRa9MRS
9f1NNPGTdvAwz8gL4g+2N9SaH0Xf0i4+jCk1mEunnitiSPpou4RgdSLARdHLAIzJ
OucffpYvODmNIUtnM2gW1MgDNEQTicIxMKCwuxtjTV3EGd6Cibh54CNBHllSmNPU
2LB97FovEhpfdsxwgQrU4iTJpiBRVCN7Q8fjU2q1D9Ud8qQE3nN5Y+2uDh1f5BSm
wBU7czHGRJwAIUkV1DdRYTd2/+w+ZoPi7NanM9u6Y3Y1RboOzGQODZV3AdlwlI/f
lZFuA2+dFcBXfVNykgOIXuE7OlvJmPP5gV8QYLtDJyeC7qD/pMbJDDoLHexVYkWy
JjrqbdNvp9R2aIJFabdPg9rlH52irx6oKGuIuUtFpY1MEW5sIp7axIvRhAEoaVYa
fa52g/QXkSfp6MOztMsmt05srbzlFQaTrjb9d+Cgxco6EhWUKGMrkJHFthJe6TKf
kJkCw+3YOqjX4XAkM7mWBlDvbWZZb+uOmD9Urqro/qkPLe4+OO8=
=BJIX
-----END PGP SIGNATURE-----

--bz73pmcrlw4xino7--
