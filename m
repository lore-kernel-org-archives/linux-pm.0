Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938693;
	b=z8YxZqBp9x6X8moR+NkC4QWU5+MgIwN8NTWYcia0hAuXyU3Nku2CwLB9tkI/WypltUdP
	 m53x4c8/uMICYCBYoFQTA61JsCuOaqnEDcBNftErSnoPNgWYMbItnqNkBf8pBOlo4B0+N
	 GUOIROTDGliakGeVjsm/o9hTYNn7vKZP3VX4pZwMefc0XWdETzhg5qDuaX7CBQm/jRlvc
	 fDGpGtmFhrPoV/HlIEYaZZsIyvttqB/vab+5Oavdu3+mvvLuiheL3uljnyd/Cv5jg3eQt
	 a1cRZbko+S4QD5QOudxypUX4jLKbiqMWg3cPXZuriolZvSHKtSc7XNcZkqXd2LZb2ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938693;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MJ3qHsEGjbxa2coOGQhE3IScfEgcMN+MYPXkILAmhfA=;
	b=XZ4tWa4A2KKHp0NgsOGbNAUOrhqPmmw8GpQbg6knqLFZ174lGLjBmRY1dx1qyOJ6eNW8
	 Dp45jivFSCID2svi/qq9+iTUdvlNHU6dsoETBtJU7vRCXplQBcNWpY7T4mr6ptcSZRP8Y
	 LqJKNL3sL3g2KrYdDQ1seekEHMExVmDKJxVzhuOTWC9nFCKT5zet7ra1KbgU7TcU4n+lF
	 BhmiuRhYyE5RRyoo7ON3BJKw2ScBGnK/yzCxtNeE7Eni+GZSNVXqJ/jl3CvKa/5DjFWuq
	 8HzTgJrb2wUIUzngpmkhFXny/fZGDmnE483VT3cUJIEw+7lv5h8+46Vl6e4N3djBdpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYPzeQm8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6B6606A336;
	Tue, 22 Dec 2026 11:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYPzeQm8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8BE81F000DA;
	Tue, 22 Dec 2026 11:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938693;
	bh=MJ3qHsEGjbxa2coOGQhE3IScfEgcMN+MYPXkILAmhfA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VYPzeQm8JVVYjgnpEXpywSQlWHkKl+WOkVaqRygBJACo1ZO/llxnHs8sEKd1smjpx
	 S1Mv4lD7PJ2EDF45MXT1YBW2c0di8Unup5R6fnTgPGPcKDuRwP7ecWmBA2bpYaQdW1
	 eFcB2iTK3NcKu0tETmaNmCkkXD+Dd4hw3t2+1r0lZCYP1lP7M903aTXzeu2WwhG67I
	 pNXYai6rmy9GrcW0EcYxtT/hSQy29MF5fbi/TFNx+93ZOFzTke7jYkKE5WgIInmrKr
	 2W2vdgiISqpMujryb5C4qHlBzYFgFN4FCIxZyfmay3belUD55CoqBSXUnelf+eDKFw
	 cMEn042OXjxag==
Date: Tue, 22 Dec 2026 12:24:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jianxin Pan <jianxin.pan@amlogic.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	Xianwei Zhao <xianwei.zhao@amlogic.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: power: amlogic,meson-sec-pwrc: Add
 SC2
Message-ID: <20261222-imported-slug-of-refinement-acd718@quoll>
References: <20261222-sc2-pmdomain-v2-0-9fd7065c6aec@gmail.com>
 <20261222-sc2-pmdomain-v2-1-9fd7065c6aec@gmail.com>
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
In-Reply-To: <20261222-sc2-pmdomain-v2-1-9fd7065c6aec@gmail.com>

On Tue, Dec 22, 2026 at 09:08:10AM +0000, Mayank Raut wrote:
> Add the compatible and the power domain indices for the secure power
> controller of the Amlogic SC2 (S905X4) SoC. The indices are the domain
> numbers used by the SC2 firmware.
> 
> Adapt the IDs from the dual-licensed sc2-pd.h in Amlogic's Linux 5.4
> tree, retaining the copyright and using the GPL-2.0-only and MIT
> alternatives.
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
>  .../bindings/power/amlogic,meson-sec-pwrc.yaml      |  1 +
>  include/dt-bindings/power/amlogic,sc2-pwrc.h        | 21 +++++++++++++++++++++
>  2 files changed, 22 insertions(+)
> 

You need to stop this threading mess. Review from v1 applies.

Best regards,
Krzysztof

