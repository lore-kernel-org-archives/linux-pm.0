Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424628;
	b=CIi0z9PdjnfqpwluoCQ6A0BEZTMUHTvS4QS+uUCopQrxwTEhtkW8uumU600qEu7Ptqoa
	 b5RlIIyG1GLbdeelkLT+Hog0dwrwENzOLvl78tcbISk6WVAdI7Q6rTD2+Pb9CxTJXd8nM
	 1n7pcFS38ZSjy37nn6etKbHQkPoSXE1vuW7CcNKRvkZoqd4yA6YpC5JttQPx+bP4Cacr4
	 BXscVcwPkaTH8FQlWJfz/Lkh/1a86xYNcf3v+LKw8hNnZ87AyKZrxhSymA+VI+WpqG0ep
	 j0pJXPRn/sL4JmJXv39K+JDEuI08Kdc9CWa5Pf/+q4qXDZjj/bT6c/N8zI6zo4YBs+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424628;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8x99IXnmn3mZkTVGlvxrEyQPdCOV/bc5NCE8r570oIs=;
	b=TGDXGxyJ4K7sxUzQzDUaUDiq0R9Pt2RKgvPLxz9yii9xZFRPlOVNJ9o1kOccnu5QKFc/
	 P0e9Bf+njsu6RMLAteLtlCLbdRqKJOGU7CVPGSj6s+bSWRyw9GuOPP74q34BWaSTisY24
	 QHyB55A5HCtfZLCgWczVnU1+SmjTOUkU2GKKcTbJHV9V6Pu2rLmhLzbro0sWRdpgMCipa
	 yC3BXvSZBl9dgg/zgiQrGE2WG/BYaN/aGPjjORpuN790PUS5u0h/vERMWpQGqndGLXmyd
	 LUMKxiQjRVBLKFMVlvzj3iV+fV7FrxdioWLcmMqWOGlRob/bxCLSuQGNAvXi3qER6fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Adtbq9qz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169ED606A31D;
	Wed, 16 Dec 2026 12:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Adtbq9qz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFD301F00936;
	Wed, 16 Dec 2026 12:37:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424627;
	bh=8x99IXnmn3mZkTVGlvxrEyQPdCOV/bc5NCE8r570oIs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Adtbq9qzW8zQzNJ2X8NmuvVqz8QwKXdLvOt0fgPUHbVmwziOJ8T1Q6JdW2RyBEnAC
	 EZpGsaNGyy57UM4/tPjF/YeJeGekzwBcuMWbqV2d6JBDQyD2ZZvcLmLJ2x9Jf5dAFg
	 zUsR4VWzll01BhG4coi90tztNt1TT3LK7ZdJfH+DVMPSEVOoxEp7cjE1AweFSBHXAV
	 YisZQp6pBJg2PAWd1G08ugAQmNADCN9R6vCz0k01iBku5bDHsC7NNBC4GIIBUxMA/C
	 XimOIMe2jp4RmDuPhbt5QMVhuJD8sSJkA1VliTs+tYYtyw4epXOGnBKbSmXF+7EI00
	 D27rltn95PyTA==
Date: Wed, 16 Dec 2026 12:37:03 +0000
From: Lee Jones <lee@kernel.org>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: mfd@lists.linux.dev, sre@kernel.org, linux-pm@vger.kernel.org
Subject: Re: [PATCH 1/3] mfd: max8925: Release the IRQ domain on probe
 failure and removal
Message-ID: <179683367072.91509.8631107255857960731@kernel.org>
References: <20261209130439.4178606-1-liguangshuo@mail.sdu.edu.cn>
 <20261209130439.4178606-2-liguangshuo@mail.sdu.edu.cn>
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
In-Reply-To: <20261209130439.4178606-2-liguangshuo@mail.sdu.edu.cn>

--- checkpatch.pl (1 issue) ---
Line 123: WARNING: suspect code indent for conditional statements (16, 0)
----------------------------------

On Wed, 09 Dec 2026, Guangshuo Li wrote:

