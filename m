Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424804;
	b=rXHrZiItcwv54KvKjvXWqQoxsYlF2C4U1G1hu4viL4+szIps7ac2Vyv6I3qiTwLE+cK0
	 2249wguu0armBUMKnGSSFPknFHlKFKphQBhBIrPK42W8TBU8xGCf5dIRMcXXtm+t5YDmP
	 8hcKcg3OVid3O/CN9yegLkwj3IeAbcvz1t9c/AUq0pMWEoQBJIIsCPrE9KKnUIMLGzPrn
	 hWHQLafKTUK4vNk77Fg1YOGRCjbm7OeRSkR4nMWIHjGJ0EuFHVgL6pJmLeMRtXyYObnq+
	 HYM6oZKITt3cBkoBQQkuQwjRnqKsicx/002tyShcV3Q1s0Cws+3c5HmHL51LgZ+p6sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424804;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WJa/11sX5KlxDk3bFytD5QrxFhHH2RoVMumxkGYdjnU=;
	b=KqsW0jpKd2QCqMA2FdU12tpil6XtJPiO5pB5PjufGPcLZZvQHAfft4iEDIQs/Hok6mM/
	 Ffmv4FY+Jrn5FWkle8gcWinPzQptVn+rCj2ElCZv+PAt7LSm+K2zAT0KQtiWwHrQoeePl
	 2hCjo9b1uCvLhdjkBfdd9/oQaWqGej58CoVSA/OJOeRR4H8cRYPxuQelsbbWtMmbA3BH1
	 Ckda1TxJp7VBanAyeD4wwf6QoAd4Yndo9hHVIvoiF7rNU5msPbW045hAreZiSOhG0dmf5
	 KGzV0fZOCwR1WttezrXUIpEYuv4vYwSuB9UdQV0OL8kMtIVLYnu3besw1RAIK4TY7ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cat54Wb+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1C7606A31D;
	Wed, 16 Dec 2026 12:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cat54Wb+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3B171F00936;
	Wed, 16 Dec 2026 12:40:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424804;
	bh=WJa/11sX5KlxDk3bFytD5QrxFhHH2RoVMumxkGYdjnU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cat54Wb+G5d2L0C7P1MtGlodmGuYp4NcRfprVe7DFtfVeLObl4Cdt5r8nIxDsGh6R
	 gVuCgQj98bM6Pnnr2RnEbRk62Qkg6BqRNEYECbnhXrA0dhSKcfCzC0jayXecnrUWye
	 aRsFIITIO1hkKTfhE8mf1IgT0IjPC2FOGdaGmWwXz7xMyfCP9cHePoZtENUVAi+Av5
	 ct9vepIZjJGcF2l4S2caSl1JTgqyOsVXBumIi0kFbX88CMW9EuHO7/xL8JPE6VtSkh
	 vazJMjdHjCtRASCbVh2sXm1lce9vX4be7TO13tyJY5V+QSlX1Vs7bClaJcO87+V3h5
	 XXmP+Z5lTE5dA==
Date: Wed, 16 Dec 2026 12:40:00 +0000
From: Lee Jones <lee@kernel.org>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: mfd@lists.linux.dev, sre@kernel.org, linux-pm@vger.kernel.org
Subject: Re: [PATCH 3/3] mfd: 88pm860x: Release the PM8607 IRQ domain on
 removal
Message-ID: <179683367991.91509.17252115925689241520@kernel.org>
References: <20261209130439.4178606-1-liguangshuo@mail.sdu.edu.cn>
 <20261209130439.4178606-4-liguangshuo@mail.sdu.edu.cn>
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
In-Reply-To: <20261209130439.4178606-4-liguangshuo@mail.sdu.edu.cn>

On Wed, 09 Dec 2026, Guangshuo Li wrote:

> The PM8607 IRQ domain and its mappings retain pointers to the chip
> after removal. Tie the battery IRQs to the battery device so they are
> freed along with the other child IRQs before removing the mappings
> and domain.
>
> Start at IRQ 1 since IRQ 0 cannot be disposed of as a mapping. Free
> the descriptors if domain creation fails.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 837c8293ba24 ("mfd: 88pm860x: Use irqdomain")
> Fixes: 2a9123f185ca ("88pm860x_battery: Convert to using managed resources")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/mfd/88pm860x-core.c             | 22 +++++++++++++++++++---
>  drivers/power/supply/88pm860x_battery.c |  4 ++--

Does this need to live in here?

What happens if we split the patch?

