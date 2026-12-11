Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009680;
	b=rCUNwl2Nw+9LL2gMcO0dBGVKbubNjC0zcKH/HhigueUAGP9Q6Rxdp/p2kzEza+DcxJMv
	 toFW00bD5zogEeQSGPD02eSTExXdKI6jMA8diA9xHPYdQPHWx+TqwNdIj5IVk8SSHRCra
	 0ZOuCR8qUj97fEpr88ICIQFqH5pOHWQ6aU3PUrl3qfGf5oNrmAqSJljhMKBNIUjXqzgpC
	 ndablHm5xdq32xow9b7b+Zr5fXba8VBfiTTWUQ4hCHLifqmzrUFI1e+QzRJw+/5hLacuY
	 j5pxB5IMLAvcnLVa0H1Di9CCRThyLHJxRkM7UhY2ck1GYG+hMcMv1QIdkQBN3009xvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009680;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=j9hEza5dim0F7nt3wc4IMYnDZHIqejcPCMog/hyzmn8=;
	b=2wWCLhbxVvjVgaIsuJlAk0RZ9YAl6Rr3WN8xX7zN1bcWTgX5ddjnXSmrmLQt67zCWMU0
	 D5jy/SY8Ggxf2YqgeVW9L64X6vZCkZ8sUfbuVH+nQuDfgn4Ifym/sx+PShwvMKcLDJETT
	 Cu38EAY4m6K1aED6FsW0bFrtZ3Vz0RNpyF+4sHtJqHWofocwLXR6UpAXk4+nRtNZJdJkC
	 IzNMw7u+bkJKgNtcpziGTlYnIYvmQHBlzw+0ucZxb9tjw47KnsQx8Ifp+fBJA1w+0nM4O
	 7h7UakXaNVpA7lPoCKuJ/WzNDg7YAz6OLYlziXoXe+yA6c/kuA51axo9D3HVLaYqdcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=HPbb59CC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DSjHYVs8;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC019606A31A
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC019606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=HPbb59CC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DSjHYVs8
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 325D7EC0437
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 12:21:18 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Fri, 11 Dec 2026 12:21:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797009678;
	 x=1797096078; bh=j9hEza5dim0F7nt3wc4IMYnDZHIqejcPCMog/hyzmn8=; b=
	HPbb59CCZ/3lsRSCCMq22POSvf5MEM1qQu4tnNrqva5T8e5IyuSMPa39eTzXcF40
	4bMDvyJR4fBwSM+Fc3YPs6LtrWNdotDZVRknGe8BoG8xY48WgGNen0Us9Qryt3Ja
	074UvMiu24ImB3mxFLbmMjX8Lm8Rwz3umvm8/C2W+fCRDDLD6cqJ4dluLUIowgBV
	rIQ69Yf3Cc7CPO8dfN6HKEbb9QA13raAPs1fgjo66iXt1czF6mifjfc0btIvxyna
	0vqAfdsIwl5wZMP7k/QxpVVgeAa1EoAPtIoCZhdtMc1J6vmbSRYzsS78OSGUp00F
	fsc8ue3EuKqFz9A68svO3g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797009678; x=
	1797096078; bh=j9hEza5dim0F7nt3wc4IMYnDZHIqejcPCMog/hyzmn8=; b=D
	SjHYVs8H25+DgZ+wENx5s44vrbS0t1A/Hahx5E5Z0R7rZrxzqRjtIP7WtZW+pCWo
	gVJkZhplx2TisR+x5mqfVWstL2SOS/v5WgTY3LXl9BNaf9GnTI6CxzgtTzRd6oox
	AnvVU82RcWj7I1ZGIDpsepvDJAttuS3iKYh0OlMHFY+ZEFQrjrkSJTF9HaTFkxwC
	XZAr0oS7gzHzWbxlOwS+x2+0SzCySW2Hu4VJ+at/pRPXdSTIgNhEy/6StoIqpiI8
	4Qv4sb7e37t28QygA3DuXwDXQRduJaNpG+Mx6p7R0W/rgNmhbnVARgLDB43drHBw
	gGSVTLsxQlslBibFegYeA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797009678; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:XP901Uv79z4zfSVnC/r5dMVLD8rxLrR4zQH4WKo5jMjQkNe
	UjK4qPFJcJb0ugVLBDVNFPjwCLQT7MEsVfRwvWBML+YIlFrnXvywmfrzgzjt5yFy
	vScw2xku0zw/htThLT6RPqmw41F81Hk6lYGZx+8E4O7BylDnvCgz9zuTylrxi9mV
	QBK4EXuUedJKSlVd4Qr4qoEtTMtMoArpIjUswmiGtJVTNpIoaYAYgYBpWm9E7zvi
	pMKMeIf3aMkFG689Bj27b/KSGm+epblRqY12yoqh3RXf+hareh4ocowpNSifA33o
	PZac5KvXrclZcIN18HVP60J/GWcHKut04ylAFXQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Xck6XDnTFsFCdUMF/uos5XMPEZFGi47jO6a+OOdZuis=:FJmmovSam8d1mUT+MRHkpv3G70jIZJcQ1UKbW1y6zvc=;
