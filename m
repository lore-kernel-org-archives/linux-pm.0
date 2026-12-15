Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294425;
	b=qD2ODKHnashq8cosH2dHFOL84K0FDi1B8G/RJFCzMw6XTV9wIqegk2Ko5mxY0WgfzBK6
	 9ZC6iLWc2XE6a8eBYi1JG1HLqF0Qtj4X1veN9wnmAhaOxLfYhNRL5mCN3BxzoyBzB8QVY
	 JCmY5jN+1K7ReqMqufP7H+WhKEDRbkampbmveDaz95ojsqLSVfBiAA+hoDF/Lh7CB2uTC
	 /lH/mkrASQGWdWS+kXChSqlpZaOq7ikX68yffDFpM8UAJ3frl2GU3C2hddJMX2VPo0Fl4
	 74LGaf+ekxa5NhB3kIc2ZdhqvpAy5owAAX1WcRIo6Yini4Ch2VROIyHs1hF4wA9dR+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294425;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PZy3AP1ToDB5YVHJ72fAMocBe6oX8cBX7FQ7RIQZePg=;
	b=GUhBMRbkt4qS8+mXPWltPDpHzLUYT0JSbLXbTkPGUpH9s5htdI27YaXC3nf91zMpJ/2p
	 H8EzB7bF5b8jHpbasW07DGVROhtH9AyxwLJW/BAOMwk0A5/+5tMjI3kuE+uIMIeZRn+oQ
	 S234a2PpMpPmsaq9np+W0XEqjL5Us4cj19QD/j2uHXzW5i6Zclh3xQEe/Nl48VhBjlqI4
	 Mn+UbT3dtCyiu+J6V9vGVD49QUlB+F0nr/njxEsepd12x2dcxbnkU50z896NCZyxjysVP
	 GSWCFEIDNWTzN0G9bXuiEy7zUl/YiOrJrhCatk7k8aYBzqC//yLl+EYjBQh6YDuTmCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TDkVJ0gn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A010606A31F;
	Tue, 15 Dec 2026 00:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TDkVJ0gn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5ACC1F00936;
	Tue, 15 Dec 2026 00:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797294425;
	bh=PZy3AP1ToDB5YVHJ72fAMocBe6oX8cBX7FQ7RIQZePg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TDkVJ0gnYUUBvhqwD2oV8uWxWq1Otnky2HG2iiLp3E5CDHrFsbAQ8IlhFO3xu6Keu
	 yWvbHdJMRInoOeBYQ1zQYhCZNclHEJCY6UE22sWIK2gYI7Hbkz202Da7ryjqx8veHl
	 o8gfTG5M7BzZBe9LsNunbXRTsCn7rPp8lO6XgUUS5lF9mHZ6ivXuqefppFwUTvoSUz
	 EdCsb5q6/JZ2ovYgZNjhOYhTW3j6tM0cNS4XbQ7Xntmux2XKlFqtKyehIPY/6LSTJQ
	 4DrqQxwRwVcAIW3CHkm0wX608gr3pTxpilbOSOwjElOazV9dANyTlm1odIgOd4Obn1
	 5zKoT0Ap/ZUxA==
Date: Tue, 15 Dec 2026 00:26:59 +0000
From: Conor Dooley <conor@kernel.org>
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Guillaume La Roque <glaroque@baylibre.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Liming Xue <liming.xue@amlogic.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: thermal: amlogic: Add C3 CPU thermal
 compatible
Message-ID: <20261215-spousal-shucking-a631a800c8d3@spud>
References: <20261210-c3-thermal-v4-0-ed58dd074bd0@amlogic.com>
 <20261210-c3-thermal-v4-1-ed58dd074bd0@amlogic.com>
 <20261210-transpose-preachy-279a708743c6@spud>
 <2dae9610-0b8b-402d-b7d5-bba9598ed906@amlogic.com>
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
	protocol="application/pgp-signature"; boundary="V3WJndeXco59GnAt"
