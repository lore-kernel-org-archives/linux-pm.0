Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798726854;
	b=0TZgNCUbe3PoUJeCO0vq/MeOxi4lEEn/SZgvlRq5myQ0XyyVie1iPzh+qlLkai2ne+A2
	 J/lnM4lL7ysaxqVSYyPkdQTWoUbF3xzk+ssyzrd+AaKsP3bXfE+ki2PoAXZ6HgAF1biVA
	 v6IZDU6tlc44CNVQe3KTUU93nbgcXctaWXyi7PdXChcrPWkGzYu3GGBeAx1VvyjCV3Yp4
	 LjgVXAJ/GVqx24b6uf/9kUfn+Ouf56ivJleO28kR5jFHJ2hbeUmcLq02r+8MyWzfhsxkl
	 LFW3opUx1p+CnptA/xPHOpZe1N3CNhpxc4zslo5amdXlfj4MA9QzyW5J0fz1fUaODMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798726854;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MT3waekjPk70XQdnt6qhPVNmNorsC9Tj06P0y3IzFbM=;
	b=flQUUP8h5e1HjT8rZvs+tDXbhUcm6b2QuA3l3V8HoDTA5kfznARClSWtJnGigQ2W21ci
	 bzXGeEkmvVNuyGdC4cNxvc9LxbH6ciWEEr7XNEqIsc/lq7Ssd0jHZaXh4UvFFt3mI2K4P
	 dEO4lSE3WwrbSCgnEcNrDEzz9237mWI4Yyox7HMzmsYl12lKknIXsa1M4lP8IdYNEL1mN
	 n9w7EOu9vmvWHBJukxPygIAWoNyKbXTgYZYh3dgAaZQF2vIF2Dyj0HPIAm1LGHj3RRe8A
	 vVTyo7T0vfwVDihUKZRr/tCnmRnccTPgbqVKr/CR7aN5/xwtRP9U/NAzlJmBuXjwFKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DP3WAZAZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBE3606A683;
	Thu, 31 Dec 2026 14:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DP3WAZAZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC2CE1F000DA;
	Thu, 31 Dec 2026 14:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798726853;
	bh=MT3waekjPk70XQdnt6qhPVNmNorsC9Tj06P0y3IzFbM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DP3WAZAZjzgdrG4+9fHA52gDqXG9imCfnh2ICjs4zZQf2SEjDK6e8zkj3hnJaB0wj
	 xJMBA+2N8i44u+iwXnGGf9P+QatdQ0B0frpmU79Zx0pY2LlfOQ7U32sZOcoAcD5DEI
	 MvDrIWk177C9l+jl10sVu+bUckcz1zVw7Ay95RHjA4KgU+oQnVYEgtKQsESoXw64vi
	 lD1vIa2duRCi0uNbbiIJwrz5nW+nQ/E4/SAU0+PLuupWvkBCmZltgOFKBOi/8Vli82
	 514FRkK2uUtM/ZDojd7HpF8dGvYcl60+u0FKiVdF8mYL5DOVesaVQ6WSZxqLJ+NukX
	 3BrEezLHi4ITw==
Date: Thu, 31 Dec 2026 08:20:47 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Trijal Saha <trijalsaha2012@gmail.com>
Cc: luka.gejak@linux.dev, alim.akhtar@samsung.com, sboyd@kernel.org,
	devicetree@vger.kernel.org, krzk@kernel.org, conor+dt@kernel.org,
	linux-pm@vger.kernel.org, linux-clk@vger.kernel.org,
	peter.griffin@linaro.org, bmasney+clk@redhat.com,
	s.nawrocki@samsung.com, p.zabel@pengutronix.de,
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
	cw00.choi@samsung.com, jbrunet+clk@baylibre.com, brgl@kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: clock: Describe the Samsung S5910 clock
 buffer
Message-ID: <179872684718.387282.12679149073681991011.robh@kernel.org>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com>
 <20261231021553.365721-2-trijalsaha2012@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231021553.365721-2-trijalsaha2012@gmail.com>


On Wed, 30 Dec 2026 21:15:47 -0500, Trijal Saha wrote:
> The S5910 buffers the reference clock of the Exynos modem, and draws
> power from the battery even when the modem is off. Describe it, so that
> the host can put it into low power mode at shutdown and take it out of
> this mode before the modem starts.
> 
> Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
> Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
> Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
> ---
>  .../bindings/clock/samsung,s5910.yaml         | 45 +++++++++++++++++++
>  1 file changed, 45 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/clock/samsung,s5910.yaml
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

