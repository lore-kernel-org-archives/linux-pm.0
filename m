Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221487;
	b=q25k7fEBzg1j0xVZ2/5liUgbfLk5x+1xN+kj9Qpr1YqNkg7mvkvD0DaDah5eqBjG1sgX
	 E2jh+qJcukuiY1Gfkneg/FabeoEIRrMdavbNAxFLSBpEjTpQFubqAEy1HGjSKJJH4V4xV
	 eJS5DZwGbdZZ3Ac1xylZMPHjIu7yQGDY29uMrgjlODrscKo+O1ayGJT/HolTlxyBDtPrL
	 DViT3aWxYw90FXyb2DZXILkktHpJd6VH5Ma0hNwWFN/H7mqR8I83RPus8LqjhKdlFMy9K
	 6ej6w7/TNc8z/On30zYjJNAoKecuPI5Q1f5YopODj5A3qIY0DMc4Y8IcuynPHedf/6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221487;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=woDEB5e7ZZBXdqrcJKG7rMxe+42+fDFYlFYWxx2QNgw=;
	b=hu6jl/d75haPkIV7FDljo7KnyWqP4jaRsmRm4t1cwMxaewLB75Abc26yBckWjo5l2vDD
	 rXUlJv3/QFcdXDbf3xmFE5H8KhNojHrnYmG/Axuca0cNt3ZeZ8SuTmWz6KRnKGsnPTum9
	 xouVYzl0MAks8N0uTViUG3/zV5eXiyhlMX6D29FmzSPYBCEgh72a//28l1edw5gdRpSYR
	 Ep4jK6JVsfnBNdJ0ZfZZxurrMIyNeL8w65+1Lf6rrKAN+WnTKuXv/9n5wGSGYgIsCkwP/
	 W0GN22EOMsK8n1qj4LT7xBx6pO4igrIFOgmpDaXehCfLGl7mQp9EbQ/Jb0SADVhezYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1fHDlvf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B001606A31A;
	Wed,  2 Dec 2026 14:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1fHDlvf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 393661F00896;
	Wed,  2 Dec 2026 14:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221487;
	bh=woDEB5e7ZZBXdqrcJKG7rMxe+42+fDFYlFYWxx2QNgw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l1fHDlvf0nVwuDjmwdo0WevNIFUb1y3RHWjPaDeU9o3L0S1UwKgwmIsgzEOIWOrAC
	 QNNAj3twfweML8qrfcptohR3zKNDE6IXr07wZS1YWUwd3kOr45j+dTzU7m3RHoDwGT
	 n6i3GrTaUUdteyy+32new20J3O/cjBgWl8NbK0+7wACxUqThWCMpb9qkPMBEOY+OpN
	 FoAe55QBv0+Dpt3zgtf4W4PO7EbCyUTlw4jpeNrnxE5Phahqfe321EYlMn0XUXm8Zl
	 tn3oUoZ6hUoGF1EhGQUVskaR5BSip/G0sHYKAtPnJxdBDMZFgCbBnb3niTaxxdqnjh
	 s8/7Nr9zVNZig==
Date: Wed, 2 Dec 2026 15:24:43 +0100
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
Subject: Re: [PATCH v6 01/13] dt-bindings: soc: amlogic:
 meson-gx-hhi-sysctrl: Fix compatible matching in conditionals
Message-ID: <20261202-miraculous-exotic-whippet-23c18e@quoll>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-1-5ccdf57a6cf5@aliel.fr>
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
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-1-5ccdf57a6cf5@aliel.fr>

On Tue, Dec 01, 2026 at 09:12:49PM +0100, Ronald Claveau wrote:
> The conditional schemas select on "compatible" with a bare enum. On a
> list such as:
> 
>   compatible = "amlogic,meson-gx-hhi-sysctrl", "syscon", "simple-mfd";
> 
> an enum applied to the whole array only matches single-entry lists, so
> the if: blocks never match as intended and the per-variant constraints
> are not applied reliably.
> 
> Wrap the enums in "contains" so that the conditions match on any entry
> of the compatible list.
> 
> Doing so exposes the "phy" child node of "amlogic,meson-gx-hhi-sysctrl":
> it was forbidden (phy: false), but some DT legitimately describe an
> "amlogic,g12a-mipi-dphy-analog" PHY node under this system controller,
> which resulted in dtbs_check warnings such as:
> 
>   system-controller@0 (amlogic,meson-gx-hhi-sysctrl): False schema does
>   not allow {'compatible': ['amlogic,g12a-mipi-dphy-analog'],
>   '#phy-cells': 0, ...}
> 
> Allow the phy child node for amlogic,meson-gx-hhi-sysctrl by referencing
> the amlogic,g12a-mipi-dphy-analog binding instead of rejecting it.
> 
> Fixes: 4d023beb3998 ("dt-bindings: soc: amlogic: document System Control registers")
> Fixes: 960a4140ade8 ("dt-bindings: soc: amlogic,meson-gx-hhi-sysctrl: Document the System Control registers found on early Meson SoC")
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>  .../soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml  | 32 +++++++++++++---------
>  1 file changed, 19 insertions(+), 13 deletions(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

