Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756584;
	b=ZEg65XN3Ib3aiJaSqWeZOemIHtw0JuSCSWtbcZ1kD23rJ6KYFtyqSb26drbiM5+OXROL
	 /7EqPbV4ZxmpDEHMr0+NfKMlk75pHpphjvfZQ0qRrEFic5ekwT29rQUpX5wLlBDtvjV6m
	 NyZWFaAVLzshI5qODx8WL7rNbBSpDvg5fnbsCMgvOejI2DE8xDIuG9ATmY/3HsweiR8mR
	 vL0zRxs4opgxahfpeLQpPbn2UDn04DXuaH0HVSDiOg223trasq1Rn5n8eJ4WXX/o2vO2t
	 em+pw6HFzxFa19u+J8Pg0aGHWY4n+0qQCWCdgC5alYJZgwPPbXB3G2kw98/1xlu4rJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756584;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dkQdExKtgKoqBcoQ+UroQdHZWqZtCn9A/3JHGgS5F/M=;
	b=udSCcFhLodbn6PYSLyiCilYdWIiv/pXBCGkrLpUuI6qyYpNOwOR+EeeJ0E/Fgf+gEfk3
	 kR0hieLhOcEIz8pJxa3B/3yFdCPhYRKrJKcn/fENzRvtSEa9XI0qUdlIZL9pUp3Vsm8tX
	 YIdvLKI8MRhcaNNsbbmh6P8tO1Y+7AZKkqeGq0/jCzEW+ksW5La6CDiXL/mrUrsbQ6EbI
	 L/dbALZlVEReXj9fwcMW0U8gZE71d3ymOEa8EPf2RFnCtA8eET8OiELUMMUoD3omAAuKw
	 SFK+dQNne8YI0d2PtTxIbU64EuN41dQ9FXyAYlYtKg2ec5RgMvG3FSr0Ifb7c18jWSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hRwa97/D";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7227606A31D;
	Tue,  8 Dec 2026 19:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hRwa97/D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A3DD1F00936;
	Tue,  8 Dec 2026 19:03:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756584;
	bh=dkQdExKtgKoqBcoQ+UroQdHZWqZtCn9A/3JHGgS5F/M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hRwa97/D5QSkGUt3lIee1rzdP3ZNTGRC1c83sphqqCdUiySG8u6UrsqdyoDxVPudc
	 0eevxDBURRf/XvTtc/cNbeYf7AgxDQ9HpaU09hNd4I6hpVFw8j6CSXR3fWQdggjVCk
	 Yw5LORXTucNbryYSQi7dxv9A7CF0yqI7VVytjmqn8mfbxLKAi+PbBUffmI5yc1VAno
	 8tOIu8foBZsf7Cue5TUkmMbia59dpe6Lfg7ifg0Y6F7A0RBkWlPX9xYuJceHfZ36Ni
	 sIsmyRxKLBAg38XroaUAL+XlCA9aF20PUth2k5gEHmnH1RztitWpn7uGDOc+PSMRjI
	 GaFuKiiKtXvtg==
Date: Tue, 8 Dec 2026 19:03:00 +0000
From: Conor Dooley <conor@kernel.org>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev,
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/8] dt-bindings: mfd: bq25703a: Add Southchip SC8886S
Message-ID: <20261208-handset-untimely-c3bded27d53e@spud>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
 <20261208150146.591931-3-jerrysteve1101@gmail.com>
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
	protocol="application/pgp-signature"; boundary="y1XfcNulxrzLtgcw"
Content-Disposition: inline
In-Reply-To: <20261208150146.591931-3-jerrysteve1101@gmail.com>

--y1XfcNulxrzLtgcw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 11:01:40PM +0800, Jun Yan wrote:
> The SC8886S shares the TI BQ25703A register map. Add its
> southchip,sc8886s compatible and document its 3.00-24.00 V OTG voltage
> range, which is wider than the BQ25703A's, with a separate const
> condition so each part constrains its own properties.
>=20
> Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4e=
b980a4929f?filename=3DSC8886S_datasheet_v1.2.0_en.pdf
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
> ---
>  .../devicetree/bindings/mfd/ti,bq25703a.yaml  | 31 +++++++++++++++++--
>  1 file changed, 29 insertions(+), 2 deletions(-)
>=20
> diff --git a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml b/Doc=
umentation/devicetree/bindings/mfd/ti,bq25703a.yaml
> index 607873e270b4..2324cbe81040 100644
> --- a/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
> +++ b/Documentation/devicetree/bindings/mfd/ti,bq25703a.yaml
> @@ -13,6 +13,7 @@ properties:
>    compatible:
>      oneOf:
>        - enum:
> +          - southchip,sc8886s
>            - ti,bq25703a
>            - ti,bq25792
>        - items:
> @@ -61,10 +62,10 @@ properties:
>              maximum: 6350000
>            regulator-min-microvolt:
>              minimum: 2800000
> -            maximum: 22000000
> +            maximum: 24000000

Please add a note to the commit message explaining that this change does
not affect other devices as all supported compatibles define their own
ranges explicitly.

Otherwise,
Acked-by: Conor Dooley <conor.dooley@microchip.com>

pw-bot: changes-requested

Thanks,
Conor.
>            regulator-max-microvolt:
>              minimum: 2800000
> -            maximum: 22000000
> +            maximum: 24000000
>            enable-gpios:
>              description:
>                The BQ25703 may require both a register write and a GPIO
> @@ -79,6 +80,32 @@ properties:
> =20
>  allOf:
>    - $ref: /schemas/power/supply/power-supply.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          const: southchip,sc8886s
> +    then:
> +      properties:
> +        input-current-limit-microamp:
> +          minimum: 50000
> +          maximum: 6400000
> +          default: 3300000
> +        regulators:
> +          properties:
> +            vbus:
> +              properties:
> +                regulator-min-microamp:
> +                  minimum: 0
> +                  maximum: 6350000
> +                regulator-max-microamp:
> +                  minimum: 0
> +                  maximum: 6350000
> +                regulator-min-microvolt:
> +                  minimum: 3000000
> +                  maximum: 24000000
> +                regulator-max-microvolt:
> +                  minimum: 3000000
> +                  maximum: 24000000
>    - if:
>        properties:
>          compatible:

--y1XfcNulxrzLtgcw
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhUYwAKCRB4tDGHoIJi
0tlSAP4zA94HvrAPLj+FvJ/KRlEaTbFhZsLL/t6Pl2PnQCSuKwD/Z5t1IcXMtEGM
+jKov/Ts75/M5MTojj1XpiskxiZGOww=
=JgVa
-----END PGP SIGNATURE-----

--y1XfcNulxrzLtgcw--
