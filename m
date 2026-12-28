Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442665;
	b=RlVV5ID0qK0O3jVIHf2hlr7CZh934CIPBG/XYs7Hx04rUSlaCfNCvnk/w5kyaP9oQq6X
	 5ShNhGTY0l+SGSIdk8x7XnoUCbHYEOiIepSf60BTrW6TXtPApMG089FP/9plcEZ3zpPWp
	 0WlRSTYtk/chj6MuKZn5yPEHfyXcPPdLsVLAjkGkcDbADa0mJkaMCJptvr42rZg/+iYiq
	 yZFxM/xbiSIa0GI+hIafh0CY3dmrBqhaLPVRaLqXCtRHfpNzU1yvludy5q3b0yGwE7D5O
	 hegl+Oh5Sh3ONAtFhMuSL3pHO+b5SbYICfXKBqS8BRwqvHUDzYv02Yk0+hrniRtePjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442665;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6iBDPclqCmoHIv0uvuvxEZEScGFdKeJBXFO6B47bixE=;
	b=zES/7RGI6O1WGhEhNpxbGGO4hzO8Bbjv4/yUtTnEaghEvtUYvm1B5IaVktTHZ4b88XEW
	 kIsBgMURUXDolOrfzwynyaNboqXG9WIQmInpbExsS+ZToRAc7h5sYnGEA0Q2rQiyI7rP1
	 eRCU0K7/dvkiDnFrSr4VZGEB9u5v5Ng6r+FMCRysIOgMGc0LQn+Y6ZyF9I20j6tu1AKKM
	 LrGAW6TWOKJBFk2pL6i6ezpWH4k9JnZ7Iv+kWWzPbzUX28GZyyalrdFrcq17MUo2jILvg
	 Xit8RQrYg9+kBi0ZLJQeL+4T1k2r4lL80qn1963J4eoOJOxzteQU9Umv9vHbJ4MA4nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GtNulmcu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F247606A695;
	Mon, 28 Dec 2026 07:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GtNulmcu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFF941F000DB;
	Mon, 28 Dec 2026 07:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442665;
	bh=6iBDPclqCmoHIv0uvuvxEZEScGFdKeJBXFO6B47bixE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GtNulmcuKOO1jL0gMqgA6Fz+Ib9sLOVh7DuLC4v2smgeBj2PV49Ga6Z2ys7vi2unc
	 TWWfV4O9KrtDCBeT++SNX+fqrjssV1aaOrachLQne/E3tJrHPrA0RkyigSTwg5QzN3
	 02fxjO1ejUR67nhRX92d9ynuEfSxpfswmz2p8QGLwwj59A4NZA8Pge3xVI2b1vApf1
	 MHJxNsInB2WkwphoNkA32zG8awrz1VxMKxW6TFueQOsqH0k25WrC0N3sb/YT2S0rff
	 1OqE9RjDkJpmYfgbG9hedcuL9goSGq93BsQsrH5FZaLjHziG5fGHCkDYNLkCixxSXt
	 LNeAcCXi3qKqQ==
Date: Mon, 28 Dec 2026 08:24:20 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Peterson <emcp@enser.io>
Cc: Conor Dooley <conor+dt@kernel.org>, 
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, Rob Herring <robh@kernel.org>, Hans de Goede <hansg@kernel.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, Purism Kernel Team <kernel@puri.sm>, 
	linux-pm@vger.kernel.org, Sebastian Reichel <sre@kernel.org>, 
	=?utf-8?B?QW5kcsOp?= Draszik <andre.draszik@linaro.org>, Marek Szyprowski <m.szyprowski@samsung.com>
Subject: Re: [PATCH v2 4/6] dt-bindings: power: supply: max17042: Add a
 temperature io-channel
Message-ID: <20261228-arboreal-pistachio-crow-5f3a00@quoll>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
 <20261224-b4-max17042-v2-4-56e1d576995b@enser.io>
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
In-Reply-To: <20261224-b4-max17042-v2-4-56e1d576995b@enser.io>


On Thu, 24 Dec 2026 03:28:52 +0000, Erik Peterson wrote:
> Some boards wire the battery thermistor to an ADC elsewhere, not to the
> gauge, and set the gauge's CONFIG.TEX bit so that it does not measure
> temperature itself. The Samsung Galaxy Tab S7+ is one: the thermistor is
> on AMUX_THM1 of the PM8150L PMIC, and the MAX77705 gauge's Temp register
> holds only what the vendor firmware wrote to it.
> 
> Allow such a board to name the ADC channel, so the driver can report the
> battery temperature from it. The driver looks the channel up by name,
> so io-channel-names is required with io-channels.
> 
> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
>  .../devicetree/bindings/power/supply/maxim,max17042.yaml     | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




