Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412299;
	b=3A++L85y5hVwiGp7RCRuuCsh8DrK2EFjMqfxxgMuFkGziCQ7Yhci+5Z01iaII8JK6RpI
	 aiokYS2VuwtI7DavDmbpP3avdogPnA7jYdV70ZhehAsTppMhfbsE29IEHT66YkXZ8sw/O
	 fmYYp9ofJgQ863NzyJUjf10qJtk////OjziPRGPP5Jq9WXrGivklGC38NVRd/MPzrKA0+
	 FS1spmvezNOl1JuT7Gk91ePHNWxzwiY/PuFk03k4bpkcu1mIKEsKxJxLaioJI2nIYAOWt
	 5jM46j0f8YgmMwVeOXiW2mETV32OQhWmZK0eVGbSxZHdVXlSSuAoaKlcs3UCnuYZMew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412299;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=iIXADxsFQMesCzdnMOkg19M+IESPYudB3KalMTmpiM4=;
	b=seZtN+awNPlLE0uL6pj1NcvUdQkngNQvPG0ys0r5sz243MtOjusLSMceAEFSGSw4EZ8p
	 8kfeDCMpcYjUSn4xJPf4UXvo7k72m844CScJpXYwUz12N1J6aWFIG7rQTqzlc7joxyizt
	 NxMmwFwxG30uf6UvobZatIODZJPUf03badxysOoZT0z1MREiEdjamqYWEGNpag8PLylXp
	 gV3C6aM+rCXVTiQz/zvcwLvmJjt79P9ApiI+TAPEn7xWwhSGKsthN0Xmy7xljyOz4yFY1
	 jzTeP+yyQLOGfXNwSX5ozZVUyudn/J1kteg+OQ9DVctPmQhkjPhk9cZHcq0Td4P+FsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMnOkenx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA03E606A31F;
	Wed, 16 Dec 2026 09:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IMnOkenx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECF821F00936;
	Wed, 16 Dec 2026 09:11:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797412299;
	bh=iIXADxsFQMesCzdnMOkg19M+IESPYudB3KalMTmpiM4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=IMnOkenxHbsMUczo/RyQBUHKKle5D3uZlfwIK+OyPJ5vTHpDcTqDqkwFjB0kV3GJU
	 jDmotzSuj3fxq4zHTzPQ4EKEQ0uueV3lJlkgHeMNdM+AHhaW8ibZoVfd5Hdp2wH/I/
	 /XG7/3gPUK3mM2S4Bt7It8yjR0HgKFzjUtQKFXKZtNbHzWLFijXMcCO1H5QMpCc0TB
	 zlaOHEat4tS5qeeYSYBGZgDoejlUaYQKXKQa1KO3N6DSqxo/LLAt18rBe4giTDJKsO
	 16IPFOcGove0ejC1+DtyEUUgKl2Mt2t2Sx41ucuUL43mv0XOSaggWSGXiO9L6xaV4u
	 rB5M/v4OOLhJA==
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/3] dt-bindings: power: brcm,bcm-pmb: Add BCM47622
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-pm@vger.kernel.org, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jie Feng <hjf3108@gmail.com>, 
 William Zhang <william.zhang@broadcom.com>, 
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261215223856.177803-3-wafgo01@gmail.com>
References: <20261215223856.177803-1-wafgo01@gmail.com>
 <20261215223856.177803-3-wafgo01@gmail.com>
Date: Wed, 16 Dec 2026 10:11:36 +0100
Message-Id: <179741229644.18224.2793119029176274983.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 23:38 +0100, Wadim Mueller wrote:
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: brcm,bcm47622-pmb
> +    then:
> +      properties:
> +        big-endian: false
> +
>  additionalProperties: false
>  
>  examples:
> diff --git a/include/dt-bindings/soc/bcm-pmb.h b/include/dt-bindings/soc/bcm-pmb.h
> index 385884468007..dc21b84f89bf 100644
> --- a/include/dt-bindings/soc/bcm-pmb.h
> +++ b/include/dt-bindings/soc/bcm-pmb.h
> @@ -8,5 +8,7 @@
>  #define BCM_PMB_PCIE2				0x03
>  #define BCM_PMB_HOST_USB			0x04
>  #define BCM_PMB_SATA				0x05
> +#define BCM_PMB_WLAN0				0x06
> +#define BCM_PMB_WLAN1				0x07

You should rather have different header, matching compatible or explain
in commit msg why existing devices get WLAN0/1.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
