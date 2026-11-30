Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062295;
	b=KaZbHhpufOnSwQHlJWT3go6FRtLb/+531RcmgqxTwc3EXNh6KNDKHcGKiqYgWeqKlinQ
	 0i3BsYsuo1/gpBueDza5YTfYl+RwfbWXSNaA/0CprCulIUNirP3FY46pq75siCMMUox8f
	 ZxvvbVKa2LIGtwokaNYpihAlehdAnRUFxXbk8y0wEz/N6XLOR/7MEvfeEP6vL5KbJm7gj
	 PN9Ttqx8zmemazQWoc/6pUmznabZdRQmmTO+UejGdHba7xSBEQR6k6+7qdnaXXq3+2e6p
	 SKto/lvtpEFUej/GwH0+JhrTZ8Zo6pChp356JSL4ntQ1PDYn11O7Zm+uWGQPg4t4Sww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062295;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:
	 X-ZohoMailClient;
	bh=dQQeSpw77lAWDv63EmTmjSAuudo9MgwHbuew/51aL+0=;
	b=ScRibBn4TOxg8heVhkExmlrxpexsTcn6mW5CmwY6gHkTr4yu7e5udeXzWYepEuyZnFRK
	 jDslYY6xdkgmDABbLlLfBn92GfHn0u31oFnT5fgYpBwp4Qm9rAK168/dHZ1+wihImOro7
	 WO726LwB0NvYa3chzbdBtPZVHCxYVuD7C6tltR1q8boL3SgQbGfXSdS1R/PT1FY1Jehir
	 CdOfWwAKBVyff7J2z+fx/KEMuoo9Vjetz1FFxFKX4jMs611YCqp0JN+U4q43mSVHDh86E
	 S0SF0zLCfjoDqyvagmoFd3bxJywmcsil6+2PDWxUSa4vkXAYw6ArBKsdXtmtHz5VX4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Jdm8DE0Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ED30606A31C;
	Mon, 30 Nov 2026 18:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ED30606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Jdm8DE0Z
ARC-Seal: i=1; a=rsa-sha256; t=1796062268; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=NkFvHGyBDLasOynqtdGy7bLzp1UF0/RUbggP3Nt9+vGmw/3bTzuDcY+X4wQy3RQPTPVuYPltyTtkTURNgsDoSWgRw0ureG1VV5Mw86bIQDztAeNm1VmQ3tS5/V6rIEz5RWcjEGwA8AILemEsIaMHk1HLp3FMrswVRu2TqrbKvQA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796062268; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=dQQeSpw77lAWDv63EmTmjSAuudo9MgwHbuew/51aL+0=; 
	b=X8/eb3LQpxaePPVhjAmp58d3hV8fRAGuJdCNphBGG/TYI6gzyyARSoHMYGJYP9wtDvuAu3fcMEyxNJjlnby0sLhEUDu+LwVKCmGEREkydl75dKA3x53Oqq4bqS5KVpESAP24O0ktlWZBzZ4HFOmY4wFHSTt/JHm0ZAFWMiIFh+4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=sebastian.reichel@collabora.com;
	dmarc=pass header.from=<sebastian.reichel@collabora.com>
DKIM-Signature: a=rsa-sha256; b=Jdm8DE0ZRlBvqfce7IDRaBC6Zq/N37YRsdcU4Ou/zjyRYZREEUrc4aC5Sol2ASvmtGxSA8pES3yghj1OPYgzLVq7F3el26eIWty8KIxb05gufq60xFYa7btMtLgrBcDhXkIsGLqBeu+GAtETz43hYurDN8pdCE2FK6stvFnoeqA=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=dQQeSpw77lAWDv63EmTmjSAuudo9MgwHbuew/51aL+0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 17960622660291012.8829855618134;
	Mon, 30 Nov 2026 10:11:06 -0800 (PST)
Received: by venus (Postfix, from userid 1000)
	id DCE25180BA6; Mon, 30 Nov 2026 19:11:01 +0100 (CET)
