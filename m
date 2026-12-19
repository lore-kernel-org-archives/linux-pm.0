Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695622;
	b=YclG6Ur1Da+3xCS/8zRN3kAVdOfmgTHxQaelADq9nKgLU+AM6eBKo0Ocl3GZGlGnj1gJ
	 yHoozSg9oFkC3ILZrQkIi7vOx+zqKhXOQYJ7asd8Kgs00lqUsu/X40QsHKqqU+XuMUcpo
	 8UW4qy5iBwkSknpXFCiV07p5iVHTStabZbgWbmdeeL9XWNFIyLMOkxC/vInqJgHmmU2L4
	 1DyjgcNFjhpDSqO2y+lErZqyyRZJzxrPwIWak1uAlACfEvy82rVDJO3g6bRBBMPImV73E
	 KDk4xquXUYgBXLNbiGjB7zgVMMD4nKabqUCMzRDoiToJ6lbOWpvZP0CzmoC9pikc3fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695622;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3xOELdiZh+5pFjx6Esrc1gjrdiarqs5gXodCSfJ8L2s=;
	b=pkZi9q73MamIYthYGrBcw6Q26luYjEeW7RBkCrELPGLan3/Yj2eRPAH/nPLhoRiFEHb/
	 3uuDzm2guOfTNXGvvWsu1Dx89s0UyxL5zFQY3tb5Mjo9SXJXH2JQ6AXRG2q1NERHcm5y4
	 uI7gmnMzpwBDs7ZENnXJAjdbb8G5mVamMrecZvuDnBSu7l3kVz2/3Sg2ZrW8D4SBtSNAN
	 5ircNtQ9CIrMzwQfGN7iJpZnRMnnfEkJVs1AsvCHQqiujbsHb6+WUn+bJRgeagJLV/mrr
	 6lHctIh98o9n23TvLqPwC0aeikdFiZo5kkciYhnjNxzJQP+Rlb5Qe3VbLRCDMzgiXqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaEf3HKG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F8B606A332;
	Sat, 19 Dec 2026 15:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaEf3HKG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A37C31F000D9;
	Sat, 19 Dec 2026 15:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695622;
	bh=3xOELdiZh+5pFjx6Esrc1gjrdiarqs5gXodCSfJ8L2s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KaEf3HKGS1cn85LuAE3/7XtCCEIrSkcWJt96Yd66Z1zAsTSdRsg7EB493lGHReKSx
	 wFqnTsBywV9Fmwu2IyjjuUp7e4HG0OxXp6jTZOPvPP/PNVefnL7qIOY4W91LpVezbG
	 8q2EsYKRoEC6ExWcuuRGY6FkgJQKBDnTe4jIlLZesD6J2Yjm8n9l3eBuN3oe4RIG5f
	 o+oIQkdZD+DHTv3vJPpxFo6ws/F8134NPe5NiX4pnBCo/ANNMIS1/p48I6nMeXp8RD
	 lcJXzdr4Msh2U5gO2+fTEcVXfhBRz8ME3yh87XahUnKoeGdPf/+jKd/T1dLK7mzqwo
	 6NeHN6b6nueeg==
Date: Sat, 19 Dec 2026 16:53:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Conor Dooley <conor+dt@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Brian Masney <bmasney+clk@redhat.com>, 
	Rob Herring <robh@kernel.org>, linux-pm@vger.kernel.org, 
	Jordan Crouse <jordan@cosmicpenguin.net>, Lee Jones <lee@kernel.org>, linux-clk@vger.kernel.org, 
	Bjorn Andersson <andersson@kernel.org>, Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
	Harry Austen <hpausten@protonmail.com>, devicetree@vger.kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Ulf Hansson <ulfh@kernel.org>, 
	Viresh Kumar <viresh.kumar@linaro.org>, Jon Hunter <jonathanh@nvidia.com>, 
	Yassine Oudjana <y.oudjana@protonmail.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Simona Vetter <simona@ffwll.ch>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Sean Paul <sean@poorly.run>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	linux-arm-msm@vger.kernel.org, Rob Clark <robin.clark@oss.qualcomm.com>, 
	David Airlie <airlied@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, Maxime Ripard <mripard@kernel.org>, linux-kernel@vger.kernel.org, 
	freedreno@lists.freedesktop.org, Jessica Zhang <jesszhan0024@gmail.com>, 
	Abel Vesa <abelvesa@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, dri-devel@lists.freedesktop.org, 
	Abhinav Kumar <abhinav.kumar@linux.dev>, Robert Marko <robimarko@gmail.com>, 
	Romain Gantois <romain.gantois@bootlin.com>, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
	Ilia Lin <ilia.lin@kernel.org>, mfd@lists.linux.dev, 
	Marijn Suijten <marijn.suijten@somainline.org>
Subject: Re: [PATCH v16 53/70] dt-bindings: arm: qcom: move the OnePlus 3T to
 the MSM8996 Pro list
Message-ID: <20261219-efficient-ara-of-champagne-8c924f@quoll>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-53-34de6f321794@oss.qualcomm.com>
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
In-Reply-To: <20261219-cpr3-gfx-v16-53-34de6f321794@oss.qualcomm.com>


On Sat, 19 Dec 2026 01:12:19 +0200, Dmitry Baryshkov wrote:
> The OnePlus 3T is built on the Snapdragon 821, which is MSM8996 Pro
> (MSM8996SG) silicon, but its compatible is listed with the plain
> MSM8996 boards, so it cannot carry the qcom,msm8996pro fallback.
> 
> List it with the other MSM8996 Pro devices.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




