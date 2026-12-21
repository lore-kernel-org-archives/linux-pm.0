Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881749;
	b=4lgGrNObgl7zBnjSwb3FLQhd55O9Xu60KBGzwgJ7REMUkH1+GlL/Z96BIW7gnGr57b7K
	 DN4f5iP6/F+adiCcD9z93DspxkeApJwyGlyEmZA6avFk/IGnhdL6OjXfaQaLrHBfrjVXQ
	 8/eyjCFm/hW7qRkj6Zr/8yxRzVxU+LfsRDaLGHlaN1cZEgjGNA9iru9L3U0H2JETy3x37
	 XU+2pNYTzSXaJW4C64Qa/++E49TxNAqvicCA95LyZHIo9FLRZ2tv++5BO6G1b+5TwREG/
	 YXMGg8At9vrSCwhqopiJzC7ypbOmuRpUUMP+KiaZQJovnTOxQgOQfWVDMHIm2BP3Eyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881749;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gY3M8jJHhTc3Cy6jjXj2MshGgIqIQF0urGI3jWB1z/Q=;
	b=cuudtnHSZqEfiKwFRYw1r7Z2Hn2JfO/yLTdcwc8c2/j3HvI2FHVN2xFYoAiYqE1Z9eO6
	 5kOLOpdRqRU9PERL8WnLO6DEC0AMY5vHm94xfK7x0huYPO2W1Hj452zZdDggiX4OebwJq
	 uVq6cbrtVhu55BYA3d4KqzAFFP0E1612Vsd4chl/ViGQto/V79xZDoCle+PEAXMvq2rY1
	 fBQJ7MVq6GJR19pr3HwmYBdl2Y5bME2apg6eahgK4BfoaFs9amyZMqkQumA2V1+2DIACY
	 wg+YT8fW02XpRO1yL5+xcNKNDfWq6pNrTRXIkNjIH02xX8rYRH6wIj0vDMPyKqdfX0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJ7PPCOt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 191FA606A334;
	Mon, 21 Dec 2026 19:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SJ7PPCOt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C2581F000D9;
	Mon, 21 Dec 2026 19:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881748;
	bh=gY3M8jJHhTc3Cy6jjXj2MshGgIqIQF0urGI3jWB1z/Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SJ7PPCOte8PfQ55+H04rM/nWIOdt1OUlVsPpQFWo3KOSP18k96VlcBajS4G+qeA84
	 hGFN7tjgphyPjairzHH9H0Rmo3sd+me6RmncO91EaZgEJPZc3gVPt66rcszYbn2mJW
	 k68GhNUc/qCiCyIKrk0MmAjl4b4RlwD8FHYTr4FjZMfHkO+zMHunLH841aBc+ahFjX
	 Fd111SMYHY+YKM2Ic46tWLka0KRu/pTVV0J11CVVxfgEXb7LgrJcaUxshFTOoYOLdX
	 j3N9InPbF0Pr+glgnCFCXeNxHSEi5gC6MAh3Eh2L0uLYCo6sEUaDBQjNE+cIGUHX/H
	 3UZvDGPww9GRQ==
Date: Mon, 21 Dec 2026 19:35:43 +0000
From: Conor Dooley <conor@kernel.org>
To: bengris32@protonmail.ch
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Henry Yen <henry.yen@mediatek.com>,
	Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 4/5] dt-bindings: thermal: mediatek,thermal: Add MT6797
Message-ID: <20261221-stricken-overreact-042a6740ebd9@spud>
References: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
 <20261221-mt6797-thermal-support-v2-4-3ba853f2f264@protonmail.ch>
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
	protocol="application/pgp-signature"; boundary="qRUd6UlF5ayO2hpI"
Content-Disposition: inline
In-Reply-To: <20261221-mt6797-thermal-support-v2-4-3ba853f2f264@protonmail.ch>

--qRUd6UlF5ayO2hpI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:13:37PM +0000, Ben Grisdale via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
>=20
> Add a compatible string for the mt6797 SoC.

Please note in your commit message why a fallback compatible is not
suitable, or use one.
pw-bot: changes-requested

Thanks,
Conor.

>=20
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
>  Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/Documentation/devicetree/bindings/thermal/mediatek,thermal.y=
aml b/Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml
> index 7bd0955e6d04..9f85d37d925a 100644
> --- a/Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml
> +++ b/Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml
> @@ -24,6 +24,7 @@ properties:
>        - enum:
>            - mediatek,mt2701-thermal
>            - mediatek,mt2712-thermal
> +          - mediatek,mt6797-thermal
>            - mediatek,mt7622-thermal
>            - mediatek,mt7986-thermal
>            - mediatek,mt8173-thermal
>=20
> --=20
> 2.56.1
>=20
>=20

--qRUd6UlF5ayO2hpI
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayl/jwAKCRB4tDGHoIJi
0mcpAP909XI3ZtwTkJvfDdUSyKo1W56wbpvftMZdAFsr/NZDlQD+PFPZ01qrG9K2
TlkXyt/G1Fy5I7Tz6nF/kGYOvrxjFQ8=
=nLQS
-----END PGP SIGNATURE-----

--qRUd6UlF5ayO2hpI--
