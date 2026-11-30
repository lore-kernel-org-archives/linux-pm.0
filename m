Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053090;
	b=G2bT/1ROmX3024TPuxEPYDclbXK6y8ZjtVh1+0E3naBRhp67uZ2KuEoeYBXNZt2b6yBN
	 9MozpPZt7Sm9EO+Z4AorNFoUq0mE6wDFGX8qwaFOcMHNHlwOKR0y7F86tV0YNVfsYvPBY
	 U594C1nnoWKXNyOr/jcwmd7GnI1HH6Dlsy4dDWXo6R4CmDLvoHsOgHZsGMo1GZt0+OAuM
	 wADAxfg4hkBOl2pccdq0Dpoxtv+Tnt8ksVbWPUqZFj//QTLB7fn/Wuebe9qMZleOUIPwX
	 f/HJv4yJMFBg1TMHaA+riDEE0UmuQ2bK4uCZG+LMN6XwYsf4nOIKFaYDVg79YXZCBcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053090;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=VI6WNojqI97ndNPE8T47a/IRB8kHwKhKKkY/F8It+rs=;
	b=t2IFCQkj2oUVEeKiwhgd3TMqMn6EehpA7AHRvE+b9RBtCkCnHKB60Q4g7x3B0rPBYomJ
	 bZO0VbAoKOyJYErtuwjpdy1oDBhtfqklacyrO3zSNEZlL1dEhdJPfzrCnNAbwrvEs4aUx
	 XFbgtyFfQKRWeYb14HF7S+smSXpxDyxO3/Aw0YzqhRGOFMJhQWby59wu0/EgF6592fPE0
	 pihc0+Vqs6AQbNhTnSZ429xG0d9PopGnxFLvu+/uIa8ZRQkWq1nfGD43x/0e+SzbMp1kS
	 QSr1L2jQRIxuhWNs47GSfEicnp+pPKMJAqoS76a1/5LulajLd6EwXmUNsPWwAn/FfrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=gnV8V5Ak;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=1pDvXE9w;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 726A0606A31C
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 15:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 726A0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm2 header.b=gnV8V5Ak;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=1pDvXE9w
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 8BFF8EC67D7
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:38:08 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Mon, 30 Nov 2026 10:38:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796053088;
	 x=1796139488; bh=VI6WNojqI97ndNPE8T47a/IRB8kHwKhKKkY/F8It+rs=; b=
	gnV8V5AkWpVeSIo/ijIeK49BrkJ0K0T75rU6VuA2Xx+T55d77QCHOqpcNmYBWzu3
	/LTz4bH2WkO3fzPPGcFfyzf0SAd6JwtGJjyky/XJfUf5wA6C3ncGWdFf13GFm4/W
	xmq4HAWKPHGrkSmXbDF/Q6gB9k+byUhHzY+7G15U2lEkwoWQ47xwqOmmasQ2XAVj
	r+UYicBx9JCwTQ/qpRP6Z5D71IWX/ZOhoffDm8Ap7UJehdaR9ruQGefkL6eqSk7w
	blGGO07UKZBwX4UVp5T59t9csTA65RJNHNz1nsc0H7nFP0h2oAHSp9oaBSKuvF+i
	H8++HesvZGIHUC8aVGh8BQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796053088; x=
	1796139488; bh=VI6WNojqI97ndNPE8T47a/IRB8kHwKhKKkY/F8It+rs=; b=1
	pDvXE9wBcCotY6YkYGsoPRBdzhz/kB4+qSKG1wXIf+F32lbXl7zqbZnVCLhe/L2m
	iJqIUQho8yiUJzoycubs76w1BRiAavtQnyZP3z2WfUmCUFS1uwElRf6UCz7rFirn
	yNCA7NrqyEd9TXADahxDLG5+R7XNSYPQmvFiTRdLzqCKdqpxfYG3ve6wJA+0oELx
	OAyid2HJXLR6IJfgL59GD7vxx+Qfn0eqNC/yAO8qHFHqBwFiPoC9M6mNSMjYATEm
	ZyJYlXf8QMn1Lp4lO1Bl0IAyAzrLmjdC3U8/P3IKK1v9dOh/BGR0yexIgDUOukBU
	F4i/tbQVGbhdcPjYgDMjw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796053088; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:MovJM/T2yDRB5hPi4ee/luwSAMXJBC3ISjw43yAAHxDUK4P
	gznKG/uGeYV1FbxIacpPDsYUQGKd6pk4adYO/1BgJCoDrD3A+W/HjhvdC7rZNnLh
	lcn42UBliDxLiZb5FtMhccEaDlpc86xcJSrx23UjdylKK38mC3GoFQXuyaZOZqz5
	hEXzBRtImL7vSoAlb9pqUS+mfG6K9ozV/eAIL/QLCm+lkUNH4jEZiDuao6TMYcWT
	B6kNHLj08DfUxJwJAVfnv223x+plrwzHtDbRGSBFKBgvX5Vt+PeShxV46Ks8RlY+
	cqBUmtMJCNzoExuTItzGGaqx+vB8oqtTN5Wgl/Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:AczA9clpAwqUv9nIIB9WPFW9V3tDLYGI9LJ6tJjvjmw=:SmUbqjXoM6zy0fRLukjHAmtOO+jdDNhxSCtTByHuC2A=;
X-ME-Sender: <xms:YJgNa3nZJ32W17FcMKV8BotSJtPuUWZAwB2qCU_K5MUe6Tkg22r-5A>
    <xme:YJgNa2q5Fz7pX41qh2-E7g76o73n8yKnAffFhpc9yPqA0mrM5ZurKvclIv0TxYPsQ
    4_H3FvZOudSbmG4ngC0w7nZBzLXlXAEAlDT1cyDeHg6zOsqpFzu7mD->
