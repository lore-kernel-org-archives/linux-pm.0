Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454467;
	b=xjVzZhMx1WNABFmoVgtWo7SsJsmVzQZjS1wxmK/UEWBb2WqU4S3AUEp1lkXo2yPKGT3S
	 a+yUfxXeqcRu14zZGTsYEyrYfy7ViD84yLIEgcfmF/nwEIPs1dKR79MD/P3RPBfUZuu8Y
	 Fjp5VPVOV+TOdxtuH3/GOJRHP73wLttjRgYtgtkOr+qOPwVc1oFpaJB9HhLEVUM0vNXdA
	 HWbpLGchfIuSTcaPjcrRZa0GG4x0zx5tykcxNNflpxnRu7+ErGXb5RloAApFnccv+ulXM
	 hmzwf+ehfYo0zF+cp+rXYvnN8nomvqKxC/HwkW/C6ow1CUDZYW4Cl6uhUhLKupfX0yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454467;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=onTa/pQQ7KERYhochn7rrn8FvhQZYLF64a7mw28gvPs=;
	b=X8R++XFQu/M6Gn0YgLizGLf00xVnEoEJWX0xsQeUS9SZB8i3D9QeWynhTSQz8uKe5Do9
	 u+ay7eyCp7vl/JPumslm7/xmx6r18sQ8dva2Eq3jpYtKyULYYhxm8Ts3seDjEVAZW+K6F
	 NQhjb6nMULaFO/EsySAQH/7bS+XTO9l/rUazb5LM8LvjbbHqPd+xAP+Ofbzk1aMUOZbpX
	 wfbAZAfn1T4+dfsqbwlJnRTuY0nyFxL624NmRjl2xOLnaKxDPoN75dSOeSmF2ypJ28JMQ
	 Apl2D/kqlbEQBeo/8UPwiofhot77SaM04VHMfBaWrQo+7gYHgZITAV7BQjyprJrrm7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5GfhuRU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B08606A31F;
	Mon, 28 Dec 2026 10:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W5GfhuRU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CEEC1F000DB;
	Mon, 28 Dec 2026 10:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454467;
	bh=onTa/pQQ7KERYhochn7rrn8FvhQZYLF64a7mw28gvPs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W5GfhuRUgxz8uQUk+VwGijcDEFMKwLCNEkLIkQcOb1Oa5xl+E8Y0KjvznY5mQEIho
	 E9WUzJ+tuMdHRUf9SsjCp3ZnkLS2N+td+y+79KZtU8NwdA6sP8zVK0gedW3+gWHNPk
	 L2q3pwRz70v6gza+wOITkN4R2UdqXwLb2357+fx54GWzl+r7FEMVUnfZEUUpm4p+za
	 Tm7USBbLC7SCZgX6gOXd/ZZcBcZzOUXc7QVdFAXXpabEVCA0Lti3k9gVAco879KoxH
	 MIPc2VBHpTC6QxlDwIdCLuaGNiKL9J9LPGMYa34a/HPkWVXjtqdOdxn53umOIhfwJS
	 quD7w6NlRbOpw==
Date: Mon, 28 Dec 2026 11:41:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: linux-arm-kernel@lists.infradead.org, Rob Herring <robh@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Alexey Klimov <alexey.klimov@linaro.org>, Mark Brown <broonie@kernel.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Peter Griffin <peter.griffin@linaro.org>, 
	devicetree@vger.kernel.org, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 6/9] pmdomain: samsung: allow obtaining regmap from
 parent PMU
Message-ID: <20261228-steady-capuchin-of-gaiety-f6de3c@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-6-82aed26e3e52@linaro.org>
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
In-Reply-To: <20261226-gs101-pd-v9-6-82aed26e3e52@linaro.org>


On Sat, 26 Dec 2026 08:28:59 +0000, Andr=C3=A9 Draszik wrote:
> On platforms such as Google GS101, direct MMIO register access to the
> PMU registers does not necessarily work (writes require Arm SMCCC
> calls) and access must happen via a regmap created by the PMU driver
> instead.
>=20
> Add a use_parent_regmap flag to the device match data and obtain the
> regmap from the parent PMU node when set, computing the power domain's
> register offset relative to the parent's IO resource, while keeping the
> direct MMIO regmap path for existing SoCs. Select MFD_SYSCON so
> syscon_node_to_regmap() is always available.
>=20
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/pmdomain/samsung/Kconfig             |  1 +
>  drivers/pmdomain/samsung/exynos-pm-domains.c | 45 ++++++++++++++++++++++=
++----
>  2 files changed, 41 insertions(+), 5 deletions(-)
>=20

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




