Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454163;
	b=RRpSIMNWEZWsOXMK9oxvqWU4l2YXGv2qIoXZ0i9o/ZeT4L45nShEvaANow9X9V48ZPWj
	 Vf870fimUuCLjF4aqUO50EaZXMEuMgQb6O5gb2z8anW+Lb7dtAfpq786zMVnIQjdvC+wR
	 +EWgr8yCY+JoD7CLKGvdZjQ/naFw9+VUMkUTLcijixypyzpCHd70ovDnZGn97XhR+Xo/U
	 X2/fFtcqzV4rZp/nno+s/l+oeEWclsgFq5TjKVSDJkT5PHv2KuSfPkuUkPdEvvIncOyMg
	 oZpn5RQipXBFbah8e0uQMsGfCmP6e4e+JL199/iIaDmouoXIkJscdfrk6Ie03ZKo+tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454163;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=7veupnFPqyhs9wJmYWO+cMiPbWrEGiWcjZgXa8j75kI=;
	b=UANkW/JSHS/CEoHPDELr+/3KRoc6UU5GWzF6yDqpLBJyX104qNqpzQ20ltXl4YD1k766
	 jVPZoxAs1UicCeTvt7JFpojyw+t+R7Mqv5iwIQqC9nt8RDn6DB8o/DozA7EMSetdNwLlt
	 qxdaYkLfffcp2+1Xwxm/TRoqiJpPY4Y0n7X9ZBFkwVj6cBAly+DIzlCR+lkyQbJnW/jq7
	 s24oB9Uwqna5dCG4K5/Y53b4zifKzAqxk5aQD4gGLIZqmLZs/WreUQ0hifKw7R8atp5A0
	 v3JWXFpBNK599x1UIzIctMoGn+chfD6Ak/qlIEWwVEw+lp8tHKBRC3x28xRfIharlmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQOPvC5x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA6A606A31F;
	Mon, 28 Dec 2026 10:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQOPvC5x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8CB81F000D9;
	Mon, 28 Dec 2026 10:36:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454162;
	bh=7veupnFPqyhs9wJmYWO+cMiPbWrEGiWcjZgXa8j75kI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oQOPvC5x+5DNEmWrPUUcRlBsunrXa8R3excFGHUsNmQh+YCB0lcU+RXg82L1OHQre
	 VK+T7zjrTn1d5inWaE9zhre3QLfr7PYYxKW85h4V09IFjBSTlZEJfEQ8GFJGwuxJuL
	 rSdlJcq8NvAmjnD7fq7DLD3iLWi/2SCS4JbtAwG6tTpSxuMOR7q6e36zdz6Qs04+5w
	 2CXXIsVTX1Pdj4xfM9eo8fEvKj0USNEWFA3swKknCGnwQFAPlyAQmItQn9yU4Lw+eV
	 ludC55IuP/NCnozn5ngzc/pwZJl0gAajQjMTHzRLt9Zptuj7cHWFHMdG2mVu5uEj5v
	 F3OnpO1yq31eQ==
Date: Mon, 28 Dec 2026 11:35:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Peter Griffin <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Alexey Klimov <alexey.klimov@linaro.org>, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v9 5/9] pmdomain: samsung: use dev_err() instead of
 pr_err()
Message-ID: <20261228-radical-important-badger-830dc6@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-5-82aed26e3e52@linaro.org>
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
In-Reply-To: <20261226-gs101-pd-v9-5-82aed26e3e52@linaro.org>

On Sat, Dec 26, 2026 at 08:28:58AM +0000, Andr=C3=A9 Draszik wrote:
> dev_err() gives us more consistent error messages, which include the
> device. Switch to using dev_err().
>=20
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
> Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
> Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/pmdomain/samsung/exynos-pm-domains.c | 12 ++++++++----
>  1 file changed, 8 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdom=
ain/samsung/exynos-pm-domains.c
> index 3005364fc8f5..7c0237aae31c 100644
> --- a/drivers/pmdomain/samsung/exynos-pm-domains.c
> +++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
> @@ -32,6 +32,7 @@ struct exynos_pm_domain_config {
>   */
>  struct exynos_pm_domain {
>  	struct regmap *regmap;
> +	struct device *dev;
>  	struct generic_pm_domain pd;
>  	struct of_phandle_args parent;
>  	u32 local_pwr_cfg;
> @@ -50,8 +51,9 @@ static int exynos_pd_power(struct generic_pm_domain *do=
main, bool power_on)
>  	pwr =3D power_on ? pd->local_pwr_cfg : 0;
>  	err =3D regmap_write(pd->regmap, pd->configuration_reg, pwr);
>  	if (err) {
> -		pr_err("Regmap write for power domain %s %sable failed: %d\n",
> -		       domain->name, power_on ? "en" : "dis", err);
> +		dev_err(pd->dev,
> +			"Regmap write for power domain %s %sable failed: %d\n",
> +			domain->name, power_on ? "en" : "dis", err);

Your patch #2 seems to change it, so that should be squashed there. I
wonder why I did not suggest it earlier, maybe the patchset had
different layout?

Best regards,
Krzysztof

