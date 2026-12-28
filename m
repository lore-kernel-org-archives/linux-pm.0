Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438782;
	b=dNyVjGfoSNNOZ5JfJES4ZmuLd422Yj6vOvFkgOahtI1jgiHI/n2+QWwUV39f7A2y/C8H
	 xAoMg2RhM8yrQgIMPcqwCXPhzF9xD4zpu6SH5oljDb2N3erwMoL3+ljNtFpeS0ZxNVpLJ
	 e1a/A+AFgHVJxSOcMW7fDQgDxOtXuV5V+pVVjKv7w1OkWUM3enhwpwDua9/qroClGK6zF
	 n1R+ZCboQKgwd2pudinPqFxsq2I8SlSltvRLUOpFQVXTUwCw8raktarpkeFtd+VgR98RO
	 TJs6gHbJe6SgIc4FFzT2BZwkM8xDJgsx99lwPFGcyEaSBoH5xtolagb0zNCZNN5Np5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438782;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BEawggdjOLlcTE8M6DjYZPrPc0ZsWsqAsMYwdo3NDfE=;
	b=E/aB/pitsaggDvnBiK/golNaFgnwRuy4Xq6MmFOXMBbPjKB5o8PUtnG+T+e5U9hpDepd
	 NH0jUmD7P1YXzwdO0fsPPuzd/RhVceeTooH/QRMUWEpOs/YXN1IBxnvFghFzbjRJNoYQx
	 8FTWFSjOUWj+0W/FyW/UimD60skWyypAHuXLrHZhbJ4PHM9b9I2F9Sb/xj2Vfyze580uk
	 vY2o+VwLMFgQr+BadpAXIdk/HVd0AupWBVMzMYJ7vPas244IjD8uZ2+GDXsnwqOLA+Vly
	 2k7LO2/l+ilT1MbuslVgr4pz9pzplMw75gaJSo3WMFpRhFVkRmH4LhEOGTiB1Nmsevw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyRM8Hc5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8259D606A68D;
	Mon, 28 Dec 2026 06:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyRM8Hc5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8296D1F000DA;
	Mon, 28 Dec 2026 06:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438782;
	bh=BEawggdjOLlcTE8M6DjYZPrPc0ZsWsqAsMYwdo3NDfE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oyRM8Hc5Ywe8NeP1SEyEAjiV9rzR1xTfnwIhTyeHndB19hnPSK5/ejeWPU6qGEKXy
	 smi4gbar481cdpi+Ps3dnkHkKsQ36FKF99fSpYEo07bOsSi3IkX1iUZ8rWVS7N2Ozc
	 QoOBBLYRHqgt5k9xIkVbU6uxVJVe8yDG2kb/cLunnIhIHeHGRcSOUzTgBW8vhvtfjl
	 veVDRHDpsrd24d3+yhiAIQv5APrrPtECcBA2+ySK8WMbSue4VI0k2E4fNna7h1QBTI
	 uQaOpCdh+PZiA8Kycan3jZXr5YstqXp04hPDj1I3aeSXAkDhpfkOv5BwF/K7QCVGvr
	 4yH1xtzOikTzw==
Date: Mon, 28 Dec 2026 07:19:36 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Robert Marko <robimarko@gmail.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, ilia.lin@kernel.org, 
	rafael@kernel.org, viresh.kumar@linaro.org, zhongqiu.han@oss.qualcomm.com, 
	ulfh@kernel.org, lgirdwood@gmail.com, broonie@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-pm@vger.kernel.org, Julius Bairaktaris <julius@bairaktaris.de>
Subject: Re: [PATCH v4 1/7] dt-bindings: power: document Qualcomm CPRv4
Message-ID: <20261228-huge-potoo-of-pluck-8e93af@quoll>
References: <20261224164554.970498-1-robimarko@gmail.com>
 <20261224164554.970498-2-robimarko@gmail.com>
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
In-Reply-To: <20261224164554.970498-2-robimarko@gmail.com>

On Thu, Dec 24, 2026 at 05:44:32PM +0100, Robert Marko wrote:
> Document the Qualcomm CPRv4 voltage controller and APSS power domain.
> Describe the IPQ8074 calibration fuses, including the speed bin and fusing
> revision, and the APCS array power mux control. Describe the optional TCSR
> register that reports the firmware-selected CPR mode.
> 
> Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> Signed-off-by: Robert Marko <robimarko@gmail.com>
> ---
> Changes in v4
> - List clocks before interrupts in the example.

<form letter>
This is a friendly reminder during the review process.

It looks like you received a tag and forgot to add it.

If you do not know the process, here is a short explanation:
Please add Acked-by/Reviewed-by/Tested-by tags when posting new
versions of patchset, under or above your Signed-off-by tag, unless
patch changed significantly (e.g. new properties added to the DT
bindings). Tag is "received", when provided in a message replied to you
on the mailing list. Tools like b4 can help here. However, there's no
need to repost patches *only* to add the tags. The upstream maintainer
will do that for tags received on the version they apply.

Please read:
https://elixir.bootlin.com/linux/v6.12-rc3/source/Documentation/process/submitting-patches.rst#L577

If a tag was not added on purpose, please state in the patch changelog
or cover letter why and what changed.
</form letter>

> 
> Changes in v3
> - Set #power-domain-cells to zero for the single APSS domain.
> - List clocks before interrupts in the schema and group the
>   Qualcomm-specific properties at the end.
> 
> Changes in v2
> - Document the speed bin and fusing revision cells and the optional
>   qcom,cpr-mode register in TCSR.
> 
> v3 https://lore.kernel.org/r/20261223203117.1652562-2-robimarko@gmail.com
> v2 https://lore.kernel.org/r/20261222191825.1086039-2-robimarko@gmail.com
> 
>  .../bindings/power/avs/qcom,cpr4.yaml         | 148 ++++++++++++++++++
>  1 file changed, 148 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