X-ME-Received: <xmr:YJgNa5BnuGLylDLvCKm5IqjgOS7IfHzXaSzjJMw0Y9cHgp_qZLz-mwr-DXYKWvisaLqjSlMh9srXYpnJe1H9OOIbdeS-1m4>
X-ME-Proxy-Cause: dmFkZTGdc2i+xqqRFL+D9JuVqepvj+FY9L/R2hWCzFR0C664EkHag346VE0tyygXkpJOtb
    3boFCR9y5DagzkgvdIyE/mIL9pwTYt7ZlhLwOz3jWvhYPudUnJ8g3eoQpcGULCZpWO4f4P
    x/SqURAoeeRtFQo/WCFB+ZfnwL6l417y4ZeYAlBeGlvx8UaxzjSxQ+eXpcYO6EshVehOps
    gAP8ejfHds27VfGOvv/wRXkg6osqB27oe9icQQZvz4ObvwPTspQnj6VR/4JM9nzBVZdhye
    2vXc75z4PjZizspk6VthSngVjYvIWuLaACOvelvxMUhyBSdsj7E/AKJYEVI1+/Z7EYemaw
    CxaCvaAJCrmxRZCB6aHMBBvMm3hrH5plmBIXmenn5gxZxPrrTxxT+rPDEltIZ4sw7rB1s2
    UKw9QVaRnS4tzDw//uIzyoUK6BlJU5SAsXa9gSAwXmj1Fw4hLRGuk8u+NAQdOJopL7kO7a
    xogkATB7+2i0KyZLTKMuTHd3T4i/ZxMphE7gNMEg0szCmhdhaG3Xn3xtW2ujYkGRFL+M+7
    fLgHG9yZTKUgHrF8MfpJF/91s+XFhQwSEoPSSNP4gXNhXjz/6ylpHi/gdn7U9OqFw3/9L0
    4VGDMIUTH7sNAZ9nHz3LqaYhGRXL/VTQ+353RSbRQLN4txM+/4l42/lMX11g
X-ME-Proxy: <xmx:YJgNa5G1_UAJIat4DRCszRGTLs-O7kgWdPVKSl3ChvCshFhUS3v73w>
    <xmx:YJgNaz0rXQNO37EWlSW4mFmMJg_xgIDe2C_2BBHGl-HpCpQWio9EnA>
    <xmx:YJgNa6MIvxATidhbgmRxAiyvY7vuTUzwenzX23m1BB2lPkQckycGcg>
    <xmx:YJgNazYt9tzI_NNLPjDE_S0MaQrvc4auxbi6V4qSxTzBcledT0vyHQ>
    <xmx:YJgNaxL6WJFnGmqDFQHNGJvN5ykDHdU68nGTqoAw8cfq9-Z6AJar2hij>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 10:38:07 -0500 (EST)
Date: Mon, 30 Nov 2026 16:38:01 +0100
From: "niklas.soderlund" <niklas.soderlund@ragnatech.se>
To: Biju Das <biju.das.jz@bp.renesas.com>
Cc: Jiawen Liu <1298662399@qq.com>, "Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	"magnus.damm" <magnus.damm@gmail.com>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] thermal: rcar: handle runtime resume failures during
 probe
Message-ID: <20261130153801.GP3898744@ragnatech.se>
References: <tencent_1232B47EAD6812F24557C6090AF0E457A805@qq.com>
 <TYYPR01MB660309318BFFA01D4A4BA8F6864E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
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
In-Reply-To: <TYYPR01MB660309318BFFA01D4A4BA8F6864E2@TYYPR01MB6603.jpnprd01.prod.outlook.com>

Hello,

On 2026-11-30 06:46:16 +0000, Biju Das wrote:
> Hi Jiawen Liu,
> 
> Thanks for the patch.
> 
> > -----Original Message-----
> > From: Jiawen Liu <1298662399@qq.com>
> > Sent: 29 November 2026 13:03
> > Subject: [PATCH] thermal: rcar: handle runtime resume failures during probe
> > 
> > rcar_thermal_probe() ignores the synchronous runtime resume result and continues to sensor MMIO and
> > thermal-zone registration after the PM core reports failure.
> > 
> > Use pm_runtime_resume_and_get(), which retains a usage reference only after a successful resume. On
> > failure, disable runtime PM and return the original error before hardware initialization.
> > 
> > Fixes: 51d45d25948b ("thermal: rcar: add pm_runtime_xxx() support")
> > Signed-off-by: Jiawen Liu <1298662399@qq.com>
> > ---
> >  drivers/thermal/renesas/rcar_thermal.c | 6 +++++-
> >  1 file changed, 5 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
> > index af6d09a75bb61..c6535b9cdd0fe 100644
> > --- a/drivers/thermal/renesas/rcar_thermal.c
> > +++ b/drivers/thermal/renesas/rcar_thermal.c
> > @@ -414,7 +414,11 @@ static int rcar_thermal_probe(struct platform_device *pdev)
> >  	common->dev = dev;
> > 
> >  	pm_runtime_enable(dev);
> > -	pm_runtime_get_sync(dev);
> > +	ret = pm_runtime_resume_and_get(dev);
> > +	if (ret) {
> > +		pm_runtime_disable(dev);
> 
> If you use devm_pm_runtime_enable() then you can drop the 
> above.

I think I would prefer that, and the commit message update suggested by 
Geert.

> 
> Cheers,
> Biju
> 
> > +		return ret;
> > +	}
> > 
> >  	for (i = 0; i < chip->nirqs; i++) {
> >  		int irq;
> > --
> > 2.34.1
> > 
> 

-- 
Kind Regards,
Niklas Söderlund
