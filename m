Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180373;
	b=Rv8xQFqLhU5FaZ7xau4UFw4EktQnFSJNMYHWoibd738+8yfutuEMBXYf3ph1uGoLxmfB
	 BsV8l8EFGE/jKFwh0hx4DKLcrQLq1zsMk8pniJcjkWOuc62kE6Ez2jYIJJqLscWvIUCGu
	 lT8YCnilbcZYgea7fEV6XF6M+TEBrVMvEfd0sA4PY116L1MZR1r/T9DQN4b/Hl/wj0UXx
	 RxW9b1CeTbK2OkoccyrwMj6EaQC11KjdPF3qCsz4KZf9g/r1H/TiscNzxIShEkEz6uvmK
	 dbrYddiBNKt65ghYEI8PpeeUrh4Gh8EIfHtSDpoibbxXvVcQg/nyGnpGyiW99j6gn2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180373;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=QX90eN5uPQTUSLtlt3fwy+qwN9oiyy8vzxi5jR84Xt8=;
	b=s/WWCvSWbkDrMu/RWnBb3NC9Rpw3FQ9uNL2iHgQ4jZhzimHjL8HgY/jt9lug7ArKJyPr
	 RKVJwpMWc3rauJ8s6FCsE1e/KaYyTkPGr8unrpyRfC679Y4ZeVEmH7uYllxjj4lvBonlm
	 3qpST6OTbhgrtY5CN2l78f7ywttRHq1SAC8LILjEbnEXYc39omtgaQDTqdizzFmR7vQAG
	 jfqNrNd4QNMGDwXb06vyf9QK7aPH/hcZjDTS0APJzkRnd8GvVhvOqs8CRMyG+DSH9wYmO
	 mipYlJ4ZSFlmsQtcPmjnrE1t4FAXuNqbM0DZlWvmKhD8/fL/sFxoFJzQSKkBrBfPUOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b="BD/jV/v8";
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5E7606A322;
	Wed,  2 Dec 2026 02:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D5E7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=BD/jV/v8
Received: from killaraus.ideasonboard.com (M106072015001.v4.enabler.ne.jp [106.72.15.1])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 09D8973;
	Wed,  2 Dec 2026 03:56:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796180205;
	bh=64aiopUcDFpOhrl8uYKtqHhAtRn1/tnIc65foqLlxps=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=BD/jV/v80P81bkafQrstkG6vTUQ0bS9BN2DRRr0vDGC43836f3mzkAnX73RVw9/GK
	 zsVGTsqVxzlFp9R4zW2LDm4Wjn5EdhSQMYr390+EIdVQ7DM7csbqI8ucg2qwvxRYAg
	 i72cPCmhfnKaPhGNjfcRx0Ae1JF88KbFHUFFpCII=
Date: Wed, 2 Dec 2026 11:59:19 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Paul Elder <paul.elder+renesas@ideasonboard.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Kieran Bingham <kieran.bingham+renesas@ideasonboard.com>,
	linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-media@vger.kernel.org,
	Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Subject: Re: [PATCH DNI v4 13/13] media: rcar-fcp: Check device revision at
 probe time
Message-ID: <20261202025919.GD372687@killaraus.ideasonboard.com>
References: <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-0-1b2072e8c37e@ideasonboard.com>
 <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-13-1b2072e8c37e@ideasonboard.com>
 <CAMuHMdVh2RiRhBHmuYupK5H81njgaqNCuFWVUiHjTN17+8a+dQ@mail.gmail.com>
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
In-Reply-To: <CAMuHMdVh2RiRhBHmuYupK5H81njgaqNCuFWVUiHjTN17+8a+dQ@mail.gmail.com>

CC'ing Niklas.

On Mon, Nov 09, 2026 at 03:10:41PM +0100, Geert Uytterhoeven wrote:
> On Mon, 9 Nov 2026 at 14:36, Paul Elder wrote:
> > From: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
> >
> > Verify that the device revision register reports a valid value,
> > otherwise reject the device.
> >
> > Signed-off-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
> > Signed-off-by: Paul Elder <paul.elder+renesas@ideasonboard.com>
> 
> Thanks for the update!
> 
> > ---
> > Changes since v2:
> 
> You missed the changes since v3...
> 
> > --- a/drivers/media/platform/renesas/rcar-fcp.c
> > +++ b/drivers/media/platform/renesas/rcar-fcp.c
> > @@ -14,28 +14,80 @@
> 
> >
> > -#define RCAR_FCP_REG_RST               0x0010
> > -#define RCAR_FCP_REG_RST_SOFTRST       BIT(0)
> > -#define RCAR_FCP_REG_STA               0x0018
> > -#define RCAR_FCP_REG_STA_ACT           BIT(0)
> > +#define RCAR_FCP_REG_VCR                       0x0000
> > +#define RCAR_FCP_REG_VCR_CATEGORY              (1 << 8)
> > +#define RCAR_FCP_REG_VCR_REVISION_H3_ES1       (1 << 0)
> > +#define RCAR_FCP_REG_VCR_REVISION_M3W          (2 << 0)
> > +#define RCAR_FCP_REG_VCR_REVISION_V3M          (3 << 0)
> > +#define RCAR_FCP_REG_VCR_REVISION_H3           (4 << 0)
> > +#define RCAR_FCP_REG_VCR_REVISION_D3           (5 << 0)
> > +#define RCAR_FCP_REG_VCR_REVISION_M3N          (6 << 0)
> > +#define RCAR_FCP_REG_VCR_REVISION_V3H          (7 << 0)
> > +#define RCAR_FCP_REG_VCR_REVISION_E3           (8 << 0)
> 
> For R-Car V3U, the revision number is 9 (according to the documentation,
> I haven't boot-verified this), which is missing.

Niklas, do you still have a Falkon board ? Would you be able to read the
value of the RCAR_FCP_REG_VCR register ?

> > +#define RCAR_FCP_REG_VCR_REVISION_V4H          (10 << 0)
> > +#define RCAR_FCP_REG_VCR_REVISION_V4M          (11 << 0)
> > +#define RCAR_FCP_REG_VCR_REVISION_X5H_V1       (12 << 0)
> 
> "git grep -l renesas,fcp -- arch/arm64/boot/dts/renesas/*dtsi"
> shows a few more SoCs having FCP blocks.
> 
> Interestingly, the documentation for all of the recent RZ parts (G2UL,
> G2L, V2L, G3L, G3E, V2N, V2H, T2H, N2H) claims they use 9, just like
> R-Car V3U.

-- 
Regards,

Laurent Pinchart
