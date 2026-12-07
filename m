Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673455;
	b=jXXuqgLQD6JOg86s6COsYLZJX9lJJUnyn3oRJXB0HMJ7jBq3Zt1IxHGoi83ZFq2vfGff
	 SitGkmJd1GTO5Mb1ZqnUwlHzWxIbTuyPSQAHQ9NkC8dfsbygPVHIp2tLohJImt2Kce6Fj
	 4M+khpjKLxZN3shL9CGZdun8j4FnX43v02vVyFsQOjQi7i98bUzpSh3YtXaWTBM5iHWV9
	 NrQiMvG9l55W0cyHq4CKVbR78ydXfHlRK2SUsitkLlXQ4Idife6qngcOZSGXwKOaTvVe6
	 no3DHrDS25XUsvQWCeFcj19r2C/SilR5RnFzQNULQCrhDqd9zAL2cjVN3jlL6kb/v0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673455;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Y+3S5vgyZi/LQwUX5Oubz+Fb77cTAd7cidBNP3L6a0c=;
	b=5K2pRQjB43Ca1QIGiVthHPCutNhQuDD8VjZcv0jEo8gifyz25Z3C1zgx5zwJrBrAQg+9
	 ZKU4XNCoPI4Ew4oD92l4nabWN4tHLVAd54hnsj1CJ8O0LhtdpLF1pO+zLtG3Io2k+nsMI
	 TY3qQ4iNNlcMY5Ej52YI7aa23ilDjHI9OJnwNjzBfdibD0hYyhmMP85VsYrauYvQbI7qA
	 rQaU2JezmPv30dXQdZKLjfkBBPuSaVsYMGbHoQLFjY0UnK3lYNhwb/vLvU0IoJfYm5Rk3
	 g4/8yTHrYNAyv86Bs6iCLUqMraKbLYgcbzd/YDl0uLrxtz3R05Uu/JaMWDim0V3Zxvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzkR91yk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274A2606A335;
	Mon,  7 Dec 2026 19:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzkR91yk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C42D1F0093B;
	Mon,  7 Dec 2026 19:57:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673454;
	bh=Y+3S5vgyZi/LQwUX5Oubz+Fb77cTAd7cidBNP3L6a0c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bzkR91ykSAJsbnBl4KqumaiXfWYVGSrR/TjTJ9ezQ3/5oXmxe4hpvsI/owA/THDBf
	 VNyZT6ciG1g3XMj1u4iY3VH8scstXflKJvMgRCThYG5TLCdDzV0FX+QK/jIHDh7ZNX
	 BP5GSbddhmzxDhs9ZsF34ao1Zhg8rJWwWFnUhkaSvU6D3gzNqfO8j2icnwvYW4dy37
	 2hyiNEgxFGJpr3pRVYT9f/Q/zXta4cr2hywKv31TKGtUk0nHraxeWwILyEqkCqfMSl
	 g8xsXCBxijWOdSijbsBRSWl9jZSTcgTOvBkrcR6Dhs7SWLgNhvWLEXVa+0GJVwW0xa
	 E3opD4Z05Shww==
Date: Mon, 7 Dec 2026 19:57:31 +0000
From: Conor Dooley <conor@kernel.org>
To: Alexey Charkov <alchark@flipper.net>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: power: supply: battery: Add a
 charging temperature range
Message-ID: <20261207-remake-retold-4851a17e16bd@spud>
References: <20261207-battery-charge-temp-range-v2-0-63894c48af54@flipper.net>
 <20261207-battery-charge-temp-range-v2-1-63894c48af54@flipper.net>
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
	protocol="application/pgp-signature"; boundary="sbUue8qqp9OzbOyw"
Content-Disposition: inline
In-Reply-To: <20261207-battery-charge-temp-range-v2-1-63894c48af54@flipper.net>

--sbUue8qqp9OzbOyw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 01:24:45PM +0400, Alexey Charkov wrote:
> Describe batteries rated for separate charging and discharging
> temperature ranges, such as 0-45C for charging and -20-60C for
> discharging, often with a reduced charge current near the ends of the
> charging range: operating-range-celsius holds a single range, and
> existing users read it both as the limit for any use of the battery and
> as the limit for charging.
>=20
> Add charge-range-celsius for the charging range, falling back to
> operating-range-celsius when absent, and state that
> operating-range-celsius covers discharging. Add the charge current and
> voltage to use between alert-celsius and the charging range limits, to
> describe a reduced charge rate near those limits and none beyond them.
>=20
> A missing half of an alert charge current and voltage pair falls back to
> the matching constant-charge-* setting. alert-celsius is expected to fully
> fall inside charge-range-celsius, but when it does not,
> charge-range-celsius takes precedence to ensure no charge occurs outside
> the allowed range.
>=20
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> ---

