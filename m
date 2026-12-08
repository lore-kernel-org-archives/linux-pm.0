Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722374;
	b=zEIPI9bBKnT1OK53W1C7xUk5RbzPDbqADsJxdd7bQjAAqTh2cE3sEjDkqgsUYHEOu5mp
	 /l1yZrB8efqsV+Jqxcey+hJd7obi/aX66WbtvwRv3vMeUHgU/0s2Ro+yxonrGFxsWqm6M
	 DcGXdxAEIaSAptIki2QVilGRqv24QZSPVwPybCA6O512+4Tsm7pBYzZzY2c0k78f5V/K9
	 ps2AuSC1tb2h6aXiB4yoTQvyQpNimFDfaBY5sFR1Bq/DnWYQBkblpw8V69tXFniHvLHXC
	 DlU8VY1i/Sygwd+uED4AcWdEr3rJLeTpfj9hM/JyjPKjHX9GwDSV+S9inJqszj7vrFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722374;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=2UAJrczkLbuYA4lZHebbosBRalsRnW0bg4adU8xrsN0=;
	b=c4jLZdBLuFiP2rGrERaqqC2+A3uFxB4tsLtngoynpzN34kquZ3jMfsG6Iph61+U6Ay6e
	 Ltuf4+Y2IxlZ4n9wfnyKMmXx5zEmtJthqU4x+3eh0DPVaAskIfAPp7tnO/ESDaFu/JH50
	 4mYN54Itr9DNOjzYOXR/Ys8HtxI2gICCtWgurVWSSdpYsQoW2EoevHOaiwQZkdb/Kjdux
	 57A9RGUckYh0kfAjY3yIQQqGXu9mGVamqhjf4ju/9TQpzLXH7928AonhV2uMSYSgsusdp
	 zESBd1wo9u1CmJew0WxKIBy79fgdMUrtuABRmMjD2Trvq0v/ba8DS/YAcS9OjfJJI9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Us+iRZVs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058A9606A31D;
	Tue,  8 Dec 2026 09:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Us+iRZVs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95341F00936;
	Tue,  8 Dec 2026 09:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722373;
	bh=2UAJrczkLbuYA4lZHebbosBRalsRnW0bg4adU8xrsN0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Us+iRZVsxvSGJiM/NuLguGLQcJHDgfnAK3SgKIA5tIT/XgkgJS6UH/chiabrySTGF
	 lpqr08JI4Ix1yT5kRhfW3Gb7+7py+VPAXnsdbAJXvJQanFzaY+gsi1G+DE7Y9pGmdB
	 hsg4H5Due1Hu5USqYKPMtw7XdNqS7U+FvZ+0vP8s5R5v7l+Zebdf+K7JCiaLWiinVo
	 HQt3zViXYIfl+qLvd6+k3QEx78WpHM4LxW6xWdZqAvK5dLzJgYkwg6VbLa+6oFW9ME
	 u+zQkKYiIQJhNPCK/OmQA9REEf3KJCaqRfjDr2qKji37HqiahTqr9YXqVp+EcREaKZ
	 esPhQ+Q3wGSlw==
Message-ID: <be429aad-4840-4e56-91f0-a63b9b9b3ea0@kernel.org>
Date: Tue, 8 Dec 2026 10:32:51 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] power: supply: adc-battery-helper: Initialise work
 before psy registration
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>,
 Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208003717.575670-1-ericyunlinchiang@gmail.com>
 <20261208003717.575670-2-ericyunlinchiang@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261208003717.575670-2-ericyunlinchiang@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 8-Dec-26 01:37, Eric Yun Lin Chiang wrote:
> adc_battery_helper_init() is documented to be called after registering
> the power supply, but it sets up what the power supply callbacks use.
> A supplier change in between makes external_power_changed() queue an
> uninitialised work, and a get_property() in between takes an
> uninitialised mutex and calls a NULL get_voltage_and_current_now(). On
> detach devres releases in reverse order, so the work is cancelled while
> the power supply is still registered, and a late supplier change can
> queue it again to run after the driver data has been freed.
> 
> Split the helper. adc_battery_helper_init() now takes the device, sets
> up the callback, lock and work, and is called before registering the
> power supply. The new adc_battery_helper_start() takes the registered
> power supply, checks its battery info and starts polling. init() leaves
> the work disabled and start() enables it once help->psy is set, so a
> supplier change before start() cannot run the work with a NULL psy;
> start() polls right away, so the dropped event loses nothing. Convert both
> users; ug3105_battery used this order before it switched to the helper.
> external_power_changed() now takes the device from its own psy argument,
> since help->psy is only set by adc_battery_helper_start().
> 
> Fixes: 6a93f5433397 ("power: supply: Add adc-battery-helper")
> Fixes: dcf1e7b73797 ("power: supply: ug3105_battery: Switch to adc-battery-helper")
> Fixes: 8c5795fe5527 ("power: supply: Add new Intel Dollar Cove TI battery driver")
> Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
> ---
> Hans, this follows your review of the devm-helpers change [1]. I kept
> the API change small: the existing init moves before registration and
> loses the psy argument, and the psy-dependent part becomes a new call.
> I also considered keeping adc_battery_helper_init() where it is and
> adding an early call for just the lock and work, but get_property() can
> run before init too and needs get_voltage_and_current_now(), so the
> early call would have taken most of init's arguments anyway. With the
> signature change, a caller still using the old order fails to build
> instead of silently keeping it.

