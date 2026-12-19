Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695510;
	b=ySyuAAGJ90RptmU/Pmbm+4vHrLFnRaUdxeQb5ClgOHX8ZyBpb4kawNOP2rcVrFQu7xtS
	 s+ldEtcee0uB1yjV4VRjastKYHJfOMjXLuk+sW3vXtfQY35B00fJQAwlbMef0dlTeTJkT
	 XpArymdrJrzuCEdDq1Va5+SM5SSN+nTJN+Or6RnoUYDfZqfvjQCA+ru9uKykaqecVpAFx
	 VgtepAzsceYJQwk4IdVxYumoBQZ5FEQdeA359uRoQUNYPcuUdjYtNFT5QbTPURiulsbEf
	 XuxyL4tL4LhxqCqe0P6upria072LNCvewWD6JY87Z3+o+PIR5e+ulx2H/F2fDUunJWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695510;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+owx6LQR6klEz15+hLOyN7MiuztqV/yBSNMkKa9yqA4=;
	b=LOBUv3JW+L9YQLlau89aiGKXbau+hi5/lNZXeHjzKtmMSo0tlBjRoJOsB/HCHVikd1Qj
	 kDPBhmbLyRKdOIDLS/GfOdgOE7D5OHrhG4HCUyTDqcnyM0KWy9Ed1L+kY9dEjzjD3rdr5
	 yOrzvcYs38MAbWYBRcoX24uzjPGe9A9R+4ECswSsRzi547i5mZ3ES3Byxgfj5UezQteAG
	 TNM5JB46ZUk3ScWe1T4TXYY5f9o9nOR8YeG3fBy5af/ZNJs6/YigODAv5lKHtKsdF2oTU
	 vcAMvOcNau1/suh3Q+2cGK4GycjsoCoTVhPEqLT2HXrkINUNCVZc4jSsnh1RT5oxzsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChvbqQFl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D66606A680;
	Sat, 19 Dec 2026 15:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChvbqQFl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C0101F000DD;
	Sat, 19 Dec 2026 15:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695510;
	bh=+owx6LQR6klEz15+hLOyN7MiuztqV/yBSNMkKa9yqA4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ChvbqQFl1/NOGgKlHYfddJi334Bc9ELSTZVDR3fVJ1+f3h2hZTNfinDbGW9ISUjF1
	 wt9JcHLyuyk62UJCH5sHV5KI/+gDeSFHydelAkfgncKGmVygp4wDQBhvRnVgYVBouA
	 CUv9jy5a9IBDrHUNKe9LgRxZUMsktf3et0SgDFqRKZyF3juz0kufw+luTFgovt8lhi
	 DNZYosTCAJGigbxbuKMyqY0Guwd4eeDIhH7VZ1NL9GkydHVaRDJIhfLfn3hkE8piuc
	 8YQGEx6hYkf/qtjM8m9wcBEMnfrUuiC6IagnPdDiXyv83DmzgyFX3na4ao4hUOdxmW
	 XQrlXDwCMKcKQ==
Date: Sat, 19 Dec 2026 16:51:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Viresh Kumar <viresh.kumar@linaro.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, linux-pm@vger.kernel.org, Sean Paul <sean@poorly.run>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, Romain Gantois <romain.gantois@bootlin.com>, 
	David Airlie <airlied@gmail.com>, Jordan Crouse <jordan@cosmicpenguin.net>, 
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Mark Brown <broonie@kernel.org>, Robert Marko <robimarko@gmail.com>, 
	Ilia Lin <ilia.lin@kernel.org>, Rob Herring <robh@kernel.org>, Jon Hunter <jonathanh@nvidia.com>, 
	Ulf Hansson <ulfh@kernel.org>, Yassine Oudjana <y.oudjana@protonmail.com>, 
	devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Dmitry Baryshkov <lumag@kernel.org>, Lee Jones <lee@kernel.org>, 
	mfd@lists.linux.dev, Maxime Ripard <mripard@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-clk@vger.kernel.org, 
	Akhil P Oommen <akhilpo@oss.qualcomm.com>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Marijn Suijten <marijn.suijten@somainline.org>, Bjorn Andersson <andersson@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Abel Vesa <abelvesa@kernel.org>, dri-devel@lists.freedesktop.org, 
	Liam Girdwood <lgirdwood@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
	Harry Austen <hpausten@protonmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org, Simona Vetter <simona@ffwll.ch>, 
	Stephen Boyd <sboyd@kernel.org>, linux-kernel@vger.kernel.org, 
	Brian Masney <bmasney+clk@redhat.com>
Subject: Re: [PATCH v16 10/70] dt-bindings: mfd: syscon: add the MSM8996 APCC
 global block
Message-ID: <20261219-lush-caribou-of-superiority-acf182@quoll>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-10-34de6f321794@oss.qualcomm.com>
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
In-Reply-To: <20261219-cpr3-gfx-v16-10-34de6f321794@oss.qualcomm.com>


On Sat, 19 Dec 2026 01:11:36 +0200, Dmitry Baryshkov wrote:
> The APCC global block of MSM8996 holds the array power mux and memory
> accelerator selectors of the CPU subsystem, which the CPU CPR switches as
> the CPU rail crosses their threshold voltages.
> 
> Document its compatible.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




