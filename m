Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128186;
	b=PLxjUERliGUV/WjM3sFa72l3eh3EzUkT8EY/an0j8NwKELZHBLMGyaBLCu5P0SPKrArF
	 FgjtbkaS/eQiWbnTZn5bKXMKZ4wnYNOz9Y8Ju0hG/Ad2ywaMZZU0R0m1QAlIFAy0eYuNK
	 shM/re2nn6UgGkFxCeE7tkA/DsVm+fUXZH/Mg6vWvNoEms+An5wtExeUUyq3TUAt3pfoW
	 3782SiZaHfaeUPxUwWhkUzlRD2fb+e7NZPeMg0p5933Ia6cwbr9xgkyPloiYptEJfp0Wv
	 HL2Vv83ARkN+I5dWvkUnzH+w3NE81zWz0j3qa+8hLNwmJu87BTlnL5Dr944TF8rlUJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128186;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=mmxFq+JqRHoVh3l3r8ZYwFUotRyIMlL79EBp5dW2oDI=;
	b=QWAo+OMkA+oYGb9jNaorA2ItChaQSQY+yZO97lAPvT49WJTX5Ye1v3SL4ewv6lBZ4jNh
	 EmUUmFkn02fBRf2ojgShiOBYXPmIuNHcE/msiWOSpFJqxJXu3kCuKUwS/ldg6+g4qY9JU
	 K8i55Zpd1fTmhcy/mHt04ldXuJOyf4NDEs7HvccTmTAcllXsUHavur6FMRSKobMoc00/E
	 g+u8aVhffLRx3B5P4sQACSBJ6Tgf6pH1RiNjuwOaHTIFBDZM8CRIkxAO3T5h6ue4Hf1zc
	 hbylLwKGeNvVPsp34xVMTblbCdHGJ4yLimOo/x279I3x7qxm13MGw9KWOHyxFgCRDJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="hFZM/FXW";
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEDB606A31A;
	Tue,  1 Dec 2026 12:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFEDB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hFZM/FXW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796128186; x=1827664186;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=mmxFq+JqRHoVh3l3r8ZYwFUotRyIMlL79EBp5dW2oDI=;
  b=hFZM/FXWGiXNy+kC5kpv3g4yssYX48qLXzQoz0RH+9qM2CLWW8NCOUl9
   McwbPBT9PQZ7RcO2rbl7MLpXFFUC9jprlUruEvpNdqltXwqp69qyDEj8c
   wqI9VwKBV69N1lNe7shm7QEWRvYsHh8VDEolNSV322fQLBQg/X/YNVUvA
   1InsZDDOVowWMYmjUJa6G0RJGUQP8YHP+Ctb68ptTPnju/AnoyeGOU3qI
   9TWsPOJC34UT6kyrGFddTUQ30wLqBo64s5aNIS45zRJA1SKgrzmbAsjmt
   mvIX7p7YgkQ6c2Vp0qdUVUH86P5Byz2SgB2sXceUuRTa3W7IXmatQF8kJ
   w==;
X-CSE-ConnectionGUID: jT7tnAIxT+a5geFBHUdykQ==
X-CSE-MsgGUID: 2Sw/IbKCTUaXJoltthUD0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4908292"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4908292"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 04:29:45 -0800
X-CSE-ConnectionGUID: HW+PMT0NSByYvcY0onnI7w==
X-CSE-MsgGUID: P89kTzt2QJCdI4sOdgMWoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13626087"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 04:29:41 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Tue, 1 Dec 2026 14:29:38 +0200 (EET)
To: Armin Wolf <W_Armin@gmx.de>
cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>, bifangknt@qq.com, 
    nicokessler@icloud.com, sre@kernel.org, linux-pm@vger.kernel.org, 
    wse@tuxedocomputers.com
Subject: Re: [PATCH v2 1/9] power: supply: core: Add
 power_supply_has_property_direct()