> The legacy IRQ domain and its mappings outlive the MAX8925 chip
> when the driver is unbound. Probe also ignores IRQ setup errors and
> can leave the domain registered after child registration fails.
>
> Propagate setup errors and use the same cleanup on failure and
> removal. Dispose of the mappings after removing the children and
> before removing the domain. Allocate IRQs starting at one since
> irq_dispose_mapping() ignores IRQ zero.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 4e405ae256b7 ("mfd: max8925: Add irqdomain for dt")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/mfd/max8925-core.c  | 33 +++++++++++++++++++++++----------
>  drivers/mfd/max8925-i2c.c   | 18 +++++++++++++-----
>  include/linux/mfd/max8925.h |  1 +
>  3 files changed, 37 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/mfd/max8925-core.c b/drivers/mfd/max8925-core.c
> index 25377dcce60e..0b657d21977b 100644
> --- a/drivers/mfd/max8925-core.c
> +++ b/drivers/mfd/max8925-core.c
> @@ -674,16 +674,20 @@ static int max8925_irq_init(struct max8925_chip *chip, int irq,
>  	max8925_reg_write(chip->rtc, MAX8925_RTC_IRQ_MASK, 0xff);
>
>  	mutex_init(&chip->irq_lock);
> -	chip->irq_base = irq_alloc_descs(-1, 0, MAX8925_NR_IRQS, 0);
> +	chip->irq_base = irq_alloc_descs(-1, 1, MAX8925_NR_IRQS, 0);
>  	if (chip->irq_base < 0) {
>  		dev_err(chip->dev, "Failed to allocate interrupts, ret:%d\n",
>  			chip->irq_base);
> -		return -EBUSY;
> +		return chip->irq_base;
>  	}
>
> -	irq_domain_create_legacy(dev_fwnode(chip->dev), MAX8925_NR_IRQS,
> -				 chip->irq_base, 0, &max8925_irq_domain_ops,
> -				 chip);
> +	chip->irq_domain = irq_domain_create_legacy(dev_fwnode(chip->dev),
> +						    MAX8925_NR_IRQS, chip->irq_base,
> +						    0, &max8925_irq_domain_ops, chip);
> +	if (!chip->irq_domain) {
> +		irq_free_descs(chip->irq_base, MAX8925_NR_IRQS);
> +		return -ENOMEM;
> +	}
>
>  	/* request irq handler for pmic main irq*/
>  	chip->core_irq = irq;
> @@ -694,7 +698,7 @@ static int max8925_irq_init(struct max8925_chip *chip, int irq,
>  	if (ret) {
>  		dev_err(chip->dev, "Failed to request core IRQ: %d\n", ret);
>  		chip->core_irq = 0;
> -		return -EBUSY;
> +		return ret;
>  	}
>
>  	/* request irq handler for pmic tsc irq*/
> @@ -828,7 +832,9 @@ int max8925_device_init(struct max8925_chip *chip,
>  {
>  	int ret;
>
> -	max8925_irq_init(chip, chip->i2c->irq, pdata);
> +	ret = max8925_irq_init(chip, chip->i2c->irq, pdata);
> +	if (ret)
> +		goto out_dev;
>
>  	if (pdata && (pdata->power || pdata->touch)) {
>  		/* enable ADC to control internal reference */
> @@ -851,7 +857,7 @@ int max8925_device_init(struct max8925_chip *chip,
>  			      NULL, chip->irq_base, NULL);
>  	if (ret < 0) {
>  		dev_err(chip->dev, "Failed to add rtc subdev\n");
> -		goto out;
> +		goto out_dev;
>  	}
>
>  	ret = mfd_add_devices(chip->dev, 0, &onkey_devs[0],
> @@ -896,16 +902,23 @@ int max8925_device_init(struct max8925_chip *chip,
>
>  	return 0;
>  out_dev:
> -	mfd_remove_devices(chip->dev);
> -out:
> +	max8925_device_exit(chip);
>  	return ret;
>  }
>
>  void max8925_device_exit(struct max8925_chip *chip)
>  {
> +	int i;
> +
>  	if (chip->core_irq)
>  		free_irq(chip->core_irq, chip);
>  	if (chip->tsc_irq)
>  		free_irq(chip->tsc_irq, chip);
>  	mfd_remove_devices(chip->dev);
> +
> +	if (chip->irq_domain) {
> +		for (i = 0; i < MAX8925_NR_IRQS; i++)

Not: For new additions, please declare loop counters inside the for()
statement:

    for (int i = 0; i < MAX8925_NR_IRQS; i++)

> +			irq_dispose_mapping(irq_find_mapping(chip->irq_domain, i));
> +		irq_domain_remove(chip->irq_domain);
> +	}
>  }
> diff --git a/drivers/mfd/max8925-i2c.c b/drivers/mfd/max8925-i2c.c
> index 00aff8949cad..bbf6dc26697e 100644
> --- a/drivers/mfd/max8925-i2c.c
> +++ b/drivers/mfd/max8925-i2c.c
> @@ -149,6 +149,7 @@ static int max8925_probe(struct i2c_client *client)
>  	struct max8925_platform_data *pdata = dev_get_platdata(&client->dev);
>  	struct max8925_chip *chip;
>  	struct device_node *node = client->dev.of_node;
> +	int ret;
>
>  	if (node && !pdata) {
>  		/* parse DT to get platform data */
> @@ -182,16 +183,23 @@ static int max8925_probe(struct i2c_client *client)
>  	chip->adc = i2c_new_dummy_device(chip->i2c->adapter, ADC_I2C_ADDR);
>  	if (IS_ERR(chip->adc)) {
>  		dev_err(chip->dev, "Failed to allocate I2C device for ADC\n");
> -		i2c_unregister_device(chip->rtc);
> -		return PTR_ERR(chip->adc);
> +		ret = PTR_ERR(chip->adc);
> +		goto err_rtc;
>  	}
>  	i2c_set_clientdata(chip->adc, chip);
>
> -	device_init_wakeup(&client->dev, 1);
> -
> -	max8925_device_init(chip, pdata);
> +	ret = max8925_device_init(chip, pdata);
> +	if (ret)
> +		goto err_adc;
>
> +	device_init_wakeup(&client->dev, 1);
>  	return 0;
> +
> +err_adc:
> +	i2c_unregister_device(chip->adc);
> +err_rtc:
> +	i2c_unregister_device(chip->rtc);
> +	return ret;
>  }
>
>  static void max8925_remove(struct i2c_client *client)
> diff --git a/include/linux/mfd/max8925.h b/include/linux/mfd/max8925.h
> index 07f9af579fb9..e57695d5415e 100644
> --- a/include/linux/mfd/max8925.h
> +++ b/include/linux/mfd/max8925.h
> @@ -197,6 +197,7 @@ struct max8925_chip {
>  	struct mutex		io_lock;
>  	struct mutex		irq_lock;
>
> +	struct irq_domain	*irq_domain;
>  	int			irq_base;
>  	int			core_irq;
>  	int			tsc_irq;

-- 
Lee Jones
