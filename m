Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796332494;
	b=Zaw4GqH8Sr17VoQ1gZC/o3tMrJczOjZ0KtPY9KAz++SFalf76hyN5uKHPuKXD/bKvFGM
	 hPXjQXT59ZzbXwQjmAMUI2yipalTUTYxpcXU3MO/W9VzWylX1pUYV5mAUI3GdgqlI4WAp
	 K1V1jYZerOHdW+gsWPEgKsc8kOghqr06fV1Tc0ec3qlVG0mgKzmROoaFR5Mhwg1V0g8WI
	 8GnhwcjDIMl4g1VdlaPlMQp9y0hD3PCOQjDJKFMY2nAoZT6Eitn3lrAOFN3/tFdpqF9f9
	 W17zhE6K19qBU6LcrLwNWMikmDCdyIBQ9/Hs5/OKFDZPT6oWfzv1p9iE4cTtjxIaYwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796332494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CUcHeXv0JhN2XtqlDT4Fj7/Wuo3vXwBj3yS6hLastTw=;
	b=FM9GPCY26jycck1yxUgsevixU1ZKY0v7+rhGYYQ1D2ConNIuYdujfWaSU5GZ9rX0+Mly
	 mnHcUjOq/MGhshf4pnVlwXBivUFx4sENMtxVIfZtle1QxmoyPuwjKsnfHuRzG4em906MR
	 uLS0DpxPO9SkjqIf/D1vav697kWFB9adJ205dTzBP8A+p23l6BbN6muNc4cLp0VdgUXst
	 KuDI98S3o77NAKim5uXnPld9EvujebcQebJ5mgn0LkSV71s8mLbC4Ghx0U92DhcfuwW/T
	 N1nEL0OmZuZIS7CzCw2L2u/kRPPqHkUZBJXPj2b3DzS7CstXeQAIsvbaCYoMhxUlAxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrNzLYLE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEDC606A338;
	Thu,  3 Dec 2026 21:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DrNzLYLE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA9A41F000CE;
	Thu,  3 Dec 2026 21:14:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796332494;
	bh=CUcHeXv0JhN2XtqlDT4Fj7/Wuo3vXwBj3yS6hLastTw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DrNzLYLEzOavfFLpi6gKg0UQFlarUMsAoyaJxBGv5KUnQV1w/iX7K15NneZNk1ZN/
	 /2ZARMvcPru9h/tUK+cUyDxa19FE0mEp9rzDKuTKpiWTImMjoNES1KBggKxm5H5KJ7
	 7MJuwvsLJ4AmuWIFC4yNfDhsgD5yMGwk8omLOUI+KEXp5/DaOi2nvfyNSAdzwVaHyf
	 QOVrP7nV0AnbtqE6pUiPpOdNLFMXFN2IAxuunX6yWWmSdR2WaJ3Aw1hRxrTPxd1HQv
	 XwT8byLNYNq99FNsDaFDl8TwLaUSrVrjX35x+Na1EufmrhY2autM/HulqxEdf8YubJ
	 UWjdod1FHGpmg==
From: Sven Peter <sven@kernel.org>
To: Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Hector Martin <marcan@marcan.st>,
	Michael Reeves <michael.reeves077@gmail.com>
Cc: Sven Peter <sven@kernel.org>,
	asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yureka Lilian <yureka@cyberchaos.dev>
Subject: Re: [PATCH v2 0/5] arm64: dts: apple: Add CPU frequency scaling and OPPs for M3 family
Date: Thu,  3 Dec 2026 22:14:39 +0100
Message-ID: <179633245355.36817.7733574664578974230.b4-ty@b4>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261122-m3-cpufreq-opp-v2-0-3c19963f55ee@gmail.com>
References: <20261122-m3-cpufreq-opp-v2-0-3c19963f55ee@gmail.com>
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
Content-Transfer-Encoding: 8bit

On Sun, 22 Nov 2026 00:18:21 +0000, Michael Reeves wrote:
> This series adds CPU frequency scaling support, operating performance
> point tables, and asymmetric CPU capacity values for the following
> Apple M3 family SoCs:
> 
> - T8122 (M3)
> - T6030 (M3 Pro)
> - T6031 / T6034 (M3 Max)
> - T6032 (M3 Ultra)
> 
> [...]

Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks!

[1/5] dt-bindings: cpufreq: apple,cluster-cpufreq: Add M3 family compatibles
      https://github.com/AsahiLinux/linux/commit/41d8d6d44e03
[2/5] arm64: dts: apple: t8122: Add CPU frequency scaling and OPPs
      https://github.com/AsahiLinux/linux/commit/4e5d3e87f80c
[3/5] arm64: dts: apple: t6030: Add CPU frequency scaling and OPPs
      https://github.com/AsahiLinux/linux/commit/7c35a831d9c9
[4/5] arm64: dts: apple: t6031: Add CPU frequency scaling and OPPs
      https://github.com/AsahiLinux/linux/commit/b31e0c0c05e4
[5/5] arm64: dts: apple: t6032: Add CPU frequency scaling and OPPs
      https://github.com/AsahiLinux/linux/commit/62eaceef3d1c

Best regards,
-- 
Sven Peter <sven@kernel.org>

