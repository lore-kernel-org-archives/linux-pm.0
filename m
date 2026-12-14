Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218887;
	b=dHXUc5gwpcPC9Vzdq+NvAmYGRlGZo1Yby3mM8jsvY39DCNEmOMlI5QkTNydpW7wEFcX5
	 qgp1fegelhpFrrnV+U13V7DU4P4JvMmDyU7v1am5xJiIoH075XQoMhHBx6dG6zb4KngPD
	 OjWqFozyGzPrTj0mrhMgdw2NoaH7qVA75l0EX6e+PrK3zqxl2mokeKKuXKviZrulL9Ek1
	 Bef0ZLS6ZWaFDVjA+aI/+62rqOhsbYfL0c+Ly/ySaZUjhwRLI0945qK5QRV5DOg4T5Kcb
	 7JzA4xvh1N7iDcy6tju1POkss70Rym48Kc+0Lz+Hq36uCY5PfAPA+pA6q4gT+B2zV1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=uCbxhtEFsJMI6BrmSDXH74hg69CtLSdRZrl0OZ/VriI=;
	b=L2RMVeAZdxWrgrnBeVNMRfN7w3HmW7Oe1Ld2I1l3EHOczEfCdWpu8VFK+NVH1GxoYPA+
	 ftFiUFX8BhXG+K7IWOFAJrbXaHyGb/41ZzUppOOeaNAZvwO0AJ+/OemsbZGU29GsY+Gwk
	 0zPKHKf8LJ26WnFokQRlCOX79OKE/vcGnGUhcTdQFCK4ffopxNIuwC/6L/qoINK1HYkiX
	 aPrc8WCNoJigX9KGEmh2yvEXp9oKPqvirMDAwBFpzwH/7GrOZMXWn+ih9PJxwAKmJ/4iP
	 k7xRH6bJeMFiSJNWkwNFpMeQui4uYQTxrdcX9r//rtbnu60QpncxOXbkSLDsYdDz7Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WTlP/Md9";
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F79E606A327
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 03:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F79E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WTlP/Md9
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921d1820958so31300726d6.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 19:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797218886; x=1797823686; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uCbxhtEFsJMI6BrmSDXH74hg69CtLSdRZrl0OZ/VriI=;
        b=WTlP/Md9pfzbfMklhk0jvoM4qWheMof+JP81RCFQ7RcpwpEcvqXtkgi7lb92CxUNa6
         4nLFOpd5vDvcAgVwiqoTodjTaNkENJvRh3PC58mG9mY61PtdTMeBUA3DFKP6WPYScBKj
         okU8DC0HxGijn6AlgU5mWfpH5l2ve+WgOljjCyKDaKx+N/RJHv+23Kgk2RSYpV9THckk
         eICOPar6AD6AisFPZVuwgoFAkbqRlkKDufknqgXbYgfNS8qvDZns82XdyVWbgTZ0cc3J
         KG8Gvm7fp486DBELHdYVGtda/LQnG6vfxM/R/55XNTh2XtKezAI48sPM4EcAMjZyvAjt
         hSeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218886; x=1797823686;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uCbxhtEFsJMI6BrmSDXH74hg69CtLSdRZrl0OZ/VriI=;
        b=C4h7tM5LmMxBm+dd0Tx2h/2lk5VBW1SBXTnnnPFQdtbWOyOX32TzXN2AopsO6eGxQg
         cAwmaOe/RyeoZQeJzv95pPd9YPWXFlujuNjCw88wrGPEAsagJBd0goqLLQGcb3smfhXW
         I7uCpsI9xtPdEIFcBrlEPQhAD+cwnds3nXwxmI9NfjNZOoIc9juFljeFrz7c9EInz7pT
         b1OyA8kBAmYpTp2Xkt01KVM5tCjAOjaVAGUbrXoDQaVNGwZdKCcI/0QmW6Pk9ST7b9VG
         9RZpfxhFTI5fYMYpz8FitEiry0J+GGrcgssHiVI/aPu8h/DuAwioLj/0aPEuzOLZcVp2
         sP4w==
X-Gm-Message-State: AB4q+uGdfaCCitJ0qmBCxDbY9V/qre6lNcFHX3WiJJ76dWyxfOUAIMvC
	PAsaF7W5qD2dGbF0G/AkNr4vJPnBJowkQIvbKPdiUMippwCLOx/5DAog
