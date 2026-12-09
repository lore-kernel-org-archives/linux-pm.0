Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802201;
	b=t/vDz2EftQmT6irWfP0cCz3F3HWGxw/Ee3eNnEf7JsXR/ZCHfa08P68x2bQflnqKRWU4
	 iJMIzDSH/qyEMxQPYcMUN+qfKgwOHfHtqg1zlLezv14tUXiHlItyPteimfcu+tzDfXacv
	 kKkjTir3TreRP9ch0EMlwF4/HRvq9zxZ06Ch6sfOnaVqm8Nu2XcOx0pIM8PO/rUvvqCJw
	 9Nw4CuZvLUxYhQ1TK3Vh81bFVCxVIfQaXHQitRlHNQuPLn+qRI/GGWuS95DzDvT8mXaCH
	 5IObRJFWx2cR1Pnz9mn4Oetg5u1TuKmgxRq3/FAeNxx+rKbNHMeJl7DPMRUJljIhtjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802201;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=o2zCUlz+DTum4/IUDeppU5dcn7nHlNMucAkxU86wy+o=;
	b=W2xNkM/qCBkv4FS+si9dwrlBlzttzPaHY4PvlsrsIbjJcfRtyIFWC9O3Kb5V+knAi7WX
	 8gUxfKz1pe9t9Uk3ysS8XMyCs4oKf/JoXNb70YqR10hUZEkvEvMU0QfmGPIVbnBjl2paU
	 zY7iCzcicsPiOoCOA33dhgNeREhiTeUSOqB+obCnH2D6LCM5h2zLuACoXOQCSt6RcTXQC
	 C0hWXcpmzn9gp0C+laTDd/LXDM5Qpdu5dvXWlv3w/jK3QX4ZRusuqOHqefuVTzj5d1brk
	 VJuhk/XsXNjsHVRn+NWf0+EiQvtHtESpec4W8+sRBt40w6rAgT6e2/cZmrLuN7IEN6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CXg39d5j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B318606A31D;
	Wed,  9 Dec 2026 07:43:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CXg39d5j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 189081F00936;
	Wed,  9 Dec 2026 07:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796802200;
	bh=o2zCUlz+DTum4/IUDeppU5dcn7nHlNMucAkxU86wy+o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CXg39d5jkFGVS9wdHMbrWQP1b031slUTzYGu30Fe5zZIZUj8r4V9kwZszxvXKwyFg
	 YlVcyNdyOJyVQ6sL5/mpt/0B8YQwwZIs6H7hNy7uft4bLigS3GNXkU+uGGDbOf2Ofd
	 g/zuDewZnOeYrCOvMCje9nU2QNTKdm0fGKj7r8aS7863p//zdTrZeGCXQprsCS0X/g
	 2DFVFLKjZQ/wcIwvgxfpJxJkMJ8jVYKZyV2uEnGOCGGFu4hye0IgO5WU6KwHa5NuQ/
	 UVLJY+sDVkA2+q5+BGGM8jDkrCp4ZYdzBJtlx6xW31J7ACq1GUw4RP+yIoQ4oFyHoo
	 eIXyjQIdjkozw==
Date: Wed, 9 Dec 2026 08:43:17 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: David Heidelberg <david@ixit.cz>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Richard Acayan <mailingradian@gmail.com>, Alexey Minnekhanov <alexeymin@minlexx.ru>, 
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, phone-devel@vger.kernel.org
Subject: Re: [PATCH 01/10] dt-bindings: power: supply: Add Qualcomm Gen3 fuel
 gauge
Message-ID: <20261209-relaxed-resourceful-numbat-5fe5da@quoll>
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-1-44e9c345ec53@ixit.cz>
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
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-1-44e9c345ec53@ixit.cz>

On Wed, Dec 09, 2026 at 02:15:50AM +0100, David Heidelberg wrote:
> Add device-tree binding schema for the Qualcomm 3rd generation fuel gauge
> hardware found in PMI8998 and PM660 SPMI PMICs.

This was already sent a year ago, so please keep versioning correct and
implement feedback already received.

https://lore.kernel.org/all/20251124-pmi8998_fuel_gauge-v1-1-dd3791f61478@ixit.cz/

