Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670851;
	b=IUGH0uKQPro4R3T7CRkreAfGJHsvW2Ie7NbSZhBvL2oJrcKvX6QhMor3pH3wGz0MZRkO
	 dZ77hDzlHj61K531XXjqL8Lbkvz6i/dx4fBhZYAwxjaCfpMbKkSDY+CzYWA1+drCbORMR
	 BYH3mGqNn9WeTwKawQK7uL1ff3j3SQuNRih2dHIWyYlw6cb13mgO8N7dRMR0NbT9g+zVg
	 DG6JAiOHYhb/Rfhrrz+WkhRMnS/RXNxlnYXMjO5ese/lGxRWM5xFSiRIT4DBZMd3jRPh1
	 +ZlTRJx/pXI6nSQsu8WTyrQp0Lfo4Rfh6vSC76nL7hwJAxeXr5Xhho5S7ufAvUpBGsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670851;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AlFdwA2//DxY5ACfaDuO3nGjH7f/LEcRphlUtgiGRa8=;
	b=uUykD9HqhcYsSBBdX9wyFPbEpxwiNrx8OGvxDE5MMSo3N1nYquWXEdZ7TaEVif89vVG5
	 KWegMCkZOJFam+Jnftt5PN4FVZp3AKXIqXSGlm9gPf/gsqUawSRv+IgYgpojx+TxHF2PR
	 3yNFTJzNXFiZa3Ow0KVhiUXT1zSLuL+fJDNkxHFEMyFT+z0Tj5ektzl0yWxcTYHdi4huj
	 96/YTEehruvnSsDP1u4FX99fZJTAJkEo92iANwHrtZ/6XohsV8XeCNkz1iGbYlr9lEJeM
	 E3Gjxugtjftx0YJQ84991/qo0v1cC3GsdtJyzqSkR0hbSKIX6Ni9mKQCFOVWZNuIHjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6FR+9k8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60839606A680;
	Mon,  7 Dec 2026 19:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6FR+9k8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67391F00A22;
	Mon,  7 Dec 2026 19:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670851;
	bh=AlFdwA2//DxY5ACfaDuO3nGjH7f/LEcRphlUtgiGRa8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k6FR+9k8PwW5kvy3Uy17bdFl7ptaBokwHV6tO3kPoKWMp49dYzcEIooRvRpdM4t/Q
	 FH1/ROfi3RXELl0RzHzfoNqOsK/5BUMl5cf5/9jTU5Uao9+PA1b/8oz8Q3aJuIXVgJ
	 JKZQ5ZxCbgKM+EN6FTnHRGl7EHiZ4fREEHBlOshcOcPYLZIAuluC2NhH1UaB4NapiU
	 LrdlUZeRHVy2YzXWusVllxrP1VOM22Kq1kjvpCOXm10eg8Yk9ODI1ycgxp++dt9kPc
	 jVC3Q8KWGACcL1+pMeKYV6/ZxgSScQJY8S64k5iFfi21/QoOO+pFt42RBnloW0Z+S9
	 1m/7KHWlLoY0Q==
Date: Mon, 7 Dec 2026 19:14:05 +0000
From: Conor Dooley <conor@kernel.org>
To: Alexandre Mergnat <amergnat@baylibre.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org,
	Moudy Ho <moudy.ho@mediatek.com>
Subject: Re: [PATCH v2 1/3] dt-bindings: power: mt8196-gpufreq: Add
 #thermal-sensor-cells
Message-ID: <20261207-single-uncorrupt-bc3025ee6d8c@spud>
References: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
 <20261207-mtk-mfg-thermal-v2-1-794816882aa8@baylibre.com>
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
	protocol="application/pgp-signature"; boundary="Y4WxZJgFPh29A6rI"
Content-Disposition: inline
In-Reply-To: <20261207-mtk-mfg-thermal-v2-1-794816882aa8@baylibre.com>

--Y4WxZJgFPh29A6rI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Y4WxZJgFPh29A6rI
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcFfQAKCRB4tDGHoIJi
0kUYAP9nyuJep+VfOlT0a8+8K/gu/GgHpzKwgOJKgN6RIcPaEgEA8Ov214f+pdEa
3yjUZPNynQ6nB9IpA6oNM8UDjMMmMQU=
=Fztb
-----END PGP SIGNATURE-----

--Y4WxZJgFPh29A6rI--
