Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206565;
	b=ojk411ogjh6TKrAZPC6pfy3S0ateuJ7iDCBGu0LNqupOBTjmJSFwkTjHmUeDl9v1BLkf
	 ySY1AzJ1FdjVwvo/LhMSLsnKkObqwNOkyrgJ44qQCwl58FGfQrJY3GWaPTPEQinzyK8qP
	 AHpIFZoR+EyeLn9B+HJX0SQ9QK7t+XyHToNgCy2zONYXAoNf/8+61YE1mCd1NNQQMNNgQ
	 uw69KTU6VlSPs9ME1PgkZD9ZPKynrpxIhd3FxIDaVpPMwaOsWr0t9iC/Jvo0ccCGWS1hI
	 l5gMXW6wOQPkR/PM9CwQ3w7SlacbtybHvcS3GyFEYrxrVyNd2cuiz1KPjpC3yA15iXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206565;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=pFem02AM/aI07k3navnpqLNBekNxuqABDAfsH7idf3M=;
	b=mhpu16Z2GTMykxwTV8AQnh7A88I8OOukR41uHFc+GonY+YvdB7HiaosRY8keyZ838FPP
	 LiuGlFOpWWZ/O64uZXnfB9+csm32O5Rgsr5ZRcAQgMXJA1crX00qXrPGPvsGOsRVjbarS
	 JwW5+uIIKmXghmMRabf7CKvEtS/TEOxo44FA2+O91quIz4yWozXEl9cl2GVAwNzd210dN
	 kiJYBPUQAgEIT2qbBQfTITbxOCJdg/d7q0IojGB5JHhhQ3sJ1TAkMdlgJJZQK4Q70JBlm
	 n1sx+b+uSs9Hlt5edYDKcajNkZBJ2uA25eB3FusWBQ2ZeXYI3GcvqHPv6wy9eZ7G3Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=UUXMJJHZ;
	arc=none smtp.remote-ip=103.168.172.138