> 
> Describe all three core SPMI peripherals (BATT_SOC, BATT_INFO, MEM_IF),
> the three direct-mapped SRAM DMA partitions on PMI8998 (DMA0-DMA2), all
> 16 hardware interrupts, the RRADC IIO channels (batt-id, plus die-temp on
> PM660 for TSMC oscillator calibration), and optional board-specific
> thermistor coefficient and current-sensing source properties.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  .../bindings/power/supply/qcom,pmi8998-fg.yaml     | 219 +++++++++++++++++++++
>  MAINTAINERS                                        |   7 +
>  2 files changed, 226 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/power/supply/qcom,pmi8998-fg.yaml b/Documentation/devicetree/bindings/power/supply/qcom,pmi8998-fg.yaml
> new file mode 100644
> index 0000000000000..1e2f4562dd3e2
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/power/supply/qcom,pmi8998-fg.yaml
> @@ -0,0 +1,219 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/power/supply/qcom,pmi8998-fg.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm Gen3 SPMI PMIC Fuel Gauge
> +
> +maintainers:
> +  - David Heidelberg <david@ixit.cz>
> +
> +description:
> +  Qualcomm 3rd generation fuel gauge hardware found in PMI8998 and PM660
> +  SPMI PMICs. It consists of battery state-of-charge (BATT_SOC), battery
> +  information (BATT_INFO), and SRAM memory interface (MEM_IF) peripherals,
> +  plus direct-mapped SRAM DMA partitions (DMA0-DMA2) on PMI8998.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - qcom,pmi8998-fg
> +      - qcom,pm660-fg
> +
> +  reg:
> +    minItems: 3
> +    maxItems: 6
> +
> +  reg-names:
> +    minItems: 3
> +    maxItems: 6

List names here with minItems.

> +
> +  interrupts:
> +    items:
> +      - description: State-of-charge algorithm cycle update
> +      - description: First state-of-charge estimate ready
> +      - description: Battery state-of-charge delta
> +      - description: Monotonic state-of-charge delta
> +      - description: Monotonic state-of-charge low threshold
> +      - description: Monotonic state-of-charge empty threshold
> +      - description: Monotonic state-of-charge high threshold
> +      - description: Monotonic state-of-charge full threshold
> +      - description: Predicted battery voltage delta
> +      - description: Battery voltage low threshold
> +      - description: Battery ESR delta
> +      - description: Battery missing detection
> +      - description: Battery temperature delta
> +      - description: Interleaved memory access ready
> +      - description: Memory interface exception
> +      - description: Direct memory access grant
> +
> +  interrupt-names:
> +    items:
> +      - const: soc-update
> +      - const: soc-ready
> +      - const: bsoc-delta
> +      - const: msoc-delta
> +      - const: msoc-low
> +      - const: msoc-empty
> +      - const: msoc-high
> +      - const: msoc-full
> +      - const: vbatt-pred-delta
> +      - const: vbatt-low
> +      - const: esr-delta
> +      - const: batt-missing
> +      - const: batt-temp-delta
> +      - const: ima-rdy
> +      - const: mem-xcp
> +      - const: dma-grant
> +
> +  io-channels:
> +    minItems: 1
> +    maxItems: 2
> +
> +  io-channel-names:
> +    minItems: 1
> +    maxItems: 2
> +
> +  qcom,battery-thermal-coefficients:
> +    $ref: /schemas/types.yaml#/definitions/uint8-array
> +    minItems: 3
> +    maxItems: 3
> +    description:
> +      Three hardware coefficients (C1, C2, C3) characterizing the battery
> +      pack NTC thermistor curve, programmed into BATT_INFO_THERM_C1..C3.
> +      When omitted, the bootloader-configured values are preserved.
> +
> +  qcom,ibatt-sensing-source:
> +    $ref: /schemas/types.yaml#/definitions/string
> +    enum:
> +      - batfet
> +      - external-rsense
> +      - batfet-smb
> +    description:
> +      Battery current sensing path configured in BATT_INFO_IBATT_SENSING_CFG:
> +      "batfet" for single-charger BATFET sensing, "external-rsense" for an
> +      external sense resistor, or "batfet-smb" for parallel SMB charger
> +      sensing. When omitted, the bootloader-configured setting is preserved.
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - interrupts
> +  - interrupt-names
> +  - io-channels
> +  - io-channel-names
> +  - monitored-battery
> +
> +allOf:
> +  - $ref: /schemas/power/supply/power-supply.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,pmi8998-fg
> +    then:
> +      properties:
> +        reg:
> +          items:
> +            - description: FG_BATT_SOC peripheral base
> +            - description: FG_BATT_INFO peripheral base
> +            - description: FG_MEM_IF peripheral base
> +            - description: FG_DMA0 SRAM system partition base
> +            - description: FG_DMA1 SRAM battery profile partition base
> +            - description: FG_DMA2 SRAM scratchpad partition base
> +        reg-names:

