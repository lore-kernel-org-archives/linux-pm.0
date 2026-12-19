Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695510;
	b=VUoMaNoLqymt1sycb5cWs2rOpjfjY7VQT14bjrXvcUacQ0uWxk6wz/n3g/GYSGXVrFU8
	 3jYqeJ/CDNs8y/l+V7iCArzGS2ES6HQkYfOKqgDbHRlFG8asWOJCuAKhLTKRP33iSbiOC
	 0+YJPcEMyRC5KX25pqgEYse2z9YIwQzbNfTIcb9/4s+s4ZGhVQpJ0Sqrp/tMkmIktKKnz
	 sEGFNWMx8Yy6WmzqGMyL3t2xu97B5ajf0gYQrTqx6OE1jAopFcL1ilUSXXYR4RkNutCly
	 93QXOOoZc1/S/2FEUR0lznQZC6SZxzCG4w17Iq3XY9Z9luaZRza+gvAgFr7xHfV152A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695510;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HML49wYuGukIaRnQhWN5A1g723oQWfsRAWxpXY/iTdc=;
	b=5hxXk74/T6D/tXuohsZIc3srxKPzrrOvCa5cS1Y2jkW6MaF2PdXIM8ZcQTWUvP6z3ljI
	 51FLhOax4bKtSxt5lQqaSmWyjZ2hCREW/uaeucm1DpCGfwtrrN7r62q0kc3rG5K1yomkZ
	 P2TJ5Cr4Faj8oM7/yg4SFI8LeLeiEsMO1XVKsZsN7IHsdYhm2dhSQk+E3iz8bhBnfX0qa
	 F+XfTpBwwPrKTU+3qepyBO3jEgvM8ZBqNNfJWzEL/PB91SF+1DhGOV5KA2bCN0WE0vKiM
	 ucPcVIHaNbN/Yw/yUJ6dTFE8skqV6kltjTxDdhAbbUvH1AziAs/U5j6kVRCaiuIcA+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQ5UssYy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51310606A68F;
	Sat, 19 Dec 2026 15:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQ5UssYy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 719851F000E7;
	Sat, 19 Dec 2026 15:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695510;
	bh=HML49wYuGukIaRnQhWN5A1g723oQWfsRAWxpXY/iTdc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VQ5UssYyhVT8yNYDqTwm/kM/j5ZW+p6F9agdl9LiGhqY0a8t7gB16AiARLPudP648
	 KzHQDketxVONbWiVxjxKZ5DpOt4syaJ1sMTfDfj7HebY5/zufoFX118EShyTI37E4j
	 gYpdvdeAggHJKpfwOuVlfo4jr2ILZ968alnyQsw9tYsebJ8HqKqk5/PBjh5nUjJN23
	 UDSDWSyP+STyiX3zjGRfHAm756hT0rMtmiiVZ6FzsTiHehREEyCS7ybSV8M6wNI6wu
	 KTXQPCuuUsYWpp8ZGKo/doJoBGmQzQ9uQsu4vY4VWXFXKT8Sr5VTec/rFsQXk25yQW
	 1ARZ3zog5HxJQ==
Date: Sat, 19 Dec 2026 16:51:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Jordan Crouse <jordan@cosmicpenguin.net>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Bjorn Andersson <andersson@kernel.org>, linux-pm@vger.kernel.org, Viresh Kumar <viresh.kumar@linaro.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
	Abel Vesa <abelvesa@kernel.org>, Romain Gantois <romain.gantois@bootlin.com>, 
	dri-devel@lists.freedesktop.org, Harry Austen <hpausten@protonmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Conor Dooley <conor+dt@kernel.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, Sean Paul <sean@poorly.run>, Maxime Ripard <mripard@kernel.org>, 
	linux-kernel@vger.kernel.org, Rob Herring <robh@kernel.org>, Jon Hunter <jonathanh@nvidia.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
	Mark Brown <broonie@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Stephen Boyd <sboyd@kernel.org>, mfd@lists.linux.dev, 
	Yassine Oudjana <y.oudjana@protonmail.com>, David Airlie <airlied@gmail.com>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Marijn Suijten <marijn.suijten@somainline.org>, 
	Ilia Lin <ilia.lin@kernel.org>, linux-clk@vger.kernel.org, 
	Oleksij Rempel <o.rempel@pengutronix.de>, Rob Clark <robin.clark@oss.qualcomm.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Simona Vetter <simona@ffwll.ch>, linux-arm-msm@vger.kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Lee Jones <lee@kernel.org>, Robert Marko <robimarko@gmail.com>
Subject: Re: [PATCH v16 02/70] dt-bindings: display: msm: gpu: describe the
 A5xx GX and rail power domains
Message-ID: <20261219-amorphous-lush-tapir-0dcd0b@quoll>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-2-34de6f321794@oss.qualcomm.com>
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
In-Reply-To: <20261219-cpr3-gfx-v16-2-34de6f321794@oss.qualcomm.com>


On Sat, 19 Dec 2026 01:11:28 +0200, Dmitry Baryshkov wrote:
> On MSM8996, MSM8998 and SDM630/SDM660 the A5xx GPU runs from a rail
> whose voltage follows the GPU frequency, scaled by a CPR controller, and
> the GPU OPPs also need a level on MX. The binding allows a single power
> domain, so the GPU node can describe only GX.
> 
> Allow the A508, A509, A512, A530 and A540 to list the GX power domain
> together with the CPR performance domain of their rail and the MX
> domain, named, and require the names when more than one domain is
> listed: the driver looks GX up by name. Keep a single domain for every
> other Adreno.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/display/msm/gpu.yaml       | 41 +++++++++++++++++++++-
>  1 file changed, 40 insertions(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




