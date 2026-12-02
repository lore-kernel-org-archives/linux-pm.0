Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205957;
	b=D/y45sa61nRApklh2N66BrLB42NU4WF7HOG74ABW2eN+O9x5OZyQ2t3aLloFwNKdo6JZ
	 OUa2anU4lf4HSXyPOJAyi59OewGxxhKcjEMMASoiyklOUfu+qjDn6l2aPVlma/zkeL1i/
	 jGZ5GzHILMbZFLXB4Ws/+d91GVHh+UJj4UBjUblWpMbVdlxJ+NVLkYiAG8BFEqKWgK4R5
	 8zkkZoKjLmh3fsGyBdHshTDCR6nqE8rWYddKiXlVjgD7a4MoK3o2GgxiRKyrr5tt43vxB
	 /s6L4Cp06Qip97mmvdAXPJJpJE1a+wkxybl8QR7IHCuNHGxVTpmccVVJpgzqfarz9qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205957;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=QtLiVwgA6GBgZTuiw6dybnWfvauDjx5nQhMZDNUTzZU=;
	b=GR5tR/gA8Mvzf56Qr+gPHJdp1eV8YhRL3uDdG0/XTwkT1Pf4FCxjp8FejxDdjLnVEYTc
	 MgeuetIW3mOBpjtVzN5+wheujuk4lLSyxztJnsKI22Z4Xec5Kngf+XjzVuLvpNvnIxlGx
	 yJGYuvVirGZ/fctEtxx+zmNT4UaJZ+NVHwwwnbWlHkR3KzdRyanxCNDoN49f1gormOW7e
	 X9kNbackDqB+cZir5msjc2hjItxLN7HsNbsX8zM7pVysYaaz1mnWlDTXFnO7ANdifHL3F
	 wACjbRCL9FQ3imUF+jBGh3gaUc0QwyRthQFRsxA0S7YQNImtM1H/PvSQvhWKndGwLlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=bCjysGml;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=cmb1IQIx;
	arc=none smtp.remote-ip=103.168.172.138
