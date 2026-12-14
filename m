Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797208339;
	b=1jsfXtgqkoRVluGtB7fyUDlwCWB4iCEPAJ1w0n6xPKiBUjfetRDKCiKl78WWYcqiWBWf
	 KUVdpUX68GB4HmH8ARbRBBB5SfyWgkIfXlL9Yqu3FYik/MusQiTDRPfMLObnPcyze3l3k
	 llTwkju/DF1QfzlowoZFb6NYVsW8kkrnxrwueshHJMmo+qmuwDhXsH1sgW1vFz2zsQ7t7
	 2Y4Xr4U/RSGAEJAEtlUSxpDiQtMjZEPDMeQF0pOAtDgv2NzHYs5Gdfes0QGTfxX8KJRib
	 pth8b3OckJmPNFvFZsIdEWE6Jp4dcHczOAV2+uEYK0KHFe8Agbg27ciy8L0nFpbLiFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797208339;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+/zLIVStFgs9kMTlkTuGpwb7IU2im4ecjY7jylIdybg=;
	b=I7VmSVNG/4a5p7dGGu0Unl+8H7eGb3CMkgUjXnJX8uMIWA6bd7ZfVgp9Of1Tg5b1dagO
	 Izc9MG/9Z2ToYc1oiYoNM1NAcTONWb/BGtau2k6mDygy+w2mKvkkUY0sfBJh8IK4GqKTb
	 /WGxHI8JPmnXUJ0nCMjWIOiILhH2XHfrHZN9z2rqe7auDgWBigwW6zjzAV09sdkFf61io
	 4kNkrvyRugGkgSwzYf6hnCBzpyWkvttAPRaFSTHbimMJ9KOjUzSo1jKgMH6hYRgrG8cF4
	 bVg+q/OMtlvuZod0bX3zPYOXYcDN+iTHLDa6vO88jFmmrCOq1S300lHSrg6f1W2UzHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAS1TlnA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E569F606A327;
	Mon, 14 Dec 2026 00:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAS1TlnA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5461D1F00936;
	Mon, 14 Dec 2026 00:32:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797208338;
	bh=+/zLIVStFgs9kMTlkTuGpwb7IU2im4ecjY7jylIdybg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=IAS1TlnAihHA/JXiO7hvzG2lwEgbEhzjbt2cJ1aLsF6DhqKqQZPLTf1N1cT7Uo6M7
	 MRclVeY5+f6CAn/xMyP4N0U5KE/qJ9JJoJQ3mYoqw56a4JqW15KKrR30jDwrmOsdxh
	 u1ZTuttk6JWCKYkKvgN6pc4L9O+mDOqU0KSdy5yzVG1ab9BQgPaH3EDzL8SDO0ciU7
	 onM/px3DViMJnqqA3ou5ZPjIcngtMLplXCasxzdx6UzLdA5JlOihVl9eSWpBjEWlJC
	 IQYisDPRv1k9Kc5lt9jl0FPCb7XBB5SEsY5aQvFKkU8/c/TuKbvQlGJpz1z09LgAVW
	 w7HIvybT6CeTw==
Date: Mon, 14 Dec 2026 00:32:09 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Venkat Yadlapati via B4 Relay
 <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Cc: venkat.yadlapati@yahoo.com, Sebastian Reichel <sre@kernel.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Chunfeng Yun <chunfeng.yun@mediatek.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Badhri Jagan Sridharan <badhri@google.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org,
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 06/12] iio: adc: Add MediaTek MT6375 ADC
Message-ID: <20261214003209.09a93a98@jic23-hlaptop>
In-Reply-To: <20261213-aries-mt6375-v2-6-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
	<20261213-aries-mt6375-v2-6-622da5156ad6@yahoo.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 22:20:57 +0530
Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Add a driver for the ADC of the MediaTek MT6375 SubPMIC, which measures
> the charger input, battery and system voltages, the input and battery
> currents, the USB Type-C pin voltages, the battery NTC and the die
> temperature.
> 
> The scales are the ones of the MediaTek downstream driver.

Ideally have a Link tag for that downstream driver source if it
is somewhere you an point at.

> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Just a few comments. In general this seems to be in a good state.

> diff --git a/drivers/iio/adc/mt6375-adc.c b/drivers/iio/adc/mt6375-adc.c
> new file mode 100644
> index 000000000000..732a75518998
> --- /dev/null
> +++ b/drivers/iio/adc/mt6375-adc.c
> @@ -0,0 +1,313 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * MediaTek MT6375 SubPMIC ADC (charger side: VBUS, VBAT, VSYS, IBUS, IBAT,
> + * Type-C pins, die temperature), battery thermistor and reference voltages.
> + */
> +
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/cleanup.h>
> +#include <linux/delay.h>
> +#include <linux/dev_printk.h>
> +#include <linux/device.h>
> +#include <linux/errno.h>
> +#include <linux/fwnode.h>
> +#include <linux/iio/iio.h>
> +#include <linux/mod_devicetable.h>

The platform_device header should contain includes that mean we don't
need this.  If we do there are more specific includes now and this
file is going away.

> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/platform_device.h>
> +#include <linux/regmap.h>
> +#include <linux/types.h>
> +#include <linux/units.h>

