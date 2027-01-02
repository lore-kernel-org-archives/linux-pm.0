Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798881307;
	b=hRjbCPNYPRPhzOM8fUZbDFLPfpYU0w3i1zpqyL3xt83qDKd61XZmlMJ5KhPL18emw4s3
	 CfIvVGIrTfxVwWVAmIjAdCNoH+7KQBc5O6LxU1Gogf2y9Js3coUThV1e5Ly60Os6jl8fY
	 IDYwknwuv1Z5b/09zqQXJsp2ldCesXAsACvAArFn/bKHmqbdhqqP/JtbpU+g+H+Eizd3C
	 CcgOTVeUqvCp9Tx2KeaO4Yw0ySOWYjCcF4HVPr8aVzMMXAfC54WqH+FLCDZ9CyAk+asFq
	 yGuxZdhGu9dD5CDEa2TLOsXGIBjyTQtPsUYKxLgG9TmlFCs/O/n99PyfinEZ0M1nLvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798881307;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jc8WGQYPaXeS2odlPOKUZg1WeUvYn3cwo/r6sRvZy7U=;
	b=zZoDJbjjhCV8qn4N00PfDN78JXmr0m75gzNyB2ott2ik0nVTIjplOnJ6WQ0iCJ92siCi
	 aYOsaoFAs2cKUtvYMU2BY84kvtZMzW7UA9OJRc5DsZ9mQ7nQsZLevvEsKXXPiZ0p9WMmN
	 nLw3Mj2I2b1vN/iS+MeF32Yb6TOD5KqxkoqxO0nqHN96+5q1qsUby37jrQWzrcDNY6l4J
	 2XtWwuOucepgfySLt1sCwAZwrqCjATukfeRtCnneG/AblmEwFln/dRCxzrvzgMTzRV7Sz
	 Ri/87lWq6wx6cLZ0sWZ0Bv3BMsVSi8xwPWpxjH/sO6ueU6Ob7ObW1Xh+/WJgQLdR+gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLojSESe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C2F606A31F;
	Sat,  2 Jan 2027 09:15:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LLojSESe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 857FA1F000CA;
	Sat,  2 Jan 2027 09:15:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798881306;
	bh=jc8WGQYPaXeS2odlPOKUZg1WeUvYn3cwo/r6sRvZy7U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LLojSESelsknqZnvg4Yv9EmWqulxpFcNuckZKMGq36D9Gs8XWgpMCJ4LdME4T1fUq
	 Ui+WdyGo5Pe3c16N5SqALUUWPJL2O5U0RL2oDpUkTnYOP6crUTjiHRMcLABagPXImk
	 fPfPEUQAiBDum3IvgxpGikLMgq0KRy684wrViMXRT4yOmyPQ6jlukJCBLD8hXFBSf8
	 6FsgEKYYDZlhJASFlRsEOxpmbXiIw9uCNCSQ8lMBAPLw6FojwTZZN5RgEhMYsD+Gmj
	 wFI6nUVt8TgLN6cprbWI4mnTPi2yNwlsh0QtJ+bLpWd84/XbDp/pLx2+XTCPhCCk+a
	 j0qL2cU213k7A==
Date: Sat, 2 Jan 2027 10:15:02 +0100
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
Subject: Re: [PATCH v3 01/10] dt-bindings: iio: adc: Add "qcom,adc5-gen4"
 property for ADC channels
Message-ID: <20270102-horned-micro-cormorant-b7b1d3@quoll>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
 <20261231-pmic5_gen4_adc-v3-1-e0a9dd66e52a@oss.qualcomm.com>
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
In-Reply-To: <20261231-pmic5_gen4_adc-v3-1-e0a9dd66e52a@oss.qualcomm.com>

On Thu, Dec 31, 2026 at 03:07:31PM +0530, Jishnu Prakash wrote:
> PMIC5 Gen4 ADC is similar to PMIC5 Gen3 ADC, with several changes made for
> improved performance, mostly at the hardware level. The main differences
> are increased ratiometric conversion resolution (from 14 bits to 16 bits)
> and increased bit field width for PMIC SID (to allow communication with an
> increased number of PMICs, supported on latest SoCs).

Sorry, no, all this, as I explained you at v1, is implied by the
compatible.

If you claim that the SPMI bus master must talk differently depending
what is on the bus, then it's the property of the bus, not "adc", IOW,
you should have defined the property both in the PMIC schema for its
children and in the children schema (and named accordingly to match the
bus property).

> 
> In the Gen3 ADC topology, the ADC peripheral on the master PMIC
> communicates with ADCs on other PMICs. It is possible that some of these
> other PMICs have ADCs of a different generation and may need to be handled
> differently (for example, on SM8750, PMK8550 is the master PMIC with Gen3
> ADC peripheral and it communicates with PMIH0108, which has Gen4 ADC).
> Add the "qcom,adc5-gen4" ADC channel property to indicate that a channel
> is of type Gen4 ADC.

Best regards,
Krzysztof

