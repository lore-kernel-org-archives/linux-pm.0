Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424688;
	b=J6WXpePRv8xkUPFHW0PQchdkxisudJBEYJZsslAiXERscN87Zq2zSwktvCc8sYaBVko5
	 Z4GuxNKoaSR3b3LxzBlPO5HUysMsUw8DmcboMuZPXvmjSBW629MLhoBBFh/mWoZe2Eakt
	 TqjOhum2C9/WoshIVlc5n82fEpe/LektZJJSxUUJA8UkseilzTrNuGqGfjiCP8j8Da8Tq
	 1q+iWpSuYx6zboKtHKqd1RJaCuRwYWsG+dflc6J7udrBo32UJERLa52zGuOhOOkNPXliI
	 8dCM9jZFT0mamsfR7F00KsaKgxIeExVi9JIHz9BR7LJ6RaY6VBwKnWJF56y2BBhJQ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424688;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4hdzh8SnhWgqwnOMvQFpvQdT/3udgWsMG861GnkinLw=;
	b=K4/B+tx3QpIgbnjuDxTMp52ad7kDU97FV7FsutsPe546P9bdcpZO2Gcbzx0YQQvTCXN9
	 a4XTiS1k8OS0polKG5yeH7bcmjp+FylIldy7/St2CTgKRviHHevIDgMvpWY+l7rKjq1Xz
	 /wzZqWj3WUOaCtYj2F4OrJVZTYgtzajmnDpIiew4qC+X2VFlIMQL37ZwGrAhd/LuCYScg
	 VIhSw5GbxBcDV8x6EB8GDTB2hcPVEtAMMR0cVOlBLmZxPHvlgTTvLMzbMNgl4F1lztbZ/
	 a+8ADqhPMZkTPOYol/7VUp5UKZETJ1ccnx0FEdXu9Y/3vQ33n128u8pdQ+tcV6N7Gig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITlVfdiz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAA8606A320;
	Wed, 16 Dec 2026 12:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ITlVfdiz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8786F1F00936;
	Wed, 16 Dec 2026 12:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424687;
	bh=4hdzh8SnhWgqwnOMvQFpvQdT/3udgWsMG861GnkinLw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ITlVfdizRP5m9IR2Fs2NV+uwQ7R5lU6lW/12LyucuaQvXg+FHobeGDyEpQZuFTVFX
	 pzIWKkcCUeZqBCi4jUQkYX34A8C43N9J4L/9fDNt2QxPCruNENPv9+Q8/sy9tJCQ3Q
	 fiXrnb0/kuGLMP+MpYm7yyq+Q+xTjv62QHBC8B7OKMwHw18TmYay0ZyF4xl8D0vXPz
	 pPfkqeVuy73K0GRsH7rZKxLkpyoF5/CMjI66ZCBFOWkgXV3So84W9eJRVeDDTaK6sp
	 F7gySQazkr0H1oEoUVmNT871wPbP74p1D4YCtQgGh59TFbSnOFG/6G7f7Y8NobJaQb
	 gd5fsFv76PPOQ==
Date: Wed, 16 Dec 2026 12:38:03 +0000
From: Lee Jones <lee@kernel.org>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: mfd@lists.linux.dev, sre@kernel.org, linux-pm@vger.kernel.org
Subject: Re: [PATCH 2/3] mfd: max8998: Remove the IRQ domain on probe failure
Message-ID: <179683366169.91509.3381528416179640476@kernel.org>
References: <20261209130439.4178606-1-liguangshuo@mail.sdu.edu.cn>
 <20261209130439.4178606-3-liguangshuo@mail.sdu.edu.cn>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209130439.4178606-3-liguangshuo@mail.sdu.edu.cn>

On Wed, 09 Dec 2026, Guangshuo Li wrote:

