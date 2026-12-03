Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280293;
	b=j9LAcTDmaMLtWJsf+5idBDMlWR++87QNQ4eKSWY4AqWHu90vJXSGc+HhNEi3QqJa7pMs
	 M09erMSvF6ZLw88kdGWfdDYm+AZAeJt5BAUdtvDSMA1pHPU0/QPOMctmr/gDcbHLHjrcm
	 6/M0sgI8PEcKd1EiSC5VilmM/hCdktW5rNSwePJK5LbncdevTfX1zJGvM/iZPSexWapQ1
	 Y67xnq1Q+1CndMNOoqtir0MZn0QeyJOPrKd+udsrxY5eOtb/e6QJnGCa9spapY5FYXV5k
	 ZWRhr1r7anDyFfqBkQ4q7aoerKyU1JKXAPvi8Fe4kZzFjQeR+AQ8jZSk2eu6Vb+Kk8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280293;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Z6zoNs17BNvXLu7RfqNi5c032NfZ3rNar+K2ZAJQeis=;
	b=hiMUaQDAW0UbD/2pcsc5ZudYGRQaoaGFNcW+JDGav8UkUZcztbq7lMYqdUGh1M6843bQ
	 ejNbMzKkTgDFqopIf1LupIziXlf44QUPAJuLXxlZqJZTgz8lgU52usKu5YNzDIpxyt0AR
	 dkAJRIzk/gA7wMlCERdix0xqoYCpv2+QdhMC2LIt5LD/Ix1FSKn3MMkOyJVHXaqJ9AdJO
	 qggJ+u1T2bM3gWcgxtqxqEoXqouTBb+RbRDnAqwuN48GsVHQZEYq2MFPa0Wa1KYKhwtje
	 dLIYb9ccCVvZGAZrSBnI01KDqYUxKYb4lE/9Q/ygTUUWy3YhUU5RGZelSu8Yd+ooS3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=PsnTUEc4;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE0E606A32C;
	Thu,  3 Dec 2026 06:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE0E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=PsnTUEc4
Received: from killaraus.ideasonboard.com (fp7965754b.ap.nuro.jp [121.101.117.75])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 30A848FD;
	Thu,  3 Dec 2026 07:42:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796280123;
	bh=mjv5C1j7gGP+eFSkatwypYdEyCqUsIOwWUTF8gSsRd8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=PsnTUEc4foM2qbqIrx7UPWmqH2QrooorDmmvvxJZkphUMaBoVLAze/QrzHqUy1RY+
	 0/iY/FwHBGb+2Z6FgopgOA2wfCHeQpof4Kg/H0CFkP9TBuQWd0TPAv66+MxDjCHtaB
	 L6f66/XkzL2nFddbgBmRmp+PiDX+E5Snovim86gw=
Date: Thu, 3 Dec 2026 15:44:39 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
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
Subject: Re: [PATCH DNI v4 13/13] media: rcar-fcp: Check device revision at
 probe time
Message-ID: <20261203064439.GA535199@killaraus.ideasonboard.com>
References: <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-0-1b2072e8c37e@ideasonboard.com>
 <20261109-epaul-v7-3-rc1-x5h-vsp-fcp-v4-13-1b2072e8c37e@ideasonboard.com>
 <CAMuHMdVh2RiRhBHmuYupK5H81njgaqNCuFWVUiHjTN17+8a+dQ@mail.gmail.com>
 <20261202025919.GD372687@killaraus.ideasonboard.com>
 <20261202165559.GJ3157946@ragnatech.se>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202165559.GJ3157946@ragnatech.se>

