Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454200;
	b=hZxBJ+ThS4MXgj0JVFJ6Jk6LzydNApNp70v7lWPV+ozqtl8CLdfLaO8E2xZRcOIV6qPv
	 iNHWeSniBKWU5VfrGwLcbY1wHIZvJGGBJXaurF1AcKn9YegKZiNbAZljvKIaxcFIY+sE1
	 D0AssD1WUB/3zOySIksOIncfdGf2WROkNyvqRhAOsuBBC0PykTfilM5bOWfRcXsWxoDyE
	 rKV9i2okkWQGVNS+22KSQuh0S8xpUhBYcUux9JCTEFHkWFXqtE3QADiGyF0PNcXr3j2gD
	 tBxKphS7AGRUkV1KJI0FeX53s8JXQ1AT5hszIKrKgKOGn0SkQpT7fdHrSPGwrMsWVXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454200;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=z7khsrK9lhpJ+1wU0LBMsKNO8TIN9u3jhRYaUtODyKI=;
	b=xRPrItwMbzJt5cjVhK3Po8omD1DP2oww9NcIvVaX2FeaTeQcqb5kSkZjmF9ZeJqfA3ai
	 nYypL1ejkStLKCq1un3SaiygI3Unj56GcMPEuWNd9XuMyeVJUFnuIAfn3/Aj3WDfUoZHL
	 Irl0ZBQahflSWR1sOEBgB5/2DK5mf5ZjZaY9J69ZuZ99vhZ7qH6X/FSeLyCJKAmh+8nl2
	 25UZZlEzIui5PA9JlVjJ660P5VLIhIdGOkfL9kh9uIOHhlqT0esuQqdXeVY7GhIAIel53
	 FMLPHfhRJUnn738hqzj6pkiXQ8QVEAuPiBXeDdQLle5vBsr8YiOkV8zOqd2b+jzrc5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kY93Us0f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2080A606A683;
	Mon, 28 Dec 2026 10:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kY93Us0f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88FF41F000DB;
	Mon, 28 Dec 2026 10:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454199;
	bh=z7khsrK9lhpJ+1wU0LBMsKNO8TIN9u3jhRYaUtODyKI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kY93Us0fNsTIfzWT5lJiUxeNIA8BswuwoaW/5Ea+LTyZBO4hezdSLxp85dV7KuZ62
	 1+wgvDJj6rozvQJ4rj0ogziyLzp6fDm5AIIJTLqyVCS99INuMphcUVWPrVLYXFg0bG
	 dNYe0nURxa3zzr9+lPBwA3YEsk+dYtwj9CAPRo040Nr6HNoM0tqEJRZTdmIGl0919V
	 dhvhFzMAZWVZriCXvWU0ZM0pxGA09x9Sck9sRWBU6uCKXCJprwQTB6YvQgG+znuadR
	 CZVpBvPUybUOnL5JJBsUUM4Gd8DzkclA3NylXMYrnGFVxi9F8c8lilBSPnmVqmpzpg
	 iq5fR7iWOCqag==
Date: Mon, 28 Dec 2026 11:36:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: linux-pm@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Peter Griffin <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Ulf Hansson <ulfh@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>
Subject: Re: [PATCH v9 2/9] pmdomain: samsung: convert to using regmap
Message-ID: <20261228-tuscan-wapiti-of-tenacity-54ada1@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-2-82aed26e3e52@linaro.org>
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
In-Reply-To: <20261226-gs101-pd-v9-2-82aed26e3e52@linaro.org>


On Sat, 26 Dec 2026 08:28:55 +0000, Andr=C3=A9 Draszik wrote:
> On platforms such as Google GS101, direct MMIO register access to the
> PMU registers does not necessarily work (writes require Arm SMCCC calls)
> and access must happen via a regmap created by the PMU driver instead.
>=20
> Convert the existing MMIO accesses to a regmap wrapper so a follow-up
> commit can acquire the PMU-created regmap without changing the rest of
> the driver.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/pmdomain/samsung/Kconfig             |   1 +
>  drivers/pmdomain/samsung/exynos-pm-domains.c | 113 +++++++++++++++++++++=
------
>  2 files changed, 88 insertions(+), 26 deletions(-)
>=20

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




