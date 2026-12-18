Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582297;
	b=KI3XP3QFxnkWNZwhxm5/xlkoz1ETzL1qfNZTF9wMx2M8lWsGdFw1uMAidIpy1A1eBfPm
	 h9I8q2sdd6Jsj77d2/0cQCsk4Yrpc22zL+e1XgN48h5LoeFuUkh/ty8xqcPifSSiePThL
	 D6RgVreEWQ7sqryBSP7RqLxNgA5B3TbR4n/iPLkEQN1/IGg3fQc315PeW6UFyyMLZDhLA
	 oGBpxeSP6M01IAW7sKtLuIkn21+zkszb627PEdjfIHPJfaXUYVEN2yaHesQWZtFmJYMUN
	 QNUMwLuuuai5JC2n5aI3YALH58EqLlD3J2sTxJyg1QkssfobQ2ru767GUDB/AqlGBdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582297;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ofsMr33oJ/4QxHd7bByYV0XAG6SbbjPFX/lNXEX/c5Q=;
	b=ltZ9LNw2n3/BVbJKb11mYilpZ52ZJEbvL5gHTkQ7QG0ar5vyxvc833FGNFhGkqQG45UX
	 KO1Z7K1SDk5G+6h84XvxhtjdEvc5GzBjAE+rJmXRGgziFbjKW32+BIfwDjEmo+8lbiUo6
	 cV6/KOoKFcPWMOiiKu+NP+jLiNCF0psrxnSrMuMGcjQXpER+s6oKjarsk/Vui7XwMBMYx
	 5pl+YJexy7ORYRyvpDmLDXVjW2HXo5kkRLtaCUd8wdtoXGG7PEL8UTVhB3hXzfMqGl2nV
	 AkYe9xe95lP4gyxffZxJ2UkV/1WL8tYfymHfPvcX24L/n0GGMJ1WU6jE4CyqCM8dmyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8W20tRn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CBCA606A32E;
	Fri, 18 Dec 2026 08:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8W20tRn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 087241F000D9;
	Fri, 18 Dec 2026 08:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582297;
	bh=ofsMr33oJ/4QxHd7bByYV0XAG6SbbjPFX/lNXEX/c5Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n8W20tRnWO9274gDTkzkPtUp8Tfw6BzcTvndUYtyx0cUfKfSXvi5dg1dZM6iGls2l
	 umPi9usB1BpGcLENqPkWd3jGgDDI52eM5S0VmZNKFHwfuocGe++bMgzydgPRUgecaX
	 ksKh2QzjgYbiqmqkhyLcwv7fe37RnPiRLgbOGVdobsPTQCH7BlFn3IpT/dHf9+TIhu
	 yGaxuLrQ6pJ/9dd2JNo6JXzjW4+YFjIl1EFwXnqOdW6fCUcgorw5DMjANbIz9+Pwjp
	 h5tXHh1+mtC8Y3N5AhzMHy89kuanocVJss0X9KcWPl/TIu9Toq7IjQyw11uQ+ExSyV
	 BoHi+cPgzQG5Q==
Date: Fri, 18 Dec 2026 09:24:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Badhri Jagan Sridharan <badhri@google.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 04/12] dt-bindings: mfd: Add MediaTek MT6375 SubPMIC
Message-ID: <20261218-taupe-chimera-of-recreation-d858ae@quoll>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-4-622da5156ad6@yahoo.com>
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
In-Reply-To: <20261213-aries-mt6375-v2-4-622da5156ad6@yahoo.com>

On Sun, Dec 13, 2026 at 10:20:55PM +0530, Venkat Yadlapati wrote:
> The MediaTek MT6375 is an I2C power management IC for single cell
> battery devices, with a battery charger, a fuel gauge, a USB Type-C port
> controller and an ADC, found e.g. on the OnePlus Pad (MT6983).
> 
> Add its binding, with the ADC described inline as it has no properties
> of its own, and the header with the ADC channel numbers.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../devicetree/bindings/mfd/mediatek,mt6375.yaml   | 148 +++++++++++++++++++++
>  include/dt-bindings/iio/adc/mediatek,mt6375-adc.h  |  25 ++++
>  2 files changed, 173 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/mfd/mediatek,mt6375.yaml b/Documentation/devicetree/bindings/mfd/mediatek,mt6375.yaml
> new file mode 100644
> index 000000000000..fe35df90ac02
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/mfd/mediatek,mt6375.yaml
> @@ -0,0 +1,148 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/mfd/mediatek,mt6375.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: MediaTek MT6375 SubPMIC
> +
> +maintainers:
> +  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> +
> +description:
> +  The MT6375 is an I2C power management IC for single cell battery devices,
> +  with a switching battery charger and its USB OTG boost, a coulomb counter
> +  fuel gauge, a USB Type-C and Power Delivery port controller with BC1.2
> +  charger detection, and an ADC monitoring the system.
> +
> +properties:
> +  compatible:
> +    const: mediatek,mt6375
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  interrupt-controller: true
> +
> +  "#interrupt-cells":
> +    const: 1

Why do you need to represent internal device routing - like ADC channels
and interrupts in DT? We don't do this for I2C devices.


> +
> +  wakeup-source: true
> +
> +  adc:
> +    type: object
> +    additionalProperties: false
> +    description:
> +      ADC monitoring the battery, charger input, system and USB Type-C
> +      voltages and currents, and the battery and die temperatures. The
> +      channel numbers are in dt-bindings/iio/adc/mediatek,mt6375-adc.h.
> +
> +    properties:
> +      compatible:
> +        const: mediatek,mt6375-adc
> +
> +      "#io-channel-cells":
> +        const: 1

No resources here, so this should be folded into the parent node.

> +
> +    required:
> +      - compatible
> +      - "#io-channel-cells"
> +
> +  charger:
> +    type: object
> +    $ref: /schemas/power/supply/mediatek,mt6375-charger.yaml#
> +
> +  gauge:

fuel-gauge

> +    type: object
> +    $ref: /schemas/power/supply/mediatek,mt6375-gauge.yaml#
> +
> +  tcpc:
> +    type: object
> +    $ref: /schemas/usb/mediatek,mt6375-tcpc.yaml#
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - interrupt-controller
> +  - "#interrupt-cells"

Best regards,
Krzysztof

