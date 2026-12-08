Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756634;
	b=EEnILNv6hZErwpsGb6nLI/uWs/xyXoIXkANmJnC2e3RtvzErbu2kDH/4c/dUghCjJQhq
	 h8i539wEDZ5JXmhpmxw91i6kyxN/gx3iu+aGlMhtSSS8fqNu2yDMKLOFSCisHqlLUOVC0
	 NNF2NVvYzpXAVsLj93EgghNrDZ8rY5LHTTSsG091GxZ+TJpRoVKQQDzH4vA0FItzlLDf/
	 IymZFJ8pRPPaBBEabFWOapNrLCpOWj44WmEm/yWwB+fTFCcCBRCQEHc8csAW6fc52pR1F
	 AH9aHLqcHaghgn+KxEZ6Hky7Kbp7VnH5GNTCwKOS50a0VRyzalPC7yz9B0lUlU1lDRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756634;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QTlTC88G8O/QJ6bNOI9GsHrtEW9TYkcCUwPbZ3DTVik=;
	b=jXZZm1yu7rLoMtauT/KoHQ/3g7uOltqL5OGRekY9GCBH2quEmTn2w8Zs+D1hggk/GR6m
	 bQ5JHJK+y1iCRF5sgRIszXYkgeYctoBZqJtreNSJXLuyH1wA8XAGI80LbZCMnzBRNGiI7
	 /BI44ciclhiLMCsX1lRlTuag8RnnNj+JKoqvDkVTj0eST22kd/foi+5qAVYBT6dUS0JTd
	 duMufZmXpQq3AIoeI+h41qUSXwoDCvbOdsfvEZHzDz7LPny3G+TTCmroOCZHl1lILkuIS
	 RLrpMHdy2g2O+d/3QNOkGLwnAqdESnQwdCzRgr90wM9OwNR2aEfBQpJtyyz4yUqZppA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4VMQRHJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93E7606A31D;
	Tue,  8 Dec 2026 19:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h4VMQRHJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 268691F0092B;
	Tue,  8 Dec 2026 19:03:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756634;
	bh=QTlTC88G8O/QJ6bNOI9GsHrtEW9TYkcCUwPbZ3DTVik=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h4VMQRHJJxkJj7RpAFL+nM1UNzPV0c5pTVRVipvxqPIo+COQtEingztNfBIqzfK/L
	 beg5VKtxnIBN6Mw8YxeOlbe1INGPmijgZukt5G+rdB7VcFy9kkqxpxUBbzNvJ5cCz2
	 hC2DnscJ0qsx+nrLVjsyp5kZZstFZ1c2mvs7q73qY1HOTo686gaj12XqEex8rP6asz
	 dzepOP36dnEzGHgbKUQg0KvqBTOpfulCGZh4YguAUJMNpmx5Y1ywXUzpoQoG91BKDD
	 UrWZ/x/78Sl8GvxerRZdQp9lan3SqUSFsPIJwnT8Rt6Lmd2OZOq+p6V7MXCxtqVvke
	 bRuY+LV8cELwQ==
Date: Tue, 8 Dec 2026 19:03:50 +0000
From: Conor Dooley <conor@kernel.org>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev,
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/8] dt-bindings: vendor-prefixes: Add Southchip prefix
Message-ID: <20261208-repost-singing-cf58c8ee7298@spud>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
 <20261208150146.591931-2-jerrysteve1101@gmail.com>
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
	protocol="application/pgp-signature"; boundary="gUnr0qh7sEV4UimO"
Content-Disposition: inline
In-Reply-To: <20261208150146.591931-2-jerrysteve1101@gmail.com>

--gUnr0qh7sEV4UimO
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--gUnr0qh7sEV4UimO
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhUlgAKCRB4tDGHoIJi
0vY4AQCeeETI0TP3xxiIzvu08vaH22pB9wIxhVh/9IlbwlAiUAEAiG8xd/5gyxfF
4nnGE1Fnn/j9fQFqaBa/xZRlyVDysQI=
=ZieR
-----END PGP SIGNATURE-----

--gUnr0qh7sEV4UimO--
