Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583436;
	b=fzuUxThvoL8WWddDqDyt4/RGGUsdSNFmWWzlkXfaPxomUg6wF0z2DqOJ7Hl40u8w6gGW
	 DuN9RuSKGaK6k7K1cVjxRdclSfIY8IulLv/xRhRn5VXmxLpsyCs4DWAngpJrPHkiunD8x
	 JGpRDzVc9bR9rLgE/h2h/5ZIdqi8nrK6LdW9jMkoHHCM97wwxonjFFU4S0xmRsYow12UP
	 a0hfpg6Cqh62XMmHfAqzEFVGmiLGlfun+RYfu4BM8w8/z8GwShY1WTUTpTVyL1rulGe8p
	 B1qPwYvzZG3agLFolyQFU+tA3VpKe68p7E7Vw2d8y+faZKvaIIPCHHY7HbChCiy2agg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583436;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vHNnFmIsdiP7jqWJcC16U2xtRp+Z/af6tgM0co7uf/s=;
	b=2csTh/grtYsz1y+Z6ouUTRGw4fvg0ChZAO4yuV381U5aaWt4r7z1wxzFg5Tr4haRRhkM
	 n3SGWuD21FZK3OJ+2CqcsenCNK8W9gNTFnLl8EeeOT2JbtoN9Y3vcZdfFnSSLzIZ4x16m
	 Xkh1viYUS7lpeay7gRgj5WhAj2QKxE6xJjU7d6Wsi8pmrZVyye9shRDFyv5P1Q+6XoGxe
	 sLhJngbbCpwz1QHM+/LxvnpcdBywLTPeViik9oIw+QFsCJI0V4gkkp6FMeoqfDYrG+BKP
	 ijeMdDyD5Pze7zRdixSF1Vm98D3TgAU+pxaqT50vtF3kNn2rlMjmT+3g6FtSZdmwgZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiHyPd0m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107DD606A32F;
	Fri, 18 Dec 2026 08:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiHyPd0m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3639F1F000DB;
	Fri, 18 Dec 2026 08:43:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583435;
	bh=vHNnFmIsdiP7jqWJcC16U2xtRp+Z/af6tgM0co7uf/s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XiHyPd0mKiPu6MuWNKT+dvZ4t8J7YSsd1TUTxNNbCTSc4OLBWTJxnyeJa+pIrbIns
	 vGG19gJ441TZo/OjUa0PudPDWgUr8iANaQfW+XAZqTFaZCgSmIwWRL06SZw3IJcisI
	 8NcZH+2OjuW39Cma2wO09UdFFeASuMWljmDGQCvsA0rBUYu6sUJf9pcQpiV+exjyEM
	 d4sGjz7HXFQ4vIG/4g70zWS9CAcdy2frfzLNjezxljzhO3GbwmTx67t7/MpZse6jvJ
	 du+NAEyiQxuPlPsQHsxnuNbHKlgrrtRSocfPfxcQt6rE0CaRItmVRSzA/6flXlJDYo
	 kr5HufoeMyooA==
Date: Fri, 18 Dec 2026 09:43:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Rob Herring <robh@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, linux-mediatek@lists.infradead.org, 
	Hector Yuan <hector.yuan@mediatek.com>, linux-pm@vger.kernel.org, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Subject: Re: [PATCH v2] dt-bindings: cpufreq: mediatek-hw: Add MT6983
Message-ID: <20261218-idealistic-bullfrog-from-valhalla-686023@quoll>
References: <20261213-aries-cpufreq-v2-1-f4e95be54491@yahoo.com>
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
In-Reply-To: <20261213-aries-cpufreq-v2-1-f4e95be54491@yahoo.com>


On Sun, 13 Dec 2026 22:20:37 +0530, Venkat Yadlapati wrote:
> The MT6983 (Dimensity 9000) has three CPU clusters, Cortex-A510,
> Cortex-A710 and Cortex-X2, each with its own frequency domain and its
> own register range in the CPUFREQ hardware.
> 
> Add a compatible for it, with the generic one as fallback, and allow it
> three register ranges. The other SoCs keep at most two.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
> I used an LLM-based coding assistant to help write and split this
> patch. I reviewed every change and tested it on the OnePlus Pad.
> ---
> Changes in v2:
> - Add a mediatek,mt6983-cpufreq-hw compatible with the generic fallback,
>   and allow the third performance domain for it only, instead of for all
>   SoCs (Sashiko, Zhongqiu).
> - Link to v1: https://patch.msgid.link/20261213-aries-cpufreq-v1-1-301f6418863a@yahoo.com
> ---
>  .../bindings/cpufreq/cpufreq-mediatek-hw.yaml      | 23 ++++++++++++++++++++--
>  1 file changed, 21 insertions(+), 2 deletions(-)
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




