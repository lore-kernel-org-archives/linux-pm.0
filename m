Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257605;
	b=tEGlD+Dx2tILe1P43WaLB/bDj3hepTXlP4pXyr1V9U1ZY4lywI4rSxrqTMVjiADYkE0K
	 t452gACtWgUdNEF+y8EBkzo+32nEtOO1q/21w6lGfyz2eK8QuzvqpCIqc35A8qK8YvTyM
	 EcFB+ML2ndvhU6ajjfjWfVJG3/c/ZloQ+4zLz+YWmh/qKiMxJoUhevj4ZNmIP8xvHsnn+
	 /aKswbhlPpJa/Idii5PAi/T3mBcadQ+agz2ibBRD4cnMk+TGNChrbIILU9RpaCl+UdBPz
	 jp6h4JE8zU+ntQeX4aQnRvhGh1d0YTg39fCES3GH5H4SUG7vDe9f2H3jBciXMY97zjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257605;
	h=Received:DKIM-Signature:Date:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:From:Cc:To:In-Reply-To:References:Message-Id:Subject;
	bh=pjO4BUuD/6JhMBM9EHDjJ5/m9o6X5zAn6kNpnNLnQk4=;
	b=wuDKmBqn811U8bG5BMH7MuEmnzclJTfoBpl4Y6fi9TBoVch9dWHqHA248XL/swwIysuD
	 b7YQonas6oWu18Q600cVYW40vR2isDvlxCVk5Yl3k9VmtrIw/ZY3sMab1GNfkT7hcSmeV
	 +X4PAYMrIgYSghFHV4Q4DkHwSs+0/A+mv2RDk0ZHU4bVTOE0ABz39YKFrz+EBAguU4bFB
	 2Hy2HXM/qKIsPi9qH/mVZ8LzGr16kvn8ZJJQPPPNrGQazmLAkkPOmyAV68fXy7kLL79NU
	 N7ZgQC1oTjbxK/PDgE8icJytCbbsQUb95FYr2ebOgQUnViNMAgwm7jcMlm+IxolUA/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzrrhV2C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2096606A68B;
	Mon, 14 Dec 2026 14:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzrrhV2C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CE7E1F01564;
	Mon, 14 Dec 2026 14:13:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797257605;
	bh=pjO4BUuD/6JhMBM9EHDjJ5/m9o6X5zAn6kNpnNLnQk4=;
	h=Date:From:Cc:To:In-Reply-To:References:Subject;
	b=VzrrhV2C30q5tuSLF9sz/U7TqN2LLDJhMQu9t66BLMxbbZIHKq8Z2ErYi7tbF30+t
	 wbr2dsrzydpn2RTbsjQgoJi+84ILyEA33MRFGQFR6XBiR+0aJJvpwfeoHgPWUrUPJz
	 PZ4FXmLWIl34h5gYXJZJXS/ZJWetcgSFkNe9ScDJoYN36QIJ/h4XFmBR7wivxCpa47
	 aTPXpzJ1rkt7vTlG6r7IBJrTep6ErayDd4pCTmLsMy/joNLfza+cBNnGGRUG31PGe+
	 8TuZZCS9LXF4ZcssBfpUbymDoDHAcZ6D5gxH3y9E+9BHlZv2i9NTXORdnP8MY3Fj73
	 Y3MxBD7a6V78g==
Date: Mon, 14 Dec 2026 08:13:23 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: linux-pm@vger.kernel.org, =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 phone-devel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, Sebastian Reichel <sre@kernel.org>, 
 Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
 linux-iio@vger.kernel.org, Mark Brown <broonie@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, Matthias Brugger <matthias.bgg@gmail.com>, 
 linux-usb@vger.kernel.org, Lee Jones <lee@kernel.org>, 
 Badhri Jagan Sridharan <badhri@google.com>, linux-kernel@vger.kernel.org, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
In-Reply-To: <20261213-aries-mt6375-v2-4-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-4-622da5156ad6@yahoo.com>
Message-Id: <179725750951.3772266.17820698587945122517.robh@kernel.org>
Subject: Re: [PATCH v2 04/12] dt-bindings: mfd: Add MediaTek MT6375 SubPMIC


On Sun, 13 Dec 2026 22:20:55 +0530, Venkat Yadlapati wrote:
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

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:

dtschema/dtc warnings/errors:
Documentation/devicetree/bindings/sound/ti,tas2557.example.dtb: audio-codec@4c (ti,tas2557): reset-gpios: [[4294967295,77,1],[4294967295,78,1]] has more than 1 item
	from schema $id: http://devicetree.org/schemas/gpio/gpio-consumer-common.yaml

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261213-aries-mt6375-v2-4-622da5156ad6@yahoo.com

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

