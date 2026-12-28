Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454200;
	b=nS8eQzAkbf/erQTpebh5aylICK44oaRlQA521ZYllse0tfQ1vOs5eKqFc62XH74+iOiZ
	 azer0E8x13brBeHYMoEY7xy1F0/cEx21Y7U70oA4kRzNEvxCE9H3NO4Wx8Q3XcUldXf2o
	 DoGS5w8ZZPK/mybriUr+vEQHqvXz0PPGVAK64scucmgrgJb30TNmr83zCiTATuBubatO/
	 IjylJR0M8vMnt7AwOoZXPiXz1WQ55V1mnplvJ3/KOqdRkNAhHQkfGyyaRAaEa91Yb9hYc
	 pBbWVLf5ErruAdtuqX9WzSBtZSpxfNvnimzpoxsSVJqQzi8ic/dpAYLWtTZ76cNYbfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454200;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ULQBO28IArLBfL3VEBX1c8DUTOLK3A58xz7Zms32WOk=;
	b=qmpNbFp+kUUqvP3jbN53azXVblnocOyvHEwT8Hq0SrgBDCJnPgbQgHGKCI86jZ8Zd/um
	 xQAI/1GAzz2yDPJN7px4S2iVTfoHHf0+yo9A6Y7izF/ZpSvlIlLTO9TmJzTJ2CaIOwK3Y
	 kCH52D2UcwxIYAoB3X7BAwgIfy1j2cD3S/z2A/UtxpuFXiXs8brfA9R+tEcdGYz4NNt0c
	 3n5LxcHofdmnBSntJO3i3KhjDxX8DTwr4lRevNFmzGWJlN81O0Iu7GLFB423azkK4SYqX
	 9A+0NVND2DyaamNyTUh/aGEtVgVQentAqOcroe15T1CtVkNiS7nPdHg7Q+w8Nku07pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lynu/bHL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2171C606A684;
	Mon, 28 Dec 2026 10:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lynu/bHL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86D451F000DA;
	Mon, 28 Dec 2026 10:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454199;
	bh=ULQBO28IArLBfL3VEBX1c8DUTOLK3A58xz7Zms32WOk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lynu/bHL89hGtpGp3Jl5r8Dr4q0158PpFo5uSlHdM8Tp4wVh4dDsFbDRG2VxymSky
	 4u9CaJXaFxzaNk5e30ql9HNCiabEOvO4sUYOmw5HyWV6QHkG9aIFbqaQ1+UjG3R+HJ
	 kaAspB6Ckri8WNhITi+Sfm2muSBQWrrHn6+ufiTMf2jY57njdABZQf3Xv6SsZc4FMw
	 NRrxAbZ+oaR5avR9OErm123vCs+92Klh+1UT4DViV0F5yv2mtTLzAuxTlemci0wjvJ
	 sfOEpTC0CBLpf0dFbSoSDTNlGWZrd3SDkBqC34ZpitvH1RQgz9vNnuHsBPgmeBKvrF
	 WZXAZerTsF9wA==
Date: Mon, 28 Dec 2026 11:36:35 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Rob Herring <robh@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-samsung-soc@vger.kernel.org, Liam Girdwood <lgirdwood@gmail.com>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-kernel@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
	Alexey Klimov <alexey.klimov@linaro.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, Alim Akhtar <alim.akhtar@samsung.com>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>
Subject: Re: [PATCH v9 1/9] dt-bindings: power: samsung: add google,gs101-pd
Message-ID: <20261228-vagabond-masked-slug-c4e255@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-1-82aed26e3e52@linaro.org>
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
In-Reply-To: <20261226-gs101-pd-v9-1-82aed26e3e52@linaro.org>


On Sat, 26 Dec 2026 08:28:54 +0000, Andr=C3=A9 Draszik wrote:
> Add support for the Google GS101 version of the Exynos power domains. A
> new compatible is needed because register fields have changed and
> because power domain operations involve interfacing with the TrustZone
> protection control on newer Exynos SoCs.
>=20
> Power domains can also have a power supply linked to them, so add
> optional support for that as well. It is believed that all (existing)
> platforms could benefit from this, so it is not limited to
> google,gs101-pd.
>=20
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
> ---
>  .../devicetree/bindings/power/pd-samsung.yaml      | 37 ++++++++++++++++=
++++--
>  1 file changed, 34 insertions(+), 3 deletions(-)
>=20

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




