Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307751;
	b=xIoXSfh0YQZcHNu76+6rSCT9fNbDpuNw6/cKTegJ6h8NkoN6KEqAIbdIKiYDvACxD+oE
	 CZ8y2l2NYXUW/IfPXjDTNcoqioztaMwZHAhc86Vxd4BaJe9h10uq0CsRPqjs0gt+fWCiH
	 2hnLouaxyWtvKzNOjCFSc+9OPwYSTR13ZjI02PVu6WaRLtrOHVqkoGkDl/Ay9UK6lpxBg
	 d9ta5Tkul+masdmHwW5ge0DB5oRxl5PzEfVVwB3Wi/lHAffqRcqFmX5l4oIwtA2mnHXWF
	 RzlituuCwh8rnkchVMDr69+QM8oQqzVJGkSrPHlKa8qCMqJD349OFBspdnX6QEzPZgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307751;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=EYfA6dPa4wqsu1uhpPctUUw9ZIUYzcZ4h48ymOum1i0=;
	b=kGkt2/XUAVgDQZIB5XITCuo6f6PCoWYIQp6myxfQnWyMX9GMzpYVH70/hVj/aRdDpEip
	 LvA6lrPteoGaA/686TNdmWpD4PiGoHcRBZ1DGin+SJmz3WLcvHgsjRe66AAIOHts8r/oe
	 K6Fnc+mBVzEr2xqrBtNipMHeEOSJ+Qa2KR9i7vlWFJUPRbOUqKAs/02jfEwoOHHSMPVfT
	 8EBk/e1CeJyEhs+iUlRKguQ7NobnBKlzcOsNupLLxFOFr+LfykwhEhvCl6tPnfKNtKf74
	 JxDVTpVRmJAQPea9OUISMnIa9zPoWG42xn3h6zUmLNCIjwuGBWzfN7Rxpwa8hWOuzVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPdiJFio;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C3D606A33E;
	Thu,  3 Dec 2026 14:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPdiJFio
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3516E1F0092B;
	Thu,  3 Dec 2026 14:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307751;
	bh=EYfA6dPa4wqsu1uhpPctUUw9ZIUYzcZ4h48ymOum1i0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=RPdiJFiovIwSF806WR03+rCIUBGJVUSS2kD2teHnlDJTi/r8qK03oEI4doCfJIXft
	 7QURSWj63uhO1udLJFrRue+5cassHTIHflm3SdbTBvciSEQe8AAmeL04UdSRXQa69Z
	 m+BUx20fnD7yh4FBomLLULGFeqEYvcfJ/OWOfrjQkS9kz4knNdIortQFYCHMnRFV4t
	 rm1W322j4zUydbWbQhQqD3RR3LgAOy7TKzvPtM0ZsSpP4ciXxnBKgNE9kX1VlIr3jE
	 bqU729/fXQg1Z/LLZj//xgKHQ/oOgWbIsfWUcbDTYzuWb+YE1JM7B6XahUr7LnMY9M
	 zX5XNN4mKLF9w==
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
Subject: Re: [PATCH v2 1/3] dt-bindings: soc: qcom: pmic-glink: Document
 battmgr-interfaces property
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-pm@vger.kernel.org, raj.aryan@oss.qualcomm.com, 
 kamal.wadhwa@oss.qualcomm.com, jishnu.prakash@oss.qualcomm.com, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261201-add_dc_in_support-v2-1-ce0714828365@oss.qualcomm.com>
References: <20261201-add_dc_in_support-v2-0-ce0714828365@oss.qualcomm.com>
 <20261201-add_dc_in_support-v2-1-ce0714828365@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:22:26 +0100
Message-Id: <179630774680.127483.13867571938163965143.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-01 11:30 +0530, Rakesh Kota wrote:
> Document the "qcom,battmgr-interfaces" device tree property for the
> PMIC Glink battery manager node.
> 
> This optional string-list property names the power-supply interfaces
> (ac, battery, usb, wireless) that are actually implemented on a given
> board. The pmic-glink firmware is generic across qcs6490-rb3gen2-based
> targets and exposes all four interfaces regardless of what hardware is

I don't understand reference to the board name. The board - RB3Gen2 -
has FIXED hardware, thus interfaces are also FIXED.

> actually present, so boards need a way to describe their own
> configuration. When the property is absent, all four interfaces are
> registered, preserving existing behaviour.
> 
> This replaces the narrower "qcom,batteryless" property: a board with

There is no such property, so how can it be replaced with this?

> no battery and no wireless charging hardware, powered from a 12V DC
> adapter, can now list only "ac" instead of relying on a MAINS-vs-BATTERY
> boolean.
> 
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> ---
>  .../bindings/soc/qcom/qcom,pmic-glink.yaml          | 21 +++++++++++++++++++++
>  1 file changed, 21 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
> index 8ca057c4e3e6..4204df0fa4fc 100644
> --- a/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
> +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,pmic-glink.yaml
> @@ -80,6 +80,27 @@ properties:
>        - const: charge_limit_end
>        - const: charge_limit_delta
>  
> +  qcom,battmgr-interfaces:
> +    $ref: /schemas/types.yaml#/definitions/string-array
> +    minItems: 1
> +    maxItems: 4
> +    items:
> +      enum:
> +        - ac
> +        - battery
> +        - usb
> +        - wireless

Don't we need something generic? How other devices handle missing power
connectors?

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
