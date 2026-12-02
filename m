Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208033;
	b=elsF/dwk2Hrz53dphkDTEVERPjX84XjFXaAkfXub2kOydGmGts2I0raPMjOcfg0uwIV/
	 2QWooOV6UqYgkahU4ho2YhCDMUWTCLgfPtiVcpDMwecrICSgpdt53tRLleqhjCvcb6c7Q
	 //XT4A9sBy3Hi3Tp22TshZpc/3EBXuQLhdLI/CorASbINpVChLxqzQX7r2NnJgawpLWKh
	 Ca3kLpputSpJmzN9Om6JKRV8xg9Q2z0QRr4p+u4BN3AP1N/oZas/IvpLP6fklV+Z4UN5H
	 I5PSlGbUwip1B2aYqwKlxGzFioGrR4QLm1o910/WX2zJrRxZWQTh/IKxSLHKWK+HcoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208033;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=SlCO3xSEMBnni+580JEskU0jki++m5kPtEfX/9+6FO8=;
	b=VuPFblBjpRaCXUitNM/jlMZwl3FiPCCnL2tgdbIhIuCBmWmRm//sQcoAACi3MPlMWSjH
	 f7ATSkvsRWoVAGz0rVOMtehDHl+B1GM0PzToK+Mau6rNK5O4pQ4JQH1HmYJ+H0jewrjw8
	 0EnPPS8noJoapigMmWxVor3l3CzqHTg9Bq11uH6t6IHrLqWDyqF19a08tkuSnQ0qgV182
	 wi3NwfXZgCuLdtpaWY5MuAGxcv6xcHJeuYS3J1YKplHjri7JarAw8QZemxtVFlsGjcVMG
	 7toMmAD2YJvLRSVbxWSPdBZtIG63EMP4N4J31k8kpSlTvRStvYCMy+haqz57UPkfNiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=fJiloDm4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=DnY2twrf;
	arc=none smtp.remote-ip=103.168.172.138
