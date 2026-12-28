Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798481934;
	b=488HrE+8difoJodjQ1f192GjDeUQrsemoK6tcZERyK84rjsBoLkxQF6Y/jF8NoZUnA/m
	 +A1w7+1J26weABcCC3g3MfC+c+0VRknptTFwUtq0jjDMJHgwnzyb65mzSc5Zo2Q1qIWtH
	 u+0+FCid+tIxsPq9guR5IyZEJn/57R2Gs5b1bWQNm4A0mSHNnfC2AI5KiiHP0+Jh3cpnN
	 o/XlIWB2vI2MNFTu0OitBeQHIxQnggtwW8ivtOE03gViJOqdG91FOz8HcDEnyQetuMcrE
	 9EZ4gjxCbl9kZm4LWfgKdWPGVnkDHlStdG/Bfjv+oWu2SCDLJ7ztGTUki7wmptR+l8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798481934;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3nmtuu9J5sGNmgmwghkypqcGLeRNxI2m0H47JJL9q90=;
	b=C4bcLb/Q9jEhYFABqQZTCI7CwC/gTCMVEO+pxY3BdEKR2yph+rA82d+pdP9ljwehR6rg
	 JWdTSzdHgg5PBjj38pocWq7q8/VcLKBtkAvwBNOkKUTiapqSvOTgvhnNzxqasBVGdlLdt
	 JZustRUkPOVW8BhtGNkPB8TJLwClQU11HhADkT0IYAS6ec8OpIakUsGn1QXZxoXFOXO5C
	 HDBwqVLopDgSjbzvGS5aBLC9eTGfGgfTLOAxHWt6Tp4orO70h4N/YDMDPN4YGOQYHY1Xm
	 +MaoCZadykTWTmpXDiUXXxQ+uFO7MumzpcfDajv8smiS3eSo104XD/YsnL+7CysfXkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYFRbN+X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD2C606A31F;
	Mon, 28 Dec 2026 18:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYFRbN+X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80AAD1F000D9;
	Mon, 28 Dec 2026 18:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798481933;
	bh=3nmtuu9J5sGNmgmwghkypqcGLeRNxI2m0H47JJL9q90=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VYFRbN+X0ThefRqpNm4CK6wq4/h2AwMtf4w7b+FzM5fHxr2pFXeg8eeCGXjR3t3s0
	 SsCATi0rKgO0GFiWSi4IRFIWzjz3boPCLJQbt/dPf6RPxtk04Rr3s0Z+j3L1yf3BJM
	 Y/RZbfXLcpylaGGk+HqpQIYWEFAqohR+0i5Vt8txeLRNLyhwGflt2hapsz0LgMQc59
	 EEfDwlh12uKSJuLobZWBUZ9ht9Tx/1ROCA1/KHRogAQhuEOggJZ0zrhVeIBZIPKZAx
	 sE7TfxJ8bh/NMYc28K9dtY7u03r0VW6QSsjwmM1sBUmKYwvpvJPqeFvxdwRx0mdsg+
	 qhlkEgQ8er+dA==
Date: Mon, 28 Dec 2026 18:18:47 +0000
From: Conor Dooley <conor@kernel.org>
To: Jiayu Du <duge1256@gmail.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com,
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, dlan@kernel.org,
	troy.mitchell@linux.spacemit.com, pjw@kernel.org,
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
	p.zabel@pengutronix.de, me@ziyao.cc, linux.amoon@gmail.com,
	shuwei.wu@mailbox.org, ipedrosa@redhat.com,
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3 temperature
 sensor
Message-ID: <20261228-reverence-mangle-fbfd9e5bd2de@spud>
References: <20261228145434.47765-1-duge1256@gmail.com>
 <20261228145434.47765-2-duge1256@gmail.com>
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
	protocol="application/pgp-signature"; boundary="g1TaQ/vL3NEGbMWK"
Content-Disposition: inline
In-Reply-To: <20261228145434.47765-2-duge1256@gmail.com>

--g1TaQ/vL3NEGbMWK
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--g1TaQ/vL3NEGbMWK
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCazKoBwAKCRB4tDGHoIJi
0kDkAPwKzRRxEBfIGkNjY/KbgleeC2qxwrnuRO+21Ut58o4q1QEAsK7jxR15D5CI
4H4UdorwUUpRv3lFGn6GOd4uNld+5wk=
=Tcoe
-----END PGP SIGNATURE-----

--g1TaQ/vL3NEGbMWK--