In-Reply-To: <20261110165318.631010-2-W_Armin@gmx.de>
Message-ID: <1bea8907-a958-0f4c-3340-f7b0bde58435@linux.intel.com>
References: <20261110165318.631010-1-W_Armin@gmx.de> <20261110165318.631010-2-W_Armin@gmx.de>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-2021553085-1796128178=:1168"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-2021553085-1796128178=:1168
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Tue, 10 Nov 2026, Armin Wolf wrote:

> Providers of power supply extensions might want to check if a given
> power supply supports a given property in order to select a suitable
> extension to load.
>=20
> Add power_supply_has_property_direct() to enable such use cases.
>=20
> Signed-off-by: Armin Wolf <W_Armin@gmx.de>
> ---
>  drivers/power/supply/power_supply_core.c | 26 ++++++++++++++++++++----
>  include/linux/power_supply.h             |  1 +
>  2 files changed, 23 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/sup=
ply/power_supply_core.c
> index 1cc203f2780b..75b53aec5db4 100644
> --- a/drivers/power/supply/power_supply_core.c
> +++ b/drivers/power/supply/power_supply_core.c
> @@ -1367,17 +1367,35 @@ bool power_supply_ext_has_property(const struct p=
ower_supply_ext *psy_ext,
>  =09return false;
>  }
> =20
> -bool power_supply_has_property(struct power_supply *psy,
> -=09=09=09       enum power_supply_property psp)
> +/**
> + * power_supply_has_property_direct - Check if a power supply property e=
xists without checking
> + *=09=09=09=09      for extensions
> + * @psy: The power supply
> + * @psp: The power supply property to check
> + *
> + * Check if a given power supply support a given power supply property w=
ithout taking into account
> + * any power supply extesions registered on said power supply. This is m=
ostly useful for determining
> + * if a power supply extension should be registered for the power supply=
 or not.

Please fix the minor errors mentioned by sashiko.

It would save me some time if you'd proactively look at sashiko's=20
reports for your own work and fix obvious findings without me having to=20
specifically ask for that. It's much more useful way to spend time when
than pinging me. ;-)

I'd also prefer the comment is limited to 80 chars.

For the entire series once this is fixed:

Reviewed-by: Ilpo J=E4rvinen <ilpo.jarvinen@linux.intel.com>

--=20
 i.

> + */
> +bool power_supply_has_property_direct(struct power_supply *psy, enum pow=
er_supply_property psp)
>  {
> -=09struct power_supply_ext_registration *reg;
> -
>  =09if (psy_desc_has_property(psy->desc, psp))
>  =09=09return true;
> =20
>  =09if (power_supply_battery_info_has_prop(psy->battery_info, psp))
>  =09=09return true;
> =20
> +=09return false;
> +}
> +EXPORT_SYMBOL_GPL(power_supply_has_property_direct);
> +
> +bool power_supply_has_property(struct power_supply *psy, enum power_supp=
ly_property psp)
> +{
> +=09struct power_supply_ext_registration *reg;
> +
> +=09if (power_supply_has_property_direct(psy, psp))
> +=09=09return true;
> +
>  =09power_supply_for_each_extension(reg, psy) {
>  =09=09if (power_supply_ext_has_property(reg->ext, psp))
>  =09=09=09return true;
> diff --git a/include/linux/power_supply.h b/include/linux/power_supply.h
> index cce61137aef4..73bcb127d0fc 100644
> --- a/include/linux/power_supply.h
> +++ b/include/linux/power_supply.h
> @@ -934,6 +934,7 @@ extern int power_supply_is_system_supplied(void);
>  static inline int power_supply_is_system_supplied(void) { return -ENOSYS=
; }
>  #endif
> =20
> +bool power_supply_has_property_direct(struct power_supply *psy, enum pow=
er_supply_property psp);
>  extern int power_supply_get_property(struct power_supply *psy,
>  =09=09=09    enum power_supply_property psp,
>  =09=09=09    union power_supply_propval *val);
>=20

--8323328-2021553085-1796128178=:1168--
