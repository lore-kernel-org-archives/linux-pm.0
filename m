Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854331;
	b=4cJ80P1h2ZN7NhgpR5e+3g0OEPeHnGmE8/tycwRAi1bveeEvDSuvHpolnwg8azeY1PsU
	 GSttckDnuut1sPAxzkdXrwZLjh6H0ySoigrir0MS20lnyLJogZeocUqHnsn8Ouo0havbz
	 04tPduMuEXAPwjPetR3lqkLwky102wYM3x7vnlK5UkCi3Rv8riThE/1xN5jhFymBhCZW0
	 l9R/DKJpW0D1Nopa0IZctMFtOBzGzq/GuXyeNO8oPALCmnhhsrFic9/MlbKBMJzmWPGWF
	 acj/43uGFaGJVSEncm0XZeEbdqT8uGfSsqBJrGcPOw/injc/GFYe8ZUSXksfVms671w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854331;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7Mxy1K5TqMTZdDRdN5OUZQyRpAEtu8vQ/Ct8y3ZQ2fE=;
	b=PZ/eghntzlGggEhOpUcBQ59pDviravp3b7SVmCs+niXipdRwbQlnKQuq3wAsXJTniOhy
	 2FHw1SGVyosGpYhD63tjguPDdTAXdfxOik6ViMmGjdOORD2/DBwD8v3IQ1z/jREgkZFFB
	 7GUdKJg7yM5w+kBULFYyurrKJ84gjU1LLz0kvJ1MiO4KmZcTj2cIMD/Y83+4wIdC8ejfa
	 6ePl7VdrOTGzwTa9IfmkN2pmKHrmexQ4H0o5CHLaRxWxdBozqufRKZMAmFnpHVAiJWdzP
	 ZpKWQqub6rz2Tle6124Hd+O/mtntJ3EsmzTOz5Y7oatExETgf1Palfo5AJG9rsxAJQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dojp1OQH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8FD606A31A;
	Mon, 21 Dec 2026 11:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dojp1OQH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 766401F000DB;
	Mon, 21 Dec 2026 11:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797854331;
	bh=7Mxy1K5TqMTZdDRdN5OUZQyRpAEtu8vQ/Ct8y3ZQ2fE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dojp1OQHu6eEW1gwQXWL7jr0NvFYQ1+WFAA3d0N3fum3xu6hsMztHd4FUrtLmBAt3
	 xgzh7EIuonXdFwE03ZT2sUvytlrdS7lOzWOyQxASW3q8BslTjSsjsagBKF0TsPUdwQ
	 2YoOJEBVZOk7cJaVXuUHtYWbnVVeFTPAxRCdO4lhN7IUmXEs8OncqgihdY0sAwTJbm
	 W3R9AYXhLuPfmZoIQ8/wLpZZtJrSc69xe8H7VImOXeoqAV0Bkz1rGptAQbp1a0dq0h
	 bnloJEhsnkrLAxqlk0DCSkVBcaZhSwPAUmXuMvKc/ottWNSfNknzpln02TKQvMZ81d
	 jR55KHBPnVN9w==
Date: Mon, 21 Dec 2026 12:58:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Robert Marko <robimarko@gmail.com>
Cc: angelogioacchino.delregno@somainline.org, devicetree@vger.kernel.org, 
	ulfh@kernel.org, linux-kernel@vger.kernel.org, konradybcio@kernel.org, 
	rafael@kernel.org, conor+dt@kernel.org, linux-pm@vger.kernel.org, 
	lgirdwood@gmail.com, viresh.kumar@linaro.org, abelvesa@kernel.org, 
	linux-arm-msm@vger.kernel.org, krzk+dt@kernel.org, ilia.lin@kernel.org, broonie@kernel.org, 
	robh@kernel.org, andersson@kernel.org
Subject: Re: [PATCH 1/7] dt-bindings: power: document Qualcomm CPRv4
Message-ID: <20261221-wine-dolphin-of-jest-b0ef33@quoll>
References: <20261201213534.343361-1-robimarko@gmail.com>
 <20261201213534.343361-2-robimarko@gmail.com>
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
In-Reply-To: <20261201213534.343361-2-robimarko@gmail.com>


On Tue, 01 Dec 2026 22:34:14 +0100, Robert Marko wrote:
> Document the Qualcomm CPRv4 voltage controller and APSS power domain.
> Describe the fuse cells and APCS array power mux control used on IPQ8074.
> The binding can be extended for other SoCs using CPRv4.
> 
> Signed-off-by: Robert Marko <robimarko@gmail.com>
> ---
>  .../bindings/power/avs/qcom,cpr4.yaml         | 127 ++++++++++++++++++
>  1 file changed, 127 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




