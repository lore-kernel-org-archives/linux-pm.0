Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858028;
	b=g+iTEUtkS1CCLBlU8bE46mpTFT+aHJdzeEzU1PB9TMuLqvheyey+N3ey7Z0EuMGA/vxd
	 qtpAEnzJCBZW7jYVt9wj2c0g/w3vt6DSpg+7cUZeWADllv9vM5gRKfZpIGOqv+GnYOch1
	 WeyrHfAg1YjoFWAa1xOAiImSrRIn8OV1d1fVcjIo2V/GH/6Ym4uIdryxrpEfRp3EYtE4D
	 0wc01hUHW6fQUbT/uXRQG9i29xEoz3VjienhCDTTjhGK7DdiiKDjaOo3UoRjGupUC15DE
	 XA0Z6SiCiI6IIUPw1EZFf7gZo+jt3rwPT1N9Q90zj3WPLXVFx26zHB1DHdI/dQPfVdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858028;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1m93+uTQeK3EdByMhqJ0bQdj9F/0s28/pIJ0VzUhdfA=;
	b=ubPn5SQ79Z9PwoEJCr8Rf4B7+jGRE6sRr8Sc5CmAaMluEQ0TIG4v/C9YL+eBMk5LMKXD
	 rAihMk9vApbb4xrOs7uZUVbwU8XhHc7fSLxzt4kw3NWmfkrBvNgdJjSYmSkDip5fRgnuh
	 4pn5/Z7nKpG5O5aPLsobxj8V2620CjjAUu63yi270k0DGzOhmaXT7A5V1v2Yhi+xZJbBS
	 q7DhE9mRb2sYoHMAjpGhALDx5VISp7/KY8efMgU7rC+5uLQAkoSq/hHmzGzKcJImz+rDm
	 Phge6a8AJWx628ZA2ICFHZp3fP4IV4ACzes+l5XuWNXqtqsSpqmw7LhxGukMQ3tArxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=WJsog6CC;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEDE606A31A;
	Mon, 21 Dec 2026 13:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FEDE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=WJsog6CC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797858026;
	bh=HOy1nylq6l3VnwswuEFA4Blq0fRC4t/gnCp37ypaJkg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=WJsog6CCaZmV8zL2Gm4KwDX8zeEdeBte4UEDfsnvZBmTrGxlhWJrSHnwqwB0pcbdE
	 8VRhS6Zo3sWWlADPeUeukxPFUQguXF5T9iKTqSPoKa+R8f/GqLpqxwpk32eyCN8UWC
	 PJO9HePBAlXk18sjKkrHN2YqygXQm7WwvUclvZmKEbs+GZjv05Nj7Z7lw21NXpY+VE
	 akmtjhseidJmOEbHn5cFQNBFkLEcfp3x3qSB2b9FCsJr2pkHuZ3LoWVcZo+5DiszrY
	 l4OYqsA558VwOJZQdIIIx0SX4b41hptUCjsdk4v2V7d+zF5JrJpYBBB301rA5wximL
	 ZCuBKtP9Wpnbw==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id BB5DF17E0EE1;
	Mon, 21 Dec 2026 14:00:25 +0100 (CET)
Message-ID: <138f65b1-e9b7-43a3-9299-741103b76d07@collabora.com>
Date: Mon, 21 Dec 2026 14:00:25 +0100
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
Subject: Re: [PATCH v2 3/5] thermal/drivers/mediatek: Add support for setting
 sampling mode per SoC
To: bengris32@protonmail.ch, "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Matthias Brugger
 <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
 Henry Yen <henry.yen@mediatek.com>
Cc: Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
References: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
 <20261221-mt6797-thermal-support-v2-3-3ba853f2f264@protonmail.ch>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261221-mt6797-thermal-support-v2-3-3ba853f2f264@protonmail.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 13:13, Ben Grisdale via B4 Relay wrote:
> From: Ben Grisdale <bengris32@protonmail.ch>
> 
> The auxadc thermal controllers on MediaTek SoCs support hardware
> sampling, controlled via the TEMP_MSRCTL0 register.
> 
> The sensors on some SoCs may suffer from a certain amount of
> jitter between readings. To mitigate this, especially on mobile
> SoCs, MediaTek usually enables this sampling functionality [1].
> 
> Add a new member msr_sample to the compatible data for configuring
> this on a per-SoC basis. No functional change intended for existing
> SoCs as the default remains 0.
> 
> Link: https://github.com/helio-x20/linux/blob/helio-x20/drivers/misc/mediatek/thermal/mt6797/src/mtk_tc.c#L898 [1]
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
