Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353368;
	b=AZGv3c/Rflm738rexAfdWCQr/0vu+8RYGEEoAg1NgboTpyX7bXGUPUE/IDbhsazAzALW
	 mm10NlN3Jfh1iJtwr46mDt00KvWY58XwTtOrSQqjpRuzzGrcAGBaaDT0C9/CSb+1w8Cb0
	 vHm6QiQX72IRs7o245p5K0cdf23nfiutpf7Y1naxjtlVgryOlkpxFgWfmjGJu5zq9nEFZ
	 QLbYrgMvAA6yDyiqFMxQopUvc4U8G4f98ImVsCOuUUsRfzbxc7fgcU0Kp6/wl0nRdpL89
	 dT8sSS4Jk5H5ChV7OFaZv7w7pVbA8nNeKx8vljtXi7MC34LtRgwC6sl99S6CqzoT/AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353368;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=6RXwqaMoY6Kqz+zFFyqHI3RGF/old6OURPvtPGvPKxU=;
	b=SVdTmuwPZbxMtOBCzRkQGMGTuwGfcto9J2nBBtGQJGgUyyAvj27a9XiRcgSE4ZtkRFPf
	 7p/TifXbJoI+HbwUrRXlj2FR5mHYH4ZyCCS0Z7weekwTJYikJmpslJUP6BYteDe1dYKkZ
	 Uvw4W1mjGefdYh3vUOy2oG7kMRJQNQUzKAps/jatKbpDFWOlZYPKCDcjj5DpxXfy2S5V3
	 ba5Qd2fj+Az2TUexWpg1GQWfEACP5K+2OSZkOJawf6/h0f6LsOGkQvS/PA+puzAIezd2A
	 F+jRkYyKOCAfK+jv5Yt0FAL7b9SREyeRaNMkIrUfceb1uH4RZ3fnEMIdXGiT3Ss+Z5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouCTrSwS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD9F606A31D;
	Tue, 15 Dec 2026 16:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouCTrSwS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C36DE1F01564;
	Tue, 15 Dec 2026 16:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353368;
	bh=6RXwqaMoY6Kqz+zFFyqHI3RGF/old6OURPvtPGvPKxU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ouCTrSwSpOZAoiukPERPukd1iX0B4xdua46rdKNyWirT0Q8DhGUgywDm6BIS0vLZL
	 YyR3LAFyqFWHz4rcTe7BykjFvoIx5R+X3jmxkYtbU0dR11+yLHcMfl3LxwnkwSq8CB
	 7scTHkM9KkP8Cdf2KmgeDmwH55c8fYT6D4ypKoYE5ipjgdu1Ys00rr6y+MkRwWosOp
	 4D/Oeby4/s8g5BLyhBFGEHOSRO1GmFuogTWAp1DxOulTQS+FN7RCg3yDK3hRbGrEqJ
	 bxWdgkyb9jyCvDEGz3LM6ZRnKcK6SBBZLGyVzKG99uZc6qSCtMZKlyukukPYVqjJAo
	 yX8klmcek5JBg==
Date: Tue, 15 Dec 2026 16:49:23 +0000
From: Mark Brown <broonie@kernel.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Jun Yan <jerrysteve1101@gmail.com>, Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev,
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG
 voltage range support
Message-ID: <4ee1cd44-2ecf-4ebf-ba65-61ecfc3f5d0c@sirena.org.uk>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
 <20261215141210.617139-6-jerrysteve1101@gmail.com>
 <20261215161023.2055073-3-weihong.guan@gmail.com>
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
	protocol="application/pgp-signature"; boundary="K7QZ/4KBiXbbFG03"
Content-Disposition: inline
In-Reply-To: <20261215161023.2055073-3-weihong.guan@gmail.com>
X-Cookie: Slow day.  Practice crawling.


--K7QZ/4KBiXbbFG03
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 04:10:17PM +0000, Weihong Guan wrote:
> Hi Jun,
>=20
> One thing from the SC8886 here (RK3588 laptop, 7.4-rc6, no regulators
> node, OTG never used): with nothing in Linux writing the OTG registers,

Please include at least text from the original mail when replying.
Doing this provides context for people reading your mail, making it much
easier to understand what you are talking about.

--K7QZ/4KBiXbbFG03
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshb5IACgkQJNaLcl1U
h9D9rQf6A34c7ROqdDkyaDKGSVirnQ/xWh99YanQW2YyTl6ZDRESzovQnfPJOudl
xvZHBC3C5hdcSmvMCJqIxQQND9zuuGmfxiKMyl4bUin9elVJ01PzLZ5SQen1q1zx
c/Qk0gck3I9Gh5Aydp1c78scC9stFf8u/onO10z73lfpZXxnWpTK/eOD9m0T4LmM
b/qtVvCsmTJybMGshRoTSujBnMXiR1+hxfTXvcuV6yS1MHF1drA6v8weUxJtZj/i
IeR/X0fje+jNTtgNuSvI5Gwbc8tF1BIrHSu7tVMllwdcdv6QFb4LFTJK4vp40n/W
yJSLYEA9JX7O/vsYsVhr3W14ij6rnw==
=uNq/
-----END PGP SIGNATURE-----

--K7QZ/4KBiXbbFG03--
