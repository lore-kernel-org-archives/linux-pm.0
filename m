Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797770578;
	b=N3DH5LjoY+qv9UyeD0BuIfS6RUHfWwzDm1DIqb/TjyH/qxkDm8+lfGn/+ruz29ndGmEW
	 hn4du2LbeUY5Cqzmp1SumD2nyVD4bT1lggA2AV8pdLjyELZLukJrRix6IYawMaQDjTZjO
	 PxDPeTcM8bGVA46y6cbL8TzIPZv2rLc5gLY34Gp/Rp2AlsOv0QkAYSGytLY0TKToeqAmw
	 uryGOFqoqVk2ov4A1KrkC7sUJeIOCIz3Ywv42hMoG70EwA6qlhwVFsyFxnQWS2jcvJhzc
	 YGHq/eVZGYCyh1XN45UmZsSMCgZ0sG34e+hhtIxiCWMtKqBXZkTlzUCdcXtjHgHXsiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797770578;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=IwadVyPcFFGCvbiKFWC23txpwFTuIv7Ezc9jXs3IqYU=;
	b=MtBUGS/NfcBRDjIxYhJ8EFJlUtCcWOu8gaUKr9sa/HsRoOqBaDeHnH/HxPi+Du4ZOKBG
	 cPdv7cXtTyIdKs4Qhjc76j5LKScdDXftmBzJlRx8pzGvOp9ekANW5kIRzQPSaqxnnpMXl
	 yvq7pyckEaWy/9U2z6M1rZh6jPEruaKRdjuI4WLKAFugxAI1/nqaccm6VozQ5nU0VQ5tW
	 B28oAlq2Z01OkvFIA/cnRQBv7xFiNVP49mAFltKzr0yv5F+zywcFIw0dgoxrFaE1k5ZJ/
	 r55zPNISGMXXv/yXJ0IpnVpLjI5V3HiVawtVAG+7ihvig6oeCafp5dYPycqlPitzF9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQiwoUyW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB86D606A31A;
	Sun, 20 Dec 2026 12:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQiwoUyW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E3841F000D9;
	Sun, 20 Dec 2026 12:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797770578;
	bh=IwadVyPcFFGCvbiKFWC23txpwFTuIv7Ezc9jXs3IqYU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KQiwoUyWZ8ZH7FV/n03PVVdVhYPpViHbT9uIwHWKG58qIPKP3nWO9yor+GGZlsNJF
	 7ilEANoU7ffEmuIed7zC3i3V2zeA2dtSnOhuWUkMudlIGoX7l48pLfQXNhktHUFTjq
	 dSGDJz5N3sBrm1wZR/cEUAnk0iGhgQfEElgXls8emi+4bPLTL1ELiZLpEAPhdc9ddC
	 yKmoywfxd4yAV4HBDj6HgDzbo9Eoi67GUTJTxqsJTro9DWa5m+Cr3d67eZA3rzlZ32
	 NKDn+QZ5AuciKPeTDTUopbQA2QqB6tyjZukgDG5oAFfmimldp8t5Byye9Cw6W/dq5X
	 tlzvWMs8FpjEw==
Received: by traversing.sirena.org.uk (Postfix, from userid 1000)
	id 374143995211; Sun, 20 Dec 2026 12:42:56 +0000 (GMT)
Date: Sun, 20 Dec 2026 12:42:56 +0000
From: Mark Brown <broonie@kernel.org>
To: dmitry.baryshkov@oss.qualcomm.com
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Jordan Crouse <jordan@cosmicpenguin.net>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Jon Hunter <jonathanh@nvidia.com>,
	Romain Gantois <romain.gantois@bootlin.com>,
	Robert Marko <robimarko@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	Ilia Lin <ilia.lin@kernel.org>,
	Harry Austen <hpausten@protonmail.com>,
	Yassine Oudjana <y.oudjana@protonmail.com>,
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
	mfd@lists.linux.dev, linux-clk@vger.kernel.org,
	Krzysztof Kozlowski <krzk@kernel.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v16 00/70] Qualcomm CPR3/CPR4/CPRh support for MSM8996,
 MSM8998 and SDM630/660
Message-ID: <414f2a1d-e443-4b10-bee6-24e6305eb17c@sirena.org.uk>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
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
	protocol="application/pgp-signature"; boundary="3SxCPivMUW/5rnGG"
Content-Disposition: inline
In-Reply-To: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
X-Cookie: Phasers locked on target, Captain.


--3SxCPivMUW/5rnGG
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 19, 2026 at 01:11:26AM +0200, Dmitry Baryshkov via B4 Relay wrote:
> The CPU and GPU rails of MSM8996, MSM8998 and SDM630/660 are factory
> characterised, but upstream ignores those fuses. The rails run at
> board-fixed voltages chosen to be safe for the worst part, or, on
> MSM8998 and SDM630/660, the CPUs never leave the frequency the
> bootloader left, because nothing programs the OSM and the CPRh it

You sent another v16 about 10 minutes before this one?

--3SxCPivMUW/5rnGG
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQReagvpf3TrrA7BoYYv73Ows9A4iQUCayfNUAAKCRAv73Ows9A4
iR7IAQCtQuL+c+o2PMrdnTKTwcHUrxPJQ7ysNfavgCgkEW/vpgD8DyQMBS1WuwQw
CVi0W0E1NicsAcCtBZPu3sg6bmkmJgw=
=pKtT
-----END PGP SIGNATURE-----

--3SxCPivMUW/5rnGG--
