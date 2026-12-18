Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582359;
	b=5c76OkyJL5MQyP/Mu3dn0+1T0tO2VFfCynYoaXr6XSRsUCv/CkqI0jb3HEnYIl9MNC49
	 VYoDZCkqY0e2B67YZXSeTxpNm5kH+QQAM1TLZmHVZPZudZ4orH+80HdiFB+8G49j8oVzy
	 /35YQ8oUEtD0qZvlUQmTtzT6WThYGhHTgK/yCRwo7SmrjOAMME1Ze1L/UmZ6ADDj/bBEi
	 z8T+Tc/X6P4UzGi/vk6/Q6l3TgCpk7p/KN5n1m8zMrJN2Qpw6XpugYAgNOjIAn7L+Z04d
	 FHyRS/uDo0Bnsio/zfgeEbqK9X3U30VhmFZyywjJjH7KsZrDUuOLysKfWHuTD4Ox4dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582359;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yaXQvRwJ1vDhrcaj51b0v7XYDt59EI2m3vR8/a/VxhQ=;
	b=q++hmZ6rKR/+VGDBv1bOpH8eCxd1O4R7angbp8TFS1myuknyIwN1vyrqHmgtA7+N9Ejj
	 Lon5NP0+hHhUq+0KxNVOymEaHKhSB6gfwp3xTuhCqJWVuGoXBlx8mXprTsfutybkmZVGS
	 LUOoguS51ksysd5h/lmu47IADHi5CbQ36F0y63KSTB9LU+lTGN0ZjOAc0IKHisOPqqrL9
	 1pRvTrCFu4CECtV7h6WFPQ6lQuUtHvDAHAXB6by4eOT+u0PP4no/CshFtKqT4vWgJAex0
	 p202ryS/lHE+W13QWJCIb/dSO7XiWHiqQ5cR/AuUXIvBQnCdO4PbkGS2aBNLMeKmApA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PW5Sk+jm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBCC606A338;
	Fri, 18 Dec 2026 08:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PW5Sk+jm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55FDB1F000D9;
	Fri, 18 Dec 2026 08:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582359;
	bh=yaXQvRwJ1vDhrcaj51b0v7XYDt59EI2m3vR8/a/VxhQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PW5Sk+jmptgs1wqnmBJ6AW6NAtF+8ybjmLjfQLdHqJV6L+Jh0a4WlSpQG4j47SbNk
	 R3lCWgBhvZuwqcuzFnsgnRG78kLmWb3fJjQClXdvaa4oOLFVYxl/kGAh/UtT9jMTlq
	 vDLvyQCtA0COwmHw8L4Jf1tm6lfwfNxy7OIAdOlhC75a2WccE9pZpQLArPoXpqFrjZ
	 37WVDXdxNrcwIAeiq9n2XBBNB4Lt6g4TS5SBsUvomNk1SVILyVe1X3jGm2k4dkEO4i
	 L8UGCXzU1iBen86TlnQ6Xu5yKhTozjO6Vb0U/S9mPSIO0dXgHR0HQG3Rs5t7SmZxxS
	 +kObzlmzoUxSg==
Date: Fri, 18 Dec 2026 09:25:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Badhri Jagan Sridharan <badhri@google.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 01/12] dt-bindings: power: supply: Add MediaTek MT6375
 charger
Message-ID: <20261218-neon-chihuahua-of-freedom-e71b7d@quoll>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-1-622da5156ad6@yahoo.com>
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
In-Reply-To: <20261213-aries-mt6375-v2-1-622da5156ad6@yahoo.com>

On Sun, Dec 13, 2026 at 10:20:52PM +0530, Venkat Yadlapati wrote:
> +allOf:
> +  - $ref: power-supply.yaml#
> +
> +properties:
> +  compatible:
> +    const: mediatek,mt6375-charger
> +
> +  interrupts:
> +    items:
> +      - description: charger input power good
> +      - description: charger input detached
> +
> +  interrupt-names:
> +    items:
> +      - const: pwr-rdy
> +      - const: detach

Which pins are these? Look like internal registers...

Best regards,
Krzysztof