minItems

> +          items:
> +            - const: batt-soc
> +            - const: batt-info
> +            - const: mem-if
> +            - const: dma0
> +            - const: dma1
> +            - const: dma2
> +        io-channels:
> +          items:
> +            - description: RRADC battery ID resistance channel
> +        io-channel-names:
> +          items:
> +            - const: batt-id
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,pm660-fg
> +    then:
> +      properties:
> +        reg:
> +          items:
> +            - description: FG_BATT_SOC peripheral base
> +            - description: FG_BATT_INFO peripheral base
> +            - description: FG_MEM_IF peripheral base
> +        reg-names:

maxItems

> +          items:
> +            - const: batt-soc
> +            - const: batt-info
> +            - const: mem-if
> +        io-channels:
> +          items:
> +            - description: RRADC battery ID resistance channel
> +            - description: RRADC PMIC die temperature channel for oscillator calibration
> +        io-channel-names:
> +          items:
> +            - const: batt-id
> +            - const: die-temp
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    battery: battery {
> +        compatible = "simple-battery";
> +        charge-full-design-microamp-hours = <4000000>;
> +        voltage-min-design-microvolt = <3400000>;
> +        voltage-max-design-microvolt = <4400000>;
> +    };

Drop node

> +
> +    pmic {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        fuel-gauge@4000 {
> +            compatible = "qcom,pmi8998-fg";
> +            reg = <0x4000>, <0x4100>, <0x4400>, <0x4800>, <0x4900>, <0x4a00>;
> +            reg-names = "batt-soc", "batt-info", "mem-if", "dma0", "dma1", "dma2";
> +
> +            interrupts = <0x2 0x40 0x0 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x2 0x40 0x1 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x2 0x40 0x2 IRQ_TYPE_EDGE_RISING>,
> +                         <0x2 0x40 0x3 IRQ_TYPE_EDGE_RISING>,
> +                         <0x2 0x40 0x4 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x2 0x40 0x5 IRQ_TYPE_EDGE_RISING>,
> +                         <0x2 0x40 0x6 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x2 0x40 0x7 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x2 0x41 0x0 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x2 0x41 0x1 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x2 0x41 0x2 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x2 0x41 0x3 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x2 0x41 0x6 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x2 0x44 0x0 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x2 0x44 0x1 IRQ_TYPE_EDGE_BOTH>,
> +                         <0x2 0x44 0x2 IRQ_TYPE_EDGE_RISING>;
> +            interrupt-names = "soc-update", "soc-ready", "bsoc-delta", "msoc-delta",
> +                              "msoc-low", "msoc-empty", "msoc-high", "msoc-full",
> +                              "vbatt-pred-delta", "vbatt-low", "esr-delta",
> +                              "batt-missing", "batt-temp-delta",
> +                              "ima-rdy", "mem-xcp", "dma-grant";
> +
> +            io-channels = <&pmi8998_rradc 0>;
> +            io-channel-names = "batt-id";
> +
> +            monitored-battery = <&battery>;
> +            power-supplies = <&pmi8998_charger>;
> +
> +            qcom,battery-thermal-coefficients = [9d 50 ff];
> +            qcom,ibatt-sensing-source = "batfet";
> +        };
> +    };
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 4ce4a9725d01b..62ab4db33cbe7 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -23385,16 +23385,23 @@ M:	Srinivas Kandagatla <srini@kernel.org>
>  R:	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
>  L:	linux-arm-msm@vger.kernel.org
>  L:	dri-devel@lists.freedesktop.org
>  S:	Maintained
>  F:	Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
>  F:	drivers/misc/fastrpc.c
>  F:	include/uapi/misc/fastrpc.h
>  
> +QUALCOMM GEN3 FUEL GAUGE DRIVER
> +M:	David Heidelberg <david@ixit.cz>
> +L:	linux-arm-msm@vger.kernel.org
> +L:	linux-pm@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/power/supply/qcom,pmi8998-fg.yaml
> +
>  QUALCOMM HAMOA EMBEDDED CONTROLLER DRIVER
>  M:	Anvesh Jain P <anvesh.p@oss.qualcomm.com>
>  M:	Sibi Sankar <sibi.sankar@oss.qualcomm.com>
>  L:	linux-arm-msm@vger.kernel.org
>  S:	Maintained
>  F:	Documentation/devicetree/bindings/embedded-controller/qcom,hamoa-crd-ec.yaml
>  F:	drivers/platform/arm64/qcom-hamoa-ec.c
>  
> 
> -- 
> 2.55.0
> 
