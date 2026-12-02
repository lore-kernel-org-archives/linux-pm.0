Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178916;
	b=ZE02OgfSQONcnoJUUWQhP9N8Vzoo1yrnvLE9N/7TVDZB171eHrZvC4USMwrMlCryZExo
	 JKaHvybH1nlbUBbxP6x04QnsBirLICeTEZQg/JbVN8NzZ+kOidpIoSesp9Fflyq+d1nvc
	 Ao1GfFVAgNFcfiM70TUYg8xabUZelY82CQ7MFx/SrC0viZdNCmpukxZl0ircQ+QBNUdVG
	 /X6ifmjZsCnJNTZHSx5Hlg/Rh5qkpJ6TcmzNwUEolwOMiRhXoWv2VzS2EcbgSLw+Ijbjd
	 WnzS5oPYWMQbmvQsNq81k+9pq/ji/jGR7EPf+XJBjakdX9OQygbvcCsIm0u9o0WSOcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178916;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=kC9WDy8WbP+PJCwt0TaFStBWPP7X0AN/EbRNoXC23x8=;
	b=Jat78eH6kuYNreYlyj386PY/kyzL+00L9ph8BMv15NbnU1a5C8IAooLRvF93q/sUQCz6
	 iNaSFRLgwyTVqIXm8qR/sc970ujfLFFowMOyS0QHheVJ4MDvuSD+8cooLSwSoC7V8LeJt
	 T+9gghuDPm13OW2+aUfZIUSuVfC7HvvLwrK+HGZUmk7uDVZJ16GqPHZvx7WMVta/KHEye
	 Oqm8MT5RTprH4WUxXBwR/QjiaqnJE1AuLfz86iDLcHgBZUNZBL3J3RVnmrPVIuU4eMrf1
	 q1g2I7cCe8a9jvi517tlngpONLzqv4sMstrx1RmF3JT4HYG8U5wkZX0B8L1hlghj9Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b="tb/EH1Ri";
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24F8606A322;
	Wed,  2 Dec 2026 02:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D24F8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=tb/EH1Ri
Received: from killaraus.ideasonboard.com (M106072015001.v4.enabler.ne.jp [106.72.15.1])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id E783FC13;
	Wed,  2 Dec 2026 03:32:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796178755;
	bh=POXGprB2BnuQ6QzE5LiE8+56JN+FUo22x78viVCFfCQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=tb/EH1Ri4H66BJUEaCJHiPZZwZfnOZvYAlaAhRYxJAG8DGEoWw6cS+sMkbFLnnCRZ
	 1cErMNHTywIXOh2PC1vQK+kpwadG49LCf1IB1QcD/KSANp4Z2s9QC0vvXX4ZKNBhp0
	 TSdnu1tUn/6oqZJCdALFFQUKQcgHoRWqS+kZFvt8=
Date: Wed, 2 Dec 2026 11:35:09 +0900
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
Subject: Re: [PATCH v4 04/13] arm64: renesas: r8a78000: Add VSP[BI] nodes
Message-ID: <20261202023509.GC372687@killaraus.ideasonboard.com>
References: <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-0-1b2072e8c37e@ideasonboard.com>
 <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-4-1b2072e8c37e@ideasonboard.com>
 <CAMuHMdWw2O1k44Rn03VOFJ_0RJAFZro-bzmzP2gSD+Hc8UbPaA@mail.gmail.com>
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
In-Reply-To: <CAMuHMdWw2O1k44Rn03VOFJ_0RJAFZro-bzmzP2gSD+Hc8UbPaA@mail.gmail.com>

On Thu, Nov 12, 2026 at 03:50:15PM +0100, Geert Uytterhoeven wrote:
> On Mon, 9 Nov 2026 at 14:35, Paul Elder wrote:
> > From: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
> >
> > Add DT nodes for the VSPB and VSPI IP cores in the R-Car X5H SoC.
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
> > @@ -1646,6 +1646,105 @@ fcpvb4: fcp@c503c000 {
> >                         resets = <&mdlc_vio 0x106>;
> >                 };
> >
> > +               vspi0: vsp@c5080000 {
> 
> > +               vspb0: vsp@c50c0000 {
> 
> Do you want to sort the VSPs within the VSP group by unit address, or by
> label? This matters especially when also considering the next patch...

You're the maintainer of this file, so please pick your preferred
option.

> For the contents of the nodes (except for the renesas,fcp properties,
> as I couldn't find the VSP<->FCP links in the documentation):

The FCP -> VSP link was nasty, it took us a while to realize that the
identity mapping was wrong. Paul found the mapping in the Renesas BSP,
and verified all instances independently.

> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

-- 
Regards,

Laurent Pinchart
