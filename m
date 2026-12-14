Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797253862;
	b=Nl4LVHry267u1kMQQakWItIW/wJ9Ih+X/wYePubX/EVzaHH276E2fEBxNeqVI+PE9f+o
	 yplpu3aR3TTHYdtF21Ma36gEd/29dYEVPxnl/BTcy2jk7a0Atxiq4edRWSMqdzn/ErFd7
	 akQfr+34nbn1FTwe6JyDLEQeJsf8acDg8lomE7PfpLqu6BUnhRWLWInmlWz3X48jIivJy
	 bf7HJR22YjhnT18oo5eeKcn0F8G+1qOOIuoHzXQXyfn3lHce8WuIE6jVS0sX6yu2S2d+2
	 uqyFM4fg/Y3L3iyihN8nEvH4g3X2hRe30GOPR0OfNDtAAhHkSKssQuxFDE+nm6TOStA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253862;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=vlHKz+5UzqLST09fQs+cfItgM8PNT675rqRbzXBS3vw=;
	b=Pdzu0zPwfCDCK164Xb+KVQS/+14KmweA7EE6gJiy2rictn09N4eCGp/QvqGdXqw83pix
	 UTrVRwFbQmqyMGc1hAHN5VtopT2m15rrZmgMy2YgBkjZNZJ7gpEKVhrlPyDtE8fkl5/Dr
	 qLFqxSBzavLWdaKloOOvc6uELHqoHoi0JdCfkuNO5UBf5NqUYrSVUASLoEJEOgK3eKhfk
	 xv3bSJxhp6rixAhpdO4xBOjPOheFp7w7s7Fryu2r1MlA5jZ+meTH90McBNmgn7rH95ki6
	 7eKSRIsxY/kI3dfcxLOJb6wx+v9oOmP/4H+8oZaEaSdlPIU3/ddvqU4zHrt5zWehclg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=fURYJyZy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BD4606A327;
	Mon, 14 Dec 2026 13:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87BD4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=fURYJyZy
ARC-Seal: i=1; a=rsa-sha256; t=1797253828; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=BMKBD9YRULbR+ROBc4UP9mFhqjjI5AR1MatXnX5BCQdmCqlZoRbfa3ztFF7o+HBzF2kE3E7nGeI1W7ynTkZDmFWML08QcqyGmJyPH119dO9nsWolA5KbEDHgHCC4pI5Ih8zEucUBlRPM2BgCM08Cr/EVP6dpGUu72miNPfmOWGk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797253828; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=vlHKz+5UzqLST09fQs+cfItgM8PNT675rqRbzXBS3vw=; 
	b=mt/aCcTF6BMArpf9RLyZlinz9n1kxiI67ZzxPE007Idrqgd1TEdPYAanLWPqW5mw8o6ZxiO88bWD2dw3jhEX8HU0l5DmJmSqSncS+tD2FWyiI3v/7zidreFhZea2OpENrEOo8hji4Rp35Qw8CEr+/XtcitC2z5AANQ9fJgoXfgg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=fURYJyZyNcEqiylYmV/q5vMDAyveVzrrVpN6sEL/SBGV/P+e8juAtar6Vgw8r1JMzUgAvJJev6WnR1r+cCFXeyBcsxUG7HWEBKO5l1Q3pnbne6akGma7oOmS25qHc0Jhwf0p0MrcI+1XMriosAb8bDDPR3A9cqquSWRpZ1qG3xo=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=vlHKz+5UzqLST09fQs+cfItgM8PNT675rqRbzXBS3vw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179725382182692.28022129855913;
	Mon, 14 Dec 2026 05:10:21 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Jassi Brar <jassisinghbrar@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
 venkat.yadlapati@yahoo.com
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-pm@vger.kernel.org, phone-devel@vger.kernel.org,
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Subject: Re: [PATCH 4/6] mailbox: mtk-gpueb: Add MT6983
Date: Mon, 14 Dec 2026 14:10:14 +0100
Message-ID: <qhn7ZEQzRCS9-5EpNT3AGA@collabora.com>
In-Reply-To: <20261213-aries-gpu-v1-4-dce6149d3a96@yahoo.com>
References:
 <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
 <20261213-aries-gpu-v1-4-dce6149d3a96@yahoo.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

