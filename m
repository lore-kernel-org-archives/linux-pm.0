Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585234;
	b=yVAdiOtjhqLETmpcLmpXvMZL6lACuXzI+Tx11rS6hrRL2EKyiZJLXzgWuEKI1nv70cTg
	 1N4Ng82JI4kihwc+DtjjV0HOkp4cabFtRpc5qjj26SBu09okq3efyPa+VA1bp7I9Q5BqV
	 onuRrIqVyii5tlU+bWjZFtymYM4oNOIcPA7HEta6/zx6YWSpGWCEE5HrMYUfxus3pjoh9
	 E78BzmCgRE3T+DYGEBy3DauasSjLrtF7h0jlM0Wf1mgSqRfANe4TdeHbAGrAvMCEFlDdj
	 4AwBvXBHleVwxu1eaBzCjBeMifQ5k3DL70u7/ERt7J/WpBWqIbsRlxjLNCB+Ru+aflw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585234;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=az+5g9rslgjI8Z5o0pDxNdlBAMFYdQy/Au+7gBieWT4=;
	b=E7tIPJdoFR/hazZsG+xuUzYp9Jb9Ed3XGkC7NFvm8ZEC87Moyxh1PNNNZg3svzoieEi6
	 2AGQuVs3Kx3zJz8nCGhApu/rnwpRlkYFFRuIE5xcR45Fd6EeRIO+8mjnlLuc6H+UY8soT
	 F5i1dl8qZZMQOzHzZyWe0PLtE99/Dtta82duFDcRnYMb+K6ejI2tvQ63hl89WJ8bcETeP
	 X23TLwfSrRfdNx7tZ9ZpmaqBPIRbyPKPk7Vgn35jKZ8Y1xbosB0sluX3XK+5Aevf2NDgH
	 Fq2liuD4C9dlrgvGaZQ+z/ag3F9U5T6qaWj05mW5857y4u+UkeKVr/WhDQ65gKYe+sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKy6zAFk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6A3606A684;
	Fri, 18 Dec 2026 09:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RKy6zAFk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 989D21F000DA;
	Fri, 18 Dec 2026 09:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585234;
	bh=az+5g9rslgjI8Z5o0pDxNdlBAMFYdQy/Au+7gBieWT4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RKy6zAFkESypmIndAImVRwgGfx//OY2Vvq5vaq2iyNNBrTnbQ4i2Vkfn+4SI9bPTS
	 g/3mOiIkKb28hAZMqR0q5TD5Ed/T/0pc1chM4wWvbIwc6IjyL3t6EvqaQw57vzMUHi
	 gcDQD31UbpMOctrVPNngY0ntOiYe5ycAqPXmqGk3cLpxOzCi8z3r2hCkxQDvAovQhU
	 8Pr7hhDza+x4bISCaj/A2ATPniENN67ySYZlml/Kge/+Lx1MObWacONGUXaMglOF0D
	 ev+f7J7f6XyYGOJjI8lGt1laLTX7sQ2Vp+Qy5R+s5YASlSRKG7CHEq9e+ica2ku211
	 jTMsfg6axyCHg==
Date: Fri, 18 Dec 2026 09:13:48 +0000
From: Lee Jones <lee@kernel.org>
To: Niklas =?iso-8859-1?Q?S=F6derlund?= <niklas.soderlund@ragnatech.se>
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
Message-ID: <20261218091348.GB13269@kernel.org>
References: <20261217162622.3203486-1-lee@kernel.org>
 <20261217162622.3203486-5-lee@kernel.org>
 <20261217171447.GC1104229@ragnatech.se>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217171447.GC1104229@ragnatech.se>

On Thu, 17 Dec 2026, Niklas Söderlund wrote:

> Hi Lee,
> 
> Thanks for your work.

Welcome.

