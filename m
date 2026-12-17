Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527694;
	b=wLE+/m456JhC7RhKzKruRYgV8EigAr1PI5tG/h0OGmQ9IFRJp3RKHCInxptLcMSe66Wl
	 UxZ5MwAp9jwlYYe5QBuAmUwCSC+o8A/SjEpd/8kMAiKAXQ7uJf0cFHzq6ccR5I6NC1CIe
	 PlBzvqH9Xj9fcrLL0XG4oSYh3MaGlFD3dekuqLu4h7aeO0DmyxCAscgqKYJu+hdzdMiPy
	 wl18LLuR9iWhRqREfXcx0VwBIzq5+G3omA/KRbGqCFqWQOUu1DzlxacJduy1T1bbQQkF4
	 B5qrB7qYxN3LXPvyOgtzr1dYbFjg1kiIBZmf1rdhCy2BB3Hq8jWKKO92Lzv+6YeH1ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527694;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=y2pBQflpAqOl3IgDr0Nor39eJsxIHhevCYj+Ndzjo48=;
	b=iQipOHbWgnGJhKPYzdXlhsTHdWl5JML6Fw6at5h8tHsG/MzuD+uU/4b3fCrq1JNQRR9R
	 JT6udqEGlozZjt8U/YAh/4Wl2wa9fB4mNTnOmqyS2xqlEDeu7xendJUDcVDxIWThg/Q++
	 hRc2QKoo2adRejT6BN56NwWOBN+lYHQXbLDVvf+buxUJcLItVRBE2qZqLGefoRmTL99At
	 Ozl13OiFBfJz1KXRVlpCBgarJAGiq37GiIPYn+92JhRTNz1epBT2QmsPdPG1X7Wi3S98p
	 MnHpOf0ljv/qDceCitkBsXoQ2GuyUVS6ZMlUBHGJyjbS1zNr2UzckPkRAzuDp90YTJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=QGSR+PJQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sPu7Dgux;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F70606AB1D
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 17:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F70606AB1D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=QGSR+PJQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sPu7Dgux
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id EFDAFEC03CC
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 12:14:50 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Thu, 17 Dec 2026 12:14:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797527690;
	 x=1797614090; bh=y2pBQflpAqOl3IgDr0Nor39eJsxIHhevCYj+Ndzjo48=; b=
	QGSR+PJQo+p/uyR+JbGHy/aeCmnnYjhvwSwi9Rt+MNrs/b+18mfQqEB0ClHo6tW/
	1pdtHlcQiiEQjjKiIX0LWMAyZUQauaexkZIGykm/1scnbwvmX7QTW9XMwYKzZ6Gu
	PNLnZ0V+QnlzSGLP8HjU4oW3EK8+Ysk54O1VJru/v/fu0ACt4ofeOeEDvWeirlyI
	OpheSsAd3corPjahihiS03WzpXIjw3pry0cpofRc0Y82TBm7aW3we89l5eKuUgCY
	mRbU2PFA7rx4sfB49v7NKRQFpW2btpE6+KZUYlikcsr7UWN+/JVlpyzMnf+saK1+
	uSopYjXyBEio7HnZlCizIQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797527690; x=
	1797614090; bh=y2pBQflpAqOl3IgDr0Nor39eJsxIHhevCYj+Ndzjo48=; b=s
	Pu7Dgux+S8jDNdSEApgpgsLhwnjOpauxnxni/nxgfzR4YYvMy0zT8cYOmGixTeRI
	1mEJy6T5+cZpOaDgvdIQLPbNV56arXY/ZqPExRiIdymcAsMqJmGiHR6m14T68ZrF
	skb5sVCGrMBEmOG252kxS3cK9mOLCQRZpUvavioKLejaS1A3qu53IRBdPkS8DsyS
	hEv07KaDdwaRPOESYqrGK8NRzU0fGGENhM4YMy35mKhHsCVUwR0l3XQCAV9x9QCp
	PtWMsmyReBKWwm1nyQ3DZDVEzUhmu7i8N0Xip17/w/nsT+iBQeZOshjVRXDOQtsN
	zgrjyKDqB4SRZZorQrAlg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797527690; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:iGTj8mYUo+S1FuWPTCGVWbFXEnWVY7W1S/fOvPar9bYwFj3
	XThp9FXu94JZpAvQQwLvzsGCpD/uFKFgrKEc2g2ZihNrhD9/AgunH0InShIenkQB
	tOKrnJDwiTINT2KNiSg967t5pPgaLVLSBTmxenDsZ7jp7kUprAXkCuJaZxNGgWbg
	11NuvsOqR0rGH2KKQkt8IwXWtwsSK9FQhEY3kr7im+8ZDpE78qG4S2vljneon37J
	oPFu4+T5KOKBVhRE2XhqdxB3VOTjpJ82nOheIeg/oOiI9ZyJw8eGWyCsvvRlR6mS
	ZFmeBRO3xILQef7w9pANpMg9PGSOeNAsF7LtNgQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:nm9HQRbEWm2hchLRuEB/t20ZmqyuXVr57MEzLz7fldY=:Djmpjnk5LQ7940splctHd9mGWECFyJkxOwi2MzZlkWQ=;
