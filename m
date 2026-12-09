Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851909;
	b=xfB3gIXLKjOQrxaYWFPb73Jp2C99eVdbmpI7nmmZ2ZIOWTRSe4yCX3WcYMkbQnbx2Gmy
	 aTt7y0bYQR450tXVTyHf07udAHqp/RdvgzKuSvw1zMayNbmaijiRWtYC9XN2a0acSZrtG
	 Meexf9+wSMkJUG//alPA5ndli4cpbx0NZajRX9sVEodEcv0N1mQmsGCLI6/wdTRIZSXuE
	 gmIA/fRvuXQkh39wqN61Oy/aHL1NXAi2c+9eKmm/HRyVdYBKrfYtTLfb7slkOQWEonJWE
	 5H5Pp0sssvZeUo2ZZaq+kMFpB6DHKZoEb19FRXnkQVlYEcGUGBVJpKyZgmiINkzSXnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851909;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=NfDRpPE6F0nzavgxhziuZ5hlC5ZbVWcHUO91NDc4DNk=;
	b=13v4Wk/vS3oSQkYJTuTICB2PVcabR7QGn3a6Bqflcfc/w76iXlj3Dl74bmd/HAbHD/7b
	 rXJK06hqP9mm9nBCDAVt6oNjWbGxf02MEDWJ6UR9pla9LwoTuHJxGS6bWGNVTkdwx6udI
	 jfk8PHoN0P80t4rJ6R2LS3u1BzSpG1TkU9fQGvKlwCNusVV30gVmvPdKZPyA11f+VlXCw
	 oBkA6b07+6BJCbPMgBR8Eu2aQhCfGXuzy/el4fD832nZpmJgUDHgevhrLMEmX58sjimLp
	 +5Xtt8VWRgMzC9f9ZZ6z94JFWvoHQ7aWPbRvJdxcRe6/cw9ETLi3nQGjVaECksn5UkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Osg8ys4+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 042C9606A31A;
	Wed,  9 Dec 2026 21:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Osg8ys4+
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 9850B1F00936;
	Wed,  9 Dec 2026 21:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851908;
	bh=NfDRpPE6F0nzavgxhziuZ5hlC5ZbVWcHUO91NDc4DNk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Osg8ys4+U/4oahpxkp8FP3DbQn/SFFKLIM6Eec/CSGFTxN8+GPbPQ/e0uku6tp4+z
	 G/Wj1rJRiaT0YtQCi3vnql+3L7tX0XBu1gLGqpMtjNVLLBHp3Vik14LSFcOMpBOoUy
	 21Lazd+JCFpsAal0YmKv6A4F+0rKYf6Bb59xn7Qs/zk/sH14E6Sp0JMi5uU/UPhQRV
	 G9MpByFcwocC7dk1eqCPwTZRhxlmC/7OXzOya/NxAsLAqN+HYHLQknHXl/9XR8LbPg
	 9kH+3htrdIK6p0LCiO6IvVoe3lTrIRGKTiLi4swgIqP9+OejhwWoJHEM5Upe6p30Ru
	 rWlTjfbYSgZ9g==
Date: Wed, 9 Dec 2026 22:31:44 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Viresh Kumar <viresh.kumar@linaro.org>, Alice Ryhl <aliceryhl@google.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Michal Wilczynski <m.wilczynski@samsung.com>, Drew Fustini <fustini@kernel.org>, Guo Ren <guoren@kernel.org>, 
	Fu Wei <wefu@redhat.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-riscv@lists.infradead.org, linux-pwm@vger.kernel.org, linux-clk@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, Boris Brezillon <boris.brezillon@collabora.com>, 
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>, Maurice Hieronymus <mhi@mailbox.org>
Subject: Re: [PATCH v6 0/7] Clk improvements
Message-ID: <axnIcLTCWlAEI06O@monoceros>
References: <20261013-clk-type-state-v6-0-a5e9977b3509@collabora.com>
 <DNB8D5A0ZM53.2164PNQMVDKD2@kernel.org>
 <179682705202.3916230.191731446262150517.b4-reply@b4>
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
	protocol="application/pgp-signature"; boundary="4rvog7lz4i5zfsvq"
Content-Disposition: inline
In-Reply-To: <179682705202.3916230.191731446262150517.b4-reply@b4>


--4rvog7lz4i5zfsvq
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v6 0/7] Clk improvements
MIME-Version: 1.0

Hey Jerome,

On Wed, Dec 09, 2026 at 03:37:32PM +0100, Jerome Brunet wrote:
> Daniel, would you mind resending without devres and pwm change please ?
> I'd prefer to apply the series as whole, with its cover letter.

If you provide a stable branch (or tag), I'll merge that into the PWM
tree and apply the pwm patch on top. Otherwise I'd appreciate a ping
when the preconditions for the PWM patch landed.

Best regards
Uwe

--4rvog7lz4i5zfsvq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsZyL4ACgkQj4D7WH0S
/k58HQgAthFKWhCTw62AWYb4dZv9YRcGgsQOUldpPAdpC7OVk/u9ySo4xVAmrBmL
g1tBOteocMW5BsGSRDQV59I/RUT3hnCn07KR/ZUzqUGUVV+iRwNze4VRSFw8G2Zk
MqNopRpJ6amBERaO9Y+l/p1WtLxvYBekciORtsPxylZ7gYd48gwHeJJ4IrIVh8NL
wgGpa4aradxBq9FzHQm+KbmSYZ84zAPDIGvwv7CVS4G3cdpR9B3nP1Gq9UaCFBfw
kBhuv6/5Xv+WX/SwLYfZhPIs7ZyMLZZKnaQRmHDtF71WA9AqR6fPdnVS2jf0HHUw
AspPATEvz3+FJ3m9qnwwqXxVClTiTg==
=ZHnB
-----END PGP SIGNATURE-----

--4rvog7lz4i5zfsvq--