Received: from flow-a3-smtp.messagingengine.com (flow-a3-smtp.messagingengine.com [103.168.172.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2955B606A31A;
	Wed,  2 Dec 2026 10:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2955B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=UUXMJJHZ
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 8DBCC1380174;
	Wed,  2 Dec 2026 05:16:02 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 05:16:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796206562; x=
	1796210162; bh=pFem02AM/aI07k3navnpqLNBekNxuqABDAfsH7idf3M=; b=U
	UXMJJHZbolTzamxm+Jl8gOYlLYmm8mFsccPkk/AYV8qTLhFMoYccKTuVltLNZBAq
	mAwqAElUfhJS37G+S+DXGwbeOUBlhaOdhzLv7aRjy2KXUMPv7RUY0bVR8vH2iK5F
	sihW+rrytwtQDaPV6He1Th8nnB2Mk7tVo2iyWwYEnt/Fs20wRbpO4CZdiYpGCozj
	CkCi9+jIuI13Xm3QHHzCErvKbLNVLzVxyE2uQ5YWP4pLRFxRVabxOgIV+b+nNhzV
	9Y/mx5700Eo8s10gqhbTQsiRoxdyxWcFZgx/0aW2USUOU7WS0G5xibpfsieOx47s
	ImuuUoxKLlHElvkRTQ6ZA==
X-ME-Sender: <xms:3O8Pa1a4SXtYQaVzmH-zuNNfRe2XQxV575IsUtZG3w-MUI7FfBaAjg>
    <xme:3O8Pa3OU1xhfHzf_OjIiYzbZJsnwxZ_WZIZn7dnS3umOTjJpn94eYN8TBrV_jaCfG
    lfzjiCzJI6l2lCHA60pV24vj3ZhUoWX3dpgfJcv8FUKVcCk9_JDX18>
X-ME-Proxy-Cause: dmFkZTF60FZvfdEAHazA8ydHbhdjvGLdTpS7KUoQCDT6b+ALHrUPOB+xWw2l79ACDzwOss
    qs25TE4YPmE+Tkt8QIT65GS4gQL0PrNateS+6+8bbwEUm4pA0DqaI3wuY6OGsfjm04JQUL
    PWzP5m8/JZqtqzCjsY0LDYO8h0pn0h+tQsEfOMqRrerC9rACWe3YMbYPnYBWYSuxA/vq3x
    TSNxIGEp87yQOKIA7TM8WALYhKeRRaNlBwS3FWfvWyw0/+0zzbA2EIAJ4HNAIEWy2c0S2F
    ZOpGIFW+CXq6KimXyHy9gcdrI2Y9HO6ttb3lHLKupGBpOAEnYsgR09RvSsQZkEsBTc6Zre
    4KGmMCeCNNROFoY/4Ebk5QCV+/Ude9CvT5WlErEdJOX3aSBP+bfYXdGl8WEEm1pj3ZoaAu
    C1gvEOezX4ecz/brwtaYu4uLSJOmUK4lNv5OZAmXtiH1XVUrhsy/puLIBF+CNOao+3ZlfS
    Q/90/K2WO+nM/DIPkJoywNaMRRrp2BCV9Tp4Wbv2i+5MrjX3j/GhwiMhgkzT2OXgsoP8nr
    w1vSU6XFsfF0RFcJqKNvsNigN8wXz1YiY0XHQV5uwQLL93uap9T7HqkKfBJvqs3L3DavlL
    cn0fREHN5+rqY2uz8IQjB+eyjAmv+A+4mFXqFQJjbgJorKU/gJjYkbhBTo1Q
X-ME-Proxy: <xmx:3-8Pa24XdISRkj-3nEmGAAlmQU_Qn99-zLMgkf18tMLjK9Pmhw7SvA>
    <xmx:3-8Pa7wc5osfB_r2x3RU1YR2JK5on-ZQPc31tpbMZYUrpYpxnsAPMg>
    <xmx:3-8Paw8LL91ugj5z0KNOtm0Tb8d34BXKWVh3YpAwPm5DLkqlg6IPSw>
    <xmx:3-8Pa3EZPvgNyz2REAVAfZOsW5gDsJWJSKNCqp99NO9RzsILlfRegw>
    <xmx:4e8Pa4gMPPgzS-QK40fJtOAs-_ucs_4nw1KtHpJLkaHR9P_vri3-Nvd5>
Feedback-ID: i59e84a84:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 90FF0F8009C; Wed,  2 Dec 2026 05:15:56 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ARRLx_8nQwf3
Date: Wed, 02 Dec 2026 11:15:36 +0100
From: "Geert Uytterhoeven" <geert@linux-m68k.org>
To: "Laurent Pinchart" <laurent.pinchart@ideasonboard.com>
Cc: "Paul Elder" <paul.elder+renesas@ideasonboard.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Ulf Hansson" <ulfh@kernel.org>,
 "Mauro Carvalho Chehab" <mchehab@kernel.org>,
 "Philipp Zabel" <p.zabel@pengutronix.de>,
 "Kieran Bingham" <kieran.bingham+renesas@ideasonboard.com>,
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Message-Id: <c0cff31c-e6b1-4fa4-879e-eb5e78cd6b75@app.fastmail.com>
In-Reply-To: <20261202023222.GB372687@killaraus.ideasonboard.com>
References: 
 <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-0-1b2072e8c37e@ideasonboard.com>
 <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-3-1b2072e8c37e@ideasonboard.com>
 <CAMuHMdVKr2fGN3k0LYHhoFp3Rp7_=KfTB6tQkGYDof0Em0HVtA@mail.gmail.com>
 <20261202023222.GB372687@killaraus.ideasonboard.com>
Subject: Re: [PATCH v4 03/13] arm64: renesas: r8a78000: Add FCPV[BI] nodes
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Laurent,

On Wed, Dec 2, 2026, at 03:32, Laurent Pinchart wrote:
> On Thu, Nov 12, 2026 at 03:46:34PM +0100, Geert Uytterhoeven wrote:
>> On Mon, 9 Nov 2026 at 14:35, Paul Elder wrote:
>> > Add DT nodes for the FCPVB and FCPVI IP cores in the R-Car X5H SoC.
>> >
>> > Use the SGD1 clock as it is likely to be the clock used for data flow.
>> >
>> > Signed-off-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
>> > Signed-off-by: Paul Elder <paul.elder+renesas@ideasonboard.com>
>> > Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
>> > Tested-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
>> 
>> Thanks for your patch!
>> 
>> > --- a/arch/arm64/boot/dts/renesas/r8a78000.dtsi
>> > +++ b/arch/arm64/boot/dts/renesas/r8a78000.dtsi
>> > @@ -1574,6 +1574,78 @@ mdlc_aon: system-controller@c1338000 {
>> >                         bootph-all;
>> >                 };
>> >
>> > +               fcpvi0: fcp@c5030000 {
>> 
>> Please preserve sort order:
>>   1. Sort by unit address,
>>   2. Keep similar nodes together.
>
> I don't see where this patch breaks sorting. It inserts nodes in the
> 0xc503xxxx range between system-controller@c1338000 and
> system-controller@ca410000, and all inserted nodes are sorted by unit
> address.

OK, so you prefer to sort the FCPs within the FCP group by unit address
(same for the VPSs), which seems to be what we did before.
Note that it's different for e.g. (H)SCIF([AB]).

That does mean [PATCH v4 06/13] needs to move the VSP nodes added in
[PATCH v4 05/13] again, as it adds more VSP nodes with a lower address.

>> > +               fcpvb0: fcp@c5038000 {
>> 
>> Do you want to sort the FCPs within the FCP group by unit address,
>> or by label?
>
> As you maintain this file, please tell us what you prefer :-) 

I am fine with sort by unit address.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