>  include/linux/mfd/88pm860x.h            |  1 +
>  3 files changed, 22 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/mfd/88pm860x-core.c b/drivers/mfd/88pm860x-core.c
> index c64a13e677a7..b1bee4b997cb 100644
> --- a/drivers/mfd/88pm860x-core.c
> +++ b/drivers/mfd/88pm860x-core.c
> @@ -616,15 +616,22 @@ static int device_irq_init(struct pm860x_chip *chip,
>  	if (pdata && pdata->irq_base)
>  		irq_base = pdata->irq_base;
>  	nr_irqs = ARRAY_SIZE(pm860x_irqs);
> -	chip->irq_base = irq_alloc_descs(irq_base, 0, nr_irqs, 0);
> +	chip->irq_base = irq_alloc_descs(irq_base, 1, nr_irqs, 0);
>  	if (chip->irq_base < 0) {
>  		dev_err(&i2c->dev, "Failed to allocate interrupts, ret:%d\n",
>  			chip->irq_base);
>  		ret = -EBUSY;
>  		goto out;
>  	}
> -	irq_domain_create_legacy(dev_fwnode(&i2c->dev), nr_irqs, chip->irq_base, 0,
> -				 &pm860x_irq_domain_ops, chip);
> +
> +	chip->irq_domain = irq_domain_create_legacy(dev_fwnode(&i2c->dev), nr_irqs,
> +						    chip->irq_base, 0,
> +						    &pm860x_irq_domain_ops, chip);
> +	if (!chip->irq_domain) {
> +		irq_free_descs(chip->irq_base, nr_irqs);
> +		return -ENOMEM;
> +	}
> +
>  	chip->core_irq = i2c->irq;
>  	if (!chip->core_irq)
>  		goto out;

If !chip->core_irq, this jumps to 'out' and returns 'ret' (which is 0
from pm860x_bulk_write() / pm860x_bulk_read()), leaving
'chip->irq_domain' registered.  Shouldn't 'chip->core_irq' be checked
before allocating IRQ descriptors and creating the domain, or does
device_8607_init() ignore the return value of device_irq_init() anyway?

> @@ -1080,8 +1087,17 @@ static int pm860x_device_init(struct pm860x_chip *chip,
>
>  static void pm860x_device_exit(struct pm860x_chip *chip)
>  {
> +	unsigned int i;
> +
>  	device_irq_exit(chip);
>  	mfd_remove_devices(chip->dev);
> +
> +	if (!chip->irq_domain)
> +		return;
> +
> +	for (i = 0; i < ARRAY_SIZE(pm860x_irqs); i++)

Same here (normally with just 'int') though.

> +		irq_dispose_mapping(irq_find_mapping(chip->irq_domain, i));
> +	irq_domain_remove(chip->irq_domain);
>  }
>
>  static int verify_addr(struct i2c_client *i2c)
> diff --git a/drivers/power/supply/88pm860x_battery.c b/drivers/power/supply/88pm860x_battery.c
> index daf14a208798..046d72a15d63 100644
> --- a/drivers/power/supply/88pm860x_battery.c
> +++ b/drivers/power/supply/88pm860x_battery.c
> @@ -956,13 +956,13 @@ static int pm860x_battery_probe(struct platform_device *pdev)
>  		return PTR_ERR(info->battery);
>  	info->battery->dev.parent = &pdev->dev;
>
> -	ret = devm_request_threaded_irq(chip->dev, info->irq_cc, NULL,
> +	ret = devm_request_threaded_irq(info->dev, info->irq_cc, NULL,
>  					pm860x_coulomb_handler, IRQF_ONESHOT,
>  					"coulomb", info);
>  	if (ret < 0)
>  		return ret;
>
> -	ret = devm_request_threaded_irq(chip->dev, info->irq_batt, NULL,
> +	ret = devm_request_threaded_irq(info->dev, info->irq_batt, NULL,
>  					pm860x_batt_handler,
>  					IRQF_ONESHOT, "battery", info);
>  	if (ret < 0)
> diff --git a/include/linux/mfd/88pm860x.h b/include/linux/mfd/88pm860x.h
> index 6fa21791fc85..afcd6c6d872c 100644
> --- a/include/linux/mfd/88pm860x.h
> +++ b/include/linux/mfd/88pm860x.h
> @@ -388,6 +388,7 @@ struct pm860x_chip {
>  	int			id;
>  	int			irq_mode;
>  	int			irq_base;
> +	struct irq_domain	*irq_domain;
>  	int			core_irq;
>  	unsigned char		chip_version;
>  	unsigned char		osc_status;

-- 
Lee Jones
