Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804456;
	b=1PKlNAcYvn+RDyb1LxPo7nOg9vKX7OSb9cJMQTixpXFINSVSFX8xZ9C0dQcuFpGfOQiV
	 sKGDNYcr3vUiyuM3aCn1qcWYxXzasro3Ugmu2AVz1lRgq+lwNy57FpBEZe05jrRbcK9J8
	 FnoSJ1F2rCOoTOQkn0i/CQJw3b70pB3NthiAWBTrzjXeBCfaZZy2UvDb0qMAevxO5hg3+
	 hUbs2nV3yPp6ZBYfUPNSJxyHKSABisBlmnxjfOhrVgBSgZU+Q+oMyM9d+TiXd2dJ08ncx
	 eRt2F4PJ6m7w5fn/AS54N9jW3aRUJWT2GZLApgqmLJAarem0/4VZ+pbBLcZW1VlV4wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804456;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=z4e49SAjJ6y5mUPPq3EBvH9dCFZSsdxNEC+m5KHOuQI=;
	b=H0I+NjHMRcvEEqIbRlOYeO08hZprEkAT5rbql3cobqV2t4UsCvAKgterG+f1oTO+9zDE
	 XyY/wP3T7+GaXLkOJzg9saII/fI883+8DT2HUNr7DslVWOh0dXkNQcr5ab/y7Sn6KQHvn
	 mOnDU0FI+waEWrpg3EbE2xkDQSBhHAlFSx58Scq2j2Xzp7SRld6ut6tZ+8W63sO5FsCQb
	 HCsJ9MDgnONc1mG9BO9lOFQb2iht4/x6dwHF+z0TKHKOfJdGMdsD1+72+lES7PbUiWN+G
	 MgeUpf1X/L2QyDW1acyBwSvXLohc/POKUIH326cpLy52d7EQMiZRRdD8ykUOTX08SMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VU7PcLN/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBCFF606A330;
	Wed,  9 Dec 2026 08:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VU7PcLN/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2572E1F00A07;
	Wed,  9 Dec 2026 08:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804455;
	bh=z4e49SAjJ6y5mUPPq3EBvH9dCFZSsdxNEC+m5KHOuQI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VU7PcLN/aElFP04K1AtdZMywcWQJI53NQbz229DJdom3FbzGkSbu2/oAKI/jsaVjb
	 Lun09IFQ3QMrrDFfgbVAOEQgL1VwpFh/v34mDNtuKNRIoemwrx0m8f8+VA84w3GP0N
	 RTUJjPHSRjPRicuMgpZUeK82ALiLAKNT/fkwRK11+C1aH/eCRrW/P8dV6H5oNLD0TW
	 N4HwoItE+9QVaxg6RPU7tIwSoWnrBE3g2F+j2Rxor8CU7DgXGFSS4jqIoLIIlIqGUT
	 Ycrrt3XWI3XXEckmSn+aJueGapWa5USVLOrwIAPEmNra1TXqO4jQV7Np4casxWGEgh
	 yB2xQXOlCL6pA==
Date: Wed, 9 Dec 2026 09:20:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, 
	Alexandre TORGUE <alexandre.torgue@foss.st.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Linux STM32 <linux-stm32@st-md-mailman.stormreply.com>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/7] dt-bindings: power: st: add STM32MP PM domain
Message-ID: <20261209-transparent-imported-husky-53b2bf@quoll>
References: <20261203171721.1525015-1-patrick.delaunay@foss.st.com>
 <20261203181556.v3.1.If3d55e03486413ca40ac73f9bf07046e76a00f0a@changeid>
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
In-Reply-To: <20261203181556.v3.1.If3d55e03486413ca40ac73f9bf07046e76a00f0a@changeid>

On Thu, Dec 03, 2026 at 06:15:59PM +0100, Patrick Delaunay wrote:
> Document the STM32MP D1 functional-dependency power domain.
> 
> Some peripherals assigned to CPU1 rely on RCC clocks that are available
> only while the Cortex-A35 cluster is active. Model this dependency as
> a child of the PSCI cluster domain, which represents the PWR CPU domain
> powered from VDD_CPU.
> 
> The D1 domain does not control a separate power switch. Device wakeup
> routing is handled separately through EXTI1 and the retention power
> domain.
> 
> Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
> ---
> 
> (no changes since v2)
> 
> Changes in v2:
> - update commit message
> - update binding description
> - move additionalProperties after required
> - rename "power-domain-d1" to generic name "power-controller"
> - remove "generic" in binding title
> 
>  .../bindings/power/st,stm32mp-pm-domain.yaml  | 48 +++++++++++++++++++
>  1 file changed, 48 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
> 
> diff --git a/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml b/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
> new file mode 100644
> index 000000000000..b4118e1e5a38
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/power/st,stm32mp-pm-domain.yaml
> @@ -0,0 +1,48 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/power/st,stm32mp-pm-domain.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: STM32MP power domain
> +
> +maintainers:
> +  - Patrick Delaunay <patrick.delaunay@foss.st.com>
> +
> +allOf:
> +  - $ref: /schemas/power/power-domain.yaml#
> +
> +description: |
> +  The STM32MP SoCs contain a D1 domain for PWR and RCC, which defines the
> +  devices assigned by RIFSC to CPU1, the Cortex A cluster powered by VDD_CPU.
> +  the devices in this domain are functional and clocked by RCC only when the
> +  cluster domain is active, not in Idle state. The devices in this domain are
> +  not powered by VDD_CPU and are wake-up capable in Stop1 low power modes.

Same comments as before, as previous explanation was unreadable. Please
respond using "normal" email clients, so text is properly wrapped.

I understand zero from this:
https://lore.kernel.org/lkml/7493faea-092a-412b-8332-8fd68d20057e@foss.st.com/
because it is just one big flow of text.

This device does nothing, your drivers do nothing. Express the
dependency of devices on final power domains without intermediaries.

Best regards,
Krzysztof

