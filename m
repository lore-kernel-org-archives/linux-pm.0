Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171168;
	b=WXbZrDj+CeHYZ+h1WC1OW33WePnvZFO7zIYIYOjaVo3NOUkFHFUSCzBjn/OutK5Mn28H
	 qrMN7P/XjkLUoAgSqNH4NvQnTFsghVpYLYMLyDnkjgZoedmFw/ND++MO9zrzA1YkGPuVk
	 Hlr0mKbjY2YzvuXawrTo1knPcnYOCRTe5Fg438AYv2oaRlOIKrjSnT+Nt2xsWrJsGhkDi
	 bmaqsMSe3xp5xwXHksHAHWA5gQbwkwV8u4Oyw2/PJaqJCAldlfjmh+XSa3DaVc27WgFH+
	 yUZ/1JjHLn7yGeOxwj3ocHeTZh5yHe4yvvH2oHWCoFUovN28nkQYnAIIGAZh1ySiSIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171168;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=3QjokmJGYzBClkH/JPSF2ZWFPT4vhxwOR5rstZEIWk0=;
	b=FpH/MI2XHUKFsokjC/NOqFP6XUu3Ai8g3PdGFsrnIywmP60GVSvViH52KcvRnl0+0Dla
	 yu9JwhS087sGRZy08IRCWQWtseELZlzvr/aMJJaJXbpDqPMB+Cc9rGqPxOj5N/6DDWcda
	 CSQNsGxmf5FYLrJlyS5nBqV/j2q5Drmhkc6g7kCBe4477XIaM3okwpLmO8IPALI0JQmwT
	 1IiLDrEw2jUt+ifS0rMfPpCJ8UA2YgbLoLUYwnu04Ls2a6Xdn9pQOvavpvYfR6kq/Iobe
	 zumGNUUxAYY+NVmS6aLKP5Z/Qn7wInqZzPbJ8clpzD7hZ9CNSkicDJG2ks1cfs2+hrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mALlSU6T;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0785A606A31D;
	Sun, 13 Dec 2026 14:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0785A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mALlSU6T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797171169; x=1828707169;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=3QjokmJGYzBClkH/JPSF2ZWFPT4vhxwOR5rstZEIWk0=;
  b=mALlSU6TarNDnWxTqEiYGAAQtgwRG/m15oLrAO9HbmyNRzd+R+PUE9hT
   v5IPDdsLiYwj4hGXBxOhXMujPIvExk8CeRYAYkfRPMprSzzw7ksD49kNW
   GOTZUWDcP/VCI67pNi4bKamljhk4CYDfizXOpogmM++aMc+QlmtaMc0y7
   Zalm012PBv38qrKP/YwLJnn2muW1liSySjwGk6exWzo1f5KT67zjJEOZQ
   2LzRcymE45Ug/weTrSWSilyy1/2NIlE1aMvFDlkP/QAbQmNCD1AVXukeI
   XzsWBsSTUgKgCuD4CgfXFnUNeBpswJR/sQ+vvpeHpnCcIeQlzeneNcZJc
   w==;
X-CSE-ConnectionGUID: ceEe9fW8RGCD0U8vI9swzQ==
X-CSE-MsgGUID: JLnb8u/QSciNhDO5IHB+gg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6218607"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6218607"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:12:48 -0800
X-CSE-ConnectionGUID: 1XMdm4EuR3u4kOvSF8rHHg==
X-CSE-MsgGUID: WBebZDAzR++VFbkzoSjhHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16271649"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:12:41 -0800
Date: Sun, 13 Dec 2026 16:12:39 +0200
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
Subject: Re: [PATCH 05/11] mfd: Add MediaTek MT6375 SubPMIC
Message-ID: <ax6n1xr5QT8N3IYC@ashevche-desk.local>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
 <20261213-aries-mt6375-v1-5-ec9d2d66f980@yahoo.com>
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
In-Reply-To: <20261213-aries-mt6375-v1-5-ec9d2d66f980@yahoo.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 02:04:28PM +0530, Venkat Yadlapati via B4 Relay wrote:
> 
> The MediaTek MT6375 SubPMIC answers on six I2C addresses, one per
> register bank. Register addresses are 16 bit for its function drivers:
> the high byte selects the bank and the low byte the register in it, and
> bank 0xf2 is the second page of the Type-C controller registers, which
> take a 16 bit address on the Type-C client.
> 
> Add the core driver, which provides that regmap, and the interrupt
> controller for the charger, ADC and Type-C interrupts, and registers the
> ADC, charger, fuel gauge and Type-C functions.

