Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049438;
	b=MizF7QZdJCoKZR3/HDiyNKKjqP7NAECMpGk2fwgzq6sN/QbupqOElrHpBe73z6oVpjf1
	 oEvPcUVxLg3HUS1LGlOQSSLn1EZqCVW/vj2kwzejf3ARGAsUwejv4yLHjbni1F6Yh7vDh
	 JcLEJfTp4aV4hMDiZZK9QAFRGle6+or2Fnnzz+7fDjxuQ+8UouAJ/qeaQ7PuDtvS/43r1
	 sYlIzUJg/0FvqDnAMrKj5tP7Q0/88PJs1RIAyIeuM3vPFnE6ttNGUjpfXGYJVASql76v5
	 JNL6R4/hMqijirdZH69AYqaVl5f6EHCob0W1QmhfJ5boeqloiEknv5W4SaOEL1TTMhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049438;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rwNQa5shV5bka1sNMgt4RZFU8YpBmzFjjGTa1ct2ZCc=;
	b=yOc0+tsdhd2Is3sRjoY0aIgWjVlEd2n2GAopEU637kMtrqmBwqf/AbY02+qIjm2NjPhq
	 ochgeHD8hOioVA0zuOpQQRG2uNltSbSOoWjxf7lluy8SIyxDeJlEsY6Gbbq87tGLc1ZC8
	 8uh19V6bLattayQ5AYv1bWZ3g+SBp9Jkxhk8uddoC1wr4QTiNzjllqatKy1i/kLcklKsd
	 pEQJuBwxCvuqcK1esa2RStH0Z0AafPkXNkhjbUAi7CVp0oTM1ou1DgisKdcVQG2Y1zy6F
	 2BDn9WEyuHqwo5zwr6WjY/GW9UU6tN/v/fginhCiKbYgALXpnl1LPM0EFdBcBOWM1lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V06P3PlG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FD16606A695;
	Mon, 30 Nov 2026 14:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V06P3PlG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A86F1F0089B;
	Mon, 30 Nov 2026 14:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796049437;
	bh=rwNQa5shV5bka1sNMgt4RZFU8YpBmzFjjGTa1ct2ZCc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V06P3PlGnxdeD4ey1CSzS+F0i2KE3gmc0taehBYcpFfXtYxNr5zXlie4++qh1kM+G
	 LwZGuAxUejMqxhFVlAJTKofgmS8yd+kQ2zqex7UFXwUGjRr2V9LelwkgbrmYzSjKXt
	 YowG/z2MhanUlhKx+1Qclz5ALbrn/4Forwlb/JWsZZk9alq17HyLHAXqa7lUiloyVr
	 jvnr0obdQwH3PuQ8E5pBq5kEItRFeCF86L+YDMWwGNsRD4Sep20ES9smoh7tXGKvT2
	 npqF+c4cnFaMNckiD/k8kekfbS0vIT/ZUwZtEfN7dGnrjFWWHKuSqLMFKY3dN5cjWr
	 A0EIH5ee1H61w==
Date: Mon, 30 Nov 2026 08:37:15 -0600
From: Rob Herring <robh@kernel.org>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Vinod Koul <vkoul@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v5 02/12] dt-bindings: phy: amlogic: document the Amlogic
 Meson HDMI TX PHY
Message-ID: <20261130143715.GA412731-robh@kernel.org>
References: <20261127-meson-drm-create-hdmitx-phy-v5-0-88c43eb95468@aliel.fr>
 <20261127-meson-drm-create-hdmitx-phy-v5-2-88c43eb95468@aliel.fr>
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
In-Reply-To: <20261127-meson-drm-create-hdmitx-phy-v5-2-88c43eb95468@aliel.fr>

On Fri, Nov 27, 2026 at 04:27:03PM +0100, Ronald Claveau wrote:
> Add a YAML binding for the HDMI TX PHY found on Amlogic Meson SoCs.
> It covers the GXBB, GXL and G12A variants, which are described by
> their own compatible strings:
> 
>   - amlogic,meson-gxbb-hdmi-tx-phy
>   - amlogic,meson-gxl-hdmi-tx-phy
>   - amlogic,meson-g12a-hdmi-tx-phy
> 
> The PHY is a child of the HHI system controller.
> 
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>  .../bindings/phy/amlogic,meson-hdmi-tx-phy.yaml    | 33 ++++++++++++++++++++++
>  1 file changed, 33 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
> new file mode 100644
> index 000000000000..c5dd1036c375
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
> @@ -0,0 +1,33 @@
> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/phy/amlogic,meson-hdmi-tx-phy.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Amlogic HDMI TX PHY
> +
> +maintainers:
> +  - Ronald Claveau <linux-kernel-dev@aliel.fr>
> +
> +properties:
> +  compatible:
> +    enum:
> +      - amlogic,meson-gxbb-hdmi-tx-phy
> +      - amlogic,meson-gxl-hdmi-tx-phy
> +      - amlogic,meson-g12a-hdmi-tx-phy
> +
> +  "#phy-cells":
> +    const: 0

You have no resources here. Make the parent node the phy provider. You 
can use a auxillary device if you need a separate driver.

Rob
