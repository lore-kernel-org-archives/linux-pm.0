Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178749;
	b=fhXbQsorTWOH3RwzdfTZkeittTNnCOghyVVXEj7yfNfutIpDzscrtK+rIKP/TE2+zB2+
	 3hoq7SUt5xQZUv7LOL8N8DsT5TUTvqMaeYrz++B64oVcuINpFgJ4yzt4gXVrW97xkoxqI
	 FT0UChDXtHs/hUzxj8K67LQKpSIZrfW2fKwI2LHhfVZLRlQD6Nb+lw+CeHZppzzDsq0yX
	 g5+wJh25g9TaYmCjw8PguDHVdOkyYvf0tbZyJGOETt1PGHaK+kLX60gs9Lu2fV9lfrsiG
	 TvHFftnhg6XS9eSFc0WXFAaVo/DIw/hIP4mXgTkfW6idipN7/DpiIuYD9yZUATa+bEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178749;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=DeZyTub9mHLYtWNWhshxb6tCFEtooTFxTyLVj7khAgU=;
	b=K0/jchB4XX5fdRrDW3IEA8VznexwTrsCO61JtoTWe0kClPRedsDZ8hvy09/+iRUzh6Oe
	 80JidCyQpsK/Wws/j1gXHxGK5sNaGOF6PskTAvK7VqY6YvnX0FXM+Euxzis07/7qL7wVZ
	 0vsKMcedZvGNUQgmj7zHRpylddk+uFUeNPXFCFt2vQwB4hLhyn3B5yqf6F9v2iYR/l8Jc
	 eU6A/6WCCTvq+iMEyK6PmgkB/FRv2+HngPJHxHsw6nV9aycGawMdJnQ6yaznoCvmTFBNr
	 TCyV0I7mse1Gu1IqDlx9aYAP9SYFTQSiJXBQLeTrmWP3cpby8+PWSnWiE7Ns0+R5/bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=oghlx+RU;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E2C606A325;
	Wed,  2 Dec 2026 02:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E2C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=oghlx+RU
Received: from killaraus.ideasonboard.com (M106072015001.v4.enabler.ne.jp [106.72.15.1])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 481DFC13;
	Wed,  2 Dec 2026 03:29:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796178588;
	bh=sK68okJRFaLvmIcLL8UoMeEqedfNtp8bujdLSoqOlWg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=oghlx+RU4sxq9Tb1eJh3OHrVOTRJvi7rNn4XzTyYEObuJX6YvOhPND/LRxT1h27+X
	 Ks4070G/A39HGIl5Vy6uz0WfKSelVLQmFwC9kA8MtT2UjNfHqMsoxxEdA9d7gOOU4p
	 3vAVk1V772vtHApI+0XB5r/7WPgxqA2a1hEcXxb4=
Date: Wed, 2 Dec 2026 11:32:22 +0900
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
	linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Subject: Re: [PATCH v4 03/13] arm64: renesas: r8a78000: Add FCPV[BI] nodes
Message-ID: <20261202023222.GB372687@killaraus.ideasonboard.com>
References: <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-0-1b2072e8c37e@ideasonboard.com>
 <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-3-1b2072e8c37e@ideasonboard.com>
 <CAMuHMdVKr2fGN3k0LYHhoFp3Rp7_=KfTB6tQkGYDof0Em0HVtA@mail.gmail.com>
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
In-Reply-To: <CAMuHMdVKr2fGN3k0LYHhoFp3Rp7_=KfTB6tQkGYDof0Em0HVtA@mail.gmail.com>

On Thu, Nov 12, 2026 at 03:46:34PM +0100, Geert Uytterhoeven wrote:
> On Mon, 9 Nov 2026 at 14:35, Paul Elder wrote:
> > Add DT nodes for the FCPVB and FCPVI IP cores in the R-Car X5H SoC.
> >
> > Use the SGD1 clock as it is likely to be the clock used for data flow.
> >
> > Signed-off-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
> > Signed-off-by: Paul Elder <paul.elder+renesas@ideasonboard.com>
> > Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
> > Tested-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
> 
> Thanks for your patch!
> 
> > --- a/arch/arm64/boot/dts/renesas/r8a78000.dtsi
> > +++ b/arch/arm64/boot/dts/renesas/r8a78000.dtsi
> > @@ -1574,6 +1574,78 @@ mdlc_aon: system-controller@c1338000 {
> >                         bootph-all;
> >                 };
> >
> > +               fcpvi0: fcp@c5030000 {
> 
> Please preserve sort order:
>   1. Sort by unit address,
>   2. Keep similar nodes together.

I don't see where this patch breaks sorting. It inserts nodes in the
0xc503xxxx range between system-controller@c1338000 and
system-controller@ca410000, and all inserted nodes are sorted by unit
address.

> > +               fcpvb0: fcp@c5038000 {
> 
> Do you want to sort the FCPs within the FCP group by unit address,
> or by label?

As you maintain this file, please tell us what you prefer :-) 

> For the contents of the nodes:
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

-- 
Regards,

Laurent Pinchart