Received: from flow-a3-smtp.messagingengine.com (flow-a3-smtp.messagingengine.com [103.168.172.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC29F606A32C
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 10:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC29F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=bCjysGml;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=cmb1IQIx
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 155A3138010A
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 05:05:56 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 05:05:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796205943;
	 x=1796209543; bh=QtLiVwgA6GBgZTuiw6dybnWfvauDjx5nQhMZDNUTzZU=; b=
	bCjysGmlv/Hbkb3WCJ0hsAhKA5IV0bblBldXiUawKJqn1E8/ZwIu++RqOlfrwlsz
	d5f9OcgDYpO1KqeSKmGPPB1NmrN7Qx669Qh1v/JxXWy/iGv3brprV0bQizIdpmMW
	NOaR3kW74kHxfCxEVHxNefRkPMHQilH28MWVIEw0BE7GI9Yj/Vme2Bp43xcoOZiD
	L137fV4ztlCB7p+BiXBKCyXRzA2FPUbG2JvQqHkrnGQBJFCHiQ9Bmnp0aBAKbodm
	tYLeJD0IWQJyUriqHBeYgudwMjAI0Afv7idewFB7c7P9mOUCBEZFShZJErCAjT8B
	OeK/9rY+Q6GWr+kDatS7Hw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796205943; x=
	1796209543; bh=QtLiVwgA6GBgZTuiw6dybnWfvauDjx5nQhMZDNUTzZU=; b=c
	mb1IQIxo9aDFwewvJevFXkFUdBiVczpW0rqTT9nXQgOPYn8pB+mEoZrfvKxGv0Ud
	yUoAYAcIWguSbsvLeHxfst8FYVq6svv2rUE7umQg91+j+Fk+9Qf2AO1dRIc6JGLO
	KJaUryvZ61tSKLd+3qJuxw9WOkQheoWUp+N9fSzEWoHaCcO1WR8Q64VF1Q0ABvS9
	MsHy8ywqvJVK/F0Y61lQwoj4Xa+lVY/cmKsHglbHNkQW2DTmxrHEgtcw+z7YH1Ia
	7Pf825gZzsJGaRKnQzG5JOCTLToGJBUay1WYxHMrZk7IvD4neELDLR24XSeZwtyZ
	0ryAA1x3jqOnSSREaXc6w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796205943; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:adU7DRXKm3ziRzdC8HV7bmxEO2LLDbkGdYdDJQa82J+Mzs8
	ratzyIF8n0Zxq0L+Rd6AFWSc59keDxwRURvlKV6vo+4pA6z48965nINKjkvglGdb
	MaTBHo+1N96vazaT354NPiGd+wcXpKuXM7mkjp5tp12BXUBb8fBNFOskqnYRaTmj
	vCEVJ6c4Y7BwHh0Mo5R7XSSm9HxIueDy2gpGRIhMdLnlIZcOyatLCdUJP7z4ReIc
	sPOv8h4zcx1HlG2MqKpSWtyhllcvvSe6RmSD8sTgHePnK7b0SB/aHng04qC+aqEF
	6rNwZK01Ct3siwkR5MB0w+xPHlKd1vatipvdChw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:xJD/4SxEmcDHannLzXkQdgxilJgqDGeiKvAH+S4B4VM=:4mtulDRqt37dGQ3AmKkyIpvaUF3QsgROC7BiNtow17o=;
X-ME-Sender: <xms:b-0Pa70Gi-4rme8VOg8jg9IT1buvgfn6AcjMRtyis9j0hDW_bhnU2w>
    <xme:b-0Pa06ACnERGFeA5-SIpfbhoHFSWFxQ_8RyK6LoEfsWWypf0vU6yGtxeUKW2txex
    8YapRlAK-DUqQygXYfulDunekDDC_gRNZ6BMAcamHaank5KF9DdMDZD>
X-ME-Proxy-Cause: dmFkZTEdLhbaYCJ/cXsWYkpOzap3t1NHRT8rfmmShMc0mKmZAJsYH+YvBt72164LqESxY6
    hi9tfN9ooX4e+8RfMnqlH0P0HvnEBp3qFfnzO7fsBB984cfpsIVRpbzjymyF+Elv7x1gtV
    GmIIoqP5OUoBWkm9QwpmBoZoPb32lxTyFakH9XAYYB1AxuVYE5KZC/M2/w03wlFsRPwAXp
    zuBNQsByaIEi1AxqnWCM7OloRb0Cl0ec/Z7ET+i9u15oIJJBVJS6K0CANal4qeIvjPdhb4
    33xl0N/yYSsOa9CuJFkXxfGQ5kARq2ywuHkmG4/83IStKD5w6uWp9roa/PRcgXChPeagZz
    4XLkGISaKZtyZhTGeL+0YtWqGF34dzNQFYe9qLMRz/rY8OtzPk+zrfYmyXzcRvTwMz7hI0
    pyvbCyOnWLNzIw3aat2bsmDfziYg7kWbNRyOpTCbHC/ioNhBTyjYhZWf1vXMZSx7PHR5WW
    C+/fcmPR7Kgx/hr1ki84TYkHkzEXIwinynnSnr/XebxAIqhsnUABXTTHkjMZrk16P+F39E
    ASuAqgjEzIu1A/ryOkIrLaE15Pd0ZBnftMC2r7yEpMmf/X5ED9YcXKq7b536R9HHxsGiBm
    x5/3UKb9Zmm7oEuof4pEL7NH7FwxHeSBLeStwXlJ0QwjS5o4+kCzQuhtOMxA
X-ME-Proxy: <xmx:c-0Pa_VUMkFBJ5UnEa3v8itRBpYJl7VAWUGalUDAy15mTkjfhLZjMA>
    <xmx:c-0Pa6OJk1YUA8kfv1zSi-Ze0nlGe9FGVsIcLStBpQVk-Lcx635ymg>
    <xmx:c-0Pa6661wBdxVYg1QS583RNtLgImtRp0RDksCRhtJ--W8IgYMOjDg>
    <xmx:c-0Pa7rDgNkCzh6IkmXL0KONjMVE-FVQOb1SeWAzmaYqAPdQNju0hA>
    <xmx:d-0Pax81oh17fz6vx-QPFfKo6VFXOEdULdIAROX5QwYgQUJREat1aHRt>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 7FDFFF8009C; Wed,  2 Dec 2026 05:05:35 -0500 (EST)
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
X-ThreadId: AuyGxEXtAo5g
Date: Wed, 02 Dec 2026 11:05:15 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Geert Uytterhoeven" <geert@kernel.org>
Cc: "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>, "Ulf Hansson" <ulfh@kernel.org>,
 "Philipp Zabel" <p.zabel@pengutronix.de>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 "Marek Vasut" <marek.vasut+renesas@mailbox.org>,
 "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>,
 "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>,
 "Kevin Hilman" <khilman@baylibre.com>, "Vinod Koul" <vkoul@kernel.org>,
 "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>,
 "Laurent Pinchart" <laurent.pinchart+renesas@ideasonboard.com>,
 "Paul Elder" <paul.elder+renesas@ideasonboard.com>,
 =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 "Sudeep Holla" <sudeep.holla@kernel.org>,
 "Cristian Marussi" <cristian.marussi@arm.com>, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org, arm-scmi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Message-Id: <1a408154-72f5-4b1c-b0b9-fbe1ae618e1f@app.fastmail.com>
In-Reply-To: <aw_nCRWgQnS4_RDX@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <2662280c1da8bef86018c4ea2663ddf5b14f1639.1796043912.git.geert+renesas@glider.be>
 <aw_nCRWgQnS4_RDX@ninjato>
Subject: Re: [PATCH v7 04/14] clk: renesas: r8a78000: Add clk_hw to clk_map
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Wolfram,

On Wed, Dec 2, 2026, at 10:38, Wolfram Sang wrote:
> On Mon, Nov 30, 2026 at 02:12:35PM +0100, Geert Uytterhoeven wrote:
>> From: Geert Uytterhoeven <geert+renesas@glider.be>
>> 
>> Prepare for mapping to other than fixed-rate clocks by adding an array
>> of clk_hw pointers, indexed by the clock map entry index, and populating
>> it up-front.
>> 
>> Move r8a78000_cpg_priv.fixed_hws into get_hws(), as it is no longer
>> needed afterwards, and drop NUM_FIXED_CLKS.
>
> This one I didn't really get, but I trust you and Marek. Just some
> namespace issues I discovered now...

r8a78000_cpg_priv no longer contains the array of fixed clocks,
only the final mapping array.

>> Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
>> Tested-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
>
> This one still stands. It works fine for me.
>
>> Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
>
>> -static const unsigned long fixed_clk_rates[NUM_FIXED_CLKS] = {
>> +static const unsigned long fixed_clk_rates[] = {
>
> r8a78000_fixed_clk_rates?
>
>> +static int clk_id_map_find(const struct clk_id_map *map, u32 dt_id)
>
> r8a78000_clk_id_map_find?
>
>> +static struct clk_hw **register_fixed_clks(struct device *dev)
>
> r8a78000_ prefix?
>
>> +static struct clk_hw **get_hws(struct r8a78000_cpg_priv *priv)
>
> r8a78000_ prefix?

Do we really need r8a78000_cpg_-prefixex (yes, including _cpg to be
consisten) for each and every local symbol?

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