binding wise this seems okay, whether it makes sense in general I shall
leave up to the power folks...
Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

Conor.

>  .../devicetree/bindings/power/supply/battery.yaml  | 44 ++++++++++++++++=
+++++-
>  1 file changed, 42 insertions(+), 2 deletions(-)
>=20
> diff --git a/Documentation/devicetree/bindings/power/supply/battery.yaml =
b/Documentation/devicetree/bindings/power/supply/battery.yaml
> index 9575ee1491bb..6c034609621f 100644
> --- a/Documentation/devicetree/bindings/power/supply/battery.yaml
> +++ b/Documentation/devicetree/bindings/power/supply/battery.yaml
> @@ -111,11 +111,20 @@ properties:
>        for each of the battery capacity lookup table.
> =20
>    operating-range-celsius:
> -    description: operating temperature range of a battery
> +    description: operating temperature range of a battery, in which it c=
an be
> +      discharged. Charging may be further restricted by charge-range-cel=
sius.
>      items:
>        - description: minimum temperature at which battery can operate
>        - description: maximum temperature at which battery can operate
> =20
> +  charge-range-celsius:
> +    description: temperature range in which the battery can be charged, =
within
> +      operating-range-celsius. If absent, the battery can be charged in =
all of
> +      operating-range-celsius. Outside this range the battery is not cha=
rged.
> +    items:
> +      - description: minimum temperature at which battery can be charged
> +      - description: maximum temperature at which battery can be charged
> +
>    ambient-celsius:
>      description: safe range of ambient temperature
>      items:
> @@ -123,11 +132,39 @@ properties:
>        - description: alert when ambient temperature is higher than this =
value
> =20
>    alert-celsius:
> -    description: safe range of battery temperature
> +    description: safe range of battery temperature. Where a limit of this
> +      range lies within charge-range-celsius, the battery is charged
> +      between the two limits with the alert-low-temp-charge-* or
> +      alert-high-temp-charge-* settings. Each of those that is absent fa=
lls
> +      back to the corresponding constant-charge-* setting.
>      items:
>        - description: alert when battery temperature is lower than this v=
alue
>        - description: alert when battery temperature is higher than this =
value
> =20
> +  alert-low-temp-charge-current-microamp:
> +    description: charge current in place of
> +      constant-charge-current-max-microamp, while the battery temperatur=
e is
> +      between the lower limits of charge-range-celsius and alert-celsius
> +    minimum: 1
> +
> +  alert-low-temp-charge-voltage-microvolt:
> +    description: charge voltage in place of
> +      constant-charge-voltage-max-microvolt, while the battery temperatu=
re is
> +      between the lower limits of charge-range-celsius and alert-celsius
> +    minimum: 1
> +
> +  alert-high-temp-charge-current-microamp:
> +    description: charge current in place of
> +      constant-charge-current-max-microamp, while the battery temperatur=
e is
> +      between the upper limits of alert-celsius and charge-range-celsius
> +    minimum: 1
> +
> +  alert-high-temp-charge-voltage-microvolt:
> +    description: charge voltage in place of
> +      constant-charge-voltage-max-microvolt, while the battery temperatu=
re is
> +      between the upper limits of alert-celsius and charge-range-celsius
> +    minimum: 1
> +
>    # The volt-drop* -properties describe voltage-drop for a battery, desc=
ribed
>    # as VDROP in:
>    # https://patentimages.storage.googleapis.com/6c/f5/17/c1d901c220f6a9/=
US20150032394A1.pdf
> @@ -200,8 +237,11 @@ examples:
>          ocv-capacity-table-2 =3D <4250000 100>, <4200000 95>, <4185000 9=
0>;
>          resistance-temp-table =3D <20 100>, <10 90>, <0 80>, <(-10) 60>;
>          operating-range-celsius =3D <(-30) 50>;
> +        charge-range-celsius =3D <0 45>;
>          ambient-celsius =3D <(-5) 50>;
>          alert-celsius =3D <0 40>;
> +        alert-high-temp-charge-current-microamp =3D <450000>;
> +        alert-high-temp-charge-voltage-microvolt =3D <4100000>;
>        };
> =20
>        charger@11 {
>=20
> --=20
> 2.56.1
>=20

--sbUue8qqp9OzbOyw
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcPqgAKCRB4tDGHoIJi
0lveAQDBcT2vtsY+TiYwuPPUOKohULtGOacERhubvfuAoISjsAD+JGggtddykJBP
QGchc+7ycPaFwtd1BXm9cGAJ8AE5KA0=
=XH2r
-----END PGP SIGNATURE-----

--sbUue8qqp9OzbOyw--
