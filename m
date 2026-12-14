Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797253886;
	b=eAvrRZqVAJCrdY1GkWgntwe7zjpHm7w+ObRc8irafCiu0jHZ031S89VScVkb5w9GG9O4
	 V6NvhKNu/vpWsAF05sqm7ZvWD70b4FbFQlfqDCXWPSuzDjtl24id0HJ8LjPeDYLNh+uB+
	 GEv+VODhBX/dDLvmQ4KZRUJr3drR84vPwKFOZYuUll0bvVO0gboNsd96YF0MYJ6OQGtFo
	 kTov1Hnt97X99cboNW15KKD5IFmN1lougsgB0fddsoDRdtOCvSKSy9LyOwUx1tc/oTlYP
	 NaxPvV/LI/aYETA+qJJHHhw2+fC8+MCh19iG3/d3FIDh5NAuc+y8DFn3ZqUR708sHKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253886;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=K06j5XbPtwB0jOIFjTItyyx3bQD1VpyhBVwuF1uw3x0=;
	b=ZIM0WBFD9vRFM9M6o3hK6Uu7MOyPNz8jXoulZ9FZnNUPBpMeLEq8wIgP/8ebtYQjQEcy
	 5xTI8CgTNi4yvNp4goT5ulP+4CZaELnYPhpCo8jzBRULfMaDeQrWxwkQ3TNYTCAcN//if
	 Vs1Anm7XdlYU9tyXksQWEZn+mxoMwgkz4b63izWFaUqpyzWGffXxBBZilszj6x30mB9bo
	 FMcOgJ24A0/DRjGmM0sL+RJFpN30qYRUYjYG4vIQxncvGfISqvThAQ5TbeYK8Ncfr1vk/
	 q8K+FEykh0p8zF9alZiytNIrhILv2jbKdbQ1mw1rxXzGm32grti3uLmE3iMOIyHusdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=draS6FNm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10A6606A32F;
	Mon, 14 Dec 2026 13:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B10A6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=draS6FNm
ARC-Seal: i=1; a=rsa-sha256; t=1797253854; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=bh24HRmW45wnpQFECn8tlr9EE2CnPvAMhsMBwxJwQ2B03cWgOi+LnPUnng4E7EgBcLFc2MnaShuRgVjl2htmJkyN4HJYYYfuhNYQzc7p4kCgQiO7K10m19kjW4WVvmSJbXFT27GBDhQhCaIxHabbuCY+HpNrsOT36YLHdAJdd9o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797253854; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=K06j5XbPtwB0jOIFjTItyyx3bQD1VpyhBVwuF1uw3x0=; 
	b=mil0OasMTd7YXK3sqyF9Dnt92xLvE1JDdmEGORVtTETB2Nha+PSkRXReEwy9AhYUwhOIDFKRHwlz6Rw1xODJ+tWYa2NlgnuY+kSOYpx9FSx/shHSCmXlIIuxRGoOCtFHFfY1vjJhr1dpsB8G+yP1SHZ42I20ikq7/1rpANUQqjs=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=draS6FNmFcUA04yqJbpFIu+5R58KjFrHhPLkMY5fUbodvG5hGNNsCOGyyBhgCjn4KtucWjzpftYjFqYZm5n+oSChzPVA8F4x5u6PP0MRzL+PzZizpdrsOUiYF2HL0d4Jx64yLB5qhp4ArdUsqVSzvDI70IPNT6kNA9F0CkuhZN8=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=K06j5XbPtwB0jOIFjTItyyx3bQD1VpyhBVwuF1uw3x0=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797253850958616.3059084884214;
	Mon, 14 Dec 2026 05:10:50 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Jassi Brar <jassisinghbrar@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
 venkat.yadlapati@yahoo.com
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-pm@vger.kernel.org, phone-devel@vger.kernel.org,
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Subject:
 Re: [PATCH 2/6] dt-bindings: mailbox: mediatek,mt8196-gpueb-mbox: Add MT6983
Date: Mon, 14 Dec 2026 14:10:41 +0100
Message-ID: <5xepFrPMRTCs9RgiIAzyUw@collabora.com>
In-Reply-To: <20261213-aries-gpu-v1-2-dce6149d3a96@yahoo.com>
References:
 <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
 <20261213-aries-gpu-v1-2-dce6149d3a96@yahoo.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

On Sunday, 13 December 2026 09:34:39 Central European Standard Time Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Add the GPUEB mailbox of the MT6983 (Dimensity 9000). The GPUEB is
> never powered down on this SoC, and its mailbox has no clock to manage: only
> require the clock on MT8196.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  .../bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml      | 15 ++++++++++++++-
>  1 file changed, 14 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml b/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml
> index ab5b780cb83a..a36780a769d8 100644
> --- a/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml
> +++ b/Documentation/devicetree/bindings/mailbox/mediatek,mt8196-gpueb-mbox.yaml
> @@ -12,6 +12,7 @@ maintainers:
>  properties:
>    compatible:
>      enum:
> +      - mediatek,mt6983-gpueb-mbox
>        - mediatek,mt8196-gpueb-mbox
>  
>    reg:
> @@ -41,10 +42,22 @@ required:
>    - compatible
>    - reg
>    - reg-names
> -  - clocks
>    - interrupts
>    - "#mbox-cells"
>  
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: mediatek,mt8196-gpueb-mbox
> +    then:
> +      required:
> +        - clocks
> +    else:
> +      properties:
> +        clocks: false
> +
>  additionalProperties: false
>  
>  examples:
> 
> 

Complete nonsense as per review on driver patch



