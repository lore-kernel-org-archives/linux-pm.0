Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937000;
	b=lUrkGQx+8Ww3qjHI4JOdKzXzt1Y8eAQYWE91PoGYE7AvhcxGNxsUKajuGv++gIel6okb
	 Z3EFcTBDdFUhY7CNZYaJpTljxdRhBm9DW36SiB9hKgt73rcx+nVsgNMrhNJ3Pts+Yuybc
	 TvTOdjNwaEK4YjucgDqfb6cchTRojNHTZkcVGQx/pKMwMDe7Li2eAsRSMJsoar6enW5bm
	 m202BQSHDRgEL0LZCBq6mDl2Ha1kSJuiXPUZvdzJDyQApby/tP5Hgn0XK7Za6acwCJTut
	 gsgTvnm9Vq07tVeUOm8EgreaC+837k0pVDaMcb64qpu76vyphyegp+64bKiND9rHBeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937000;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3di0qnMahxBeVpSDnmGSOW+MDLarjJKH4mdJcGQtkGk=;
	b=rrpfdrzH7HpbwMkPKk0oF/FDLb9b3LynHXuEEXOqir1HfG5Pv9iJ9k1jsNCN7ox9KHYz
	 M3j5+iSeZcIpRaLlqRGO1tKwHONa+XPOWRuh2WDwtJEfjzzSHmVxRpPdTK+xZY3Snh9nM
	 Ql/W5MPQ2x7zXTj7boX8LxQmGlL6A481FvIJ+ECKNv8x9kDmMSjl/P9HQ7sND+infwG8R
	 tOxUEN4vl3OAuRfTND4Ld8lFdWXqamzaRcsQ451zozft86/ITIkKVOAuG6DBWJae46rkE
	 UErFiFjNV+S885r/kgHYcCjP3GiSQl12Pu6h7aVfJkLOMiKGz91tlUD8K42g7GRL2+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzxkYVL9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6418D606A339;
	Tue, 22 Dec 2026 10:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzxkYVL9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C88F1F000D9;
	Tue, 22 Dec 2026 10:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797937000;
	bh=3di0qnMahxBeVpSDnmGSOW+MDLarjJKH4mdJcGQtkGk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EzxkYVL9VtCHYoOtMj9r0fLGa35yHWh6M2J2MOS2PqVHwjQP6I5LY1OVaW0a7S0t6
	 Z81wl/oN8sXmSw3MWpeTVHqPoB3eEfc1FGQ6hsLhnHdCY7RoC1SsoWvFeijWZmgqgj
	 15DUNrwmi8P7UPqBNqKTetPT6N/sSpRyGMDmJKNx+/SsWaA8AjzXovXvUftXFsdljz
	 ofLiEqX16TexVZHq9VCaBfsgO2YUkPluG3PbdRCpCAu/VZTUjflekbkFQYDfVgjsvj
	 VlASE6qk+6pH7MjiYaWmyD2mkKpNQhP//0+VEvFNV8205MoFkCppwvi8PIAzgwt/N6
	 GUeSjq+4cg8Eg==
Date: Tue, 22 Dec 2026 11:56:37 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Roman Vivchar <rva333@protonmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Rob Herring <robh@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Lee Jones <lee@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, linux-pm@vger.kernel.org, mfd@lists.linux.dev, 
	Matthias Brugger <mbrugger@suse.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/3] dt-bindings: mfd: mediatek,mt8195-scpsys: add mt6768
Message-ID: <20261222-cryptic-flashy-sawfly-edfda0@quoll>
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
 <20261216-6768-pd-v1-1-290fc3556bfb@protonmail.com>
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
In-Reply-To: <20261216-6768-pd-v1-1-290fc3556bfb@protonmail.com>


On Wed, 16 Dec 2026 22:31:12 +0200, Roman Vivchar wrote:
> Add a compatible string for the mt6768 SoC.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>  Documentation/devicetree/bindings/mfd/mediatek,mt8195-scpsys.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




