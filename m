Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937000;
	b=VF3GHS7huuE8TJ7g6tgEVP8bAsAk+qALyql3MrxV0tIQjLuWWUy6lrUeqDNMv6UowAzu
	 iAVajJ4S6i9AZu1KTcvmcpc+h6m0BhZPJQprem0IjfVxPhOf9CaJ0rPCiPSvJiSjaDsV8
	 Sh5eawKZxg1RdXBAuiFq4Id70gwkPRZ2aN6urSkzzPWyVWc0CJ4BwvrqFNd57ULn0VM49
	 G9lgl59WAO0G2cNVqSUWpC9nnN1K3gSlZF3PIWDLgu6W1boG6VyxZfs4Xa/7J/olXvkcs
	 cledHwMk6ajPfGhVO3AMp9uADBJpDYjVXMyUPaz/qtKSF2hNWJd14n9aOIxlocdAd7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937000;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QSBHfHsp4iL8Tx3GJ+30TipKNdXyGSoG/RyKqDGifhE=;
	b=t7Hkcz9LOWk4eLLTQo4epIynzUrYR9lIzR9PXp5g/Ovf6pRtaPVD2iSX7uVcVIVelgvL
	 FXnzUQjwy9MhG4Ma7w90Q5/+LVUd3PN+YY4dWnhevFFKnz3Wj7zMApXnmAstrMB23aIvr
	 IretT2tvic6woR8tJftMMW135nlJmsTvVdJx9oVxzTpwSHzNzaeSI0UzHE7WOqjxJSiy2
	 GcU9inpTfQKb8s0OU7RIDtqvxTIDWMNJ57PfDbKTWhlxohIyCU1s4Qat6r2I6I/mPWJKT
	 vp5JHnM5Td93KrRYHGRcgBZaFYI2LRPk0rvgfKp61UUnv7ZXFanYdydPPINAfJ+iEHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hl6UGycc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42438606A31A;
	Tue, 22 Dec 2026 10:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hl6UGycc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E5E81F000DA;
	Tue, 22 Dec 2026 10:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937000;
	bh=QSBHfHsp4iL8Tx3GJ+30TipKNdXyGSoG/RyKqDGifhE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hl6UGyccnm+GnQ0YaEM3UKfvDkpvYoJe5Rxp78NdU4HOHZaLusNg/pHPvy16J0zho
	 03Nfq1oafoEhyuq2nWRYeC/Oy1uKU/rqafaO+/g7UPPc0+r80s9hU07TEhLSBDofFW
	 B9aOpO+UMCIbZvy0Ih/IKTQ5iw1qEnS5V7FgABzSRFg5lEaJZ8ezaig0bYT74hIh0A
	 F/iLl1yVngcC+6S/D/Dmk63eizxmYVVbp/nIPg9b0k1HbdJM69M7pJbh8+ceDaoOvR
	 gX8LYgfQgBD2p18uc+ub7//ezwM5I0wo1KqgOZOkQpWPFznlAPRU1U22l00pgvk+EY
	 PTt6ZYvWHtg0w==
Date: Tue, 22 Dec 2026 11:56:37 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
	Matthias Brugger <mbrugger@suse.com>, linux-mediatek@lists.infradead.org, 
	Conor Dooley <conor+dt@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-pm@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev, 
	linux-kernel@vger.kernel.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH 2/3] dt-bindings: power: mediatek,power-controller: add
 mt6768
Message-ID: <20261222-silent-coyote-of-chaos-fb3678@quoll>
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
 <20261216-6768-pd-v1-2-290fc3556bfb@protonmail.com>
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
In-Reply-To: <20261216-6768-pd-v1-2-290fc3556bfb@protonmail.com>


On Wed, 16 Dec 2026 22:31:13 +0200, Roman Vivchar wrote:
> Add compatible string and binding header for mt6768 power domains.
> 
> While here, convert mt8183 to explicit schema with INFRACFG and
> SMI_COMMON access-controllers order and group with mt6768.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  .../bindings/power/mediatek,power-controller.yaml      | 16 +++++++++++++++-
>  .../power/mediatek,mt6768-power-controller.h           | 18 ++++++++++++++++++
>  2 files changed, 33 insertions(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