X-Gm-Gg: AZFdTZdEP6rqMnXWBWQtUD0I4+Fy6xzkUmMPZiW20D53jc8mqbYX9VC8+UfnwlG3cBB
	Lv/SJYVdvODaGRVsB5uHshZxjyv8F5FolbkQO6G38Rncc8cVReNMOKCbY3NhbfQd1jNnpecHtah
	2jyyd4JK79jLAehlAFK3972CYyXc/VrQ2NGOKA5UcbuGPyh4omcn4t2+cMo6qJL6zFp16KWyqiw
	+s7/j6VNE1xBhZTlhA7aqn1+E+KiuJgLfB3eQowqe250PAYXH4setsMS0oJ6XSdhRtYXkUBnyTV
	+3u4vAAwDZjU9tvwou3NzKZmpF7GSmCWPkSCdQs3vB8myXTXnogDH1FgUXOMAg2AhQhuMVQWiy7
	ACWQR5x6lEf/lzaccv4YMIKys+Uu+M5jCc6hClWLYgiEQ47iawxFpmybhOFBmgqWboxKWN9QDRs
	bIoP9BAHXJGeQB+1krEt7aJ2ESszQyKzJXW7wILfc1yqwCZDCS4+KlXnvRrgqFNX9TANr2HTV7N
	Jucx6VTQ+vgYuhkusSbJ0ewVjXpKUTTBnHm9t9ASAuO806dEgT2pS3ydnQ3i1GatoXpL1HLBFhm
	+q2NitpOz3X7oIf5uwYcHcEOIG3y+IEPZwEl+8I299oWAFqO7Ohbs2bBb7jmDPs+5jI9N6lWGvh
	KEHrxHEtTR6k/ZV3KEbwetr16vGWf9wOGviS9pF2LdiGApn6Ux3CzMA==
X-Received: by 2002:a05:6214:3003:b0:921:4321:f5d6 with SMTP id 6a1803df08f44-923f3e5931emr110257006d6.34.1797218885790;
        Sun, 13 Dec 2026 19:28:05 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9240795af58sm26776976d6.2.2026.12.13.19.28.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 19:28:05 -0800 (PST)
Message-ID: <bf94b11c-e901-41b0-9026-a7f6fd1a30bd@gmail.com>
Date: Sun, 13 Dec 2026 22:28:04 -0500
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
Subject: Re: [PATCH v2] power: supply: surface_battery: report the UEFI
 battery limit
To: Emfox Zhou <emfox@debian.org>, Sebastian Reichel <sre@kernel.org>,
 Maximilian Luz <luzmaximilian@gmail.com>
