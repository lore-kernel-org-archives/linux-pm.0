Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454200;
	b=zkQ96rHzWZPhDFNjTXJFex4/kmbkxsWjBf+y0HEHIh84pKkW3O9OmvT1ejiPtEyV4oi9
	 g+DKVqWratbIwXYDcD97QyG1fxKJIyncNy4OHxFR7srDfDWJ0Xu0bdsRNGd9roy5dVC2L
	 DdzaH3idmkrBmwVVZX/O1JEul3l39whcPITHbhNSUGMt73Ht65X0oWjdQbrp3vHkDi0XQ
	 4Bl/NMzoTOZQNPhahmhjbqR37w+p0QqbvQjqu3gkEC+AwoBYWLgrwE4RrfZUcMzPW0kGY
	 8MVGA+hCUOLR+3X+zP+t+lcC8ytFrfXr0bx/BFZ7pd/0yQKR4JBX37EFqks4BUAnWKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454200;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=+JVaJWYmqtoWspNMjiE2qCOWnehMUrRuETy8ew3GRYE=;
	b=vVV9Mz9CUlEt4PG3P74XsJA9aIAeU4vOVlJ5w0T1szPF7T5o7SRKBZriOXgpVpySQgsc
	 Hc5WDZJTstcTmUfgZkD5egkmU2Covzt6HqrXRUBAYz9voGwU0eS4bDmXUh+jZlWVFOU0e
	 ymaCefcHyWmjIXodE+Goi2iXDUdXSJBZ8EbccUJyQUQ3kJxF75ph8U7ed4sMN/UMhZF7p
	 MIdTuyK9HRhJxi/2xxe0tGAKtc/otHy2Ei4cOUJklo7v4FmU0+VI8DP9EgeuIPTIW2B8a
	 QhFT7kcISSCUEwMq/RpFQqi+X+FTscjVe1rgQvpCbRDyl2CBiFp3+4RHl3CVsGSnesg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9Bfve1V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 399AE606A685;
	Mon, 28 Dec 2026 10:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9Bfve1V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB66D1F000D9;
	Mon, 28 Dec 2026 10:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454200;
	bh=+JVaJWYmqtoWspNMjiE2qCOWnehMUrRuETy8ew3GRYE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a9Bfve1V/095TM9Lm9LjGDFCFygEUAVuvdM8JfPlU3avxykWVpHolidAxDgtXsLNa
	 pLYNi0TJbzh6dSR/N7lcNX8mhI4NV6YDtb4pI2I0GrDloTTvzAzQNoZH8XPnD33Ojj
	 7YYvZVU9TSAtpFn/636KqigMbx8Btodgo1zWBez2LLBWQc7V2++SuETwYEcj1Tm8Iq
	 UjgXLv1aL0FXGTx+K2pwUgPa1HCYjx/fyGbrm5/HGySPANkAkhph8wwDRs9u+bhJXm
	 s6BRmj1JuLIlqdV/g2yxTNB7r3ooZ/VVdnxVUZ2+lk5kdBw4+DuIeTrs3OwlLM4m07
	 W75Ii/MQ2k5NA==
Date: Mon, 28 Dec 2026 11:36:36 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Alexey Klimov <alexey.klimov@linaro.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Mark Brown <broonie@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, linux-samsung-soc@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v9 4/9] pmdomain: samsung: implement remove callback
Message-ID: <20261228-tiny-copperhead-of-brotherhood-c7fadf@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-4-82aed26e3e52@linaro.org>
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
In-Reply-To: <20261226-gs101-pd-v9-4-82aed26e3e52@linaro.org>


On Sat, 26 Dec 2026 08:28:57 +0000, Andr=C3=A9 Draszik wrote:
> Exynos power-domain devices have no platform driver remove callback.
> Existing samsung,exynos4210-pd and samsung,exynos5433-pd nodes sit
> directly under soc, so they are never removed through a parent driver.
> In preparation for Google GS101, where power-domain nodes are populated
> as children of the exynos-pmu device via devm_of_platform_populate(),
> unbinding that parent device removes its children and releases
> devm-managed struct exynos_pm_domain while its generic_pm_domain, OF
> provider, and subdomain link stay registered, causing a use-after-free.
>=20
> Although exynos-pd sets suppress_bind_attrs, that only blocks direct
> sysfs unbind of the power-domain device and does not prevent removal
> when a parent device is unbound.
>=20
> Implement a platform driver remove callback that disables runtime PM,
> removes any registered subdomain link and releases the parent node
> reference, deletes the OF genpd provider, and removes the genpd. Keep
> devm_kzalloc_obj() for struct exynos_pm_domain and log an error if
> pm_genpd_remove() fails, matching the standard pmdomain teardown
> pattern. With the default enforcing fw_devlink, consumers are unbound
> first so pm_genpd_remove() succeeds (this does not hold under
> [...]

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