X-ME-Sender: <xms:ihgka6vLq0QsQURa3xLK5OeNQ9lMF2dWgDTG6y6c4CLQvHe2AdxIqA>
    <xme:ihgka13YL_SNWa4MgkRSZlkLF2-AVs1suxjUTRiEH4ocaEhmXE2T8e1AJDTsmqgYl
    VJTU-vhy3QVmPlrduOZvYIrkiVZ6NNFuj_2XM7UBdOYh2EIslkJazkF>
X-ME-Received: <xmr:ihgkayDPbo0mirQv7GBYCm0tB7gKGsIzNlV3JaOtCLaZKa1h0iRE5u4_PyRoirmhrxG06LvRwK3O_PZzrZBQOu5Yxs3_tyc>
X-ME-Proxy-Cause: dmFkZTFfOhRBuy0EQ4nmpk/vyOTvOssasv1tu57dYBLkpVLQbvdWZ2hCXGSUdb+GZvaHHo
    AEFNQqA+reWmD+eZejeU0DTdZKOLF124xgTnN3jlZOwzmsQUNqFt6olEMVgrWNNaBYdYze
    PVP8WnXXuOcXybtGN4KoorO0XRc9VlxHl3jCWZ0cUMMWM+0w2dSrKOhPO/8qm0l4gSAIw5
    NUcylm3bIxY2t2n9gF9lqBPC39nUD9PKSqynck8hG68QRR5KM5ffwYEM7I782ltZIOq2ga
    ersPXZv49lYxuD2vNWb1VMIYFHE0ncQHa2hPsh/YXkl4YQMSGxjYliAf52EUEV8Siuwxgm
    0G0nXSPEX2J7SSdPhW2C8WZkD7udsRri2ErEAviNelGHH2nCHiCQBFP5N2xGpGvrdO89Iz
    Su25KLpzczv3+ovZ+J2IZYuGPpAsFsp/qVZsgZg9cljGNWE1BK0aOiaclspTmquoT9LPsx
    0ksZ0n8am/8/X5dhsC/ifUdVBDHMqjt9yuI3lTHXslY0mtI5J9fDrkgI+VFqCbudHcQdc/
    qhQ+KhCwjePedCii/QxWZXAw4eKopi3ETExQSmsyY83M7h0evKO8c2rQmzjqW/GSW/fSZQ
    4S21JjnOKoCwaTkIxDILElGx0J01rQpVvGJA6pMB2tuQmFZHC9vFLdRWnRdA
X-ME-Proxy: <xmx:ihgkazCQMt1dlWcys8Iya3EoiAV2VL82UBl83eanfvBG6nZkfumh4w>
    <xmx:ihgkazmPPMGpmrpHGv1LSyNpSlIMqtTqXsVZDFoD0YdZe4rwEwpuBw>
    <xmx:ihgkazh9rDN6_vDKRKQjfD7FA5FCS_1jumaFULLSnLPJ1aPDY7QefA>
    <xmx:ihgka9iDf3Ja61xDEfkRS4Lnus34cs-mQPijBvbKh-0fqXKNjgkDgg>
    <xmx:ihgka2qlNYvm01fNelR_9hTH60eQb9eRKnhFivc_8jnaIxg8Hr4Pfrug>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 12:14:49 -0500 (EST)
Date: Thu, 17 Dec 2026 18:14:47 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Lee Jones <lee@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 4/5] thermal/drivers/rcar: Disable delayed work and
 free IRQs on remove
Message-ID: <20261217171447.GC1104229@ragnatech.se>
References: <20261217162622.3203486-1-lee@kernel.org>
 <20261217162622.3203486-5-lee@kernel.org>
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
In-Reply-To: <20261217162622.3203486-5-lee@kernel.org>

Hi Lee,

Thanks for your work.

