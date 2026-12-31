Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727037;
	b=tQSYCa1dW/qy6Jxg3wrMVh/rOc7EMLW6IgTCEU1JjlFdvc3hgx2nK8mIcv093y2Z2Jg6
	 e9RUily14UGkpI6w+YVC6qGtslsiEACORespX1jNIQLgLh10O61GNHvJ3fUByE4juq5Zl
	 sVXTjueVilxdREkr0zH4Ih6MGYbXNYNvEIs7q3jA9wjREPieLtsHFNpJH4HQEOtiPWdbf
	 04vNHt1NBjc7dPAo6dgtq0XfXybXYfl52uxwxIcKwmgpP97gdjm2bb7fntYABKzWk8A9F
	 8cN2ebbOzry/NiHSDnXxGFz98Sg+MseRAHsiUEk4W7vDjPkH2YJ4fYZPb82oB3zNIzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727037;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t0Llw9N0pFc9H89HfeD6gtKPQwzOIjwkc1/ZLIv/R78=;
	b=eEI05VqJppkZ/+Qle4CmwanImciivfEso0AXkWu4s5BST4fgsI1+K8U4bLVor5QaOftB
	 5qnD8+4I8gUI191zuGF5gJyQQmrY4lgdY2cqWvYdS3/QmF0MkmEO1ASfAg4DxGG3J2oGy
	 PB3HOMiQOpJ44KJTXfZBk8e5ZXiuhl1AvELeshs/tZB+w00ORieQLFE930jO+OxZR0avO
	 nDKiCQ3ioqpBKiM26d722cMApd6CnYwKc0CXopbBGqkWAlO61B2gqHk3rJF0Sr89wdEtI
	 KUOXeuDgQkDuhlpVrVh/Q7k+X5Lyb6T7ZcZvFqhyRCjvDHZrUVyRTP51b0/RT9KaByg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNLRgMdZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C62606A31F;
	Thu, 31 Dec 2026 14:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PNLRgMdZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EBF31F000DA;
	Thu, 31 Dec 2026 14:23:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798727036;
	bh=t0Llw9N0pFc9H89HfeD6gtKPQwzOIjwkc1/ZLIv/R78=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PNLRgMdZAf4/Vh/Z20V+4+6RTcq814t9VJuEjvjhUU/ofpkHq2PNwij2517qKScuX
	 PGmOKWE3sNVUEi/SlrpNoXtgdRLarov213iH2DQhbMEM48g7O/Isb8Ypzh1spOG0+r
	 B7r/l7B53RJKlnik5fZc6LDFvvms1MhwFOqx8mTCHHMNY1TPj9VT/ondSUs/7kHqYX
	 fbeGqfgVIit09AbgUoX85TJkg6mlsOGybau0CGvAyHMuoPv4sQHNsA8w5yCS2OBB1X
	 qAsUkuthdHMXACRhcah+zghSAN2/IbkLD04FdKMW9wRuX4qEVoPBV7HBHQYBOAW8IS
	 eeSY4Q5BFrXMA==
Date: Thu, 31 Dec 2026 08:23:49 -0600
From: Rob Herring <robh@kernel.org>
To: Trijal Saha <trijalsaha2012@gmail.com>
Cc: brgl@kernel.org, krzk@kernel.org, s.nawrocki@samsung.com,
	cw00.choi@samsung.com, peter.griffin@linaro.org,
	alim.akhtar@samsung.com, sboyd@kernel.org, bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com, conor+dt@kernel.org,
	p.zabel@pengutronix.de, luka.gejak@linux.dev,
	linux-pm@vger.kernel.org, linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/4] dt-bindings: power: Describe the Exynos modem PMU
Message-ID: <20261231142349.GA387944-robh@kernel.org>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com>
 <20261231021553.365721-3-trijalsaha2012@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231021553.365721-3-trijalsaha2012@gmail.com>