> A failed parent IRQ request or child registration leaves the IRQ
> domain and its mappings pointing at the device-managed MAX8998 data.
>
> Propagate IRQ setup errors to probe. Release only the parent IRQs
> that were requested successfully and dispose of the mappings before
> removing the domain.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 443c6ae253e9 ("mfd: max8998: Add irq domain support")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/mfd/max8998-irq.c | 22 +++++++++++++++++++---
>  drivers/mfd/max8998.c     |  5 ++++-
>  2 files changed, 23 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/mfd/max8998-irq.c b/drivers/mfd/max8998-irq.c
> index b0773fa6e07f..d5af49b45765 100644
> --- a/drivers/mfd/max8998-irq.c
> +++ b/drivers/mfd/max8998-irq.c
> @@ -206,6 +206,16 @@ static const struct irq_domain_ops max8998_irq_domain_ops = {
>  	.map = max8998_irq_domain_map,
>  };
>
> +static void max8998_irq_domain_remove(struct max8998_dev *max8998)
> +{
> +	int i;
> +
> +	for (i = 0; i < MAX8998_IRQ_NR; i++)

Same here.

> +		irq_dispose_mapping(irq_find_mapping(max8998->irq_domain, i));
> +	irq_domain_remove(max8998->irq_domain);
> +	max8998->irq_domain = NULL;
> +}
> +
>  int max8998_irq_init(struct max8998_dev *max8998)
>  {
>  	int i;
> @@ -244,6 +254,7 @@ int max8998_irq_init(struct max8998_dev *max8998)
>  	if (ret) {
>  		dev_err(max8998->dev, "Failed to request IRQ %d: %d\n",
>  			max8998->irq, ret);
> +		max8998_irq_domain_remove(max8998);
>  		return ret;
>  	}
>
> @@ -253,18 +264,23 @@ int max8998_irq_init(struct max8998_dev *max8998)
>  	ret = request_threaded_irq(max8998->ono, NULL, max8998_irq_thread,
>  				   IRQF_TRIGGER_FALLING | IRQF_TRIGGER_RISING |
>  				   IRQF_ONESHOT, "max8998-ono", max8998);
> -	if (ret)
> +	if (ret) {
>  		dev_err(max8998->dev, "Failed to request IRQ %d: %d\n",
>  			max8998->ono, ret);
> +		max8998->ono = 0;
> +	}
>
>  	return 0;

If requesting 'max8998->ono' fails, why is an error logged with dev_err()
whilst still returning 0?  Either treat this as a fatal error, clean up
and return 'ret', or downgrade the message to dev_warn() if it is
genuinely optional.

>  }
>
>  void max8998_irq_exit(struct max8998_dev *max8998)
>  {
> +	if (!max8998->irq_domain)
> +		return;
> +
>  	if (max8998->ono)
>  		free_irq(max8998->ono, max8998);
>
> -	if (max8998->irq)
> -		free_irq(max8998->irq, max8998);
> +	free_irq(max8998->irq, max8998);
> +	max8998_irq_domain_remove(max8998);
>  }
> diff --git a/drivers/mfd/max8998.c b/drivers/mfd/max8998.c
> index ec9fa4487f01..d5fc4a28cb4a 100644
> --- a/drivers/mfd/max8998.c
> +++ b/drivers/mfd/max8998.c
> @@ -188,7 +188,9 @@ static int max8998_i2c_probe(struct i2c_client *i2c)
>  	}
>  	i2c_set_clientdata(max8998->rtc, max8998);
>
> -	max8998_irq_init(max8998);
> +	ret = max8998_irq_init(max8998);
> +	if (ret)
> +		goto err_rtc;
>
>  	pm_runtime_set_active(max8998->dev);
>
> @@ -217,6 +219,7 @@ static int max8998_i2c_probe(struct i2c_client *i2c)
>  err:
>  	mfd_remove_devices(max8998->dev);
>  	max8998_irq_exit(max8998);
> +err_rtc:
>  	i2c_unregister_device(max8998->rtc);
>  	return ret;
>  }

-- 
Lee Jones