On 2026-12-17 16:25:33 +0000, Lee Jones wrote:
> rcar_thermal_probe() requests shared IRQs via devm_request_irq() before
> allocating per-sensor driver data, so devres frees those IRQs only after
> rcar_thermal_remove() has already torn down thermal zones, runtime PM,
> and per-sensor state.  Furthermore, calling cancel_delayed_work_sync()
> while the IRQ handler is still registered allows a racing interrupt to
> re-queue priv->work, and an in-flight rcar_thermal_work() can re-enable
> hardware interrupts after an earlier rcar_thermal_irq_disable().
> 
> Record the requested IRQ numbers in struct rcar_thermal_common.  In
> rcar_thermal_remove(), first call disable_delayed_work_sync() on every
> sensor's delayed work (draining any running worker and preventing the
> IRQ handler from re-queueing it), then permanently disable each
> sensor's hardware interrupts with rcar_thermal_irq_disable(), and then
> free the shared IRQs via devm_free_irq() before unregistering the
> thermal zones and tearing down runtime PM.
> 
> Fixes: e0a5172e9eec ("thermal: rcar: add interrupt support")
> Closes: https://sashiko.dev/#/bug/linux-45588606-8892-47eb-8398-6b410ae17278
> Cc: stable@vger.kernel.org
> Suggested-by: Niklas Söderlund <niklas.soderlund@ragnatech.se>
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> 
> v2 => v3:
>  - Call disable_delayed_work_sync() first, then disable hardware
>    interrupts and free shared IRQs via devm_free_irq() per Niklas
>    Soderlund; add Suggested-by
>  - Rebase onto latest linux-next
> 
> v1 => v2:
>  - Rebase onto thermal/linux-next (no functional change)
> 
>  drivers/thermal/renesas/rcar_thermal.c | 18 +++++++++++++++++-
>  1 file changed, 17 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
> index af6d09a75bb6..f4e93052d81a 100644
> --- a/drivers/thermal/renesas/rcar_thermal.c
> +++ b/drivers/thermal/renesas/rcar_thermal.c
> @@ -39,11 +39,15 @@
>  /* THSSR */
>  #define CTEMP	0x3f
>  
> +#define RCAR_THERMAL_MAX_IRQS	2
> +
>  struct rcar_thermal_common {
>  	void __iomem *base;
>  	struct device *dev;
>  	struct list_head head;
>  	spinlock_t lock;
> +	int irqs[RCAR_THERMAL_MAX_IRQS];
> +	unsigned int nirqs;
>  };
>  
>  struct rcar_thermal_chip {
> @@ -378,8 +382,14 @@ static void rcar_thermal_remove(struct platform_device *pdev)
>  	struct rcar_thermal_priv *priv;
>  
>  	rcar_thermal_for_each_priv(priv, common) {
> +		disable_delayed_work_sync(&priv->work);
>  		rcar_thermal_irq_disable(priv);
> -		cancel_delayed_work_sync(&priv->work);
> +	}
> +
> +	for (unsigned int i = 0; i < common->nirqs; i++)
> +		devm_free_irq(dev, common->irqs[i], common);

Since the interrupts can not re-arm itself with the delayed work being 
drained and disabled, do we really need to free the interrupts managed 
by devm here? If so shall we not just remove all devm from managing the 
interrupts altogether?

> +
> +	rcar_thermal_for_each_priv(priv, common) {
>  		if (priv->chip->use_of_thermal)
>  			thermal_remove_hwmon_sysfs(priv->zone);
>  		else
> @@ -444,10 +454,16 @@ static int rcar_thermal_probe(struct platform_device *pdev)
>  			idle = 0; /* polling delay is not needed */
>  		}
>  
> +		if (common->nirqs >= RCAR_THERMAL_MAX_IRQS) {
> +			ret = -EINVAL;
> +			goto error_unregister;
> +		}

This feels like it was added to satisfy the tool. The for loop this is 
part of

    for (i = 0; i < chip->nirqs; i++)

Takes the bound chip->nirqs from const per-platform data. If you really 
really want to add a guard here can't we do

    for (i = 0; i < min(chip->nirqs, RCAR_THERMAL_MAX_IRQS); i++)

?

> +
>  		ret = devm_request_irq(dev, irq, rcar_thermal_irq,
>  				       IRQF_SHARED, dev_name(dev), common);
>  		if (ret)
>  			goto error_unregister;
> +		common->irqs[common->nirqs++] = irq;
>  
>  		/* update ENR bits */
>  		if (chip->irq_per_ch)
> -- 
> 2.98.0.rc1.278.g4ba0cf19fe-goog
> 

-- 
Kind Regards,
Niklas Söderlund