> On 2026-12-17 16:25:33 +0000, Lee Jones wrote:
> > rcar_thermal_probe() requests shared IRQs via devm_request_irq() before
> > allocating per-sensor driver data, so devres frees those IRQs only after
> > rcar_thermal_remove() has already torn down thermal zones, runtime PM,
> > and per-sensor state.  Furthermore, calling cancel_delayed_work_sync()
> > while the IRQ handler is still registered allows a racing interrupt to
> > re-queue priv->work, and an in-flight rcar_thermal_work() can re-enable
> > hardware interrupts after an earlier rcar_thermal_irq_disable().
> > 
> > Record the requested IRQ numbers in struct rcar_thermal_common.  In
> > rcar_thermal_remove(), first call disable_delayed_work_sync() on every
> > sensor's delayed work (draining any running worker and preventing the
> > IRQ handler from re-queueing it), then permanently disable each
> > sensor's hardware interrupts with rcar_thermal_irq_disable(), and then
> > free the shared IRQs via devm_free_irq() before unregistering the
> > thermal zones and tearing down runtime PM.
> > 
> > Fixes: e0a5172e9eec ("thermal: rcar: add interrupt support")
> > Closes: https://sashiko.dev/#/bug/linux-45588606-8892-47eb-8398-6b410ae17278
> > Cc: stable@vger.kernel.org
> > Suggested-by: Niklas Söderlund <niklas.soderlund@ragnatech.se>
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> > 
> > v2 => v3:
> >  - Call disable_delayed_work_sync() first, then disable hardware
> >    interrupts and free shared IRQs via devm_free_irq() per Niklas
> >    Soderlund; add Suggested-by
> >  - Rebase onto latest linux-next
> > 
> > v1 => v2:
> >  - Rebase onto thermal/linux-next (no functional change)
> > 
> >  drivers/thermal/renesas/rcar_thermal.c | 18 +++++++++++++++++-
> >  1 file changed, 17 insertions(+), 1 deletion(-)
> > 
> > diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
> > index af6d09a75bb6..f4e93052d81a 100644
> > --- a/drivers/thermal/renesas/rcar_thermal.c
> > +++ b/drivers/thermal/renesas/rcar_thermal.c
> > @@ -39,11 +39,15 @@
> >  /* THSSR */
> >  #define CTEMP	0x3f
> >  
> > +#define RCAR_THERMAL_MAX_IRQS	2
> > +
> >  struct rcar_thermal_common {
> >  	void __iomem *base;
> >  	struct device *dev;
> >  	struct list_head head;
> >  	spinlock_t lock;
> > +	int irqs[RCAR_THERMAL_MAX_IRQS];
> > +	unsigned int nirqs;
> >  };
> >  
> >  struct rcar_thermal_chip {
> > @@ -378,8 +382,14 @@ static void rcar_thermal_remove(struct platform_device *pdev)
> >  	struct rcar_thermal_priv *priv;
> >  
> >  	rcar_thermal_for_each_priv(priv, common) {
> > +		disable_delayed_work_sync(&priv->work);
> >  		rcar_thermal_irq_disable(priv);
> > -		cancel_delayed_work_sync(&priv->work);
> > +	}
> > +
> > +	for (unsigned int i = 0; i < common->nirqs; i++)
> > +		devm_free_irq(dev, common->irqs[i], common);
> 
> Since the interrupts can not re-arm itself with the delayed work being 
> drained and disabled, do we really need to free the interrupts managed 
> by devm here? If so shall we not just remove all devm from managing the 
> interrupts altogether?
> 
> > +
> > +	rcar_thermal_for_each_priv(priv, common) {
> >  		if (priv->chip->use_of_thermal)
> >  			thermal_remove_hwmon_sysfs(priv->zone);
> >  		else
> > @@ -444,10 +454,16 @@ static int rcar_thermal_probe(struct platform_device *pdev)
> >  			idle = 0; /* polling delay is not needed */
> >  		}
> >  
> > +		if (common->nirqs >= RCAR_THERMAL_MAX_IRQS) {
> > +			ret = -EINVAL;
> > +			goto error_unregister;
> > +		}
> 
> This feels like it was added to satisfy the tool. The for loop this is 
> part of
> 
>     for (i = 0; i < chip->nirqs; i++)
> 
> Takes the bound chip->nirqs from const per-platform data. If you really 
> really want to add a guard here can't we do
> 
>     for (i = 0; i < min(chip->nirqs, RCAR_THERMAL_MAX_IRQS); i++)
> 
> ?

Let me have a think about it and get back to you.

-- 
Lee Jones
