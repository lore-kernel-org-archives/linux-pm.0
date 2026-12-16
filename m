Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.42.129.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462147;
	b=ele7yXSus98RMSNXxxIChDQTlrwe4KkYdEZfFDIuvo6CLKcN26+LBaD55Ug5PcF9/Xy6
	 uO0f/0Xa9ED3hauRu6zVXf+DASxmvvE0BOqf4TDv2ktQD3b8csVlwtRyFJlkyznNJjL/t
	 fki8m+4M21gF8sWe2bV3OfooUBWjE1hx85PzJee85kAa8rLXvGINFJY0aYhkoTWxBT8u7
	 nQYfwb2v0F3Ir5bxX4PW0KDvmDIqA6l2i+fT89/8Utz8KkgRmFjGrlX36RJyfPI1cMC7B
	 DgwwaRq0fsCRWfcdCWNzex404S7aLESwDS3kPyWlfyTOsOlJ+y+w8PeR9A6O0AAnMxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462147;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=uIhaD9l+HNpfBfQt2oJHWocyzYdOUDS79INjeqJNHUQ=;
	b=FANlJiplUtMNx5TVfT8uQ+Q4XFYULYryP13Vhessvf5irh7ISPXCIyhzS6gvw60rscZ5
	 sBTxURBdFpC9Xb9BViqZcztHOy2DtK0qIxKi7eQQk0owTorJI/QB4t/7oqWunqNC0iZ9D
	 Qvo0LWOu5fA9KWhT1yP8dpebyZmrrZWN32G0MLYXbZveXqrH5xefCbtpz0QRxdt9pDFlB
	 8OHf56Alvyn9xmG/DUKpvSZXlqcauJMOkh0PkV97p7dqLR7UmGd2wZjKhRrD2Rhvym+w+
	 zxRB8TeELICSyQt+3eZnzWVKvClcWzN/6LxyiT2N1yW/jLZ8DGKBQMNtTVYiB8T966g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ixit.cz;
	spf=pass smtp.mailfrom=ixit.cz;
	dkim=pass header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=LrPsqlmF;
	arc=none smtp.remote-ip=84.42.129.46
