Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171598;
	b=e6kmQXzacyqWplNIqrZBFLUYxQSd1QI4LCxTbvTcedx2qiORRrqVFcy6+Wmw4s8PX+ib
	 g+I5qGRvm3gkqYpTX2czeXg2luBxcZp+Mk575HHpqN29DE0PyXfx15YudhUMyQPCz5ak4
	 lLIPDi8AIODk67pqIfu09eaCPJVNzJmwquebEJQ/o2qrIre4/zRPGzrRR4w/6lP91S0gw
	 cRRqOYyniLvPr/CSsIoiSygjgXuzpwgn+A++2z9YmFmtO3P2qqwmBt7JJHDuGMOsLIXxz
	 6jJ3gkRB1N9EQDFI5g1McTulbPuKgVkeKa1ndmt+TOFqvekiRGevkXSK0bw6/m2l8Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171598;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=+2PWxnav/dQWEIM2GaGMtF2LlypG1GI8oERZ27rV+D0=;
	b=nm6bGb+qkiSbhp28LEBzTriTJSa88jLjBjyjpaoaDqTmdzC+aRgQAY2kpVNZWMS67Cyv
	 w9SYtwAzkJMv4GEz0rOPtfjWYo5gI8ngIV6zLvlDL2fhDSgwAJwO5EfL881KfgpsctHZt
	 lMX6+2E/y6IvtRjjRu0df3y12rDF1di9+qKTm8uG0Hyy4mSmp1P63ZmtZ8RjEolAXt73Y
	 3naf02J/9SyRW9iADefZpBcRR3ILtw4QBeWWeGRgYSP6CuVSj6aaQXiUI2ezZUeF96ljP
	 ttDlZdkPIM87PpoB/n9cFaePqC/bQJdYRlelVdXeIGDnp8NoOIR97A01Od48/HuYRWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cK8RC014;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A865606A331;
	Sun, 13 Dec 2026 14:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A865606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cK8RC014
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797171599; x=1828707599;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+2PWxnav/dQWEIM2GaGMtF2LlypG1GI8oERZ27rV+D0=;
  b=cK8RC014raM5hxjrZ1xh4rSnosLsWLuv4b5t6zLfoFGGtOEU5tFpyddk
   jt7Qq11NVx950O0ViviLfq6Cy8EpeLZ1t4u2vHEGBuDh05aGTZJ+vfFHN
   AvNidjHqDR79tq0mLelMBhZcnE/z4GHtw9zS5hYBk+hdC/qHWHW//CF30
   lV/KSkNd0aVxOfP/L+/W6za1vxrGZpPOqro3v3Q4nn2AZPO00R3Z0E3Tc
   JM0dFVQwSJzbpV+zUjZeovdn2tEE0Af95pjzFFkT8HMoQ2SeRh+NoIP0J
   bn+hvByoo5sg1uH3y1Ej13He7xpvypshlPUYGs5t4ps/1bQb/4KmEEhcA
   Q==;
X-CSE-ConnectionGUID: R+BI0vCkS9esnTP/O9DzOw==
X-CSE-MsgGUID: aTYuLPZ9RlOjVZJdfN7/mg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6082101"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6082101"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:19:58 -0800
X-CSE-ConnectionGUID: ySoYUbdXSZ6XJcCBfk+waA==
X-CSE-MsgGUID: alDmvxj+TMW81JW1TrIZug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16133291"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:19:50 -0800
Date: Sun, 13 Dec 2026 16:19:48 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: venkat.yadlapati@yahoo.com
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org,
	mfd@lists.linux.dev, linux-iio@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 06/11] iio: adc: Add MediaTek MT6375 ADC
Message-ID: <ax6phPVExzLUwas0@ashevche-desk.local>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
 <20261213-aries-mt6375-v1-6-ec9d2d66f980@yahoo.com>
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
In-Reply-To: <20261213-aries-mt6375-v1-6-ec9d2d66f980@yahoo.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 02:04:29PM +0530, Venkat Yadlapati via B4 Relay wrote:
> 
> Add a driver for the ADC of the MediaTek MT6375 SubPMIC, which measures
> the charger input, battery and system voltages, the input and battery
> currents, the USB Type-C pin voltages, the battery NTC and the die
> temperature.
> 
> The scales are the ones of the MediaTek downstream driver.

...

> +config MEDIATEK_MT6375_ADC
> +	tristate "MediaTek MT6375 ADC"

Make this text be closer to the top comment below, id est

	tristate "MediaTek MT6375 SubPMIC ADC"

> +	depends on MFD_MT6375
> +	help
> +	  Say Y or M here to support the ADC of the MediaTek MT6375 SubPMIC,
> +	  which measures the charger input, battery and system voltages, the
> +	  input and battery currents, the USB Type-C pin voltages and the
> +	  battery and die temperatures.

...

> +#include <linux/bits.h>
> +#include <linux/delay.h>
> +#include <linux/iio/iio.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/platform_device.h>
> +#include <linux/property.h>
> +#include <linux/regmap.h>

Follow IWYU principle, for example, cleanup.h and asm/byteorder.h are missing.
There are more.

...

> +static int mt6375_adc_read_raw(struct iio_dev *indio_dev,
> +			       struct iio_chan_spec const *chan,
> +			       int *val, int *val2, long mask)
> +{
> +	struct mt6375_adc *adc = iio_priv(indio_dev);
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_RAW:
> +		return mt6375_adc_read_channel(adc, chan->channel, val);
> +	case IIO_CHAN_INFO_SCALE:
> +		/* IIO wants mV / mA (and milli degrees C) */
> +		if (chan->type == IIO_TEMP) {
> +			*val = 1000;

MILLI from units.h?

> +			return IIO_VAL_INT;
> +		}
> +		if (chan->channel == MT6375_ADC_BATON ||
> +		    chan->channel == MT6375_ADC_BIF_VREF) {
> +			*val = 2760;
> +			*val2 = BIT(12);
> +			return IIO_VAL_FRACTIONAL;
> +		}
> +		*val = mt6375_adc_scale(chan->channel);
> +		*val2 = 1000;

Ditto.

> +		return IIO_VAL_FRACTIONAL;
> +	case IIO_CHAN_INFO_OFFSET:
> +		*val = -56;	/* die temperature: raw - 56 = degrees C */
> +		return IIO_VAL_INT;
> +	}
> +
> +	return -EINVAL;
> +}

...

> +static int mt6375_adc_xlate(struct iio_dev *indio_dev,
> +			    const struct fwnode_reference_args *iiospec)
> +{
> +	unsigned int i;

This is local to the loop.

> +	if (!iiospec->nargs)
> +		return 0;
> +
> +	for (i = 0; i < indio_dev->num_channels; i++)
> +		if (indio_dev->channels[i].channel == iiospec->args[0])
> +			return i;
> +
> +	return -EINVAL;
> +}

...

> +#define MT6375_ADC_CHAN(_idx, _type, _extra) {			\
> +	.type = _type,						\
> +	.channel = MT6375_ADC_##_idx,				\
> +	.datasheet_name = #_idx,				\
> +	.indexed = 1,						\

> +	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |		\
> +			      BIT(IIO_CHAN_INFO_SCALE) | (_extra),	\

Better to format in this way:

	.info_mask_separate = (_extra) |			\
		BIT(IIO_CHAN_INFO_SCALE) |			\
		BIT(IIO_CHAN_INFO_RAW),				\

> +}

-- 
With Best Regards,
Andy Shevchenko