X-ME-Sender: <xms:DTEca3lfBufJcABA1bBR2vz9T-cGW3upUx4ugGlkfyTt48wsZR8CNg>
    <xme:DTEcaw3UC-KOgPk4Csc0SeG6ssJrVfDUcLe7Q7k4MgtgueYKRwTqjqyYcSJoGGUmd
    c7jGdKiLlvCX-15nIszzcg6-7pCEoEdrFHVJfP9P1KndqIjOd9GAZk>
X-ME-Received: <xmr:DTEca4dgSTX_fpDq1QYBPjzVoemYJ-72kmeB63RPanL84JxqQdA6QFDEnFdDuYZaB0Opu9xShV1acAIFw9AghUGzlIRULHg>
X-ME-Proxy-Cause: dmFkZTGfVJ04ERF9biHXDYXH7bfc9DmPu7MoAEKuBHIm8SqBeF8NJCHFCNUbgieeaAquVU
    oLMDdXdg4gY3tF2QzDYm5pkhKwkph2buKPVasVIqdaF+5tu4oCvc4P+ICNMgIEIrvnf9bc
    ounDxrutFxX1KmLEViiVawESXPhSup/TB2aNFYAgF8ucVSGgjV4IYVPY35vXB0NeWeEIqn
    vjXcMe9x9a58O2SYUO73diH3gVdA/In10VtwArzDoxPUyvRdRV6TiasjAkejzfie9olA09
    xBZlo12C9DmtFtk7svbKpODOFOBHca1baxCMxWdqCDCn8j+PxkbyL/NHFKZM+aw6P+p4fr
    PVUGj8TyozCl4m1ex3L/Q3PU+GmiRrLsgDb5fSg9KkAuDghjot+VdU7Ke/k4g0rx5UOvOf
    3bq+9nf2hwEpkOIzbOl2A9gBC5xRBteUisgJS03X9QsD1bzI752KhuWxorzT5CyqiLFJy3
    yWgTxv3I14K1QE1/T3IUd668UqfulzV19FnXPnvT/0Jr7PnOgiiJfgq2XhiCIKxuUuUGoS
    gSVrlvgRXR93oSrRx6tjGKIyZZ0tALFFCTvHJkIezk6Rhiyiv9iOCFzBr32NWRjMdf1wox
    TXIe3/wUosQ6ZgcE6GoAgEecEZHovAvFC7qF90ie6FCXvdS/5I42xOQbnWeQ