Date: Mon, 30 Nov 2026 19:11:01 +0100
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Armin Wolf <W_Armin@gmx.de>
Cc: hansg@kernel.org, ilpo.jarvinen@linux.intel.com, 
	platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, bifangknt@qq.com, 
	nicokessler@icloud.com, linux-pm@vger.kernel.org, wse@tuxedocomputers.com
Subject: Re: [PATCH v2 2/9] power: supply: Enable struct power_supply_ext to
 be construct dynamically
Message-ID: <aw28F0OO4vtsDZzM@venus>
References: <20261110165318.631010-1-W_Armin@gmx.de>
 <20261110165318.631010-3-W_Armin@gmx.de>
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
	protocol="application/pgp-signature"; boundary="p3dq5uwwowzt43v4"
Content-Disposition: inline
In-Reply-To: <20261110165318.631010-3-W_Armin@gmx.de>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/296.42.99
X-ZohoMailClient: External


--p3dq5uwwowzt43v4
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 2/9] power: supply: Enable struct power_supply_ext to
 be construct dynamically
MIME-Version: 1.0

Hi,

On Tue, Nov 10, 2026 at 05:50:03PM +0100, Armin Wolf wrote:
> Providers of power supply extensions currently cannot construct them
> dynamically because the pointer to the name string is declared as
> being const, even when the remaining members of
> struct power_supply_ext are not declared as being const.
>=20
> Remove this pointless restriction to allow providers to dynamically
> construct power supply extensions.
>=20
> Signed-off-by: Armin Wolf <W_Armin@gmx.de>
> ---

Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>

Greetings,

-- Sebastian

>  include/linux/power_supply.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/include/linux/power_supply.h b/include/linux/power_supply.h
> index 73bcb127d0fc..a0cabc139298 100644
> --- a/include/linux/power_supply.h
> +++ b/include/linux/power_supply.h
> @@ -318,7 +318,7 @@ struct power_supply_desc {
>  };
> =20
>  struct power_supply_ext {
> -	const char *const name;
> +	const char *name;
>  	u8 charge_behaviours;
>  	u32 charge_types;
>  	const enum power_supply_property *properties;
> --=20
> 2.56.0
>=20
>=20

--p3dq5uwwowzt43v4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE72YNB0Y/i3JqeVQT2O7X88g7+poFAmsNvDUACgkQ2O7X88g7
+povgxAAoZhCd5OirFbXpXRvyhEIdmCPKHlC2FCOB47R3JiXaZ6Zmof8FkREL3Ro
0sfZy5VhYs8ve2qkPd5GkvZdpX0GkEpA+lEthCFlSJs0jbCR18QzgrBP8WlVcwf2
5wGME74wsrStbiMf2yQdJ6yXcq8xNVKygpMf0Xsxn1oLxMENZqX1J847eOJI4FFP
niJzxjYF5y16y/8Fu2aJlMz0+bFGe3qmXdbcvm9dckMxdIzz6PEN7FSFH5kJEXIW
NnHxv+AQtndIidl0TQw/iaxXtuQXS0b7gqhPfLe3Es/jAr4qK1JyyBBdiRQWHcUz
+BVnitlHPAaDVb1TM2ohjNHyp/hRJP2cVwjAMbZvFQjRmJN0FRAQzWkq2c8I7x2h
4tIyijwsYF0EarQ72oSQEnhPD2YJ7EdFYQxrRlaH0YKQwDDQld5Fbo2+n55bPSvJ
6vK9y9YhrVjqK1T/fyhEXcc+krNQjYPyPzzL5HI9YJCR5xj5cflVa/w54qvvM/Qg
6HtZ4EGejOIaUWdBP/Rc5Q8jy+IJKqkVXoGXDUwyC0x+7NvkU6QS8RQL6vhAff5w
W3j7KsUvCU0fN/Cc4aZtdaECxvbslWSJ50IGUPCSZFKQ276PT+/4Ty9YDxKkjNQw
e303PWUoVR0AC3pL7ImLcS9BObycTirgMmoficBy/m2fR9DnQs8=
=NIHv
-----END PGP SIGNATURE-----

--p3dq5uwwowzt43v4--