> +static int mt6375_adc_read_aux(struct mt6375_adc *adc, unsigned int addr,
> +			       unsigned int request, int *val)
> +{
> +	unsigned int msb;
> +	__le16 raw;
> +	int ret;
> +
> +	ret = regmap_write(adc->regmap, MT6375_REG_AUXADC_RQST0, request);
> +	if (ret)
> +		return ret;
> +
> +	fsleep(1000);
> +	ret = regmap_read_poll_timeout(adc->regmap, addr + 1,
> +				       msb, msb & MT6375_AUXADC_READY, 500, 11000);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_raw_read(adc->regmap, addr, &raw, sizeof(raw));
> +	if (ret)
> +		return ret;
> +
> +	*val = le16_to_cpu(raw) & MT6375_AUXADC_RAW_MASK;
> +	return IIO_VAL_INT;
> +}
> +
> +static int mt6375_adc_read_channel(struct mt6375_adc *adc, int chan, int *val)
> +{
> +	unsigned int addr, regval;
> +	__be16 be_val;
> +	int ret, err;
> +
> +	guard(mutex)(&adc->lock);
> +
> +	if (chan == MT6375_ADC_BATON)
Seems like a switch statement might be more natural way of expressing
the various paths in here.

> +		return mt6375_adc_read_aux(adc, MT6375_REG_AUXADC_BATON,
> +					   MT6375_BATON_REQUEST, val);
> +
> +	if (chan == MT6375_ADC_BIF_VREF)
> +		return mt6375_adc_read_aux(adc, MT6375_REG_AUXADC_VREF,
> +					   MT6375_VREF_REQUEST, val);
> +
> +	if (chan == MT6375_ADC_VBATMON) {
> +		/* The battery voltage monitor runs on its own, not one-shot */
> +		ret = regmap_set_bits(adc->regmap, MT6375_REG_ADC_CFG1,
> +				      MT6375_VBATMON_EN_MASK);
> +		if (ret)
> +			return ret;
> +		fsleep(2 * MT6375_ADC_CONV_US);
> +		ret = regmap_raw_read(adc->regmap, MT6375_REG_ADC_MONRPTH,
> +				      &be_val, sizeof(be_val));
> +		err = regmap_clear_bits(adc->regmap, MT6375_REG_ADC_CFG1,
> +					MT6375_VBATMON_EN_MASK);
> +		if (ret || err)
> +			return ret ?: err;
> +	} else {
> +		ret = regmap_update_bits(adc->regmap, MT6375_REG_ADC_CFG3,
> +					 MT6375_ONESHOT_MASK,
> +					 FIELD_PREP(MT6375_ONESHOT_MASK, chan));
> +		if (ret)
> +			return ret;
> +		fsleep(MT6375_ADC_CONV_US);
> +
> +		ret = regmap_read_poll_timeout(adc->regmap, MT6375_REG_ADC_CFG3,
> +					       regval,
> +					       !(regval & MT6375_ONESHOT_MASK),
> +					       MT6375_ADC_POLL_US,
> +					       MT6375_ADC_TIMEOUT_US);
> +		if (ret)
> +			return ret;
> +
> +		addr = MT6375_REG_ADC_CH1RPTH + (chan - 1) * 2;
> +		ret = regmap_raw_read(adc->regmap, addr, &be_val, sizeof(be_val));
> +		if (ret)
> +			return ret;
> +	}
> +
> +	*val = be16_to_cpu(be_val);
> +	return IIO_VAL_INT;
> +}


> +
> +static void mt6375_adc_disable(void *data)
> +{
> +	struct mt6375_adc *adc = data;
> +
> +	regmap_clear_bits(adc->regmap, MT6375_REG_ADC_CFG1, MT6375_ADCEN_MASK);
> +}
> +
> +static int mt6375_adc_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct iio_dev *indio_dev;
> +	struct mt6375_adc *adc;
> +	int ret;
> +
> +	indio_dev = devm_iio_device_alloc(dev, sizeof(*adc));
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	adc = iio_priv(indio_dev);
> +	adc->regmap = dev_get_regmap(dev->parent, NULL);
> +	if (!adc->regmap)
> +		return dev_err_probe(dev, -ENODEV, "No parent regmap\n");
> +
> +	ret = devm_mutex_init(dev, &adc->lock);
> +	if (ret)
> +		return ret;
> +
> +	/* Enable the ADC with only one-shot conversions */
> +	ret = regmap_update_bits(adc->regmap, MT6375_REG_ADC_CFG1,
> +				 MT6375_ADCEN_MASK | MT6375_ZCVEN_MASK |
> +				 MT6375_VBATMON_EN_MASK, MT6375_ADCEN_MASK);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_raw_write(adc->regmap, MT6375_REG_ADC_CHEN,
> +			       &(__le16){ 0 }, sizeof(__le16));
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_add_action_or_reset(dev, mt6375_adc_disable, adc);
This only seems to undo the effect of the first of the two calls above.
Would it make more sense a few lines up, so immediately after that?

> +	if (ret)
> +		return ret;
> +
> +	indio_dev->name = "mt6375-adc";
> +	indio_dev->info = &mt6375_adc_info;
> +	indio_dev->modes = INDIO_DIRECT_MODE;
> +	indio_dev->channels = mt6375_adc_channels;
> +	indio_dev->num_channels = ARRAY_SIZE(mt6375_adc_channels);
> +
> +	return devm_iio_device_register(dev, indio_dev);
> +}


