Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884293;
	b=HPwx5cutlQsny30DTTcL56b5zeElj5E91rVwobitWea7wnbZAVayvPER1Yf6C+wRPeCU
	 8v1nPRvRCxi5MZNPxxS307mrK5lPg3S+vkEEGETulGi0Z/nSx+9U6CHtlHd9jSf2lmQpj
	 XGkxCpHqm1T5faOu7k1vTmHv33QImD3fuumbxoKzLZMQ4RLc02/cbGTtVrPtd9eVkwxqJ
	 YLPco0MpovZO1HpF3gVCsIIlIIw3jYlWIx3CjNmZeDE6LE4itF7KQGUEiGvUStZroZAzN
	 r6+tSw1Ai/ucKerSoQN/NR/vQ7v0SsRGUXPju4yVAq5ggChjJ8De3gj2hgsohbKmKzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884293;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=F7+480y5Adt/L0ZISDkdqskDao7TijG8x99FjYlrFfE=;
	b=fgW/tKGFo2A7+VGXolIqyWF1ljhghPfggKkQNq2UtmDf7wPINdR/AtCR6bGlnwiMbaFk
	 84Wd43Frnq3ZN7a0zWMJ0+x+Se7lBGqCX+Ox1Dx93boQcvvV6RrlKnIIITICwN9+Ek4cB
	 J/hxL83X9v2YYcEDMZwLPq0oFI60GwfOGo51vw7VQOI5akowVR1z4x0EtUKR2gL1VPVbs
	 nBZ8K1TlG6IMoiUiezYVYaxhSfMLzse5XtFoN7rnBXcFJYZCXuEB63TNJ3Ve4g3XjfPbE
	 1rvY8K1JxFxNjIespgXwupkd8CdgqbO+/wg6vGLXMqZ/McOQfpc12Wqg9mQstbl8Hhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCzqW5Hp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 444EF606A31A;
	Mon, 21 Dec 2026 20:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCzqW5Hp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ED2D1F000D9;
	Mon, 21 Dec 2026 20:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884293;
	bh=F7+480y5Adt/L0ZISDkdqskDao7TijG8x99FjYlrFfE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LCzqW5Hpu4r994x2GBmej3lj2qeGWs2xPp42QU6Zp1bqnKdZeQ8zU3wHTq2AvlRf6
	 syiwM4KO2w6A8PpMkCH282cRWZnzV/M5IHRWO4wPxgsPTL4pqN3xnW30vkI5iPVryc
	 jzjyJbjT6ocBtWqPuPHlFNYXgWbKGdbjb2K3EX7WAjRvnGbGgkX9ZCX9qcGilD6ofb
	 /vBRi5ybYNNv93CtbYLOcwGRdBrR63z+qchZtVOBz9wzn5gsXPPjy0twQqzSHjMLO8
	 kiP3UolmapseIE19F0VQ+8OLqacSEV8KxspdLLc1OY9alDnwoMS73G7QiE+cpU9tcE
	 ZAf9wDL45XPMw==
Date: Mon, 21 Dec 2026 20:18:07 +0000
From: Conor Dooley <conor@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev, linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] dt-bindings: power: Add Allwinner A733 MSI-Lite MBUS
 bridge
Message-ID: <20261221-scope-bonelike-d1d294aa0874@spud>
References: <20261220222937.3460442-1-alastair@d-silva.org>
 <20261220222937.3460442-3-alastair@d-silva.org>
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
	protocol="application/pgp-signature"; boundary="OGn4XgXusgRYG193"
Content-Disposition: inline
In-Reply-To: <20261220222937.3460442-3-alastair@d-silva.org>

--OGn4XgXusgRYG193
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 09:29:35AM +1100, Alastair D'Silva wrote:
> Add the devicetree binding for the Allwinner A733 MSI-Lite MBUS bridge
> power domain controllers. Peripheral nodes reference these domains so
> shared MBUS bridge clocks stay enabled during DMA.
>=20
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  .../power/allwinner,sun60i-a733-msi-lite.yaml | 75 +++++++++++++++++++
>  1 file changed, 75 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/power/allwinner,sun=
60i-a733-msi-lite.yaml
>=20
> diff --git a/Documentation/devicetree/bindings/power/allwinner,sun60i-a73=
3-msi-lite.yaml b/Documentation/devicetree/bindings/power/allwinner,sun60i-=
a733-msi-lite.yaml
> new file mode 100644
> index 000000000000..e65b3ff4e404
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/power/allwinner,sun60i-a733-msi-l=
ite.yaml
> @@ -0,0 +1,75 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/power/allwinner,sun60i-a733-msi-lite.=
yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Allwinner A733 MSI-Lite MBUS bridge power domain controller
> +
> +maintainers:
> +  - Alastair D'Silva <alastair@d-silva.org>
> +
> +description:
> +  The Allwinner A733 SoC routes DMA traffic from peripheral subsystems t=
o DRAM
> +  through three MSI-Lite MBUS bridges (MSI-Lite0 for GMAC0/DMAC0/CE, MSI=
-Lite1
> +  for storage controllers, and MSI-Lite2 for USB 2.0). Each bridge expos=
es a
> +  4 KiB MMIO register region and has dedicated AHB and MBUS clocks and r=
eset
> +  lines.
> +
> +properties:
> +  compatible:
> +    const: allwinner,sun60i-a733-msi-lite
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: AHB register interface clock
> +      - description: MBUS master gate clock
> +
> +  clock-names:
> +    items:
> +      - const: ahb
> +      - const: mbus
> +
> +  resets:
> +    items:
> +      - description: AHB register interface reset
> +      - description: MBUS bridge reset
> +
> +  reset-names:
> +    items:
> +      - const: ahb
> +      - const: mbus
> +
> +  '#power-domain-cells':
> +    const: 0
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - clock-names
> +  - resets
> +  - reset-names
> +  - '#power-domain-cells'
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/allwinner,sun60i-a733-ccu.h>
> +    #include <dt-bindings/reset/allwinner,sun60i-a733-ccu.h>
> +
> +    msi_lite0: power-controller@4600000 {

Drop the label if there's a respin.
Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

> +        compatible =3D "allwinner,sun60i-a733-msi-lite";
> +        reg =3D <0x04600000 0x1000>;
> +        clocks =3D <&ccu CLK_BUS_MSI_LITE0>,
> +                 <&ccu CLK_MBUS_MSI_LITE0>;
> +        clock-names =3D "ahb", "mbus";
> +        resets =3D <&ccu RST_BUS_MSI_LITE0_AHB>,
> +                 <&ccu RST_BUS_MSI_LITE0_MBUS>;
> +        reset-names =3D "ahb", "mbus";
> +        #power-domain-cells =3D <0>;
> +    };
> --=20
> 2.53.0
>=20

--OGn4XgXusgRYG193
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymJfwAKCRB4tDGHoIJi
0mL3AQCYKBA68MbtqHi7TVzj0rdu6Tlgp/WL5BiIKTUibV0QDgEAgKLPtE9B2u8O
m0kmhBCE4UvN9SPCoy4MnuQKQezrzwQ=
=pHzQ
-----END PGP SIGNATURE-----

--OGn4XgXusgRYG193--
