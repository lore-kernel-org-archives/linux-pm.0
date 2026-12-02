Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221563;
	b=JxYBBF2EQZMhoxQlLiJsLi+yMXBGweoEiZFWgb2XghYJZB9KTdbuTBVwZhPYtzLA9bVL
	 TmjmF7YyWQIxLK0dKBjhTfchvuk6k2NJcVsb1RFZkCW+i+uhpP5MF49m00OhkA4TrWpDm
	 /bJLfK/wHMe9Fd1nL75gCA3DHAKn8NFDfgHjiTeM4PhFD18yNzQUVmtF0NKdbwgszp3g1
	 qY029xSV2B+SzwZx2mUyWK0WjgXKD4Tjt+Fhxfc9PB6SdXsQ0QRyzUeZpJ/xeYBarWFYv
	 RHpeYxAKqMWdLzGnLKVzW2zx+7oYq9Q5royA2PwyAxgjp1YzDEWc5jzQqXwbCJVbbxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221563;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EBXS29/qFXj92SYfr6OIM5iJyozWpRYP5ELhtcDY9og=;
	b=YtHYPOL2Uw0xfGzVMFTct1/HFlMI1Pq0JSby3c50kuN6y2DZkB3cHasud/WuuATmWJo+
	 IKw6U3izDbrf7sHcDBfnExQEoEvPgIfshWr/lGTK5r1SjerHSePjlOHSse18Q5HWwBW9U
	 +wsIryQUmYShR+PaIbiCQFbutthyoBqQGqD4vZf3q3SAnWqXoD+G8vdFQDQTs/bxCvG9I
	 k0+ZiigpxcnXiGZQLgAB5VWQR57cwx26loS2OL44Gb4EgXxBFxOjkBdgDaPhgsFLf+MAJ
	 kaqnsjDL/PTZ1bocpYNluDAGhXgVVTCnjWWxydEXBR+Nxjt21MzvrCe1EwF39+tyrVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=layeZGmp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511A4606A31A;
	Wed,  2 Dec 2026 14:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=layeZGmp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D4CA1F000C1;
	Wed,  2 Dec 2026 14:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221562;
	bh=EBXS29/qFXj92SYfr6OIM5iJyozWpRYP5ELhtcDY9og=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=layeZGmpKL99Ef3UInW7r0TTsiBiL7kHRgh/50HcX/i31dvYHCCLqRiKv2ZPFxKja
	 COrknNsYvJ66V4rNmotfBTm17JVH+lp1m2Pm442ND9rECIn3o7xVipo7O+j8nRm+Fs
	 vGNsWGFa0kLkMXBtAAo+Lf7kkeFQAcAsn/LZ5TGNvWjNanHUpaPC8I3yoGwUDr0w9z
	 BASq68kkC4hKRMMs//SAxzGeiByoocEzuNm4vcFa3xHdyYNcOrT7cmQRjXHjCBcMsp
	 ls0rLmaW9O1wl6oBFx2j4k1p8uqbddKwZq0yv60dw+eFInaIPBms5c8VbYPAXwbTcT
	 l/9SeJTDKMJpw==
Date: Wed, 2 Dec 2026 15:25:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
Subject: Re: [PATCH v6 02/13] dt-bindings: soc: amlogic:
 meson-gx-hhi-sysctrl: Add #phy-cells
Message-ID: <20261202-nostalgic-cherry-caiman-e0b82e@quoll>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-2-5ccdf57a6cf5@aliel.fr>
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
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-2-5ccdf57a6cf5@aliel.fr>

On Tue, Dec 01, 2026 at 09:12:50PM +0100, Ronald Claveau wrote:
> The HDMI TX PHY found on GXBB, GXL, GXM and G12A SoCs is controlled
> through registers of the HHI system controller and has no resources of
> its own. Instead of describing it as a child node, let the HHI system
> controller act as the PHY provider, so that the HDMI TX controller can
> reference it with "phys = <&sysctrl>". The PHY itself is instantiated
> by the meson-gx-hhi-sysctrl driver as an auxiliary device.
> 
> Add the "#phy-cells" property (const 0) and forbid it for the other
> system controller variants. Add it to the example.
> 
> The HDMI TX PHY registers differ between SoC families, so the driver
> needs to know which family it is running on. Add SoC-specific
> compatibles (amlogic,meson-gxbb-hhi-sysctrl, amlogic,meson-gxl-hhi-sysctrl,
> amlogic,meson-g12a-hhi-sysctrl) to select the PHY variant.
> 
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>  .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml       | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