Content-Disposition: inline
In-Reply-To: <2dae9610-0b8b-402d-b7d5-bba9598ed906@amlogic.com>

--V3WJndeXco59GnAt
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:37:43AM +0800, Xianwei Zhao wrote:
> Hi Conor,
>    Thanks for your review.
>=20
> On 2026/12/11 02:57, Conor Dooley wrote:
> > Subject:
> > Re: [PATCH v4 1/2] dt-bindings: thermal: amlogic: Add C3 CPU thermal
> > compatible
> > From:
> > Conor Dooley <conor@kernel.org>
> > Date:
> > 2026/12/11 02:57
> >=20
> > To:
> > xianwei.zhao@amlogic.com
> > CC:
> > Guillaume La Roque <glaroque@baylibre.com>, "Rafael J. Wysocki"
> > <rafael@kernel.org>, Zhang Rui <rui.zhang@intel.com>, Lukasz Luba
> > <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, Krzysztof
> > Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Neil
> > Armstrong <neil.armstrong@linaro.org>, Kevin Hilman
> > <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin
> > Blumenstingl <martin.blumenstingl@googlemail.com>, Daniel Lezcano
> > <daniel.lezcano@kernel.org>, linux-pm@vger.kernel.org,
> > linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org,
> > linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
> > Liming Xue <liming.xue@amlogic.com>
> >=20
> >=20
> > On Thu, Dec 10, 2026 at 05:59:49AM +0000, Xianwei Zhao via B4 Relay wro=
te:
> > > From: Xianwei Zhao<xianwei.zhao@amlogic.com>
> > >=20
> > > Add amlogic,c3-cpu-thermal as a variant of amlogic,t7-thermal in the
> > > thermal binding.
> > >=20
> > > C3 follows the same thermal data access method as T7, allowing it to =
reuse
> > > the existing driver implementation without additional driver changes.
> > >=20
> > > Signed-off-by: Liming Xue<liming.xue@amlogic.com>
> > What did Liming Xue do? You're submitter and author, are you missing a
> > co-developed-by?
> >=20
>=20
> Will add co-developed-by.
>=20
> > > Signed-off-by: Xianwei Zhao<xianwei.zhao@amlogic.com>
> > > ---
> > >   Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml | 4 =
++++
> > >   1 file changed, 4 insertions(+)
> > >=20
> > > diff --git a/Documentation/devicetree/bindings/thermal/amlogic,therma=
l.yaml b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
> > > index e72cb39ac635..d125e92742a0 100644
> > > --- a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
> > > +++ b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
> > > @@ -21,6 +21,10 @@ properties:
> > >                 - amlogic,g12a-cpu-thermal
> > >                 - amlogic,g12a-ddr-thermal
> > >             - const: amlogic,g12a-thermal
> > > +      - items:
> > > +          - enum:
> > > +              - amlogic,c3-cpu-thermal
> > > +          - const: amlogic,t7-thermal
> > >         - enum:
> > >             - amlogic,a1-cpu-thermal
> > >             - amlogic,t7-thermal
> > The a1 falls back to t7 too, so please combine the entries.
> >=20
>=20
> A1 cannot obtain the temperature value via SMC. A1 is an earlier chip, and
> BL31 does not implement this functionality, so the temperature value can
> only be obtained via registers. Therefore, it cannot fall back to T7 here
> and must remain as is.

Oh I screwed up here sorry. Obviously the enum is not something this can
be folded into, I am not sure why I thought it could.

Sorry,
Conor.

--V3WJndeXco59GnAt
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayCJUwAKCRB4tDGHoIJi
0iSYAP4iYkMKy2SF5TkB9sXNzHBDL8GuNdt8yo4VFN3mUfwE1QEAgIBMIsgqkThj
TeMpMkdTrzrCUojWZfxhAX9VqdoQUAY=
=eIAW
-----END PGP SIGNATURE-----

--V3WJndeXco59GnAt--
