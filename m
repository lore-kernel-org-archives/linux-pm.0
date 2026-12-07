Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623614;
	b=MuNW1z3wdwoBB5vPMt7cIg3ZmPYhsb1v7jba+2kZMxjWBKqfv95NxtFi4z6rnWNZg+M6
	 FxJqoBgwPoUG4idPdtRCR2QqKYBIoeRRLLadeDKQwLNRJAi24/Exm0a7BWdKfnUiOemw0
	 JI/7aOTNKCHlS9zJbUpC/dhqhAbu2c194q0nCWya5JwRILJCwjytoLzW5Xk4eGVgJYa/o
	 F2FiFS63Y34K3J8X+MO/bXFtcycE0PH2t6DkQYePkCCfbSxtNZsCghY/h82BBC9Jx+aa1
	 x5h4PJC5z9udfmWUPDn/gXeLjDR+VyeL3kPUIyFw8Kzx724qW7mSuY9bOg7Iczxgrmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623614;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=04RNIxLcFzbxTL338YUijkIhvMAMsxULcf72Z/i0R6w=;
	b=IZ3sNqVYgmrpU3l97Nsm6vqGD5G6yZRKGeRhe2NGTrfL17Z5iDZrd5jkeUKDqoaZBZU9
	 BZ4YuGvOrq98IhkrNIYO39yI3MWhXxtpZwoggBFNOuLkub8W6yPClOi9Ju8W2LyYoFsBx
	 6kUQ1Dc+lgSA9kf96JA3FYL/7DWe9Q/N5okK7IMktGzRN6Vwh6Ju+N85ZF9Z9auwerOaH
	 HEuLE94VCaafAKqbULUiuuoqTYznAP0Mc/97jgRKguzRn15/+4OYkefnxAzvYTuZhg44z
	 VoY0Tcj8/lpWPNTNpDBD927YX4S3b6DLBt5HTvkFqzJjaUyv9EBv/HgQB9eZOpKUoXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fIiFl36n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577A9606A31D;
	Mon,  7 Dec 2026 06:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fIiFl36n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D1631F0093B;
	Mon,  7 Dec 2026 06:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796623614;
	bh=04RNIxLcFzbxTL338YUijkIhvMAMsxULcf72Z/i0R6w=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=fIiFl36n85CB1Q7/UFjpcDl9cWnlqEEqxa0CjPIi/5Uv8MSBwHsSXfSS0Bh8lDc/h
	 wwlfsYTQHFtRS3Fn90zb5csywG3dfPQny0AsNTPuwowDNY/QWttjOyMVwKtw0jCW0y
	 OWMCeFoVqwBalPBMSlXdSjN1VyU4M3qA+HsIWx20yP6KCz0jajzAHUw7krCXDvh4g7
	 im2NPXLuH00mVqIHRN8F2lMZplpQKQZ/G/HmOgdcv157E8Jm2OgG6f1NTdaQ08YFGR
	 3CfUmsB5cPjqcq968LCQ4cvgNWy7IJJe8fffZKKmISEq0CI6u+vyN65uZpiGmlQKjd
	 g+KuNmO1MnfmQ==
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
Subject: Re: [PATCH v2 1/3] dt-bindings: thermal: Add Apple T7000 die
 temperature sensors
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jeroen Trappers <jeroen.trappers@gmail.com>
Cc: rafael@kernel.org, daniel.lezcano@kernel.org, sven@kernel.org, 
 j@jannau.net, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 rui.zhang@intel.com, lukasz.luba@arm.com, neal@gompa.dev, 
 towinchenmi@gmail.com, konradybcio@kernel.org, asahi@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261204074328.3741080-2-jeroen.trappers@gmail.com>
References: <20261204074328.3741080-1-jeroen.trappers@gmail.com>
 <20261204074328.3741080-2-jeroen.trappers@gmail.com>
Date: Mon, 07 Dec 2026 07:06:50 +0100
Message-Id: <179662361004.586375.3793944469141549035.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-04 08:43 +0100, Jeroen Trappers wrote:
> The Apple A8 (T7000) has five die temperature sensors, the tempsensor0..4
> nodes of Apple's device tree, in two independent blocks with their own
> register pages and layouts: two sensors in the power manager (PMGR) and
> three in the CPU complex (TCC). Describe each block as its own thermal
> sensor node, with a compatible per block and the sensor within the block
> as the cell.
> 
> The binding was drafted with an LLM coding assistant and reviewed by me.

Drop sentence. It should not be in commit msg, but changelog.

> 
> Signed-off-by: Jeroen Trappers <jeroen.trappers@gmail.com>
> ---
>  .../bindings/thermal/apple,t7000-thermal.yaml | 57 +++++++++++++++++++
>  MAINTAINERS                                   |  7 +++
>  2 files changed, 64 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
> 
> diff --git a/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml b/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
> new file mode 100644
> index 000000000000..1d969a8fbab2
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/thermal/apple,t7000-thermal.yaml
> @@ -0,0 +1,57 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/thermal/apple,t7000-thermal.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Apple T7000 (A8) die temperature sensors
> +
> +maintainers:
> +  - Jeroen Trappers <jeroen.trappers@gmail.com>
> +
> +description:
> +  The Apple A8 (T7000) has two blocks of die temperature sensors, each with
> +  its own register page and layout. The power manager (PMGR) block has two
> +  sensors; the CPU complex (TCC) block has three. Each sensor accumulates
> +  samples between a start and a freeze of its control register; the result
> +  is a signed fixed-point temperature in degrees Celsius, converted with the
> +  calibration the boot chain programs.
> +
> +$ref: thermal-sensor.yaml#
> +
> +properties:
> +  compatible:
> +    enum:
> +      - apple,t7000-pmgr-thermal
> +      - apple,t7000-tcc-thermal
> +
> +  reg:
> +    maxItems: 1
> +
> +  "#thermal-sensor-cells":
> +    const: 1
> +    description:
> +      The sensor within the block, 0 to 1 in the power manager block and
> +      0 to 2 in the CPU complex block.
> +
> +required:
> +  - compatible
> +  - reg
> +  - "#thermal-sensor-cells"
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    thermal-sensor@e02b000 {
> +        compatible = "apple,t7000-pmgr-thermal";
> +        reg = <0x0e02b000 0x1000>;
> +        #thermal-sensor-cells = <1>;
> +    };
> +
> +  - |
> +    thermal-sensor@2230000 {
> +        compatible = "apple,t7000-tcc-thermal";
> +        reg = <0x02230000 0x1000>;
> +        #thermal-sensor-cells = <1>;

Drop the second example. It's the same as first one.

> +    };
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 84cb98ef4c49..667f9f37b824 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -2140,6 +2140,13 @@ L:	linux-hwmon@vger.kernel.org
>  S:	Odd fixes
>  F:	drivers/hwmon/applesmc.c
>  
> +APPLE T7000 THERMAL DRIVER
> +M:	Jeroen Trappers <jeroen.trappers@gmail.com>
> +L:	asahi@lists.linux.dev
> +L:	linux-pm@vger.kernel.org

You do not need linux-pm here, most likely.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
