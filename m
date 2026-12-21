Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853083;
	b=PRyfbPJw9O/OT+2qAJYi+dZ3V/K+S1VydbVB57nojVns4gRyw00oEgrbJ+2btBrESpgm
	 vw5ZKAHH/nn1UvOOKrpkI4Utwhmqz57Rh+Q6chTFb5QFlWvSEV1r/5qKH07A1xKODtD+I
	 zC2b2ZKSZH/Fd6/YtupI3ix4F9NmSUyecVYUwHSvRgCQAUMg092ax7hSXfqbxZfDCkij1
	 SpKRDjtHCMX2mBDMnoyJvWAO1h1L29/JJXTy7ub/i3cYur2V/p2rv94lU9pVw4DwSB4oT
	 D4872W+ubGjjDzX/b9gSrQyQpV6ORNAHYwfyuPHqz/kvTJUDWHIPyYHqL+89/jTWZ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853083;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=tPMhwaxQtkGJi2XVyZV+uyxMrP4fDdH9qb7irbE4fRo=;
	b=t9LsLIZqKsvs9UjrlAO4TtJVpx6Q0PZdRselbtOa2WoDGtLf4SXNUY33HhkRKUfWzMcx
	 EAsUIQ/aFe19xp3pd6ONF3nRPilWNq7LUkpP0fh3JM6uQhzZLCGdrecOlRdS6IwbR1PyJ
	 VSuEfFN+87TfRKthnHD6/5qZhawHN477gC9by1GXwYATlCem0NDxc5yfekNMFYNIL6lq3
	 U19MlJyDe0gVFkbaPGBYuWG/29AjBYGOxV4gCAwOj8mHEtRlR6cHlBoucqGScCh3uYHF4
	 uoEyqc0Xp0+3BqF17WzIi1Z0uXiRmt5FwNRsGmYsVeOKsFFJhkGjtk/blJuTi4rvPEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=TtT1TFJc;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DAC7606A682;
	Mon, 21 Dec 2026 11:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DAC7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=TtT1TFJc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797853080;
	bh=A3MK4RoCPPdrC/NtHfQspk2c5D3XwegE0ddbU/Fj+8Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=TtT1TFJc/8YmRmGxeka1khCsaRIYYAzcowQIiszPL8K6wmZrbGGXH5nbjONVXABD3
	 FYBtlDFcW63qFhZswZuATw364j2P+So6CsLJjh47OyTWfunrD/NOtKlUYSVy/Tv9qF
	 le41ZRtQYvIkL+5NrliZl2atwbS4N+9G4KQPFCAJTZLdNijt601xhtdnqOKJ2x5RXn
	 5sbOmfRB5CJbPKnOi7+0DBHbWySVZ9BXxqZENG6S8V4yGU7by6QIfUDPvokTuuxs2/
	 Jmpmu3dzDEqbYVV5bHgpsyQn/VcdFX+N7yDAwi2yS8aiMtNcYM24emqlK1JR1Qie66
	 NlhWC76HVzTCw==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 48EFE17E0E6F;
	Mon, 21 Dec 2026 12:38:00 +0100 (CET)
Message-ID: <ac203085-0f0f-41c6-ae33-1bc187367340@collabora.com>
Date: Mon, 21 Dec 2026 12:37:59 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] dt-bindings: power: mediatek,power-controller: add
 mt6768
To: rva333@protonmail.com, Lee Jones <lee@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, Matthias Brugger <mbrugger@suse.com>,
 linux-pm@vger.kernel.org
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
 <20261216-6768-pd-v1-2-290fc3556bfb@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261216-6768-pd-v1-2-290fc3556bfb@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 21:31, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add compatible string and binding header for mt6768 power domains.
> 
> While here, convert mt8183 to explicit schema with INFRACFG and
> SMI_COMMON access-controllers order and group with mt6768.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Lovely!

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

> ---
>   .../bindings/power/mediatek,power-controller.yaml      | 16 +++++++++++++++-
>   .../power/mediatek,mt6768-power-controller.h           | 18 ++++++++++++++++++
>   2 files changed, 33 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml b/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
> index d03e4a925163..182037331dee 100644
> --- a/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
> +++ b/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
> @@ -24,6 +24,7 @@ properties:
>     compatible:
>       enum:
>         - mediatek,mt6735-power-controller
> +      - mediatek,mt6768-power-controller
>         - mediatek,mt6795-power-controller
>         - mediatek,mt6858-power-controller
>         - mediatek,mt6893-power-controller
> @@ -158,6 +159,20 @@ required:
>     - compatible
>   
>   allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - mediatek,mt6768-power-controller
> +              - mediatek,mt8183-power-controller
> +    then:
> +      properties:
> +        access-controllers:
> +          items:
> +            - description: handle to INFRACFG register block
> +            - description: handle to SMI_COMMON register block
> +
>     - if:
>         properties:
>           compatible:
> @@ -180,7 +195,6 @@ allOf:
>           compatible:
>             contains:
>               enum:
> -              - mediatek,mt8183-power-controller
>                 - mediatek,mt8196-power-controller
>       then:
>         properties:
> diff --git a/include/dt-bindings/power/mediatek,mt6768-power-controller.h b/include/dt-bindings/power/mediatek,mt6768-power-controller.h
> new file mode 100644
> index 000000000000..3dd89154c496
> --- /dev/null
> +++ b/include/dt-bindings/power/mediatek,mt6768-power-controller.h
> @@ -0,0 +1,18 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
> +
> +#ifndef _DT_BINDINGS_POWER_MT6768_POWER_CONTROLLER_H
> +#define _DT_BINDINGS_POWER_MT6768_POWER_CONTROLLER_H
> +
> +#define MT6768_POWER_DOMAIN_MD1		0
> +#define MT6768_POWER_DOMAIN_CONN	1
> +#define MT6768_POWER_DOMAIN_MM		2
> +#define MT6768_POWER_DOMAIN_ISP		3
> +#define MT6768_POWER_DOMAIN_CAM		4
> +#define MT6768_POWER_DOMAIN_VDEC	5
> +#define MT6768_POWER_DOMAIN_VENC	6
> +#define MT6768_POWER_DOMAIN_MFG		7
> +#define MT6768_POWER_DOMAIN_MFG_CORE0	8
> +#define MT6768_POWER_DOMAIN_MFG_CORE1	9
> +#define MT6768_POWER_DOMAIN_MFG_ASYNC	10
> +
> +#endif
> 