Cc: linux-pm@vger.kernel.org, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214023745.1772069-1-emfox@debian.org>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261214023745.1772069-1-emfox@debian.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/13/26 9:37 PM, Emfox Zhou wrote:
> The Surface UEFI battery limit is a firmware setting: when it is enabled
> the EC stops charging at 50%, when it is disabled it charges to 100%.  The
> setting can only be changed in UEFI setup; the OS cannot change it.
> 
> Read the enable flag once at probe and report the state as a read-only
> charge type: Long Life when enabled and Standard when disabled.  Do not
> advertise charge_types, which UPower would interpret as a writable charge
> threshold.  If the UEFI variable is absent or cannot be read, return
> -ENODATA from the property so the battery uevent is not failed.
> 
> Tested on a Surface Pro 8 (disabled: Standard; the EC discharges to 50%)
> and a Surface Pro 11 (Snapdragon, X1P-64) test reports both states as
> Standard/Long Life.
> 
> Signed-off-by: Emfox Zhou <emfox@debian.org>
> ---
> 
> Changes in v2:
> - Read the UEFI variable once at probe instead of on each property access.
> - Return only 0, -ENODATA, or -ENODEV, so a missing variable cannot fail the battery uevent.
> - Drop charge_types/CHARGE_TYPES so UPower does not treat it as a writable threshold.
> - Drop the unrelated BAT_PROT event change.
> Link: https://lore.kernel.org/all/20261212093809.505987-1-emfox@debian.org/
> 
>  drivers/power/supply/Kconfig           |  1 +
>  drivers/power/supply/surface_battery.c | 56 ++++++++++++++++++++++++++
>  2 files changed, 57 insertions(+)
> 
> diff --git a/drivers/power/supply/Kconfig b/drivers/power/supply/Kconfig
> index ee7dc5f26..49b34e118 100644
> --- a/drivers/power/supply/Kconfig
> +++ b/drivers/power/supply/Kconfig
> @@ -1117,6 +1117,7 @@ config BATTERY_ACER_A500
>  config BATTERY_SURFACE
>  	tristate "Battery driver for 7th-generation Microsoft Surface devices"
>  	depends on SURFACE_AGGREGATOR_REGISTRY
> +	depends on EFI
>  	help
>  	  Driver for battery devices connected via/managed by the Surface System
>  	  Aggregator Module (SSAM).
> diff --git a/drivers/power/supply/surface_battery.c b/drivers/power/supply/surface_battery.c
> index dac19932c..b64590dc1 100644
> --- a/drivers/power/supply/surface_battery.c
> +++ b/drivers/power/supply/surface_battery.c
> @@ -7,6 +7,7 @@
>   */
>  
>  #include <linux/unaligned.h>
> +#include <linux/efi.h>
>  #include <linux/jiffies.h>
>  #include <linux/kernel.h>
>  #include <linux/module.h>
> @@ -108,6 +109,41 @@ SSAM_DEFINE_SYNC_REQUEST_CL_W(ssam_bat_set_btp, __le32, {
>  	.command_id      = 0x04,
>  });
>  
> +/*
> + * The Surface UEFI battery limit is a UEFI variable, not an SSAM request: the
> + * EC only implements the policy and exposes the resulting state through the
> + * protection event.  The variable holds a single enable flag; the limit itself
> + * is fixed at 50% by the firmware.
> + */
> +#define SPWR_BATTERY_LIMIT_GUID \
> +	EFI_GUID(0x41d9f172, 0xa9e9, 0x4f9f, 0x81, 0xa9, 0x13, 0x3e, 0x2d, \
> +		 0x59, 0x02, 0xd4)
> +#define SPWR_BATTERY_LIMIT_NAME	u"BatteryLimitEnable"
> +
> +static int spwr_battery_get_uefi_limit(bool *enabled)
> +{
> +	efi_guid_t guid = SPWR_BATTERY_LIMIT_GUID;
> +	efi_char16_t name[] = SPWR_BATTERY_LIMIT_NAME;
> +	unsigned long size = 16;
> +	u32 attr;
> +	u8 data[16];
> +	efi_status_t status;
> +	int ret;
> +
> +	ret = efivar_lock();
> +	if (ret)
> +		return -ENODATA;
> +
> +	status = efivar_get_variable(name, &guid, &attr, &size, data);
> +	efivar_unlock();
> +
> +	if (status != EFI_SUCCESS || size < sizeof(u64))
> +		return -ENODATA;
> +
> +	*enabled = get_unaligned_le64(data) != 0;
> +	return 0;
> +}
> +
>  
>  /* -- Device structures. ---------------------------------------------------- */
>  
> @@ -134,6 +170,9 @@ struct spwr_battery_device {
>  	struct spwr_bix bix;
>  	struct spwr_bst bst;
>  	u32 alarm;
> +
> +	bool limit_supported;
> +	bool limit_enabled;
>  };
>  
>  
> @@ -438,6 +477,7 @@ static const enum power_supply_property spwr_battery_props_chg[] = {
>  	POWER_SUPPLY_PROP_CHARGE_NOW,
>  	POWER_SUPPLY_PROP_CAPACITY,
>  	POWER_SUPPLY_PROP_CAPACITY_LEVEL,
> +	POWER_SUPPLY_PROP_CHARGE_TYPE,
>  	POWER_SUPPLY_PROP_MODEL_NAME,
>  	POWER_SUPPLY_PROP_MANUFACTURER,
>  	POWER_SUPPLY_PROP_SERIAL_NUMBER,
> @@ -456,6 +496,7 @@ static const enum power_supply_property spwr_battery_props_eng[] = {
>  	POWER_SUPPLY_PROP_ENERGY_NOW,
>  	POWER_SUPPLY_PROP_CAPACITY,
>  	POWER_SUPPLY_PROP_CAPACITY_LEVEL,
> +	POWER_SUPPLY_PROP_CHARGE_TYPE,
>  	POWER_SUPPLY_PROP_MODEL_NAME,
>  	POWER_SUPPLY_PROP_MANUFACTURER,
>  	POWER_SUPPLY_PROP_SERIAL_NUMBER,
> @@ -580,6 +621,15 @@ static int spwr_battery_get_property(struct power_supply *psy, enum power_supply
>  			status = -ENODATA;
>  		break;
>  
> +	case POWER_SUPPLY_PROP_CHARGE_TYPE:
> +		if (!bat->limit_supported) {
> +			status = -ENODATA;
> +			break;
> +		}
> +		val->intval = bat->limit_enabled ? POWER_SUPPLY_CHARGE_TYPE_LONGLIFE
> +						 : POWER_SUPPLY_CHARGE_TYPE_STANDARD;
> +		break;
> +
>  	case POWER_SUPPLY_PROP_VOLTAGE_MIN_DESIGN:
>  		value = get_unaligned_le32(&bat->bix.design_voltage);
>  		if (value != SPWR_BATTERY_VALUE_UNKNOWN)
> @@ -776,6 +826,10 @@ static int spwr_battery_register(struct spwr_battery_device *bat)
>  
>  	mutex_unlock(&bat->lock);
>  
> +	bat->limit_supported = !spwr_battery_get_uefi_limit(&bat->limit_enabled);
> +	if (!bat->limit_supported)
> +		dev_dbg(&bat->sdev->dev, "UEFI battery limit not available\n");
> +
>  	bat->psy_desc.external_power_changed = spwr_external_power_changed;
>  
>  	switch (get_unaligned_le32(&bat->bix.power_unit)) {
> @@ -875,6 +929,8 @@ static struct ssam_device_driver surface_battery_driver = {
>  };
>  module_ssam_device_driver(surface_battery_driver);
>  
> +MODULE_IMPORT_NS("EFIVAR");
> +
>  MODULE_AUTHOR("Maximilian Luz <luzmaximilian@gmail.com>");
>  MODULE_DESCRIPTION("Battery driver for Surface System Aggregator Module");
>  MODULE_LICENSE("GPL");
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

Tested-by: Haipeng Lin <jimmie.lin@gmail.com> # Surface Pro 11 (Snapdragon)
