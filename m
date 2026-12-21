Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881530;
	b=pQaP716r058ViB1f6IPynrzjJ/wg52RyflOBqpmJGh1zrsCmV67yytu7ezYgX5c68KJK
	 zlrNTvAo3jpMScAi1Vw42HXpui3giQHd1SZ6gB4oq02UCPtVBRBpx6oaIu98VWmOGpgIx
	 g0oqZxbfzwIfCD6/uGAyPbpIV5YXe8gBkGMCMAQ43v4aJXvaJ4iKZSYaYUTLJL2QEo7Yi
	 bMBOKLTp3ugCuZgWSB0r9ueqpUyfrxLuk4XivXPDU8w6qFlw+qH0wQ8U4nTJrXxnH7CEg
	 RPWKLhdhEuIRFz3sNjviEKBPippkZu3J1d7oFD0ZD4LLBtvUZn34y9asRh+3GfDRcvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881530;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0z4dKZqFuFbks8l8Ken31FNGYWS4sh1gvAZrarC5KW8=;
	b=WbannpSzdv5XJFY4lCvk8Q1bjagtekBwg7ffduCOritjXF+XtXj+NYtoUGSZAi9lDHU3
	 dZJs9akpsWyq7JK1WLkkVNEMso3DBA+b+5sNk/h2L+i4F4+QuKCY1DijFkPEBxMDCa5sM
	 ozWKpjOkcNIF70NL+BZuCCsrFV3jpoNPrZpNyZgqbJtWIE4w5fpjLZvPgRZIu3G32W3/o
	 09nFl8zx0p9mCZz/5Gh5BCNRWAe8pPdpkQXLRWlhUvQIRN2hlQ1Pb6oa8mpcZJnnY4WY5
	 slHUhgjsEEVw87m0gDsUFxxCAJiNI4CCaliRlgMdTYoHXTNU/lWHKguumU4jOtEQZDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWmgCxIi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C50606A31A;
	Mon, 21 Dec 2026 19:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWmgCxIi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C01931F000D9;
	Mon, 21 Dec 2026 19:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881530;
	bh=0z4dKZqFuFbks8l8Ken31FNGYWS4sh1gvAZrarC5KW8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WWmgCxIiZB/LqolCfjXq1F5GdEYrFRRX9ZLRX0b8NvSPs1VuZTWyOby0LjNgAFdxs
	 Oa+0o9hqQ5A7B6ZdYoFbIeuAXX7lOQrbkz19IbyjzWWJDRIx55W5WgJzXglNvFy3Oc
	 xlt+k13Unmk8/WFAWm6qnvuHEECo03jzuNyLzR/NK/Oos3HWfXMpiJQkFGOvsS5Ml8
	 zYQdyeb6d7u2R6lm11O062xMDywBXL5x8YnRCAudOm7W4AnPiehJMv+JwuE1JlvSrm
	 f3ZGGY05L5nM0oS4bk3uI+Bw6VgBQ1cIVYwRGMmuWgAo9PE2c6DdTX8eLkGZZNE6hE
	 f59Yc6FbN+cRQ==
Date: Mon, 21 Dec 2026 19:32:05 +0000
From: Conor Dooley <conor@kernel.org>
To: Lorena Tanase <tanaselorena3@gmail.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, rui.zhang@intel.com,
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	daniel.baluta@nxp.com
Subject: Re: [PATCH] dt-bindings: thermal: marvell,dove-thermal: Convert to
 DT schema
Message-ID: <20261221-angling-snowman-b0e8ae5b13c5@spud>
References: <20261221163857.15774-1-tanaselorena3@gmail.com>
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
	protocol="application/pgp-signature"; boundary="XHJgyzhNaTVe1EML"
Content-Disposition: inline
In-Reply-To: <20261221163857.15774-1-tanaselorena3@gmail.com>

--XHJgyzhNaTVe1EML
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--XHJgyzhNaTVe1EML
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayl+tQAKCRB4tDGHoIJi
0nyhAQD3Ihn2BF0ZOt7vFiP49+whrwr8TIxrRXsdN9H3WBT9FQD/YwazsSwOlgSv
j7V24vZIZ/9DJ+pkdw2gU/F5dzMw6wc=
=+aGM
-----END PGP SIGNATURE-----

--XHJgyzhNaTVe1EML--
