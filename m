Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883534;
	b=OQSFgLXygAiiOPrf1TtzvL/hwRbp6iFRXMPC+tC6Lj1hgQXgIyZqijXnS05qX5vi60G/
	 kwuu1bknhKKdckpjtrRRaInXj1W8w5U6I6rG+irJKWv4Ibq1iGkH1gjC8aXko4Ibv4zoA
	 vIcSvDZCroikseoeTf/49ZK7bkrmMfkZz8eqzQFKriRhPnO0YndGMVCHVP0GgyOcafkPq
	 Nz4GEUdJGqOM2IpkWgvGWzn16AcZA7IVE/30ghQmO6+gS6+sf0drj/ef8HMATL19EnFsD
	 y+WGlIy/BmE3n9luqcV6G5Tk7UIXOwGQfgz8GRp8WHrm5Kp2ee5GmUtQfC6DMPrIPKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883534;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Z6MdEAgasn6l4UMbNCYIH0OxaRfNg3yVmi8IuSEpoSs=;
	b=aW0jI0SF2SCApPGwbbicRhlMSZTOTLcUA6Mksz6ZEJ/QNhGty2Wfn7EOfkoW7KUeL0jx
	 A+B7qY2pDwWiSzdJ8w/X2FhgQOrMgcS5DnL/A1bM+998GwPiKgcGuREu7E/VTmhgO9rGZ
	 RKlDYjm96EdkpsgCuJdrAYOtoEOBD3U+gMO3YVsnlbCsQWvhFhQh7aDC2JLQKnQYsRusM
	 jPGLqu6pQhn4Bhaj1ScQ5QHAaZfWuWpn09bHg32w8tDIPEFQ0bxoQF+poPCdBkiULv4Lk
	 8oEWyxIUpqYzscZ44pN3h+OVndQR4u+54PQPDrXgC2O+PHUk7pD4uqLf5ZbKwhgLsXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjWSi4nu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EFC606A31A;
	Mon, 21 Dec 2026 20:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjWSi4nu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D64F81F000D9;
	Mon, 21 Dec 2026 20:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883534;
	bh=Z6MdEAgasn6l4UMbNCYIH0OxaRfNg3yVmi8IuSEpoSs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZjWSi4nufEOojeKjwALMpfQlTWMPrcwaKm0j4Dd5ShCQQApbAugZ+pxXgGYLBOSur
	 OGvUakVzzAfrk+xg8WFN4t9n6o7BPgD79onk9hqFYSEoGL95AO+FXxqNO8B4BnwGQo
	 XJDCd48h9m6hClSfvfnG/IEbjRNa3+fjgJOCt4PFTTc9/I0m6vCnJ96V28XxZXwfJO
	 d8c1GFpriqqxTsERotMqywhnizMlApkpIhiEVwCZEJlXNjlBfqR5ql15lAjviin70f
	 EdMyHNtCnyo6l54SaVnKv/IX4vR0sOh2eYDglsSrLCzW1pSf3XXhlTGq/TVxF23Yyd
	 yEmYJDoDBOkAg==
Date: Mon, 21 Dec 2026 20:05:29 +0000
From: Conor Dooley <conor@kernel.org>
To: emcp@enser.io
Cc: Sebastian Reichel <sre@kernel.org>, Hans de Goede <hansg@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	Purism Kernel Team <kernel@puri.sm>, Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>,
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/5] dt-bindings: power: supply: max17042: Add a
 temperature io-channel
Message-ID: <20261221-bankroll-create-cb9337aa4f19@spud>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
 <20261221-b4-max17042-v1-4-90ae61a26cc5@enser.io>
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
	protocol="application/pgp-signature"; boundary="0KZ9/1X+BJqSkAeH"
Content-Disposition: inline
In-Reply-To: <20261221-b4-max17042-v1-4-90ae61a26cc5@enser.io>

--0KZ9/1X+BJqSkAeH
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 07:48:28AM +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
>=20
> Some boards wire the battery thermistor to an ADC elsewhere, not to the
> gauge, and set the gauge's CONFIG.TEX bit so that it does not measure
> temperature itself. The Samsung Galaxy Tab S7+ is one: the thermistor is
> on AMUX_THM1 of the PM8150L PMIC, and the MAX77705 gauge's Temp register
> holds only what the vendor firmware wrote to it.
>=20
> Allow such a board to name the ADC channel, so the driver can report the
> battery temperature from it.
>=20

> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.

Same comment here as on the other patch.

Also valid looking sashiko comment.

pw-bot: changes-requested

Thanks,
Conor.

>=20
> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
>  .../devicetree/bindings/power/supply/maxim,max17042.yaml         | 9 +++=
++++++
>  1 file changed, 9 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/power/supply/maxim,max1704=
2.yaml b/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
> index 2d9bad1c658c..19e509f52bc9 100644
> --- a/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
> +++ b/Documentation/devicetree/bindings/power/supply/maxim,max17042.yaml
> @@ -43,6 +43,15 @@ properties:
>        Resistance of rsns resistor in micro Ohms (datasheet-recommended v=
alue is 10000).
>        Defining this property enables current-sense functionality.
> =20
> +  io-channels:
> +    maxItems: 1
> +    description:
> +      ADC channel that measures the battery's thermistor, on boards that
> +      wire the thermistor to an ADC instead of the gauge.
> +
> +  io-channel-names:
> +    const: temp
> +
>    maxim,cold-temp:
>      $ref: /schemas/types.yaml#/definitions/int32
>      description:
>=20
> --=20
> 2.56.1
>=20
>=20

--0KZ9/1X+BJqSkAeH
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymGiQAKCRB4tDGHoIJi
0uLuAP4jm3zB7SM0bMT7M+0vtJ62ldXoRJ+9vNkCv62UVbNWYwD/RypwEtJE1xi7
G3OrWZI5+px9hICJP0XhBwtVXXrzXgw=
=O8VJ
-----END PGP SIGNATURE-----

--0KZ9/1X+BJqSkAeH--
