Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797772342;
	b=mcLRR6SMNL7pjSLnQ6Z7/SFzlbURhCMSmmNgFJhzRY2A5XAim1bO3dU59noM5RWG7QRl
	 s3VYI5sKcxJsD3xN5Xq7pzzkOOp2vrRO3L7v8/3oUo2emBP9latikFosDEf6EIPQ1Wo8W
	 a7PvLX8iaaJoKjX0KbtcMV7IfYem0LVRsqpLFxHjqg8k0725ddUPaRSqx/6xzR0+rfA3X
	 95SWSCyt8r/aaxCatEUiot8/7yp+Eku0bwvhjK2qH4ApidLpZJi9kihRacDGy+Br3YpFQ
	 SFvPBOt3aWKPLQ+0Xba4CQRlnRmcnvKQGlyON5NgLwuSgQg0UJgie5ydDVagLlVFFhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797772342;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=M4UvR8vUgQpOlOohyj5KsoLArLtauoEOunFLqB2reoU=;
	b=oq4DcSPTA89Vqs82tHxSMjiVPbWfxsmwe/2FaBrtLxRZr0W5E0fLfPqWS8hqJbsIjrOX
	 ZV9jgADzZoH8NhyOget9dmELiNvEzERkqlIFZzEBxZumwyHqTqlB0ipoaIcl6RzyW58VG
	 +4bMaVuYM3tdA/Q5UVjAZOsaIiAXrOuEr4MWbiMgmdUP1Hic8w3MvHQy9e9UVLVepi7VS
	 TI5qMQORhw/eXKdIT2zlpBVOVqMg5mL4954ajI+SC6IACDaeQZNgPHt71jpB+m8LJuF4c
	 5o12dP0j0ruBTuM9OooSR3HO604h9ph1VnWiouYzRWJ1McxDzu+uanqWEKCRjEM15rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxaiF+to;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5664F606A31A;
	Sun, 20 Dec 2026 13:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxaiF+to
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C45AD1F000D9;
	Sun, 20 Dec 2026 13:12:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797772342;
	bh=M4UvR8vUgQpOlOohyj5KsoLArLtauoEOunFLqB2reoU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MxaiF+to28QPNSYBTs6hMi6j1G8uV945rAIjXW+N2I9N6TbIqff1W9mLK53x5s0AL
	 vqavzh9hPVMePcprn4Cb+fH/Q+NOppRQ3UExvAdpPeQXV8ZWIIRgPBhGXCD1SiHRBu
	 tNGSLomKp8AfWCRZhgX/fONgpNWPK4NDeNW6Egx/yKU+VN7q9NULEo7D/zIhtkl4vU
	 ASeY9z1/TntFab50JWW0x8E+ROubV6rzqKsjNZzZciAxGxdVvdHOMiMkt1D/odllwb
	 REeGfQpdVXfy0efg5pGRy9eYwqU/zfbPDSruqlumZCMlKBMb5Ngk8Hv5EkyuSMimvw
	 L7nq9BaLQNyew==
Received: by pali.im (Postfix)
	id 0664E4C3; Sun, 20 Dec 2026 14:12:18 +0100 (CET)
Date: Sun, 20 Dec 2026 14:12:18 +0100
From: Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>
To: David Heidelberg <david@ixit.cz>
Cc: Sebastian Reichel <sre@kernel.org>,
	Rinat Muhamedgaliev <rinat.muhamedgaliev@gmail.com>,
	linux-pm@vger.kernel.org, phone-devel@vger.kernel.org,
	Marco Mattiolo <marco.mattiolo@hotmail.it>
Subject: Re: [PATCH] power: supply: bq27xxx: Warn on unrecognized replacement
 batteries
Message-ID: <20261220131218.yb6tdhpp2btv6bv3@pali>
References: <20261220-op6-bq27541-repl-v1-1-cc5c59e305ce@ixit.cz>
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
In-Reply-To: <20261220-op6-bq27541-repl-v1-1-cc5c59e305ce@ixit.cz>
User-Agent: NeoMutt/20180716