Received: from ixit.cz (ixit.cz [84.42.129.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC91606A326;
	Wed, 16 Dec 2026 23:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CC91606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ixit.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ixit.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ixit.cz header.i=@ixit.cz header.a=rsa-sha256 header.s=dkim header.b=LrPsqlmF
Received: from [IPV6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd] (unknown [IPv6:2a02:830a:f787:8f00:8bb2:f125:24d:78cd])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by ixit.cz (Postfix) with ESMTPSA id 6EAFD534020B;
	Thu, 17 Dec 2026 00:02:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ixit.cz; s=dkim;
	t=1797462143;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=uIhaD9l+HNpfBfQt2oJHWocyzYdOUDS79INjeqJNHUQ=;
	b=LrPsqlmF6EmYRPiR3Dk/RXFwCFv+CZ1zJ22QyzDiPpI984lme1IOoCamDvq/RRcKvgNRwJ
	DdJZ1pFxQ+X8BRt7ZN+417i2RGb2qXVn3mWmNLaAXcvms/9bn0tB7SQixqdrhMKS/SfAcI
	iFcS8ulOleIRc7A7OSlYO5zl1mD6Uk0=
Message-ID: <3a07515a-96c0-45aa-9266-39861d4969d2@ixit.cz>
Date: Thu, 17 Dec 2026 00:02:23 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/10] dt-bindings: power: supply: Add Qualcomm Gen3 fuel
 gauge
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Richard Acayan <mailingradian@gmail.com>,
 Alexey Minnekhanov <alexeymin@minlexx.ru>, linux-arm-msm@vger.kernel.org,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
 phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-1-44e9c345ec53@ixit.cz>
 <20261209-relaxed-resourceful-numbat-5fe5da@quoll>
Content-Language: en-US, cs-CZ
From: David Heidelberg <david@ixit.cz>
Autocrypt: addr=david@ixit.cz; keydata=
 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
In-Reply-To: <20261209-relaxed-resourceful-numbat-5fe5da@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 09/12/2026 08:43, Krzysztof Kozlowski wrote:
> On Wed, Dec 09, 2026 at 02:15:50AM +0100, David Heidelberg wrote:
>> Add device-tree binding schema for the Qualcomm 3rd generation fuel gauge
>> hardware found in PMI8998 and PM660 SPMI PMICs.
> 
> This was already sent a year ago, so please keep versioning correct and
> implement feedback already received.
> 
> https://lore.kernel.org/all/20251124-pmi8998_fuel_gauge-v1-1-dd3791f61478@ixit.cz/

Yes, but not this one. This is original version from Joel, but as Konrad pointed 
out, it was very incomplete, so I rather based new version on original QCOM FG 
driver.

I'll definitely checkout the review comments again, it's possible there is some 
comment which also applies here.

Rest of your review is incorporatedinto next version.

David>
>>
>> Describe all three core SPMI peripherals (BATT_SOC, BATT_INFO, MEM_IF),
>> the three direct-mapped SRAM DMA partitions on PMI8998 (DMA0-DMA2), all
>> 16 hardware interrupts, the RRADC IIO channels (batt-id, plus die-temp on
>> PM660 for TSMC oscillator calibration), and optional board-specific
>> thermistor coefficient and current-sensing source properties.
>>
>> Signed-off-by: David Heidelberg <david@ixit.cz>
>> ---
>>   .../bindings/power/supply/qcom,pmi8998-fg.yaml     | 219 +++++++++++++++++++++
>>   MAINTAINERS                                        |   7 +
>>   2 files changed, 226 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/power/supply/qcom,pmi8998-fg.yaml b/Documentation/devicetree/bindings/power/supply/qcom,pmi8998-fg.yaml
>> new file mode 100644
>> index 0000000000000..1e2f4562dd3e2
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/power/supply/qcom,pmi8998-fg.yaml
>> @@ -0,0 +1,219 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/power/supply/qcom,pmi8998-fg.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Qualcomm Gen3 SPMI PMIC Fuel Gauge
>> +
>> +maintainers:
>> +  - David Heidelberg <david@ixit.cz>
>> +
>> +description:
>> +  Qualcomm 3rd generation fuel gauge hardware found in PMI8998 and PM660
>> +  SPMI PMICs. It consists of battery state-of-charge (BATT_SOC), battery
>> +  information (BATT_INFO), and SRAM memory interface (MEM_IF) peripherals,
>> +  plus direct-mapped SRAM DMA partitions (DMA0-DMA2) on PMI8998.
>> +
>> +properties:
>> +  compatible:
>> +    enum:
>> +      - qcom,pmi8998-fg
>> +      - qcom,pm660-fg
>> +
>> +  reg:
>> +    minItems: 3
>> +    maxItems: 6
>> +
>> +  reg-names:
>> +    minItems: 3
>> +    maxItems: 6
> 
> List names here with minItems.
> 
>> +
>> +  interrupts:
>> +    items:
>> +      - description: State-of-charge algorithm cycle update
>> +      - description: First state-of-charge estimate ready
>> +      - description: Battery state-of-charge delta
>> +      - description: Monotonic state-of-charge delta
>> +      - description: Monotonic state-of-charge low threshold
>> +      - description: Monotonic state-of-charge empty threshold
>> +      - description: Monotonic state-of-charge high threshold
>> +      - description: Monotonic state-of-charge full threshold
>> +      - description: Predicted battery voltage delta
>> +      - description: Battery voltage low threshold
>> +      - description: Battery ESR delta
>> +      - description: Battery missing detection
>> +      - description: Battery temperature delta
>> +      - description: Interleaved memory access ready
>> +      - description: Memory interface exception
>> +      - description: Direct memory access grant
>> +
>> +  interrupt-names:
>> +    items:
>> +      - const: soc-update
>> +      - const: soc-ready
>> +      - const: bsoc-delta
>> +      - const: msoc-delta
>> +      - const: msoc-low
>> +      - const: msoc-empty
>> +      - const: msoc-high
>> +      - const: msoc-full
>> +      - const: vbatt-pred-delta
>> +      - const: vbatt-low
>> +      - const: esr-delta
>> +      - const: batt-missing
>> +      - const: batt-temp-delta
>> +      - const: ima-rdy
>> +      - const: mem-xcp
>> +      - const: dma-grant
>> +
>> +  io-channels:
>> +    minItems: 1
>> +    maxItems: 2
>> +
>> +  io-channel-names:
>> +    minItems: 1
>> +    maxItems: 2
>> +
>> +  qcom,battery-thermal-coefficients:
>> +    $ref: /schemas/types.yaml#/definitions/uint8-array
>> +    minItems: 3
>> +    maxItems: 3
>> +    description:
>> +      Three hardware coefficients (C1, C2, C3) characterizing the battery
>> +      pack NTC thermistor curve, programmed into BATT_INFO_THERM_C1..C3.
>> +      When omitted, the bootloader-configured values are preserved.
>> +
>> +  qcom,ibatt-sensing-source:
>> +    $ref: /schemas/types.yaml#/definitions/string
>> +    enum:
>> +      - batfet
>> +      - external-rsense
>> +      - batfet-smb
>> +    description:
>> +      Battery current sensing path configured in BATT_INFO_IBATT_SENSING_CFG:
>> +      "batfet" for single-charger BATFET sensing, "external-rsense" for an
>> +      external sense resistor, or "batfet-smb" for parallel SMB charger
>> +      sensing. When omitted, the bootloader-configured setting is preserved.
>> +
>> +required:
>> +  - compatible
>> +  - reg
>> +  - reg-names
>> +  - interrupts
>> +  - interrupt-names
>> +  - io-channels
>> +  - io-channel-names
>> +  - monitored-battery
>> +
>> +allOf:
>> +  - $ref: /schemas/power/supply/power-supply.yaml#
>> +  - if:
>> +      properties:
>> +        compatible:
>> +          contains:
>> +            const: qcom,pmi8998-fg
>> +    then:
>> +      properties:
>> +        reg:
>> +          items:
>> +            - description: FG_BATT_SOC peripheral base
>> +            - description: FG_BATT_INFO peripheral base
>> +            - description: FG_MEM_IF peripheral base
>> +            - description: FG_DMA0 SRAM system partition base
>> +            - description: FG_DMA1 SRAM battery profile partition base
>> +            - description: FG_DMA2 SRAM scratchpad partition base
>> +        reg-names:
> 
> minItems
> 
>> +          items:
>> +            - const: batt-soc
>> +            - const: batt-info
>> +            - const: mem-if
>> +            - const: dma0
>> +            - const: dma1
>> +            - const: dma2
>> +        io-channels:
>> +          items:
>> +            - description: RRADC battery ID resistance channel
>> +        io-channel-names:
>> +          items:
>> +            - const: batt-id
>> +  - if:
>> +      properties:
>> +        compatible:
>> +          contains:
>> +            const: qcom,pm660-fg
>> +    then:
>> +      properties:
>> +        reg:
>> +          items:
>> +            - description: FG_BATT_SOC peripheral base
>> +            - description: FG_BATT_INFO peripheral base
>> +            - description: FG_MEM_IF peripheral base
>> +        reg-names:
> 
> maxItems
> 
>> +          items:
>> +            - const: batt-soc
>> +            - const: batt-info
>> +            - const: mem-if
>> +        io-channels:
>> +          items:
>> +            - description: RRADC battery ID resistance channel
>> +            - description: RRADC PMIC die temperature channel for oscillator calibration
>> +        io-channel-names:
>> +          items:
>> +            - const: batt-id
>> +            - const: die-temp
>> +
>> +unevaluatedProperties: false
>> +
>> +examples:
>> +  - |
>> +    #include <dt-bindings/interrupt-controller/irq.h>
>> +
>> +    battery: battery {
>> +        compatible = "simple-battery";
>> +        charge-full-design-microamp-hours = <4000000>;
>> +        voltage-min-design-microvolt = <3400000>;
>> +        voltage-max-design-microvolt = <4400000>;
>> +    };
> 
> Drop node
> 
>> +
>> +    pmic {
>> +        #address-cells = <1>;
>> +        #size-cells = <0>;
>> +
>> +        fuel-gauge@4000 {
>> +            compatible = "qcom,pmi8998-fg";
>> +            reg = <0x4000>, <0x4100>, <0x4400>, <0x4800>, <0x4900>, <0x4a00>;
>> +            reg-names = "batt-soc", "batt-info", "mem-if", "dma0", "dma1", "dma2";
>> +
>> +            interrupts = <0x2 0x40 0x0 IRQ_TYPE_EDGE_BOTH>,
>> +                         <0x2 0x40 0x1 IRQ_TYPE_EDGE_BOTH>,
>> +                         <0x2 0x40 0x2 IRQ_TYPE_EDGE_RISING>,
>> +                         <0x2 0x40 0x3 IRQ_TYPE_EDGE_RISING>,
>> +                         <0x2 0x40 0x4 IRQ_TYPE_EDGE_BOTH>,
>> +                         <0x2 0x40 0x5 IRQ_TYPE_EDGE_RISING>,
>> +                         <0x2 0x40 0x6 IRQ_TYPE_EDGE_BOTH>,
>> +                         <0x2 0x40 0x7 IRQ_TYPE_EDGE_BOTH>,
>> +                         <0x2 0x41 0x0 IRQ_TYPE_EDGE_BOTH>,
>> +                         <0x2 0x41 0x1 IRQ_TYPE_EDGE_BOTH>,
>> +                         <0x2 0x41 0x2 IRQ_TYPE_EDGE_BOTH>,
>> +                         <0x2 0x41 0x3 IRQ_TYPE_EDGE_BOTH>,
>> +                         <0x2 0x41 0x6 IRQ_TYPE_EDGE_BOTH>,
>> +                         <0x2 0x44 0x0 IRQ_TYPE_EDGE_BOTH>,
>> +                         <0x2 0x44 0x1 IRQ_TYPE_EDGE_BOTH>,
>> +                         <0x2 0x44 0x2 IRQ_TYPE_EDGE_RISING>;
>> +            interrupt-names = "soc-update", "soc-ready", "bsoc-delta", "msoc-delta",
>> +                              "msoc-low", "msoc-empty", "msoc-high", "msoc-full",
>> +                              "vbatt-pred-delta", "vbatt-low", "esr-delta",
>> +                              "batt-missing", "batt-temp-delta",
>> +                              "ima-rdy", "mem-xcp", "dma-grant";
>> +
>> +            io-channels = <&pmi8998_rradc 0>;
>> +            io-channel-names = "batt-id";
>> +
>> +            monitored-battery = <&battery>;
>> +            power-supplies = <&pmi8998_charger>;
>> +
>> +            qcom,battery-thermal-coefficients = [9d 50 ff];
>> +            qcom,ibatt-sensing-source = "batfet";
>> +        };
>> +    };
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 4ce4a9725d01b..62ab4db33cbe7 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -23385,16 +23385,23 @@ M:	Srinivas Kandagatla <srini@kernel.org>
>>   R:	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
>>   L:	linux-arm-msm@vger.kernel.org
>>   L:	dri-devel@lists.freedesktop.org
>>   S:	Maintained
>>   F:	Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
>>   F:	drivers/misc/fastrpc.c
>>   F:	include/uapi/misc/fastrpc.h
>>   
>> +QUALCOMM GEN3 FUEL GAUGE DRIVER
>> +M:	David Heidelberg <david@ixit.cz>
>> +L:	linux-arm-msm@vger.kernel.org
>> +L:	linux-pm@vger.kernel.org
>> +S:	Maintained
>> +F:	Documentation/devicetree/bindings/power/supply/qcom,pmi8998-fg.yaml
>> +
>>   QUALCOMM HAMOA EMBEDDED CONTROLLER DRIVER
>>   M:	Anvesh Jain P <anvesh.p@oss.qualcomm.com>
>>   M:	Sibi Sankar <sibi.sankar@oss.qualcomm.com>
>>   L:	linux-arm-msm@vger.kernel.org
>>   S:	Maintained
>>   F:	Documentation/devicetree/bindings/embedded-controller/qcom,hamoa-crd-ec.yaml
>>   F:	drivers/platform/arm64/qcom-hamoa-ec.c
>>   
>>
>> -- 
>> 2.55.0
>>

