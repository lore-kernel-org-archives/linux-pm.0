Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454467;
	b=Ej8CXDgjZHe0NW/A9yWi+SzRj5wbNHryvBRD/X1M7sAQ5RAzrqay+Wt9RxAt8oOXYEGc
	 H7Q3sBBopU5apHOZYuqXIUXFJs0tJ48b+qJurj7KQOClzic11n9LdpP7ndrxmXYRSPmHO
	 hv8p77l+uK6nSYRbs66m53851UQGhBi76QFAjsLxnBiuQ105NlERexld/RzJZZNOUbQW6
	 re53C66WMpHth2Fzgz4eK5zQLVyFJ0uHOUoJ+5bZrBEe7XX+dKd8F5HCPnMu6vFwKF+kV
	 0nSCYtwxdeCc+4XLavGciM4Z8vWwQplF9kCXxb0jwEtgr2F6jLrOBb43Ib8Tj1QO09w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454467;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=m2XxV5KTfwbmpxsez1nbCrmVIX8KCtsUacB6T+JOJFU=;
	b=U8RaSh8rc7Yip1w4uSTr+4vey3HgC7P3TC8hQ9bP42r+v673bde12FuSMphlm0eQeO5/
	 3j0fYqubZ0vkuzUIyHXBPgGvjwGT8yj0G7oCguD02Ro/hdWIKqWWvxoGrhxLgxCpfPxZG
	 ILm9ydLZ87Mea2Dhld9eCFYidAQtzmiLQUNx3LBjeMtD/oVnO/1iGbo9xQ4m4PYJGXM1z
	 XcoJQSvu8+MMCfeBK9VtujzIfuoai6VSkhoJOWdmD4ROAmAhEgUfeL1g77Uku2j17tST1
	 PEUqvyXMMTypL20/ou+QXczBj7U9w/K8eCoYuX0MiciL+rT6ucYa6PJBnLVjeBbdHcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9Z640XW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948D7606A686;
	Mon, 28 Dec 2026 10:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G9Z640XW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B3081F000DA;
	Mon, 28 Dec 2026 10:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454467;
	bh=m2XxV5KTfwbmpxsez1nbCrmVIX8KCtsUacB6T+JOJFU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G9Z640XWJ83DQBBVGlUQmURBTJYwLk7El39Wa7u3b/vzMHYeJ2BLQnP5t+PwfEQGj
	 wSyBhHQqXz7yvmjVTLasqhs3hcsmrwVknDkNxVs1LZcIO8jSnpMhdbyEZMc6EfyYPc
	 JJ/Y0eQm8SFT5hSiL/mnkHlgVV8N2l3MNpA0bdMxkEGTcFNiJq1BWpUrRmrYuomQUr
	 eZdvoY0LTVfVjFGTgRyx6VloEwOnBoj6zcTXkyTuMPJJntKLvlzYNG/reNLUn9E6Xo
	 nkk4NZ738NpMwXBb6xj0j5m2T1SdVHf8PK/SrTSVaWz7aLZX8u+TKOYXOot0UHrPVy
	 jwDToglArxV6A==
Date: Mon, 28 Dec 2026 11:41:03 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: =?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
	Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org, 
	Peter Griffin <peter.griffin@linaro.org>, devicetree@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Alexey Klimov <alexey.klimov@linaro.org>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, linux-samsung-soc@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>
Subject: Re: [PATCH v9 7/9] pmdomain: samsung: implement SMC to save /
 restore TZ config
Message-ID: <20261228-armored-moth-of-art-e5daff@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
 <20261226-gs101-pd-v9-7-82aed26e3e52@linaro.org>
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
In-Reply-To: <20261226-gs101-pd-v9-7-82aed26e3e52@linaro.org>


On Sat, 26 Dec 2026 08:29:00 +0000, Andr=C3=A9 Draszik wrote:
> Newer Exynos platforms have a Distributed TrustZone Protection Control
> (DTZPC) linked to each power domain. It controls access permissions to
> various registers from secure and non-secure world. An SMC call is
> required to instruct the firmware that the power domain is about to be
> turned off and again once it has been turned on, so the firmware can
> save and restore the DTZPC configuration. Without this, register access
> after a power cycle causes an SError because the PoR configuration does
> not allow non-secure access.
>=20
> Neither the requirement for the SMC call nor its arguments are specific
> to GS101 (Exynos850 uses the same interface [1]), so prefix the new
> macros with EXYNOS_.
>=20
> On GS101, this SMC call is not implemented for all power domains (for
> example HSI2 / UFS). Parse and validate the DTZPC resource during probe,
> then probe the save SMC when the domain is already powered on and mark
> the domain always-on if the firmware reports the SMC or domain as
> unsupported (-ENOENT or SMCCC_RET_NOT_SUPPORTED).
>=20
> Split exynos_pd_power_on() and exynos_pd_power_off() around
> [...]

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