On Sunday 20 December 2026 13:44:33 David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Rejecting batteries with an unrecognized device type can prevent
> replacement batteries that previously worked from being used.
> 
> While the detected fuel gauge is non-genuine, there is no need to
> hard-fail. Keep supporting these batteries, but emit a warning to
> notify the user that an unrecognized replacement part is being used.
> 
> Captured dmesg output:
>   bq27xxx-battery 10-0055: unrecognized DeviceType 0x7411
> 
> Reported-by: Marco Mattiolo <marco.mattiolo@hotmail.it>
> Link: https://gitlab.com/sdm845-mainline/linux/-/work_items/72
> Fixes: 15687e5a48e7 ("power: supply: bq27xxx: detect bq27541 behind bq27411 compatible")
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
> kernel:
>   bq27xxx-battery 10-0055: Non-genuine fuel gauge detected!
>   bq27xxx-battery 10-0055: detected DeviceType 0x7411 instead of expected 0x0421
>   bq27xxx-battery 10-0055: data memory update not supported for chip
> 
> upower:
> Device: /org/freedesktop/UPower/devices/battery_bq27411_0
>   native-path:          bq27411-0
>   vendor:               Texas Instruments
>   power supply:         yes
>   updated:              dom 20 dic 2026, 11:37:45 (10 seconds ago)
>   has history:          yes
>   has statistics:       yes
>   battery
>     present:             yes
>     rechargeable:        yes
>     state:               discharging
>     warning-level:       none
>     energy:              8,448 Wh
>     energy-empty:        0 Wh
>     energy-full:         12,2056 Wh
>     energy-full-design:  16,72 Wh
>     voltage-min-design:  3,2 V
>     voltage-max-design:  4,4 V
>     capacity-level:      Normal
>     energy-rate:         0,7436 W
>     voltage:             3,885 V
>     charge-cycles:       302
>     time to empty:       11,4 hours
>     percentage:          63%
>     temperature:         19,2 degrees C
>     capacity:            73%
>     technology:          lithium-ion
>     icon-name:          'battery-full-symbolic'
>   History (charge):
>     1797763005  63,000  discharging
>     1797762968  64,000  discharging
>   History (rate):
>     1797763065  0,744   discharging
>     1797763035  0,757   discharging
>     1797763005  1,606   discharging
>     1797762968  3,221   discharging
>     1797762968  0,000   unknown
>   History (voltage):
>     1797763065  3,885   discharging
>     1797763035  3,878   discharging
>     1797763005  3,827   discharging
>     1797762968  3,704   discharging
>     1797762968  0,000   unknown
> ---
>  drivers/power/supply/bq27xxx_battery.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/power/supply/bq27xxx_battery.c b/drivers/power/supply/bq27xxx_battery.c
> index 5cc00501492d9..5d5018396879e 100644
> --- a/drivers/power/supply/bq27xxx_battery.c
> +++ b/drivers/power/supply/bq27xxx_battery.c
> @@ -88,16 +88,17 @@
>  #define BQ27XXX_SEALED			0x20
>  #define BQ27XXX_SET_CFGUPDATE		0x13
>  #define BQ27XXX_SOFT_RESET		0x42
>  #define BQ27XXX_RESET			0x41
>  #define BQ27XXX_DEVICE_TYPE		0x0001
>  
>  #define BQ27411_DEVICE_TYPE		0x0421
>  #define BQ27541_DEVICE_TYPE		0x0541
> +#define BQ27541_COMPAT_DEVICE_TYPE	0x7411

This part of code starts to be unreadable. So...

- We should keep commands sorted by value.

- Above 3 constants are enums returned by BQ27XXX_DEVICE_TYPE command.
  Enums (either real C enum, or list of defines) should have common
  prefix, not suffix.

I think that I wrote these comments before, but AI was not able to address it.

About name "BQ27541_COMPAT_DEVICE_TYPE", this looks to be too generic.
What kind of compat? It has its own unique identification number 0x7411,
so I guess that this battery has some name and manufactor (even it is
not TI or some TI-supplied one). It would make sense to put the real /
correct name and not hiding it.

>  
>  #define BQ27XXX_RS			(20) /* Resistor sense mOhm */
>  #define BQ27XXX_POWER_CONSTANT		(29200) /* 29.2 µV^2 * 1000 */
>  #define BQ27XXX_CURRENT_CONSTANT	(3570) /* 3.57 µV * 1000 */
>  
>  #define INVALID_REG_ADDR	0xff
>  
>  /*
> @@ -1200,16 +1201,21 @@ static int bq27xxx_battery_check_device_type(struct bq27xxx_device_info *di)
>  
>  	switch (ret) {
>  	case BQ27411_DEVICE_TYPE:
>  		detected_chip = BQ27411;
>  		break;
>  	case BQ27541_DEVICE_TYPE:
>  		detected_chip = BQ27541;
>  		break;
> +	case BQ27541_COMPAT_DEVICE_TYPE:
> +		detected_chip = BQ27541;
> +		dev_warn(di->dev,
> +			 "Non-genuine fuel gauge detected!\n");
> +		break;

And this is the problem which I though that will happen...

We are dealing here with two issues and fixing one will break second one.

There is a need to support bq kernel driver to load also with wrong type
in device tree. And another need from bq kernel driver is to load driver
when the type specified in DT has same/compatible register layout but
battery identifies differently.

So for one feature we want to ignore DT specified type and use battery
itself for identification and for second feature to ignore battery
identification and use exclusively the DT type.

Well, both of these features at the same time would be possible only if
the driver would contain list of all identifications numbers and mapping
table to driver BQ27XXX constants. Maybe completing this list would be a
good job for AI to parse all TI PDF documents and extract identifiers?

And why it is needed to put warning about "Non-genuine fuel gauge detected"?
If the driver recognize and supports it, then it is not a warning anymore.

>  	default:
>  		dev_err(di->dev, "unrecognized DeviceType 0x%04x\n", ret);
>  		return -ENODEV;
>  	}
>  
>  	if (detected_chip == di->chip)
>  		return 0;
>  
> 
> ---
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> change-id: 20261219-op6-bq27541-repl-1fe94b1f31df
> 
> Best regards,
> --  
> David Heidelberg <david@ixit.cz>
> 
> 
