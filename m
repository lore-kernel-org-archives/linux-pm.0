Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310464;
	b=bsBhAcaEALAPrEgtHRCfnroapKbbRfX6zbZIBSZKr58oWWS6TO4V/5LGNqQyg3C5kM4u
	 XfU/zwiFEpmsd8vPMrKOZHCNW7SOox4Gj0kG+1mn7yQW+3JL6JAYfuWVEMKce5hBhmS1S
	 3RILOH3y8L3AG90MZODVCcGgUggBRVBnXgm1PbupFS82O1jlc4b6zMc5cFiUWIEU4LRcG
	 nbyN72L6UsU1Z7ohITuP5ig2m8VQnAugZSfVDLUCTc5lALxTzGzxhXBfeeqXH2+A/8Vq2
	 xpB7lGlvLGEONMmBN1wMID6v8ZPIwa7oBiBnRVwNhEbEgNFKyjNgtECMhIe3X+HJbZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310464;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=0ckfdLHxO5owShbqLsi6WR08NxZTn+jszu6A52oIixo=;
	b=XH+QRfqH5hg+h/vY9JXC7mHwse2oWhF1WUclJEM95JEAHF3fzx4yqOwE94R1EqaqRac2
	 5Cd8TIIpDJ9BHOOIWz5PYqYOVnwGgQe/sn//RtxVQjBKN2gdSfC+RoLzCeTbsVcPavbeN
	 vgvSlU8DIDjQ3TUbFQItJzqnpfbrteu2cXi9uOM1kUcMuSQg4Gq0rysUtCBI2XkZ8uMtF
	 ohCeNwzYeZN+L3SccZ2mhYNJJHZbVngNAItSqhjqfNRJCkHPibLWQKvw94SIRDLUCY6gv
	 jJK/o/U1dqH72UnrbuYXhAehJ5jC2tYjKCVlzKgxBnj217sJfPbnK69+J9End4bnPrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2fA6PMc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70786606A32C;
	Thu,  3 Dec 2026 15:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P2fA6PMc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F2EC1F00899;
	Thu,  3 Dec 2026 15:07:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310464;
	bh=0ckfdLHxO5owShbqLsi6WR08NxZTn+jszu6A52oIixo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=P2fA6PMcseGXbSPk8M1o3IH03q1Wxcl4qCFcx0JFdbeQqj3+WOJ5FCHh/PzcIrBAp
	 vOGuMWkTp+4wt2Whkkcu9HrVREwlGW04nlTi1bQcTQ2uLWMVEWOahRJp9C5ZlELLWl
	 us3jMoa5XBsypv7TyM4U2s3NuVojEVd7I4pVQilnM1A+AcXPixyPVc9rSmnAJaRD5f
	 VIYL1bb4LBEx8NB6mhKZyN20jGK/E017R8HZpm6pYx42Iyu69ODBvB2+xXQGB8wzUb
	 vLwmawrTrCQJsA0/QmEhV71dsgV3yNDGhjMWp5UmLddTlcIDNM17cDwJfcY1m65lQB
	 E4x5LdSwZ6pfA==
Date: Thu, 3 Dec 2026 15:07:39 +0000
From: Mark Brown <broonie@kernel.org>
To: Martin Kepplinger-Novakovic <martin.kepplinger-novakovic@ginzinger.com>
Cc: lgirdwood@gmail.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, yibin.gong@nxp.com,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: regulator: pca9450: add warm reset for
 i2c-reset pin
Message-ID: <91735bf9-bc85-43c2-bec7-c7e5c8b5da2a@sirena.org.uk>
References: <20261203145051.489939-1-martin.kepplinger-novakovic@ginzinger.com>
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
	protocol="application/pgp-signature"; boundary="4sSq7KIX4OrQNbIk"
Content-Disposition: inline
In-Reply-To: <20261203145051.489939-1-martin.kepplinger-novakovic@ginzinger.com>
X-Cookie: Great minds run in great circles.


--4sSq7KIX4OrQNbIk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 03, 2026 at 03:50:50PM +0100, Martin Kepplinger-Novakovic wrote:
> When resetting via i2c-reset pin, the pca9450 does a cold reset by default
> (Power recycle all regulators except LDO1, LDO2 and CLK_32K_OUT). Add
> support for doing Warm Reset (Toggle POR_B for 20 ms) instead if needed.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

--4sSq7KIX4OrQNbIk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsRhboACgkQJNaLcl1U
h9Bxewf/aJHs32J+gBiiscPpQ5vzAUGUmfTYo2oueZUweNpA2bmBNUpEd09H67xp
m5LbRYI1Ypf8q2htjX6cLN69sDE6aLkcGj6w/4sbLhUpGeEjFDzB58ClzNLBfz7P
81RPsFYiFkdE0WbJG0qSwew3/seKCHc2N3xJYBstz4fwuKBHYOc3oVY1m8SC2Pp/
jgA6qrDezHMwN7X/80G2kdRwrg38KapazbD03fsd0fU4ZyyzKbMg0o2j71RT7D/2
WKqD+O+oQAsAMAJRH9cvm1+yy4MyaV/xUub6ZWHQdWVhjlESmyGyGHj+v4JAObQK
tEiNj0w6U3NZsdup9G0R2AxE5ORJVA==
=edBy
-----END PGP SIGNATURE-----

--4sSq7KIX4OrQNbIk--
