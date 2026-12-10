Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929042;
	b=C6OjvXdD7PKEPmistR35CNWkR2psMmx52N+1TBtybMt8TTCHdOH55nxRYxK4weMwNVXa
	 fvQFVJvZ8nw74jCNaB2cMij2paJ0XeEqIAFnNgBsgXAX8Tx2zK+XWRc4hamCoXM+00MBA
	 oVXtj4tliPCethMSmuBJ1U43gIkKr8W+ZtR9FAC+nS0548b0GkJPMPZEEmufGLLqXfkEK
	 euVnu9tW67KzvsY1xTFSkic39Y0uTXVzv2r/caMxZ+QZrzumn35w/IJVuwTVV9PKyIRGr
	 RCx+pp0UlC2qsXlXw0HDucEb26uWjftvsIlRJaQoPZbQiVvt3CaftDwdYCuW02ESXZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929042;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mSYazyAmN5rFF05tQ18pRzVj8o7Mf0pVDfXhyMKIwrI=;
	b=2mWXuWzlpN0h8Es+7buTz2iocax/720Fii/ooKtEKj4ufAkWuDhB4Vbk4fLwcVwpLQiK
	 2f9Sr5XfXGlcHqJoLM4gmj+yKBaJ3qCqBb/PynMX+e94I7UvD4KQQHWMVq5L8jzMBN201
	 +wOhozlO7809JbK5F6lYU3g/ZkE4Ofp9gLdILo5qZrCL1JOpZkQoO4/l04GfX6hFWwy1Q
	 HBUfLYqyExUk/mg5cOrhj5QKBCBkx2owyNKdz5oU11wXEjvCFleM/bwZBvYG5PsVAVuZp
	 Ji5Lis1uPjCO015ynBnF8ZfePzXrI6TVYz4EeoaP1N+PX8hP3fpW35+55T1s2PBrlOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DGENJGJq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B64606A31D;
	Thu, 10 Dec 2026 18:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DGENJGJq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16BAB1F00936;
	Thu, 10 Dec 2026 18:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929042;
	bh=mSYazyAmN5rFF05tQ18pRzVj8o7Mf0pVDfXhyMKIwrI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DGENJGJqBJ5hWTc0/9u/SKz+Mq+Dzw3lYESFbviPnSG506+B5Q+j6h86ojeFgHCRe
	 aSIQeoqThvlLF7f0oaoPfdm7doZxZ4R4ySSsH8FKYs2GBCTSeklEi686lAdtJDSNhi
	 1tRqP1VwcrdDtSC5cjafJgbhRkF3EeTdTFpaoTlfMOsRU2wrhVs0hzC4NKn1mTocmC
	 VcdjIONQYm3CHhfCkz4H89SSQi/XIjE5yx4EhcVLfs/3Ca8yNJCqyO2eDHLhWYyE6B
	 foN5/rlNvuYm34uxwO65EVWWQ3ClxtyUyemBcKsyb3tqmsXfiqtBt3yXfUZqTjguCX
	 W9wNjOButAFfw==
Date: Thu, 10 Dec 2026 18:57:17 +0000
From: Conor Dooley <conor@kernel.org>
To: xianwei.zhao@amlogic.com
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
Message-ID: <20261210-transpose-preachy-279a708743c6@spud>
References: <20261210-c3-thermal-v4-0-ed58dd074bd0@amlogic.com>
 <20261210-c3-thermal-v4-1-ed58dd074bd0@amlogic.com>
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
	protocol="application/pgp-signature"; boundary="I0GUIsxfR4Q+Ln6R"
Content-Disposition: inline
In-Reply-To: <20261210-c3-thermal-v4-1-ed58dd074bd0@amlogic.com>

--I0GUIsxfR4Q+Ln6R
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 05:59:49AM +0000, Xianwei Zhao via B4 Relay wrote:
> From: Xianwei Zhao <xianwei.zhao@amlogic.com>
>=20
> Add amlogic,c3-cpu-thermal as a variant of amlogic,t7-thermal in the
> thermal binding.
>=20
> C3 follows the same thermal data access method as T7, allowing it to reuse
> the existing driver implementation without additional driver changes.
>=20
> Signed-off-by: Liming Xue <liming.xue@amlogic.com>

What did Liming Xue do? You're submitter and author, are you missing a
co-developed-by?

> Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
> ---
>  Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/thermal/amlogic,thermal.ya=
ml b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
> index e72cb39ac635..d125e92742a0 100644
> --- a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
> +++ b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
> @@ -21,6 +21,10 @@ properties:
>                - amlogic,g12a-cpu-thermal
>                - amlogic,g12a-ddr-thermal
>            - const: amlogic,g12a-thermal
> +      - items:
> +          - enum:
> +              - amlogic,c3-cpu-thermal
> +          - const: amlogic,t7-thermal

>        - enum:
>            - amlogic,a1-cpu-thermal
>            - amlogic,t7-thermal

The a1 falls back to t7 too, so please combine the entries.

pw-bot: changes-requested

Thanks,
Conor.

--I0GUIsxfR4Q+Ln6R
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxr2DAAKCRB4tDGHoIJi
0ltrAQCVNNslh6FQ0ECwAJKncxaf7KtqhMl+a+vQyLIeZzT/ngEA66a21euL+C26
Wshb8LK/U/m/cOfRZbFlg0LJy7WAYAw=
=Wcf0
-----END PGP SIGNATURE-----

--I0GUIsxfR4Q+Ln6R--
