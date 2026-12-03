Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320629;
	b=HVmV5TAm7i6Dk6u0OWucLCktzmEJopWvauIUlNuKvGWE5IWWE9JrRhkPnIQxcFKvPQMD
	 hxD3bI838JIi+5jjcNnhYoopa0zLTiihH58WyVaahq1ofdSGGbQOu+l43c4jJswLEhJe7
	 Aj+U5GadgZ1TyxEUmynbiNUyfJnrZpw83tzliwz67fgWIXPCcm2iVE6WvcD86DxqQwLgr
	 nEpEY1lt3TQTZdK2wDds+3ob81hFMo6asWkeTRDthNCFWa8Fp0FLTEMoGXHXFokrpfsjj
	 aee9AOCmMBrF8daftFFBctkyDpew1jTEAywg2RmmFl9rz+7tGozq9ywWQNJKLV9F8HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320629;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ahy4mctyxNBmQgr6Mg7My4085jyEFwFCQaAaTTLizvA=;
	b=Xvcpvra8Nqj8t1mKuH1P/wsCdMXQvLlCfkQG+JTAC3t9TkywSTJHE6k019pd2Si+ijll
	 XE5NmAtvPdgHRxtYT5GKB+iebi68+jK8b8rtVhMceGsbThbhrB92HNm6xzj+/ThH8/q3K
	 FTzsbCA5wGBa2QJve1WmGlQhEHAoitqGFzhCXuo8DZ7vLiBOOsWPNoQlnYMkPwD6Mg8GY
	 or+N06qGvPs0rwkYvwZMqiwqjRSUq3czWYAZHU80eNW2c+uLPj2s0VOawMDuHDWgaJqh3
	 AqvFa0Rk30kF99gmBHN+SKM5dCaSQ+hh3GmMe781xbWLBFuZM2j1aDydwQT5lA2Qucw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEPXVttp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04417606A322;
	Thu,  3 Dec 2026 17:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AEPXVttp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1847B1F00893;
	Thu,  3 Dec 2026 17:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796320628;
	bh=Ahy4mctyxNBmQgr6Mg7My4085jyEFwFCQaAaTTLizvA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AEPXVttpTM/QZBqUPXO/9SCuZPFScVX6MLCQ+t1xJ7PidgwWkXRxhUJG5Q67mkt9Z
	 Wzrmm6sxlUcvmwkHPqhODX+aZVNEEuhCLcneWE0UHz8czAcj+CrVPgXRqNC5G83vY4
	 2PfAVxrpmb2e7dQqM8W0PSXMC0q1op/xkFCVGUSwxi54bypENaH54e/r52yqIwSMLX
	 Xn1T2Wzz4tMl3HZbUmJyFbQyDawRf5c+yUHwOTRQCTIaHKq9jY7vZbsytQAflR96Nd
	 dF6qqTY7gp7UEilk0ETmEEIq1Cw1KrNKCt4u+KjYlDJMeE4Cj2bvZiVFdNyNjeUgYX
	 riPzo5n/5ZRpA==
Date: Thu, 3 Dec 2026 11:57:06 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Vinod Koul <vkoul@kernel.org>, linux-pm@vger.kernel.org,
	Thomas Zimmermann <tzimmermann@suse.de>,
	linux-arm-kernel@lists.infradead.org,
	Maxime Ripard <mripard@kernel.org>, dri-devel@lists.freedesktop.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-amlogic@lists.infradead.org,
	Conor Dooley <conor+dt@kernel.org>, Simona Vetter <simona@ffwll.ch>,
	Kevin Hilman <khilman@baylibre.com>, linux-phy@lists.infradead.org,
	Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	David Airlie <airlied@gmail.com>, linux-kernel@vger.kernel.org,
	Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org,
	Manivannan Sadhasivam <mani@kernel.org>
Subject: Re: [PATCH v6 06/13] dt-bindings: display: amlogic,meson-dw-hdmi:
 Add phys
Message-ID: <179632062566.3808985.10419133926563616511.robh@kernel.org>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-6-5ccdf57a6cf5@aliel.fr>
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
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-6-5ccdf57a6cf5@aliel.fr>


On Tue, 01 Dec 2026 21:12:54 +0100, Ronald Claveau wrote:
> The HDMI TX PHY now has its own binding and driver. Describe the link
> between the HDMI TX controller and its PHY with a "phys" property
> holding a single phandle, and update the example accordingly.
> 
> The property is optional so that existing DT, which do not describe
> the PHY, keep validating; the driver falls back to creating the PHY
> itself in that case.
> 
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>  Documentation/devicetree/bindings/display/amlogic,meson-dw-hdmi.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

