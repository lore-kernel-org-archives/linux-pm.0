Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362059;
	b=IARQ92DNZ9vT2ZeclvcneJZP1hnAD6QKboOt5B9T9XLAhSMDMyMd4VuQU+BSw43ynW8q
	 HOstk5hzGNfJx36JiAK0emuVCwTnghnQsKe/wc4BB5z6yddhk+EbXwfzO6ek6/kAf6fJI
	 c5IukbGM2nBitQ3jnAF8hsFmOBrLzSEj8GxDx/OVT1+om/45UwK8ymT7vwple+ogTyhUO
	 I3IRPNnI4gLDltq11J6WlqY4EgRlbhbTQtepNriZe0nR3cvLKsjpLYKnFX0S4rIiqMnlE
	 DMKAZMMWpQXnqDbCFg240H97T6DYaOn9fEuoonekqQ33ukThKxi87KCPSrBsa18Wsyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362059;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JLdC/JDdPfkdDRkaorb7+4YGckZd8DTFBXSf601geIs=;
	b=OcSfe9kjbH8+cQReb7G143z1+NsiR6kx16zYI572m+epp8iSmKGyP+AL8+ZAmNlXxtxA
	 Vf9YBjbMd6mZjImZ6J0Xiogfn4qDLfX2tk7AKok+V9KEOl0dtuEAsiovEkskBSImrZJ1E
	 aM9OjWubAm7hMY+h4+1AWQrM/AN3GvR7wdgAfwDqtFcg/5ErVgiCvI9ep3PjxIRV/mvme
	 MKAgsO0l57L+1sjwk3qhbLaD4jqBkDvoQ4i1+ozWnXk2k4Tbv/0q94K9irm2f17euz46+
	 lF2pZVLGMUhn05iPpJokqHKBc6iCaxa5fQ3mkEWyqwCkGEQs1L7/khDvpMwlQ2x40NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOuJrUTL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEBD6606A339;
	Tue, 15 Dec 2026 19:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOuJrUTL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23F991F01564;
	Tue, 15 Dec 2026 19:14:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362059;
	bh=JLdC/JDdPfkdDRkaorb7+4YGckZd8DTFBXSf601geIs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aOuJrUTLUgCZxUA0vU+cDvSL1CvR3QtzjJh0ZpzgTKCONNEU0yLwXRMRtYFCYPw4w
	 ViGG2iGTSLTnclNHE9Yzla6TquivMSdiL0qJANbaJlDoAQuQFd76tFPNSjY5JjaUvt
	 3Vq5bIEqYUXvZot7Vosp6x7TMaeZBD1fxhuiSqczSosHmJWE9LLEhJw1jQ1U0P5ysp
	 HImkHPxbCL68Ha+tbh8cijSMiB2SHGLsCcgF2HJ9+5zdVa+fQF5LawhzgiNOA5YC9t
	 o80K9hSjJcfS2NiTHVR596jYYknSm9SQIawcM/KTwNzMcNHBp7xxiFPlrAX2/OSYvG
	 GyLHB8c4UPg8A==
Date: Tue, 15 Dec 2026 19:14:15 +0000
From: Conor Dooley <conor@kernel.org>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Weihong Guan <weihong.guan@gmail.com>, mfd@lists.linux.dev,
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/8] dt-bindings: mfd: bq25703a: Add Southchip
 SC8886/SC8886S
Message-ID: <20261215-dig-freeness-5c27294e8d32@spud>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
 <20261215141210.617139-3-jerrysteve1101@gmail.com>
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
	protocol="application/pgp-signature"; boundary="ycjUSpy0g7kCsgpz"
Content-Disposition: inline
In-Reply-To: <20261215141210.617139-3-jerrysteve1101@gmail.com>

--ycjUSpy0g7kCsgpz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--ycjUSpy0g7kCsgpz
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayGRhwAKCRB4tDGHoIJi
0vFhAQCR+GuVU4CU6tTeAMWJ7tS1wixlub/NLh1hpKgUoXNuqAEAolJyUp5yWBVz
oncOZbfCgRemjoKj/JQclWPmI6T5/g0=
=r0OJ
-----END PGP SIGNATURE-----

--ycjUSpy0g7kCsgpz--
