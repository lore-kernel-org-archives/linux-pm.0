Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800506;
	b=EGARmmrdAX9P6FJTEx2/p38OLfxFmnmuByzHTOR6BGEwwD11yHSybxlgMMJZH4ynutaH
	 27xjCZOzyy69l+sNmk2W6dI58SjG95ZXbBbt+bTRcy+wPMI4DWOQFl4S3UfpiA9tpO4fO
	 kL0aZPN2aSgou7+UxLvwMoBzL57fieEn3g58cJUEOqe+A/FGHQSSBZDpbIIua0W0XymtN
	 rdWG7eUmbhJomre3iYtYo1IC+oa5XK0Uf9B5cSJ8i66f65k2dfmxeSA+2K8+1dk56iCBA
	 akPZGjk07cmKydDcnYoRkqg2fxu9Zrk7qCecqrSdiWxxoHI1fdc7T4VdL2y/D6EdWew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800506;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8qT3Cf1QCz6E4XyJ/6ruRuMk6kpQ96EWz/eBhCZ/BlU=;
	b=lBNLkYEgcXdlVffhpxdfoDPRyq85JTjQnSv9pAHVWKfqrWjSJgecXcmzYZ9VTiHndiR/
	 4IfEH/I5pkOj+Y5XP7iy0BYS1BRV4+72GiiYHnOo8XB3UCtJc2kF/bNe/6xQM6IOMJG5a
	 /x9P/bHLauYPveCBR9Bi6E4sWRyODlTcQmjQeursqyRCFy18Tja3JMbi1Ndc2IY9No+1m
	 cEReFJ37VYQp8FbGZBMgXFq1xZsei0LFFldAPH0JmtMPbmNUJvxhG0gTVXMjMr3uvqPNm
	 WcE0NdTQ7J/otFhYhH1jDaCAPro/M70jcFc16ITliY51HiVQimD7YKRSVGh2nzz9Aww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ed4yYAcD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B274606A32F;
	Wed,  9 Dec 2026 07:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ed4yYAcD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11F0A1F00936;
	Wed,  9 Dec 2026 07:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800505;
	bh=8qT3Cf1QCz6E4XyJ/6ruRuMk6kpQ96EWz/eBhCZ/BlU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ed4yYAcDfaWAT/EC052rfXnRD/gX4YK7eBtm2r6Z2W+Q0EoHVIXckIxqRQukkarzC
	 tnNp0HnDjwpeeaIojDItpuwLAvF81FTY3X3Jebk37Mt0FbQZat0Ok19Pxv7PUyibbo
	 UirCt5TNWqVYoSbbX/F46mn3UBdt0HVsWduH5dIzKL7IAxb3dDIFDpg/s75vNcK8WH
	 m2zcHby512WjoQWXqxJrwM+9dSXryKQo7/8+wDc4jjxP1i7Vxl+tWodfG+vy8XMkkl
	 vegIhFOGusMHqcaEqEyK9QZGHHFG0O8+IU5sBP8VhF3sLSidfHwEG5Pc08cWt7ccFU
	 lywfzFcwuo1kg==
Date: Wed, 9 Dec 2026 08:15:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Val Packett <val@packett.cool>
Cc: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: interconnect: qcom,msm8998-bwmon:
 Document SM8150/SC8180X BWMON compatibles
Message-ID: <20261209-nice-silver-starling-15a6d6@quoll>
References: <20261207183918.284220-1-val@packett.cool>
 <20261207183918.284220-2-val@packett.cool>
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
In-Reply-To: <20261207183918.284220-2-val@packett.cool>

On Mon, Dec 07, 2026 at 03:39:12PM -0300, Val Packett wrote:
> Document the SM8150/SC8180X CPU BWMON, compatible with the SDM845 one
> (v4), and the LLCC BWMON, compatible with the SC7280 one (v5).
> 
> Signed-off-by: Val Packett <val@packett.cool>
> ---
>  .../devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml  | 4 ++++
>  1 file changed, 4 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