Thank you for all you work on this! Patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans




> 
> Tested: built with allmodconfig W=1 for x86_64 (all three files) and
> ARM (adc-battery-helper and ug3105_battery; intel_dc_ti_battery is x86
> only), no new warnings. Not tested on hardware.
> 
> [1] https://lore.kernel.org/r/7c433036-fb74-4428-974d-fe8ae3e7de8e@kernel.org
> 
> This change was prepared with the help of an AI coding assistant
> (Claude); I reviewed it and stand behind it.
> 
>  drivers/power/supply/adc-battery-helper.c  | 31 +++++++++++++++-------
>  drivers/power/supply/adc-battery-helper.h  |  4 ++-
>  drivers/power/supply/intel_dc_ti_battery.c | 10 ++++---
>  drivers/power/supply/ug3105_battery.c      |  8 ++++--
>  4 files changed, 38 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/power/supply/adc-battery-helper.c b/drivers/power/supply/adc-battery-helper.c
> index 6e0f5b6d7..8cad8ca3f 100644
> --- a/drivers/power/supply/adc-battery-helper.c
> +++ b/drivers/power/supply/adc-battery-helper.c
> @@ -34,8 +34,10 @@
>   *    the battery driver's data struct.
>   * 2. Use adc_battery_helper_props[] or add the above properties to
>   *    the list of properties in power_supply_desc
> - * 3. Call adc_battery_helper_init() after registering the power_supply and
> - *    before returning from the probe() function
> + * 3. Call adc_battery_helper_init() before registering the power_supply and
> + *    adc_battery_helper_start() after registering it, before returning from
> + *    the probe() function. Until adc_battery_helper_start() the work is
> + *    disabled; external_power_changed() calls before then do not queue it
>   * 4. Use adc_battery_helper_get_prop() as the power-supply's get_property()
>   *    method, or call it for the above properties.
>   * 5. Use adc_battery_helper_external_power_changed() as the power-supply's
> @@ -43,8 +45,8 @@
>   * 6. Use adc_battery_helper_[suspend|resume]() as suspend-resume methods or
>   *    call them from the driver's suspend-resume methods.
>   *
> - * The provided get_voltage_and_current_now() method will be called by this
> - * helper at adc_battery_helper_init() time and later.
> + * The provided get_voltage_and_current_now() method may be called by this
> + * helper as soon as the power_supply is registered.
>   *
>   * Copyright (c) 2021-2025 Hans de Goede <hansg@kernel.org>
>   */
> @@ -250,7 +252,7 @@ void adc_battery_helper_external_power_changed(struct power_supply *psy)
>  {
>  	struct adc_battery_helper *help = power_supply_get_drvdata(psy);
>  
> -	dev_dbg(help->psy->dev.parent, "external power changed\n");
> +	dev_dbg(psy->dev.parent, "external power changed\n");
>  	mod_delayed_work(system_percpu_wq, &help->work, SETTLE_TIME);
>  }
>  EXPORT_SYMBOL_GPL(adc_battery_helper_external_power_changed);
> @@ -264,14 +266,12 @@ static void adc_battery_helper_start_work(struct adc_battery_helper *help)
>  	flush_delayed_work(&help->work);
>  }
>  
> -int adc_battery_helper_init(struct adc_battery_helper *help, struct power_supply *psy,
> +int adc_battery_helper_init(struct adc_battery_helper *help, struct device *dev,
>  			    adc_battery_helper_get_func get_voltage_and_current_now,
>  			    struct gpio_desc *charge_finished_gpio)
>  {
> -	struct device *dev = psy->dev.parent;
>  	int ret;
>  
> -	help->psy = psy;
>  	help->get_voltage_and_current_now = get_voltage_and_current_now;
>  	help->charge_finished = charge_finished_gpio;
>  
> @@ -283,6 +283,18 @@ int adc_battery_helper_init(struct adc_battery_helper *help, struct power_supply
>  	if (ret)
>  		return ret;
>  
> +	/* The work needs help->psy, adc_battery_helper_start() enables it */
> +	disable_delayed_work(&help->work);
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(adc_battery_helper_init);
> +
> +int adc_battery_helper_start(struct adc_battery_helper *help, struct power_supply *psy)
> +{
> +	struct device *dev = psy->dev.parent;
> +
> +	help->psy = psy;
> +
>  	if (!help->psy->battery_info ||
>  	    help->psy->battery_info->factory_internal_resistance_uohm == -EINVAL ||
>  	    help->psy->battery_info->constant_charge_voltage_max_uv == -EINVAL ||
> @@ -299,10 +311,11 @@ int adc_battery_helper_init(struct adc_battery_helper *help, struct power_supply
>  	help->intern_res_avg_index = 1;
>  	help->intern_res_poll_count = 1;
>  
> +	enable_delayed_work(&help->work);
>  	adc_battery_helper_start_work(help);
>  	return 0;
>  }
> -EXPORT_SYMBOL_GPL(adc_battery_helper_init);
> +EXPORT_SYMBOL_GPL(adc_battery_helper_start);
>  
>  int adc_battery_helper_suspend(struct device *dev)
>  {
> diff --git a/drivers/power/supply/adc-battery-helper.h b/drivers/power/supply/adc-battery-helper.h
> index 4e42181c8..37ef2f2c9 100644
> --- a/drivers/power/supply/adc-battery-helper.h
> +++ b/drivers/power/supply/adc-battery-helper.h
> @@ -10,6 +10,7 @@
>  
>  #define ADC_BAT_HELPER_MOV_AVG_WINDOW_SIZE		8
>  
> +struct device;
>  struct power_supply;
>  struct gpio_desc;
>  
> @@ -45,9 +46,10 @@ extern const enum power_supply_property adc_battery_helper_properties[];
>  /* Must be const cannot be an external. Asserted in adc-battery-helper.c */
>  #define ADC_HELPER_NUM_PROPERTIES 7
>  
> -int adc_battery_helper_init(struct adc_battery_helper *help, struct power_supply *psy,
> +int adc_battery_helper_init(struct adc_battery_helper *help, struct device *dev,
>  			    adc_battery_helper_get_func get_voltage_and_current_now,
>  			    struct gpio_desc *charge_finished_gpio);
> +int adc_battery_helper_start(struct adc_battery_helper *help, struct power_supply *psy);
>  /*
>   * The below functions can be directly used as power-supply / suspend-resume
>   * callbacks. They cast the power_supply_get_drvdata() / dev_get_drvdata() data
> diff --git a/drivers/power/supply/intel_dc_ti_battery.c b/drivers/power/supply/intel_dc_ti_battery.c
> index 5414e8ea4..405aba95e 100644
> --- a/drivers/power/supply/intel_dc_ti_battery.c
> +++ b/drivers/power/supply/intel_dc_ti_battery.c
> @@ -363,14 +363,18 @@ static int dc_ti_battery_probe(struct platform_device *pdev)
>  
>  	platform_set_drvdata(pdev, chip);
>  
> +	ret = adc_battery_helper_init(&chip->helper, dev,
> +				      dc_ti_battery_get_voltage_and_current_now,
> +				      charge_finished);
> +	if (ret)
> +		return ret;
> +
>  	psy_cfg.drv_data = chip;
>  	chip->psy = devm_power_supply_register(dev, &dc_ti_battery_psy_desc, &psy_cfg);
>  	if (IS_ERR(chip->psy))
>  		return PTR_ERR(chip->psy);
>  
> -	return adc_battery_helper_init(&chip->helper, chip->psy,
> -				       dc_ti_battery_get_voltage_and_current_now,
> -				       charge_finished);
> +	return adc_battery_helper_start(&chip->helper, chip->psy);
>  }
>  
>  static DEFINE_RUNTIME_DEV_PM_OPS(dc_ti_battery_pm_ops, adc_battery_helper_suspend,
> diff --git a/drivers/power/supply/ug3105_battery.c b/drivers/power/supply/ug3105_battery.c
> index ff29a3ab6..6eebfb0b1 100644
> --- a/drivers/power/supply/ug3105_battery.c
> +++ b/drivers/power/supply/ug3105_battery.c
> @@ -152,6 +152,11 @@ static int ug3105_probe(struct i2c_client *client)
>  	/* Datasheet says 8.1 uV per unit for the current ADC */
>  	chip->ua_per_unit = 8100000 / curr_sense_res_uohm;
>  
> +	ret = adc_battery_helper_init(&chip->helper, dev,
> +				      ug3105_get_voltage_and_current_now, NULL);
> +	if (ret)
> +		goto stop;
> +
>  	psy_cfg.drv_data = chip;
>  	chip->psy = devm_power_supply_register(dev, &ug3105_psy_desc, &psy_cfg);
>  	if (IS_ERR(chip->psy)) {
> @@ -159,8 +164,7 @@ static int ug3105_probe(struct i2c_client *client)
>  		goto stop;
>  	}
>  
> -	ret = adc_battery_helper_init(&chip->helper, chip->psy,
> -				      ug3105_get_voltage_and_current_now, NULL);
> +	ret = adc_battery_helper_start(&chip->helper, chip->psy);
>  	if (ret)
>  		goto stop;
>  