On Wed, Dec 02, 2026 at 05:55:59PM +0100, Niklas Söderlund wrote:
> On 2026-12-02 11:59:19 +0900, Laurent Pinchart wrote:
> > CC'ing Niklas.
> > 
> > On Mon, Nov 09, 2026 at 03:10:41PM +0100, Geert Uytterhoeven wrote:
> > > On Mon, 9 Nov 2026 at 14:36, Paul Elder wrote:
> > > > From: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
> > > >
> > > > Verify that the device revision register reports a valid value,
> > > > otherwise reject the device.
> > > >
> > > > Signed-off-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
> > > > Signed-off-by: Paul Elder <paul.elder+renesas@ideasonboard.com>
> > > 
> > > Thanks for the update!
> > > 
> > > > ---
> > > > Changes since v2:
> > > 
> > > You missed the changes since v3...
> > > 
> > > > --- a/drivers/media/platform/renesas/rcar-fcp.c
> > > > +++ b/drivers/media/platform/renesas/rcar-fcp.c
> > > > @@ -14,28 +14,80 @@
> > > 
> > > >
> > > > -#define RCAR_FCP_REG_RST               0x0010
> > > > -#define RCAR_FCP_REG_RST_SOFTRST       BIT(0)
> > > > -#define RCAR_FCP_REG_STA               0x0018
> > > > -#define RCAR_FCP_REG_STA_ACT           BIT(0)
> > > > +#define RCAR_FCP_REG_VCR                       0x0000
> > > > +#define RCAR_FCP_REG_VCR_CATEGORY              (1 << 8)
> > > > +#define RCAR_FCP_REG_VCR_REVISION_H3_ES1       (1 << 0)
> > > > +#define RCAR_FCP_REG_VCR_REVISION_M3W          (2 << 0)
> > > > +#define RCAR_FCP_REG_VCR_REVISION_V3M          (3 << 0)
> > > > +#define RCAR_FCP_REG_VCR_REVISION_H3           (4 << 0)
> > > > +#define RCAR_FCP_REG_VCR_REVISION_D3           (5 << 0)
> > > > +#define RCAR_FCP_REG_VCR_REVISION_M3N          (6 << 0)
> > > > +#define RCAR_FCP_REG_VCR_REVISION_V3H          (7 << 0)
> > > > +#define RCAR_FCP_REG_VCR_REVISION_E3           (8 << 0)
> > > 
> > > For R-Car V3U, the revision number is 9 (according to the documentation,
> > > I haven't boot-verified this), which is missing.
> > 
> > Niklas, do you still have a Falkon board ? Would you be able to read the
> > value of the RCAR_FCP_REG_VCR register ?
> 
> I added a print,
> 
> diff --git a/drivers/media/platform/renesas/rcar-fcp.c b/drivers/media/platform/renesas/rcar-fcp.c
> index 93584fdc19cf..132fbc4e0bdf 100644
> --- a/drivers/media/platform/renesas/rcar-fcp.c
> +++ b/drivers/media/platform/renesas/rcar-fcp.c
> @@ -235,6 +235,8 @@ static int rcar_fcp_setup(struct rcar_fcp_device *fcp)
>         /* Check the device version register. */
>         version = rcar_fcp_read(fcp, RCAR_FCP_REG_VCR);
> 
> +       pr_err("version: 0x%08x\n", version);
> +
>         for (i = 0; i < ARRAY_SIZE(versions); ++i) {
>                 if (versions[i].version == version)
>                         break;
> 
> And got this,
> 
> [    3.010125] version: 0x00000109
> [    3.040161] version: 0x00000109
> [    3.057781] version: 0x00000109
> [    3.075450] version: 0x00000109
> [    3.093067] version: 0x00000109
> [    3.110683] version: 0x00000109
> 
> So 9 seems to be correct?

Thank you very much.

> > > > +#define RCAR_FCP_REG_VCR_REVISION_V4H          (10 << 0)
> > > > +#define RCAR_FCP_REG_VCR_REVISION_V4M          (11 << 0)
> > > > +#define RCAR_FCP_REG_VCR_REVISION_X5H_V1       (12 << 0)
> > > 
> > > "git grep -l renesas,fcp -- arch/arm64/boot/dts/renesas/*dtsi"
> > > shows a few more SoCs having FCP blocks.
> > > 
> > > Interestingly, the documentation for all of the recent RZ parts (G2UL,
> > > G2L, V2L, G3L, G3E, V2N, V2H, T2H, N2H) claims they use 9, just like
> > > R-Car V3U.

-- 
Regards,

Laurent Pinchart
