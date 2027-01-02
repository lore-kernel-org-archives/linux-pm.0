Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798881388;
	b=b0dJfnSz+tbOH8KZcW56qntvjYPp//FN1UPXozNtY+bJxGvx2wZM+IiptaGrPenpSVkX
	 bOeGQk5olVjzNboRcgR71U2gdLT2Ir0TjZN/OVv0tUVZemZWzy27MadsVWUVKSR03lCIN
	 EMR9yRoZA8nF2ZKog6buQZ9q1uiwGtWHZlw3iXuf6uFSNy3vm+ZOsa+jU0QGsjOAjkn3/
	 HgyJlFztvWn0qPxDZpvGJA20jPVG1y6oQjCeApQ6nu5k8euXVDtsD+gBItPC5YRTyGqgT
	 YVzSIQf9b+X5+QdwKl21QCU6ftjQHk6M8bddF5CtPbMMZqG0QgLttAT0VY/47PZCeEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798881388;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=opQDRTwY+70t3T1yDM34O4Sl9nh7M6wlqbiZPWguTFk=;
	b=0OVCFPdAvfyWwU8+8r93dFuia2LBnDi8Z/xjjNZl8HEcu3gsrXUN2xya6GXPB1GNKZRf
	 EiJk8OtX3IQH72uLe8RPhOas3MzXbDWihKEKP7QSzBjwLlhDgXXDEfuB8n9ORjIWBvdhI
	 Z6rxUJD2mtp23KXBFG+pdWZFSVFnZGEuGXP0KUX+aZa76KLZ+riXTAAfBlfy4xOsnLifO
	 rZLnQ0PPuCxtlpQfdoZfH8J0nbJsLHINYCh+UXk3dzcAZA6UiipBe8tiA1XDuerW3cZWQ
	 WDXklW/k9GJB91SNHy8pBFZ4vnTKKKWz+iTNOQ6kA8m5WXh3D8/q14PBP+lCvY2a6/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUvE9+XM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE007606A31F;
	Sat,  2 Jan 2027 09:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUvE9+XM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71F7C1F000C4;
	Sat,  2 Jan 2027 09:16:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798881388;
	bh=opQDRTwY+70t3T1yDM34O4Sl9nh7M6wlqbiZPWguTFk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aUvE9+XMgVUsSJJ3vvgZsmJ1rtweN089QxTJR+ETR26PxSXqPdehIjdDMFBaQWBPk
	 8SFPmzVDJf4jiSzbyCCCkCmeCFRi18jRa0PKEQzoVj1x/QEKPSyfPH173a8l8k+AH2
	 X6eMMiUUq605mHYQA4bXDOI6x2aTy+9AjlfrikQ5jK9t66jNq8ZsUZc93PcstfaLSp
	 hAamaI8yUoLiCfaQhpRaej114zc2HUOKbMw+wsJrxnxiSUoWAiwsHOkIxYCKPw3QRR
	 OJTphv54qlVy4DybF3NznQbfiz33T2bV7wNPPxbylv5aCYpQ8B7fadNSomQBER5/5H
	 /SCNlFcfrbtcg==
Date: Sat, 2 Jan 2027 10:16:24 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, linux-iio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
	Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>, 
	Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>, Priyansh Jain <priyansh.jain@oss.qualcomm.com>
Subject: Re: [PATCH v3 09/10] dt-bindings: iio: adc: Add support for QCOM
 PMIC5 Gen4 ADC
Message-ID: <20270102-fortunate-piculet-of-defiance-fb127a@quoll>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
 <20261231-pmic5_gen4_adc-v3-9-e0a9dd66e52a@oss.qualcomm.com>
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
In-Reply-To: <20261231-pmic5_gen4_adc-v3-9-e0a9dd66e52a@oss.qualcomm.com>

On Thu, Dec 31, 2026 at 03:07:39PM +0530, Jishnu Prakash wrote:
> At present, support is present for Gen4 ADC channels under a master PMIC
> with Gen3 ADC. Add a compatible string "qcom,spmi-adc5-gen4" to support a
> master PMIC with Gen4 ADC. ADC channels under such a device can be
> considered to be of type Gen4 ADC by default.
> 
> To support any exceptions (Gen3 ADC channels under a Gen4 master), add the
> "qcom,adc5-gen3" ADC channel property, analogous to "qcom,adc5-gen4", to
> indicate that a channel is of type Gen3 ADC.
> 
> Add constraints to ensure that "qcom,adc5-gen4" and "qcom,adc5-gen3"
> channel properties are only valid if the top-level compatible string is
> of the opposite type. A channel without either of these properties can be
> assumed to be of the same type indicated by the master PMIC's compatible
> string.
> 
> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> ---
>  .../bindings/iio/adc/qcom,spmi-adc5-gen3.yaml      | 39 +++++++++++++++++++++-
>  1 file changed, 38 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
> index baa1e5d76e1f..cb161a234a54 100644
> --- a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
> +++ b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
> @@ -21,9 +21,14 @@ description: |
>    All boards using a particular (SOC + master PMIC) combination will have the
>    same number of ADC SDAMs supported on that PMIC.
>  
> +  PMIC5 Gen4 ADC is similar to Gen3 ADC, with some differences such as
> +  improved ratiometric conversion resolution.
> +
>  properties:
>    compatible:
> -    const: qcom,spmi-adc5-gen3
> +    enum:
> +      - qcom,spmi-adc5-gen3
> +      - qcom,spmi-adc5-gen4

You added "gen4" in the first patch, so I don't understand why you
duplicate this.

>  
>    reg:
>      items:
> @@ -92,6 +97,38 @@ patternProperties:
>            handled correctly.
>          type: boolean
>  
> +      qcom,adc5-gen3:

So we get also gen3 now? There is compatible, gen3 property and gen4
property. This goes nowhere.

NAK

Best regards,
Krzysztof

