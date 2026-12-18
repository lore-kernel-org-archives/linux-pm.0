Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578108;
	b=4dcfmMz6l60OAuj/heANQkgFm0l99u3Th3xs95VzhbTOUHfNM3MCU+vQGHHYgdzYSD3p
	 0pyt2vqu1grz9b4xw6XjlLfNKLN+HenuAJNO9bwqaBDPctL+b+edw5bGU0IrkAsuF1bxy
	 S0IHl+/ClMXp/aK0fwvOICcAXhLMPS7ir/uHpyZDZpVf3xxi+GVV5JeEo/WQ/I20BUUYg
	 4Fcg1xDKlVxRy0uwqQCu6fCxwWJzANdCI0IEP9QMxkSAZORn93TYHzRQFDmoGKYen8vUb
	 eW6aLqxLhKAZRx61rqbaVokTmxPNRlO6mi134Xl2xm7Jy7e/LR3DDzIV6nbKCUFSYsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578108;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bJtbQTYB/QBeMw1zype/hn4sWIjY4J9QNCWzJRNYFyw=;
	b=Gi3J6QAnSNh6wPYLiw3rmfxTLLMYd1UWenHRB0y919LZ5930USK6qe6bqENkbf2pDjGO
	 37iDHqtPwz5Stg3OgBM21r52cFDxqVotzTn+xB9KXnHz804/4b9ml4fLQwRdTXce+O5u2
	 cXomvM8HGC/VLqv1wTY/Zb+qWM+FzBi3PeHKoJanKzSS2HaYjJgH3UXPBYT8Y+Gg14YrV
	 2aagf3Wh6zdyGlQmn9cH05/Bx5wXBLW/X7fXlLA5Yeocw4pYY6Gpv1EoNdnz+8tsTla4O
	 p+cM4RE5HwQWnJscjXZ0GMrRSPgFB5RaomAj0OcBVDlX/Z54J1qKEvmSpfaxhXu02IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HFfx/1Vz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F37606A32D;
	Fri, 18 Dec 2026 07:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFfx/1Vz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CB7A1F000D9;
	Fri, 18 Dec 2026 07:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797578108;
	bh=bJtbQTYB/QBeMw1zype/hn4sWIjY4J9QNCWzJRNYFyw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HFfx/1VzFHEUvw8d9KOHpGlf53HHsHbQFN+vGU8PeK1kjf/MNQrSUjUlj91hpWMQ1
	 8nAwABJ8JW6qcptlizhZoYUn8+8zQIP2pdKMXd87RkCB44H0q1tAS6Rp48leSIT8Ha
	 KgPI1xsysdAGJoMaDtTFB5k8erQNZOcLIu4uXEaa7pIfw4vFTjauhNNOewtz9jjK9k
	 wrOrEG2zH52sJgavrqvVSPbEYpEiMA8n5e8ckhbnYCVA0F3wN4oNEOpB9mTqkExBNA
	 LLp09hGj8VAL7UeMo97gK2AgyB47geJIpXcsPZSiQkCC+NQ/A/nwYbOtUx+5tGx5Zo
	 b9Whyodp/E1uw==
Date: Fri, 18 Dec 2026 08:15:05 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Cc: conor+dt@kernel.org, Vikram Sharma <vikram.sharma@oss.qualcomm.com>, 
	bod@kernel.org, djakov@kernel.org, linux-arm-msm@vger.kernel.org, 
	konradybcio@kernel.org, Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>, 
	robh@kernel.org, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
	abelvesa@kernel.org, linux-pm@vger.kernel.org, linux-media@vger.kernel.org, 
	mchehab@kernel.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	krzk+dt@kernel.org, Prashant Shrotriya <pshrotri@qti.qualcomm.com>, 
	andersson@kernel.org, loic.poulain@oss.qualcomm.com
Subject: Re: [PATCH v2 01/10] dt-bindings: interconnect: add the Qualcomm
 SM8250 Titan camera NoC
Message-ID: <20261218-scrupulous-aloof-robin-fd8e0f@quoll>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-2-atanas.filipov@oss.qualcomm.com>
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
In-Reply-To: <20261204075339.4077387-2-atanas.filipov@oss.qualcomm.com>


On Fri, 04 Dec 2026 09:53:30 +0200, Atanas Filipov wrote:
> Add the binding of the SM8250 Titan camera NoC. The camera NoC connects
> the camera blocks to the multimedia NoC and DDR.
> 
> It is an interconnect and not only a clock: each camera block has its
> own ports on the camera NoC, and the votes on these ports set the
> camera NoC clock rates and the rail level.
> 
> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
> ---
>  .../interconnect/qcom,sm8250-cam-icc.yaml     | 149 ++++++++++++++++++
>  .../interconnect/qcom,sm8250-cam-icc.h        |  21 +++
>  2 files changed, 170 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml
>  create mode 100644 include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




