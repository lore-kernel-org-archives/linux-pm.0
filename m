Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454200;
	b=itK43cSqkxutTBPXk2CNnAFOGbvemyo7hYFH51NnOUVXq2J0b4Mu1qHmF3A78akqapIN
	 7UPzg237jeQZ9Hho2vBHa6rTDhwl4mpbesYpL1wo9ykxR8d7t6uYceP+pCcpW7vZ1+YYI
	 Wm5TbOJi352hYeeQQCK9EvMoxbrRbZXyenuvasfMHuFFkTXHtb+/4u97d7g8wSBpz6wbg
	 fxxBBdGTaS2UOeAHLN7mPDPjliaam1oQlnRAv4S8DErzhZhjBO4N+JjXmFAmM4OlAHu6Y
	 YemdB/hmqOxMokBgSmt202K3L7J/Jha0+dTX1SmRpxIkf57S0zjm4qpza/tWOaH6IQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454200;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=6lm5US9k4jDqI9BCh6l1fvYQdcLFDRRxZGgYBCZwSmA=;
	b=w5C39pH8/A6mm67wQgetzQG6JhZqVS98wWUP+9BpXs4o3zOdMGE330JpzDSCHakIekrt
	 qkrHXM/OP7hX+VQVPl7L4yInGHw9x74VxWToncE6FsIgiW5ErmUxtLNilXDnOfWFZcmjI
	 L0dicksXaqQWr0PNXBC63IP0+7T8Fx3cW2mGrDh/AW/u5Kwbv2MUThZUSDPohMxOuiKSf
	 mYlqztdFkx/En47a1aHYMOYkXqnMLrWDy5UePcbEojTVyGm24EMCBY1u6IDoAYYNYTM/9
	 jddatdsIkiQq3MxoTBDyn5hnmAeKAgaXAtWc9ixCOojN0cSQPtlLrJe8vIbMeLQh1EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XS/mncg0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D39B606A682;
	Mon, 28 Dec 2026 10:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XS/mncg0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED2031F000DD;
	Mon, 28 Dec 2026 10:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454200;
	bh=6lm5US9k4jDqI9BCh6l1fvYQdcLFDRRxZGgYBCZwSmA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XS/mncg0plOa1Gm5W8TotlONAayGjdYHTI1ZHbOg5dt6jpJKOIAJangkT9I1ubj3Z
	 uPSl1Giq6f88539CRKe2S9s6SYbnMF4NoqeG6PLPBJDqhv36BUjUX//jB4z5NykSy0
	 E4nqG/+EynrcV5TG2vF6rHh5JlQsGg3swteQuVtqWO6Gu4JrxkXd+yg2eOXPyVI1Vi
	 5txFfKPCL3xU0x7u5/1igLsDf0YOY1YhXZ4uhEOb6DxFZdTTZRcQRzxj1e1Ologt8r
	 hWTPhtUvj1uukTrr6puHwm57NDDC/QYyngnpVgl66v0pZENWYGUtjY3AXlfAj+y+20
	 AEHhk0EbeEyXQ==
Date: Mon, 28 Dec 2026 11:36:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	linux-kernel@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
	Alexey Klimov <alexey.klimov@linaro.org>, devicetree@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, 
	Alim Akhtar <alim.akhtar@samsung.com>, linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Tudor Ambarus <tudor.ambarus@linaro.org>
Subject: Re: [PATCH v9 3/9] pmdomain: samsung: don't hard-code offset for
 registers to 0 and 4
Message-ID: <20261228-encouraging-robust-urchin-dab8fb@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-3-82aed26e3e52@linaro.org>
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
In-Reply-To: <20261226-gs101-pd-v9-3-82aed26e3e52@linaro.org>


On Sat, 26 Dec 2026 08:28:56 +0000, Andr=C3=A9 Draszik wrote:
> On platforms such as Google GS101, direct MMIO register access to the
> PMU registers does not necessarily work (writes require Arm SMCCC calls)
> and access must happen via a regmap created by the PMU driver instead.
>=20
> When such a regmap is used, it covers the complete PMU memory region
> rather than an individual power domain, so the configuration and status
> register offsets must include the power domain's base offset instead of
> hard-coding 0 and 4.
>=20
> Store the configuration and status register offsets in struct
> exynos_pm_domain.
>=20
> Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
> Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  drivers/pmdomain/samsung/exynos-pm-domains.c | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
>=20

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




