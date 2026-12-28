Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455068;
	b=FIEur7rsna5ZIFFVsZxhd058B5Ih9GtBFmYe784WVu5NlxV2pmbzC9AH6Y5GqDW6RgUV
	 /tNnzCvq8PGa5X7j+eZq7/w7EHhIQd9V383frkCxijbeA7v0/ixn8L8yA5rraJrcxiZrF
	 5fkaXK9+ly7DyxPac6ZAoHheYELiM4536HofVlkLOGj7qngloJnp2TmfWOxVpXijGNzoM
	 ZiYVZkNVPNKCLKMazxc4J+fOGHmNHAC4DgUs50x5mHtYa1tM6yzAzjiO1eI2tZGRYj8zK
	 lWxhFDI5Rgev7/LgxPP68/QevUW/J/LC8W0hUdXWzBwptg9wlIcaRR7KP7MdFjuTuxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455068;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=VlCIqOeX3gtguefaozYz4Y86Xy87c0uQUcUbtZHRbjY=;
	b=OYzB4hl/afydwRhVDYq+TDR8wZekY+V+HTDiBw7WYBVWuadVD2q42ytBPATHyZffl6us
	 Hpd9J/GM7QkA+QRl5hykIP7DCrrAl7GvTKtOuClTtatBVZK4ArpklZP7Uk98CgCw9fSxr
	 YRbuJEGlOpEfNiv5wKzN93kB8k8kzfZWQgWnp+sHl8IbMeaFAXjxJxoIVIbZ/BRdnMc+e
	 OXau3due5dC699bqnkDyUTMah5fjdPN/oHTdpTaFnKnBeoQENdIH5W8L/ZiJwYbPosCei
	 WxYBvYvipx+1wYm+KyW+8vNgGRVrM6xLHXpCNdG6GFyE0Tey2Hf9owzI/HHmwdtNPMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7taeJQ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33A3606A31F;
	Mon, 28 Dec 2026 10:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7taeJQ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80D7C1F000DA;
	Mon, 28 Dec 2026 10:51:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798455067;
	bh=VlCIqOeX3gtguefaozYz4Y86Xy87c0uQUcUbtZHRbjY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y7taeJQ2p71DWbpKfJHYrJLZAWwBJkHRaHanruhB/ijOgCcABdvhI0fj5CNp7cz/9
	 kkRcNDJcwpe2AYK2vjhVurbsxPh2hlHyBzE7J/9qHxCkZ3pCMw1TKohxbY6qWx+nlM
	 Hvno0b6vMkIulTEjzaQqgCNZwtTFNyVWIjMerRJf4NrxAi6VGXtF3Jj9dGVmFePgJE
	 iyyZE48Vg3ANZgqxpimI0u838GNtBdQpUv3bbjMNzBNn8O9Ytouw5untxKHiJRCNQ9
	 b2M8K+sa2kmtYq/2Gt3zk9tAjjHDiu2psUT8MMC9oFiw7Yk+u85qmHeqIDWMezOc1/
	 bHPL9k8OltN/w==
Date: Mon, 28 Dec 2026 11:51:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Mark Brown <broonie@kernel.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Alexey Klimov <alexey.klimov@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Ulf Hansson <ulfh@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Alim Akhtar <alim.akhtar@samsung.com>, 
	Peter Griffin <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: Re: [PATCH v9 9/9] pmdomain: samsung: add support for google,gs101-pd
Message-ID: <20261228-handsome-super-fulmar-adeabb@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-9-82aed26e3e52@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261226-gs101-pd-v9-9-82aed26e3e52@linaro.org>


On Sat, 26 Dec 2026 08:29:02 +0000, Andr=C3=A9 Draszik wrote:
> Now that parent-PMU regmap lookup, driver removal, DTZPC SMC
> save/restore, and optional domain-supply regulator control are in
> place, wire up Google GS101 power domains.
>=20
> On GS101, power domain local power configuration and status use a
> single bit (BIT(0)), registers are accessed via the parent PMU's
> regmap, and DTZPC SMC calls use offset 0x0204 from the access
> controller base address.
>=20
> Add gs101_cfg and the google,gs101-pd match table entry.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/pmdomain/samsung/exynos-pm-domains.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>=20

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




