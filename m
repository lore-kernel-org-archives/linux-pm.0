Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338292;
	b=2hcSS9/SwkIMN7RqUg+ODF7VVV9SD4BbOHr4R9p74Hz/F2OgGcjq5FX0FSKZBOchbI4F
	 ADgYErmTfUfuX0+4lZSyzcTsh3+Ij4NDgjjx9xwxRsqRLJ98T32yNzKhO8Uu1NO1ZOhIK
	 Fgz70AQxC6BFQwzIubBnnF6re+jj5T+0ig/GTFiqCqlpiSNYUuiX5GZpgnWINMLqzwZep
	 1rI9mME3LjzvKO1Pa+1p5I6+49DiJ0VtgMrCCNR/MpYAnDifJgecRDpHcZK0m+4Z0MVjb
	 jhyuiXSLQFopEiSKBAZf6Y+Zs8ZuOPngJQpY2QfZH2M/guiO0R8ZiqDAkqisaNf65dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338292;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=G4v/U9uGL3wtVzz7Wn3C1clHUlI5LLQquOZAwbg66YI=;
	b=uZ9BGXAIFkCcntrm9EMS26Q8olj2c5pyEzdlpRz/dS8MKuT9t9kmbCTd3R55AkiUgSWU
	 0tu7K2mmFRG/FWdj9/gikq42+M8zi4iqntCDEwOb9X6grNHF3SN+hKLJ1rLdTAFo/xq5D
	 jCU7XFws7mIZWuLilxNCrqBKZ342KnwzmniSb7kbI1F+c6X6m3vxnTT4OfrWsZXyqv2jg
	 UD1S7zKNUM2nox3FRVm7AEgMyFBFGJCdMURgjtnwSz+z3NDMkc3ymRZ6yc0iTzm+2eui8
	 rivnKRu4AJOt/VqPHtqpIY2jiKIw00Qjj7XXkqjmZcsLpUfFZGN30VZ/PgEAT051YsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FlhTr7Qu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D264606A31F;
	Tue, 15 Dec 2026 12:38:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FlhTr7Qu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F9761F00936;
	Tue, 15 Dec 2026 12:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338292;
	bh=G4v/U9uGL3wtVzz7Wn3C1clHUlI5LLQquOZAwbg66YI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FlhTr7Qubjj3UZCVdbvLrQWsb6kYr57u/8OKFN9HOn+z7Qr1Hslq9Gnj0VITvHEwS
	 QwzLCdqnE0373HLcopFipg3jIpZ9yFnxtLES/XO9jTFMqTY6FbhDEU8LD8mgaYHc5W
	 QUO4eF1NxyoWTEP/tGrBUUpA9tbyfTCWVizhXyQCoiASYLBxLKZCA1qeZPuzIBXFK3
	 /Dmfd8SCXxb34wIiblJwgmZk5MWy6gb3dtzL0hAQOTBXwGtmTix7sq0XIDI/9T8WIB
	 kBLQtivrFWE7UJaBTy6bcHooyjtSEy6WAddNQa/ed+5ErRy9sJwpxHbw4PFEOHei59
	 S7hLS/aypQ6xw==
From: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, 
 linux-pm@vger.kernel.org, Frank Li <Frank.li@oss.nxp.com>
In-Reply-To: <20261123-ux500-dma40-powerdomain-v3-1-823bd3879d2c@kernel.org>
References: <20261123-ux500-dma40-powerdomain-v3-1-823bd3879d2c@kernel.org>
Subject: Re: [PATCH v3] dmaengine: ste_dma40: Use power domain for LCLA
 SRAM
Message-Id: <179733828921.276377.12272167782682864671.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 18:08:09 +0530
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
X-Mailer: b4 0.14.3


On Mon, 23 Nov 2026 01:01:58 +0100, Linus Walleij wrote:
> Replace the LCLA ESRAM regulator with runtime PM of the SRAM device
> owning the ESRAM34 power domain.
> 
> Use the existing LCLA SRAM phandle instead of the never-set
> use_esram_lcla flag and the obsolete named memory resource.
> The bool indicating if we use LCLA SRAM seems pointless, let's just
> check if it's NULL or not. Simpler.
> 
> [...]

Applied, thanks!

[1/1] dmaengine: ste_dma40: Use power domain for LCLA SRAM
      commit: 3c6c0122346bdabc517453a595af2a90338d7ecf

Best regards,
-- 
~Vinod


