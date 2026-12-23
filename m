Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798065949;
	b=tCPWCQE6jVxEOzXlDd6X3eu7NpDg7UczK/e5t49CH94ExS3OudkbfWs0pOmJ7netLRii
	 lOMbJJU+QvqNoL4gjmNCeBYBOnQ3lgtKFDuxT9T9dbFjdjG+BCbN6ucVnm9AnxzEiGduk
	 HSgXsBRQw0Jnss9AcHTkbLzXeSfQQB51yV6h8OLE37WG/rgVf/8cU79retjRZiUVF4kUv
	 aKessj6kfWnz9tey/xQZ6QQDzr/Eu2mlIcmHTod1/VDyyZUezlCysz1foNEW7s806aVQj
	 EpAo+jimaJWwUW3EPfmiPAHZV4mn9/Pl7YEcZFS1Lsz0nI8hb4U+z0Uu8Ws+GMmUR5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798065949;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=DC9dIusR7ALLiPPosuWiKQX+oo+ZGNWinOKCkv92aKU=;
	b=w2rm8n5Vod6U0Up8TSjUoh7PSeWkB/rQye8tmMdws6sMjGfZdtbYBIHPGSwNJ4Shspih
	 81/AmzqtYxphfSF6v1aA4s5vgx72a2SPEboprMUBqZxJFpntt99du3dy+ng+u906dF+Hx
	 MZ+ywCfvsBMbC4VTMviG2pAePvMkZIFhy51W7zAA6H9FdxirfsKtuUmIMsZCBzKyq8F0p
	 StPFk4qiL62ZXY2QOdkwdbxz1BrasWFJzk16De+++xv4PMyXf/OhR341y8eBXlO795Kz1
	 pt7x5E6bOAOK8RGUuYouA+e467qdI4bAZmM0U+x9NT9KM5VH37D2+bT1EjjAyKZXY+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKGQ7aTR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA569606A339;
	Wed, 23 Dec 2026 22:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hKGQ7aTR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74CD21F000D9;
	Wed, 23 Dec 2026 22:45:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798065949;
	bh=DC9dIusR7ALLiPPosuWiKQX+oo+ZGNWinOKCkv92aKU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=hKGQ7aTRtCdm+62NEDJ3S9aTkmA/dS1xkcfPhRhuJXH2CxZq3aEe8bF6CkDm/raA4
	 bkoDTlQe5B5d4GSyXoSw6xAQoZgj7UZazGp/Cc1mz17/KtOzbGDaY/i78HNbWjpGzZ
	 kKq8eS2hp7v5QTcXiZ5ZrnVF6/TvXZzmkpKF1ID1WqRBWpUFKasEnNtC2HNPcaAbe8
	 UG1pJgq7jC/Ac0PjP2U2fQc2lUoHtpdgvkSGoVu6IykY1iQ+W11m8+WNEp1RJ/VuXZ
	 esw6/dtCofl4fhpxItVPr9BVUh/v/iLOCTNn7Jra4HkSF0Dtgc2UOLRhtljv3r02cI
	 IbmXIlbHyPEFQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 52AE53C1C54F;
	Wed, 23 Dec 2026 22:45:46 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: linux-sound@vger.kernel.org, Quan Sun <m202672221@hust.edu.cn>
Cc: briannorris@chromium.org, linux-pm@vger.kernel.org, srini@kernel.org, 
 linux-arm-msm@vger.kernel.org, lgirdwood@gmail.com, perex@perex.cz, 
 tiwai@suse.com, cy_huang@richtek.com, rafael@kernel.org, ulfh@kernel.org, 
 dianders@chromium.org, M202572300@hust.edu.cn
In-Reply-To: <20261221033806.102-1-m202672221@hust.edu.cn>
References: <20261221033806.102-1-m202672221@hust.edu.cn>
Subject: Re: [PATCH v3 0/6] ASoC: codecs: Use cached regmaps in runtime PM
 callbacks
Message-Id: <179805202032.962067.3873757446755798239.b4-ty@b4>
Date: Wed, 23 Dec 2026 18:53:40 +0000
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2104; i=broonie@kernel.org;
 h=from:subject:message-id; bh=xt7OAxLpAunHJXvTDzHniPAttLEy1Jru4Kc33Gg0FbY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1/KVC0zWtp5/pSc9SO2bzQDriPa/UErZ83+i7jVv0L
 9UVtb7oKGVhEONikBVTZInL4n5ZX/J6Dd/BhW0wc1iZQIYwcHEKwET8khn+5wqrHOqzMpUrfcMx
 r0cxYKPAPvtY6eWPQq0/By+Zmbh0GcP/RPHiyUd7RV+Y3ub6aHSOwbHJLm/aN2WZagdhV4mcsHx
 WAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 21 Dec 2026 11:38:00 +0800, Quan Sun wrote:
> ASoC: codecs: Use cached regmaps in runtime PM callbacks
> 
> When a codec is unbound, devres detaches the regmap entry before it
> runs the cleanup action registered by devm_pm_runtime_enable(). That
> action can trigger runtime suspend. A call to dev_get_regmap() then
> returns NULL even though the regmap is still valid.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/6] ASoC: codecs: wsa884x: Avoid dev_get_regmap() in runtime PM callbacks
      https://git.kernel.org/broonie/sound/c/b1320d63d9d8
[2/6] ASoC: codecs: wsa883x: Avoid dev_get_regmap() in runtime PM callbacks
      https://git.kernel.org/broonie/sound/c/4928e35edf8b
[3/6] ASoC: codecs: wsa881x: Avoid dev_get_regmap() in runtime PM callbacks
      https://git.kernel.org/broonie/sound/c/58b40b0ea466
[4/6] ASoC: codecs: rt9123: Avoid dev_get_regmap() in runtime PM callbacks
      https://git.kernel.org/broonie/sound/c/538c1a6e6e20
[5/6] ASoC: codecs: rtq9124: Avoid dev_get_regmap() in runtime PM callbacks
      https://git.kernel.org/broonie/sound/c/f4bd92ef1e47
[6/6] ASoC: codecs: rtq9128: Avoid dev_get_regmap() in runtime PM callbacks
      https://git.kernel.org/broonie/sound/c/ad5a1cebfd2e

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

