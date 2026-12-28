Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454450;
	b=nPaFWSVSSd0BuV3dnMO2PPKFxM9iQD2tndAZ7wSoAOLcLM2/YNfHso9fKCZl4V8pVSfB
	 IIlbmKQtIW9zczQAcaeTEQ2wWwkEDo4Oo/MDI/3egTULovWmKRmIENMdW8AdImNBE7Jmz
	 4KjTUltsnRxZDvx7+lVDyoOhTOrCxQHWr/48y9yjt0O1uBtzy0/Q0Ien15jeZyi0i2Ssk
	 GXOXSRi/2Mk9mk+0FP7x2YDVVIV48gB8eG8TfV1BqcYU9FGY7Yqw8g2YtN3t6CKRBqsnG
	 QUjM66+/nELu1lNx9KIo26AA83UES1fhLprGlbhOSYK+OaSASFOzaYGNUayXYLGJJwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454450;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=bw22fJcFo476yigkSSfPWWTnlFlN1OrJ7h0G2Y3u19k=;
	b=5L1V3h+CEtxTqoQv/lLNzdQdoxShm1yoEDQJbe6pM7ZoUNeEz7y5FGcWz3emp8rG06y1
	 NXcJx/Q7vXTT84c0AHO7CB5lRJIAsGo6cx10UJWAAxgXNbVIiVogtTzxXL85eSBJUk8G1
	 rjaVm2rYQqTP4hFyeh0sRPsmCjh1AAlTjEyl9reYbU2mQ5JGqRUAr5mdoDLpaY9kTa9Jk
	 Okn8eJO3ZR6hj0pQoZRjqAcVf2K+ilBs2X06D35zdUbpdxCd5FeIBdui8QLzsh6HsaIq0
	 DSx0KQcUj7I2GEbjVFVbmNtH2kZpiurfxo+OGE10nuxp1HbbgO633+/xZV+gIL06mZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BR02Wyiy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9120E606A31F;
	Mon, 28 Dec 2026 10:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BR02Wyiy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 399DC1F000D9;
	Mon, 28 Dec 2026 10:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454450;
	bh=bw22fJcFo476yigkSSfPWWTnlFlN1OrJ7h0G2Y3u19k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BR02Wyiy/vrWSJDcJ8fdJPaxZZo0n8/1+4eZ183Zdhodb0qFDI/g9nckqOCBmCyQG
	 M+ztMf1Yyi6AKSnINfhEAMgHkCKWAay4OXhFxDHUn77G+O2qI6lGKjelGzAnVKhDaA
	 kIDy/Siw3Rw4RTbZQhwkMs1R4bBU3uDMnBEPR0USOFoA/UskWT7Y6XmLOf8VFZvpTb
	 1t7xOzyu0ArFu7l5pBG1sWOw6EAJMwYkkXRk3+joRVFy+JKCfTAcJk5XTKnWWFo7XZ
	 47gxfr8kIdr5wHOuOEVMto1IeHq5SK1LnrNw7JCZ2enW62C77NdTIoNjWb2KF+PR9e
	 3JvbWuTOXyW6g==
Date: Mon, 28 Dec 2026 11:40:45 +0100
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
Subject: Re: [PATCH v9 8/9] pmdomain: samsung: implement domain-supply
 regulator
Message-ID: <20261228-burrowing-origami-rhino-aebb6e@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-8-82aed26e3e52@linaro.org>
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
In-Reply-To: <20261226-gs101-pd-v9-8-82aed26e3e52@linaro.org>

On Sat, Dec 26, 2026 at 08:29:01AM +0000, Andr=C3=A9 Draszik wrote:
> Some power domains on Exynos are fed by a regulator rail and need
> regulator control during power domain transitions. On Google GS101,
> HSI0 (USB) is one example of such a power domain.
>=20
> Fetch the optional domain-supply regulator during probe and enable it
> before powering on, and disable it after powering off (including when
> exynos_pd_power_off() finds the hardware already off). If a domain is
> already powered on at probe time, enable the supply after parsing the
> DT access-controller resource and before issuing the probe SMC, so the
> regulator reference count stays balanced across
> regulator_late_cleanup() and the first power-off while DT validation
> errors cannot toggle the rail.
>=20
> Track whether the supply is currently enabled by this driver so that:
> - if restoring a domain off fails during exynos_pd_power_on() rollback,
>   the supply is left enabled with a warning rather than cutting power
>   to a domain that may still be on, without double-enabling on retry,

Driver should not handle the supply differently than standard usage. It
seems you add now own counting just to work around the issue your code
introduced in the first place - you handle callbacks non-atomically,
thus now need to implement own reference counting.


> - on driver removal after pm_genpd_remove() succeeds, a non-always-on
>   domain with an active supply vote is powered off via
>   exynos_pd_power_off() so the supply is released cleanly before
>   devm_regulator_release() calls regulator_put() without cutting the
>   rail under a live block (always-on domains or failed power-offs keep
>   the rail enabled).

Best regards,
Krzysztof