On Sunday, 13 December 2026 09:34:41 Central European Standard Time Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Add the GPUEB mailbox of the MT6983 (Dimensity 9000), with the channel
> layout of its firmware. Its clock isn't controlled by the kernel, so make
> the clock optional.
> 
> The GPU power domain waits for GPUEB replies in the noirq suspend and
> resume phases: keep the interrupt enabled during suspend on MT6983.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  drivers/mailbox/mtk-gpueb-mailbox.c | 26 ++++++++++++++++++++++++--
>  1 file changed, 24 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/mailbox/mtk-gpueb-mailbox.c b/drivers/mailbox/mtk-gpueb-mailbox.c
> index cb5d830f760a..34d229ef5746 100644
> --- a/drivers/mailbox/mtk-gpueb-mailbox.c
> +++ b/drivers/mailbox/mtk-gpueb-mailbox.c
> @@ -75,6 +75,7 @@ struct mtk_gpueb_mbox_chan_desc {
>  };
>  
>  struct mtk_gpueb_mbox_variant {
> +	bool irq_no_suspend;
>  	const u8 num_channels;
>  	const struct mtk_gpueb_mbox_chan_desc channels[] __counted_by(num_channels);
>  };
> @@ -150,6 +151,7 @@ static int mtk_gpueb_mbox_send_data(struct mbox_chan *chan, void *data)
>  static int mtk_gpueb_mbox_startup(struct mbox_chan *chan)
>  {
>  	struct mtk_gpueb_mbox_chan *ch = chan->con_priv;
> +	unsigned long irq_flags = IRQF_SHARED | IRQF_ONESHOT;
>  	int ret;
>  
>  	atomic_set(&ch->rx_status, 0);
> @@ -163,8 +165,12 @@ static int mtk_gpueb_mbox_startup(struct mbox_chan *chan)
>  
>  	writel(BIT(ch->num), ch->ebm->mbox_ctl + GPUEB_MBOX_CTL_IRQ_CLR);
>  
> +	/* The GPU power domain waits for GPUEB replies in the noirq phases. */
> +	if (ch->ebm->v->irq_no_suspend)
> +		irq_flags |= IRQF_NO_SUSPEND;
> +
>  	ret = devm_request_threaded_irq(ch->ebm->dev, ch->ebm->irq, mtk_gpueb_mbox_isr,
> -					mtk_gpueb_mbox_thread, IRQF_SHARED | IRQF_ONESHOT,
> +					mtk_gpueb_mbox_thread, irq_flags,
>  					ch->full_name, ch);
>  	if (ret) {
>  		dev_err(ch->ebm->dev, "Failed to request IRQ: %pe\n",
> @@ -224,7 +230,7 @@ static int mtk_gpueb_mbox_probe(struct platform_device *pdev)
>  	if (ebm->irq < 0)
>  		return ebm->irq;
>  
> -	ebm->clk = devm_clk_get_prepared(ebm->dev, NULL);
> +	ebm->clk = devm_clk_get_optional_prepared(ebm->dev, NULL);

No, absolutely not.

Let me explain your patch to you, since you're just nodding along to
your LLM's output with none of the capacity to critically evaluate its
output:

1. your clock tree definition is incomplete
2. you depend on the clock either implicitly being on from before Linux
   starts, or being turned on by a different user
3. your move is then to make the clock optional for *all* users of this
   driver

This is garbage, and I'm not even going to waste my time looking into
the irq_no_suspend thing.

>  	if (IS_ERR(ebm->clk))
>  		return dev_err_probe(ebm->dev, PTR_ERR(ebm->clk),
>  				     "Failed to get 'eb' clock\n");
> @@ -298,7 +304,23 @@ static const struct mtk_gpueb_mbox_variant mtk_gpueb_mbox_mt8196 = {
>  	},
>  };
>  
> +static const struct mtk_gpueb_mbox_variant mtk_gpueb_mbox_mt6983 = {
> +	.irq_no_suspend = true,
> +	.num_channels = 8,
> +	.channels = {
> +		{ "fast-dvfs-event", 0, 0x0000, 16, 0x00ac, 16 },
> +		{ "gpufreq",         1, 0x0010, 32, 0x00bc, 32 },
> +		{ "sleep",           2, 0x0030, 12, 0x00dc,  4 },
> +		{ "timer",           3, 0x003c, 12, 0x00e0,  4 },
> +		{ "fhctl",           4, 0x0048, 36, 0x00e4,  4 },
> +		{ "ccf",             5, 0x006c, 16, 0x00e8, 16 },
> +		{ "gpumpu",          6, 0x007c, 24, 0x00f8,  4 },
> +		{ "fast-dvfs",       7, 0x0094, 24, 0x00fc, 24 },
> +	},
> +};
> +
>  static const struct of_device_id mtk_gpueb_mbox_of_ids[] = {
> +	{ .compatible = "mediatek,mt6983-gpueb-mbox", .data = &mtk_gpueb_mbox_mt6983 },
>  	{ .compatible = "mediatek,mt8196-gpueb-mbox", .data = &mtk_gpueb_mbox_mt8196 },
>  	{ /* Sentinel */ }
>  };
> 
> 