Received: from flow-a3-smtp.messagingengine.com (flow-a3-smtp.messagingengine.com [103.168.172.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44410606A684
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 10:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44410606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=fJiloDm4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=DnY2twrf
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 285B31380161
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 05:40:32 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 05:40:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796208019;
	 x=1796211619; bh=SlCO3xSEMBnni+580JEskU0jki++m5kPtEfX/9+6FO8=; b=
	fJiloDm4RyS7KuxLMfLDOM65fIikHK2xTfD1THuDM9Jf0j3hQGZ8jceHW1w9Jk8o
	I79Tww0H+Pc5pc+Yg7kxQ6tiahKsBVdEst4fxoVv3dQ7bEucLp+vA69Ao2s7RTk+
	1X5uulqUHO59F34bZBZRqQL/3T7m1N0tET2d//VltOyrXnWYiEF2G8krziEuwXUh
	I+RatuA5Y6AzIJCwahiJdLqttqZ9KXICMsZlpOVeDACz+RPYuMKZX/eooDhPIarw
	C6OFaMVUfnSBWiLpp9WEa4ntVz++wKeONuYnxOE2tU8qmL2XH7RkqujTczKgUTVQ
	bQXYPY7RNkjBuJR6Z1KjcA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796208019; x=
	1796211619; bh=SlCO3xSEMBnni+580JEskU0jki++m5kPtEfX/9+6FO8=; b=D
	nY2twrfDSqonhbKUC+EUdt8v0epobJBtkYA26UNA5i0HAa0bGuL3V3ahmP8rRA1s
	/dGaUelZYFv2Pqejzqb/AhU6A6nPaW/sPKv4tbCK5/ExeXJ4Fl1U0ajI/ZCUcQJj
	30gQO4lKd3eDPDhzNrROurXVk8p+5a7ZCGJ3TFCFGlLueuAJ81CC48Id/60vdMbw
	H/2QL+quPX/tFNCy7sR1LzhRN8yzZdPgr1H4aGmPU/nizdYzJpluKtNgVZxldDU2
	SE4cmjIC9maXqq4r6JYHUoIOO0UqGmZI1nmY9TwKrDo4ORbNjUYGAZG/8t/pWV9J
	UrNyQU3vAqunQZewzx+3w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796208019; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:Dc3wd9XF0eB9utrQFrSGcWQ4SmcbLJV+0y2/pci5NZ42NJ9
	eh+UYF7H/E5o73VMz2kpqbx+QC5NYJXqO/EYke7J5rKm01Dk6We6Y8KfWXPrthdI
	0tHWucvl38nshpdB/LitPF4mAEg0/gLSXFugtUgJZesFNdi4i74UWVWjTQxG5Luf
	uWJSvteB3uS5UQLcH/xvogwZkjjtp1O8BtmxoMXYmGduHxnkM8k8WlI8lG0S4fZ8
	4MODxtTZY+G63o/2uAyTMlXtgshXjjSmKS+6SDepPj8SKLiXZ1Xo7FqDwoWMrMhW
	qdqC1WHC8GkZocmie57eAQv9k2ThOV4PDvS5iRA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ht1DFNkJFZZz4Wld7e0xZ4oatmsgQqonQd3fLgAVkqs=:Qe4lUw4WB3tZH1aMAy4VPqIqpiI1IdkVh+rlo54zrH8=;
X-ME-Sender: <xms:ivUPa7H6RxaKJZCiRZMdnaE9imenxGWKNHK5TgGWBQ8KimArgXqZ5Q>
    <xme:ivUPazKXm5z8CFAkTpBefVJvbEqE0nFGSSYDl0X-Hqg4BIxO-2tg0A9kwNU9sbWPf
    jpetzSJb7ZRC_eEUmKFhd7Thec9AN_ULRRxiOxo5xkyVzVjL_qmaGk>
X-ME-Proxy-Cause: dmFkZTEcMJmWPFFjS4u2HbnEJ9xwwjAvj7KLpy4DUxEPwuLoTX6da37Y7rt5ltjIipIGB1
    olJjbIzb1CZZ7e/i8S/pSuYGsDUJsumVB9av7QkBrwIdp2aWENuJ2u6ja9fgRwy4IxYk1q
    ErpO4sCRRH+GaOnriXWvO0ygAkmkvXXBnbdFBQjnJINuI1L0MGihy09yNpVleMyxXID9v8
    MB25K8HdQpnz+ZhVL6sGZ4ZipTgDVqt/NoXQ0f0BGdOhWLDTJo860blLh6oPr0mY20L422
    PgMfwk23NDdNYDjdETDpIvgizFqpI977gsecMrhtFCZ58or8d+rLdbtj/x33m4C4mTjZUI
    w1qkbexPqEo+2jwU/NYyVLRGEK0/GQILAMNUhAzcIV3/KbFD/sOpCGhFwrPxgpQb8mALd6
    0I2IFgU0FsJ58hxyHt/Cdwq1uJpvf5eY+bzaQ+XWpDwYz0U64FGu+QlBpBM1J0YDyh95YT
    /u1MxsjTX2l0oOqDR6FlA1oVLrvspiFqSPqMW7h/24y9usM4An6tdfwHtpKz83rE5cNemI
    bRxUxjr9j7M/W89gWu+isn6BEzpptGCaLPsEIW3OXWCfeTsh25UKH1XpLi9SwA9GjSq4mU
    SIsAx/GRplu0E5g1DTTc63Eb0Rd6OfUz1BYC+BPEigu9Fv/fy0GfpYMBC5dg
X-ME-Proxy: <xmx:jvUPa7of6xNHB3bCqqOwZOjpl_O2pS_z5qkmC78rtXxqQo-HfUrQBQ>
    <xmx:jvUPa1OI0CmVtozmgArDT8I4rbv02kFZxZtLqbY_nf4ET-VQOkLS5w>
    <xmx:jvUPaxkhFEsa7Fhms5D2Ch5vyvTUo8au3aHwxSWykifsnBgeDWYnMg>
    <xmx:jvUPa3v1v2q3b-6jRskgtqXdi-s6Y3lUXkoP5R_aIK4P5FLqIMImQQ>
    <xmx:kvUPay-DUKw4_pVWcX1WyDq1I_biSGxMxLJbZmSuWkZjHpMucZDZ5swp>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id B005DF8009C; Wed,  2 Dec 2026 05:40:10 -0500 (EST)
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
X-ThreadId: AKN9Nm8pr6Uk
Date: Wed, 02 Dec 2026 11:39:48 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Ulf Hansson" <ulfh@kernel.org>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 "Sudeep Holla" <sudeep.holla@kernel.org>,
 "Laurent Pinchart" <laurent.pinchart+renesas@ideasonboard.com>,
 "Vinod Koul" <vkoul@kernel.org>,
 "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 "Marek Vasut" <marek.vasut+renesas@mailbox.org>,
 "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>,
 "Kevin Hilman" <khilman@baylibre.com>,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Philipp Zabel" <p.zabel@pengutronix.de>,
 "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>,
 =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>,
 "Paul Elder" <paul.elder+renesas@ideasonboard.com>,
 "Cristian Marussi" <cristian.marussi@arm.com>
Message-Id: <c4947487-7e17-4ef5-a782-8772b2d090ec@app.fastmail.com>
In-Reply-To: <cover.1796043912.git.geert+renesas@glider.be>
References: <cover.1796043912.git.geert+renesas@glider.be>
Subject: Re: [PATCH v7 00/14] R-Car X5H Ironhide CPG/MDLC SCMI remapping support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Ulf,

On Mon, Nov 30, 2026, at 14:12, Geert Uytterhoeven wrote:
> From: Geert Uytterhoeven <geert+renesas@glider.be>
>
> 	Hi all,
>
> TL;DR:
>
>     Describe hardware in DT, and perform mapping to abstractions offered
>     by SCMI in Linux.

[...]

> This series consists of four parts:
>   A. Patches 1-5 prepare and add SCMI remapping support to the R-Car X5H
>      CPG clock driver,
>   B. Patches 6-9 fix and add new interfaces needed for remapping in the
>      R-Car X5H MDLC pmdomain driver,
>   C. Patches 10-13 prepare and add SCMI remapping support to the R-Car
>      X5H MDLC pmdomain driver,
>   D. Patch 14 enables more SCMI protocols on R-Car X5H Ironhide.
>
> Dependencies and merge strategy:
>   - A targets the renesas-clk tree,
>   - C depends on B, so both target the pmdomain tree,
>   - D depends on A, B, C, and out-of-tree SCMI quirks, so needs to be
>     postponed.

Are you happy to take patches 6-13 through the pmdomain tree?
Thanks a lot!

> Geert Uytterhoeven (14):
>   clk: renesas: r8a78000: Merge debug prints in r8a78000_clk_get()
>   clk: renesas: r8a78000: Replace sentinel by explicit ID map size
>   clk: renesas: r8a78000: Shrink IDs to 16 bits
>   clk: renesas: r8a78000: Add clk_hw to clk_map
>   clk: renesas: r8a78000: Add SCMI remapping support
>   reset: Extract __reset_control_get_from_provider()
>   reset: Add reset_control_get_from_provider_exclusive()
>   pmdomain: Make genpd_get_from_provider() return -EPROBE_DEFER
>   pmdomain: Make genpd_get_from_provider() public
>   pmdomain: renesas: r8a78000: Drop MDLC name comment
>   pmdomain: renesas: r8a78000: Replace sentinel by explicit ID map size
>   pmdomain: renesas: r8a78000: Shrink IDs to 16 bits
>   pmdomain: renesas: r8a78000: Add SCMI remapping support
>   arm64: dts: renesas: ironhide: Enable SCMI devpd, sys, clock, and
>     reset
>
>  .../boot/dts/renesas/r8a78000-ironhide.dts    |  19 +
>  drivers/clk/renesas/r8a78000-cpg.c            | 254 ++++++++--
>  drivers/pmdomain/core.c                       |  26 +-
>  drivers/pmdomain/renesas/r8a78000-mdlc.c      | 478 ++++++++++++++++--
>  drivers/reset/core.c                          | 115 +++--
>  include/linux/pm_domain.h                     |   7 +
>  include/linux/reset.h                         |   8 +
>  7 files changed, 753 insertions(+), 154 deletions(-)

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