X-ME-Proxy: <xmx:DTEcayZ03W1VNUhMIxv0BRTu_sPp2XnkqaeIJcu8ECetCmy0frng8w>
    <xmx:DTEca1FaJ04I-daxj5OEhOYs6Tb6o8hQjhVJblxzYGhylB31n6-keg>
    <xmx:DTEca4nACoWh8vL0qBkYzhXvQgiK7DaewMF0SkQ_eeQzBUSj1n0Ktw>
    <xmx:DTEcawdUKZI3KiT5RSS2HeCK66_d9GZaT_E2YHnsn7DOdTQ1HUrcmw>
    <xmx:DjEca-wpjA2ZUxOkMY-uUW3iiT1D8Nh_8EC0x742ts-W6c9-7rSgzhEy>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 12:21:17 -0500 (EST)
Date: Fri, 11 Dec 2026 18:21:14 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Wang Haoran <haoranwangsec@gmail.com>
Cc: Lukasz Luba <lukasz.luba@arm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] thermal/drivers/rcar_thermal: fail probe when no
 sensors are probed
Message-ID: <20261211172114.GB2981378@ragnatech.se>
References: <179663162752.24100.13035726939700918674@gmail.com>
 <73b992f0-dac4-4d43-a939-d9ffa4b1372b@arm.com>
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
In-Reply-To: <73b992f0-dac4-4d43-a939-d9ffa4b1372b@arm.com>

Hi Wang,

Thanks for your work.

I agree with Lukasz comment.

On 2026-12-10 09:23:03 +0000, Lukasz Luba wrote:
> Hi Wang,
> 
> On 12/7/26 08:20, Wang Haoran wrote:
> > rcar_thermal_probe() returns success even when no sensor was probed,
> > leaving common->head empty. suspend and resume then call
> > list_first_entry() on the empty list, which returns a wild pointer into
> > struct rcar_thermal_common rather than NULL and crashes on every
> > suspend/resume cycle for a malformed DT node with no MEM resource.
> > 
> > Fail probe with -ENODEV when common->head is empty, and count the
> > sensors with list_count_nodes() instead of the loop variable.
> > 
> > This was found by static analysis and is compile-tested only.
> > 
> > Fixes: 1969d9dc2079e ("thermal: rcar_thermal: add r8a77995 support")
> > Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
> > ---
> > v1: https://lore.kernel.org/r/20261026115018.3227372-1-lixicaicai@gmail.com
> > v2: completely rework the fix per Niklas Söderlund's review: fail probe
> > with -ENODEV when no sensors are probed instead of guarding
> > suspend/resume.
> > v3: check common->head with list_empty() and count the sensors with
> > list_count_nodes() instead of the loop variable.
> > 
> >   drivers/thermal/renesas/rcar_thermal.c | 8 +++++++-
> >   1 file changed, 7 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
> > index af6d09a75bb6..d0695325703f 100644
> > --- a/drivers/thermal/renesas/rcar_thermal.c
> > +++ b/drivers/thermal/renesas/rcar_thermal.c
> > @@ -517,7 +517,13 @@ static int rcar_thermal_probe(struct platform_device *pdev)
> 
> I would put this list_empty() check before this
> write function. There is no point to poke
> those registers in such case and should also be avoided
> when there are no sensors.
> 
> For chip->irq_per_ch, enr_bits is set in the IRQ loop, so
> would enter that if condition.
> In the goto error_unregister calling rcar_thermal_remove()
> we won't clean that register bits, since the list is empty.
> 
> 
> >   	if (common->base && enr_bits)
> >   		rcar_thermal_common_write(common, ENR, enr_bits);
> > 
> > -	dev_info(dev, "%d sensor probed\n", i);
> > +	if (list_empty(&common->head)) {
> > +		dev_err(dev, "no thermal sensor probed\n");
> > +		ret = -ENODEV;
> > +		goto error_unregister;
> > +	}
> > +
> > +	dev_info(dev, "%zu sensor probed\n", list_count_nodes(&common->head));
> 
> The rest is fine in this code. Just call it earlier.
> 
> Regards,
> Lukasz

-- 
Kind Regards,
Niklas Söderlund
