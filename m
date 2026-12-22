Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933671;
	b=Dd4kH07szaxlGJen5yDg6mY9XPTAQm30Ok03EZdbvH2GbS/sb0NzOvgjH0PusuJSMXCE
	 ULfn3mjiOqCufnoaehKDNbMpWVd7aLaq2X8TP5+wTUnoaJ6D+A+gO2yd6QXTH9GHMgjCY
	 fYu7h7qCDX5HGXmIHDzm3ihSQv0nmiFcxnWJuD/GFb16zjILBa05TnbcnmEpkjIOh8Yxu
	 D1B9NvjPzD9cfwADvWkYPPpTXhVq2uNrccp2/8jISkYcbaLs9xx4+fESGKtNnpbsyFHGS
	 Rqv26xiwdB0Qc10avL8N3LoBIAUNGyrAn8fhrq4/ffNy6re3vjd1lFd0DYJ4pq0Ha5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933671;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Flh0Wiur00m3OZ7n94sr2ZZmxuMg+KjB/ikav9AxTE0=;
	b=CBOxHsMt7nJx0IQ42i64Y+boYMceycaqB0DeBCkcZTyLxv1zRbIER2Arup02Btr9gsM5
	 7Sim9PWF7MBtJGPiETDFn8bfJuOehCpQgYWmHjIw4JM+VL1OdMh3AXBYBlqe4Af55Ga9z
	 aK9hj6G7CPKY1HtrNhJWL0Lp/rgMbGo73yxF+iTBxIHrEBdN64+107xp0u/1vdKbZtVi1
	 0c3J47h/A6tkCcFVUFG5oCIL4fL4EKer04ZwBtW7xt+R50VHZxLEGcMK65a/pG48svLOz
	 rvsc67q8LSlxPlg8Brt71y16NUrqhGTpPggZGK1E7zvWf+sTydQp8DJ+LqU9FigFOOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G8+/MLh5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E79606A333;
	Tue, 22 Dec 2026 10:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G8+/MLh5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84EEC1F000D9;
	Tue, 22 Dec 2026 10:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933671;
	bh=Flh0Wiur00m3OZ7n94sr2ZZmxuMg+KjB/ikav9AxTE0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G8+/MLh5DZXri/oqXcu4h7877jpzxH/LQVoH1VFmhtMCKZkdnhR/KLcywtnFf9k3V
	 DyI2ZtKboc5F4RkVbjXmkVODw5bpo+5CEXrv061aNljIs4nHyDe6caMqmKfdCiPNJQ
	 MupkPOPKofxSjMwNBaONXJr18SN6DFmKgOBBpd9o1rwpXTgNWvqjYTE1bJYc12o65i
	 c4Cwkky7rqhjscvQYQcZ+wqvi8v2cHI2VL695tgVa3Ub0IqZBLLy4iUJZLaVUGiHVJ
	 dP/9wXXxL5gB7AqohoxuuUKCPmmus2HtJ++upcgTwIz0Eyov13aQBHLJLSb8VFGnTL
	 Z2OPENQu8e3aA==
Date: Tue, 22 Dec 2026 11:01:08 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ben Grisdale <bengris32@protonmail.ch>
Cc: Rob Herring <robh@kernel.org>, Matthias Brugger <mbrugger@suse.com>, 
	linux-pm@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Ulf Hansson <ulfh@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev
Subject: Re: [PATCH 1/5] dt-bindings: power: Add MediaTek MT6797 power domain
 controller
Message-ID: <20261222-caracal-of-satisfying-fortitude-ff09f3@quoll>
References: <20261213-mt6797-power-domains-v1-0-2bb5854f6ed2@protonmail.ch>
 <20261213-mt6797-power-domains-v1-1-2bb5854f6ed2@protonmail.ch>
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
In-Reply-To: <20261213-mt6797-power-domains-v1-1-2bb5854f6ed2@protonmail.ch>


On Sun, 13 Dec 2026 15:26:09 +0000, Ben Grisdale wrote:
> Add a compatible for the power domain controller of the MediaTek MT6797
> SoC.
> 
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
>  Documentation/devicetree/bindings/power/mediatek,power-controller.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




