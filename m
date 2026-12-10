Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894982;
	b=e/ngmjWzFezJtijqjhnJYP1MOf1gj0LSoF9MVwfouvQenUQbkW2tqKnu9k7CzBc8s8N7
	 FeBJCfE4crfgPNQ/vex+w8ClwFOsTLp4ES7IoInW7en6yOwpdZXukvzkTHRBfRjRfvhza
	 RMC7aUbsplXj7i6NxcaN6hB4u57gOK+n1VTXsE+ze7omNMw2fPa9Fn8c+w+moy8EeWjMH
	 UVBGj5RxmlYfoH5xkkgTBM0pMgluy9w3+YDGB//aaFunVzwzRp5mQmo3KneQuM8LKi9GY
	 eQYPW4sbUTPW90GI9dQevAlIUoYlpSTSM9kxlkcQkWhyIHz8HljfMX8kD0/0/+uVK4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894982;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=E0YUc/0YI5vmGz5Bhj3R0wk9V7ndcAaAG8bGq4N+M4M=;
	b=XSNqgIb5uow2oFTSELYXu9fL0tUYb/87afIFagpzw9GGVleiGFPT4hv+DfWQXEb8m9H/
	 6kEZxGawbSFoELHaTLrYWOtRLgYLVIOwFAxS/zt0CulbQc4pYh141CWxUCVOrWAVzrDAC
	 1lky2iAOijQegaortZPzU0pNzD3KwHufBYlvy6/obF2sOVdjz6UbxgcnZOd4Xx7XkLtAB
	 YtKCrsLGMzTlPd6GJWMzQbQIvf1HvPN54nlXaSLDR1WvpGwfZjYhonzJaxcQXYoSvpCIQ
	 SMg502LSvIGZH8lHQZjZ7vDYKDxEZncHBRhri9HvuvXDb0xiGq7YENZE5MJf5kZ8qlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9YeTGnB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D0E606A31A;
	Thu, 10 Dec 2026 09:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9YeTGnB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 142E31F00936;
	Thu, 10 Dec 2026 09:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894982;
	bh=E0YUc/0YI5vmGz5Bhj3R0wk9V7ndcAaAG8bGq4N+M4M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q9YeTGnBnWIK/4Kr1K5J6DrCllO6sQjy+m12MdbBZdnT4MFfQ3cPWo3L0n4On8KKf
	 5+FkloonJfMwdHaGZec44i87Hnwau5LjA8ZoYC8ZaUk8afMVe2nUz95c2CjYXfdk/v
	 6TujNrlQX4gJdcAJz28EMLMdwXcYeBCFETBgGpj2vhkwYsSZi1T1IkgIIvfrak5F8A
	 bzomdG1LzvmtgCPQhaCsFqSLfqmQHz30uKUj08A0iG42kMMBFQZAmzGmPn9m8xKYkS
	 +mwsxwk4AkgE1qnyT439/oXZLz2aWeFsi+BrViBS9iKUdLnq5ltITP4vprr04TL0eO
	 8Vvc0J9dnBy6g==
Date: Thu, 10 Dec 2026 10:29:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ben Grisdale <bengris32@protonmail.ch>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 3/4] dt-bindings: thermal: mediatek,thermal: Add MT6797
Message-ID: <20261210-snobbish-whale-of-fragrance-4f1b3d@quoll>
References: <20261203-mt6797-thermal-support-v1-0-19595fe11814@protonmail.ch>
 <20261203-mt6797-thermal-support-v1-3-19595fe11814@protonmail.ch>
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
In-Reply-To: <20261203-mt6797-thermal-support-v1-3-19595fe11814@protonmail.ch>

On Thu, Dec 03, 2026 at 12:03:26PM +0000, Ben Grisdale wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add a compatible string for the mt6797 SoC.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
>  Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml | 1 +
>  1 file changed, 1 insertion(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