On Wed, Dec 30, 2026 at 09:15:48PM -0500, Trijal Saha wrote:
> The host has to power up the Exynos Modems 5300 and 5400 and release
> them from reset before it can train the PCIe link. Describe the supply,
> the GPIOs and the connection to the PCIe root port. Only a Modem 5400
> needs its clock buffer to start, so the buffer is optional for a Modem
> 5300.
> 
> The PMU provides two resets. A power cycle returns the modem to its boot
> ROM. A warm reset keeps the memory of the modem, so that its bootloader
> can report why the firmware has crashed.
> 
> Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
> Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
> Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
> ---
>  .../bindings/power/samsung,s5300-pmu.yaml     | 119 ++++++++++++++++++
>  1 file changed, 119 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml
> 
> diff --git a/Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml b/Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml
> new file mode 100644
> index 000000000000..867fc100dba4
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml
> @@ -0,0 +1,119 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/power/samsung,s5300-pmu.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Samsung Exynos Modem 5300 and 5400 power management
> +
> +maintainers:
> +  - Luka Gejak <luka.gejak@linux.dev>
> +  - Trijal Saha <trijalsaha2012@gmail.com>
> +
> +description:
> +  The Exynos Modems 5300 and 5400 are PCIe endpoints that have a PMIC and a
> +  clock buffer of their own. This node represents the signals and the supply
> +  that turn the modem on and reset it.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - samsung,s5300-pmu
> +      - samsung,s5400-pmu
> +
> +  vsys-supply:
> +    description: Supply of the modem's PMIC
> +
> +  enable-gpios:
> +    maxItems: 1
> +    description: CP_PWR_ON, turns the modem's PMIC on
> +
> +  reset-gpios:
> +    maxItems: 1
> +    description: CP_NRESET_N, resets the modem completely
> +
> +  warm-reset-gpios:
> +    maxItems: 1
> +    description: CP_WRST_N, resets the modem but keeps its memory
> +
> +  pmic-reset-gpios:
> +    maxItems: 1
> +    description:
> +      PM_WRST_N of the modem's PMIC. The host sets it high before it turns
> +      the modem on, and low after it has turned the modem off. For a warm
> +      reset it is set low while the modem has power, before CP_WRST_N is
> +      released, and stays low until the next power cycle.
> +
> +  dump-gpios:
> +    maxItems: 1
> +    description:
> +      AP2CP_DUMP_NOTI, tells the modem that a warm reset is for a crash
> +      report, which the bootloader makes from the memory that was kept
> +
> +  samsung,clock-buffer:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      Phandle to the S5910 reference clock buffer on the SPMI bus. A modem 5400
> +      needs it to turn on. A modem 5300 only needs it for the low power mode at
> +      shutdown, so leave it out if the host cannot use the bus.
> +
> +  "#reset-cells":
> +    const: 1
> +    description: |
> +      0: power cycles the modem
> +      1: warm reset with AP2CP_DUMP_NOTI, which keeps the memory of the modem
> +
> +  port:
> +    $ref: /schemas/graph.yaml#/properties/port
> +    description: Connection to the PCIe root port
> +    properties:
> +      endpoint:
> +        required:
> +          - remote-endpoint
> +    required:
> +      - endpoint
> +    additionalProperties: false
> +
> +required:
> +  - compatible
> +  - vsys-supply
> +  - enable-gpios
> +  - reset-gpios
> +  - warm-reset-gpios
> +  - pmic-reset-gpios
> +  - dump-gpios
> +  - "#reset-cells"
> +  - port
> +
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          const: samsung,s5400-pmu
> +    then:
> +      required:
> +        - samsung,clock-buffer
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/gpio/gpio.h>
> +
> +    modem-pmu {
> +        compatible = "samsung,s5400-pmu";
> +        #reset-cells = <1>;
> +        vsys-supply = <&vsys>;
> +        enable-gpios = <&gpp12 2 GPIO_ACTIVE_HIGH>;
> +        reset-gpios = <&gpp12 3 GPIO_ACTIVE_LOW>;
> +        warm-reset-gpios = <&gpp16 3 GPIO_ACTIVE_LOW>;
> +        pmic-reset-gpios = <&gpp8 3 GPIO_ACTIVE_HIGH>;
> +        dump-gpios = <&gpp16 1 GPIO_ACTIVE_HIGH>;
> +        samsung,clock-buffer = <&cp_clkbuf>;
> +
> +        port {
> +            endpoint {
> +                remote-endpoint = <&pcie_port>;
> +            };
> +        };

This is not how we handle PCI devices needing extra power/reset 
controls. See existing QCom (and probably others now) examples. There's 
a whole subsystem for this.

Rob
