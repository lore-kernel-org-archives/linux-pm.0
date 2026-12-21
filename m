Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853087;
	b=sI5RM/wU3Nmmtp0D3Rhi47DjUPmDSIbQcJARqjfG+nIJbG4T297gHRail5J/YzABqv+j
	 GuHEVlFGUbDX/sg+TkI+R8cciCIHtiwKH0faSR2I4tPgEKVZCqJCUrSpMk8yfYb8fARNQ
	 4bJbGpm+M0KdMrC7XLxAj8aNU+J3H9IWlQU/ynEtVxxs5x7mm59qQkv6HaJ1qTlfpYijW
	 TA5d7MXbxb+YMI2cxs2Q0so0japSPejAGvusYb4dg8RrYFAOzm5lVCiVWPSQp7QGapBZl
	 ZFu2D4Gy+lsFo5Jprf+EcCCv87P7+MYka/vUCQACqAhNzpdzbrqGpQ1ozTjCGuIPkXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853087;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=NmFk3fYwO5tXRNXOe1NTXGzrZLfiSJFcmUwFjlzGxsk=;
	b=ZiGrqOhN5cUBUly8gxKAV3rrK+UH/1iTMxJz0nc+/JjKIr6XjEoFFVyiMxMRNX8xBhUF
	 PMAfwNSmeX3Qhr4+rbjD8/PJOBITpJwm1WzLeObuMgb/PIZ6Xv04JcttejLwb1cl9njyS
	 kDpG74IivtFzGUzY8T2WqtYCyCCHPJgv4zqH63W94yNM50H7KK8dY6qOCzxyGDT9OzDka
	 32zRVVM9tSpsx2009v5hVTZcsHJWc2eXeUKY+/ASrDKCYc3Mh8AkNxUDGiVjF7riRhuUX
	 vUgziySxDt6m1na0X75zuRxNBSCjUhfhADICnLsSSlKWgTPi+M0CZ41X6fZ0qEyQDPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="m5u1/Ri2";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 991BF606A691;
	Mon, 21 Dec 2026 11:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 991BF606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=m5u1/Ri2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797853085;
	bh=DxtDG378rtGPL6IbOE0zFVO7t9zZH59uE/VvLx3GPzc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=m5u1/Ri2F8fogiTO03+h2YdQZvfyiDCAhhWLlyiFjI5bNA8zwynzau84P4mCDz06l
	 0btuWo2ksl2ck8wwwpn8Cr6ZH0OsZvj2OEUmJwazrtl1zxBIknEcA0pJeBflMrXHLR
	 XYUpbdaYnIVsavHtWFafyuzc4SldbykVjdCKSERBmFZpl+aF9L4VlZRHxG1Lx9Ly6d
	 PXD1rstJ/En5ZWrpic54ahCTg19sZVQ2vNIRzSZg55AbpSvB8JkxWHXjE/keIAuy/t
	 Z6/wB8teRJIiYJu+kYeNn1cmE8qXsYOnrKAHU49Kq0zOZYXwTgb7a64Ra64ILHYtpN
	 AsNj1khkCtZmw==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 8B1BD17E0EE1;
	Mon, 21 Dec 2026 12:38:04 +0100 (CET)
Message-ID: <41eea74e-557a-4414-b1e3-8004d0a8de9a@collabora.com>
Date: Mon, 21 Dec 2026 12:38:04 +0100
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
Subject: Re: [PATCH 1/3] dt-bindings: mfd: mediatek,mt8195-scpsys: add mt6768
To: rva333@protonmail.com, Lee Jones <lee@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, Matthias Brugger <mbrugger@suse.com>,
 linux-pm@vger.kernel.org
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
 <20261216-6768-pd-v1-1-290fc3556bfb@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261216-6768-pd-v1-1-290fc3556bfb@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 21:31, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add a compatible string for the mt6768 SoC.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

> ---
>   Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml b/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml
> index 9f073d0c28ef..1b0305feaa76 100644
> --- a/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml
> +++ b/Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml
> @@ -19,6 +19,7 @@ properties:
>     compatible:
>       items:
>         - enum:
> +          - mediatek,mt6768-scpsys
>             - mediatek,mt6795-scpsys
>             - mediatek,mt6893-scpsys
>             - mediatek,mt8167-scpsys
> 