...

> +config MFD_MT6375
> +	tristate "MediaTek MT6375 SubPMIC"
> +	select MFD_CORE
> +	select REGMAP
> +	select REGMAP_IRQ
> +	depends on I2C && OF

Is OF used anyhow? Then why not in conjunction with COMPILE_TEST?

> +	help
> +	  Say Y or M here to support the MediaTek MT6375 SubPMIC, an I2C power
> +	  management IC with a battery charger, a fuel gauge, a USB Type-C
> +	  port controller and an ADC. This driver provides the register
> +	  access and the interrupt controller shared by its function drivers.

...

> +#include <linux/bitfield.h>
> +#include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/mfd/core.h>
> +#include <linux/module.h>

> +#include <linux/of.h>

Not used?

> +#include <linux/regmap.h>

The above doesn't follow IWYU principle. The code uses bits.g

...

> +enum {
> +	MT6375_BANK_TCPC,
> +	MT6375_BANK_PMU,
> +	MT6375_BANK_BM,
> +	MT6375_BANK_HK1,
> +	MT6375_BANK_HK2,
> +	MT6375_BANK_TM,

> +	MT6375_NUM_BANKS,

No trailing comma for a terminator.

> +};

...

> +static int mt6375_regmap_read(void *context, const void *reg_buf,
> +			      size_t reg_size, void *val_buf, size_t val_size)

Wrap logically

static int mt6375_regmap_read(void *context, const void *reg_buf, size_t reg_size,
			      void *val_buf, size_t val_size)

> +{
> +	struct mt6375_info *info = context;
> +	const u8 *reg = reg_buf;
> +	struct i2c_client *client = mt6375_bank_client(info, reg[0]);

Split assignment. This type is hard to maintain. Always split assignments that
are validated later on.

> +	struct i2c_msg msgs[2];

Reversed xmas tree order?

> +	int ret;
> +
> +	if (!client)
> +		return -EINVAL;
> +
> +	if (reg[0] != MT6375_BANK_TCPC_RT2) {
> +		ret = i2c_smbus_read_i2c_block_data(client, reg[1], val_size,
> +						    val_buf);

Make it a single line, it's fine.

> +		if (ret < 0)
> +			return ret;
> +		return ret == val_size ? 0 : -EIO;

Unroll this ternary.

> +	}
> +
> +	/* The second Type-C page takes the full 16 bit address */
> +	msgs[0].addr = client->addr;
> +	msgs[0].flags = 0;
> +	msgs[0].len = 2;
> +	msgs[0].buf = (u8 *)reg;
> +	msgs[1].addr = client->addr;
> +	msgs[1].flags = I2C_M_RD;
> +	msgs[1].len = val_size;
> +	msgs[1].buf = val_buf;
> +
> +	ret = i2c_transfer(client->adapter, msgs, ARRAY_SIZE(msgs));
> +	if (ret < 0)
> +		return ret;
> +	return ret == ARRAY_SIZE(msgs) ? 0 : -EIO;

Ditto.

> +}

...

> +static int mt6375_regmap_write(void *context, const void *data, size_t count)

Same comments as per above.

...

> +static const struct regmap_config mt6375_regmap_config = {
> +	.reg_bits = 16,
> +	.val_bits = 8,
> +	.reg_format_endian = REGMAP_ENDIAN_BIG,
> +	.max_register = MT6375_REG_MAX,

No cache? Why?

> +};

-- 
With Best Regards,
Andy Shevchenko


