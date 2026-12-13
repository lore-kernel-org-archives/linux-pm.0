Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797191148;
	b=uGfOh3DrZp82MZD0SdxEDjyj6IVaVBftXYuoswUL2lvdWd3rY1JvrRK2QHMuPmCvjiEa
	 IDVic6jG6CS5VhIsza1sNpuV7ezR4w/GpsLsjd8OnqlnlXOGAdx+H934s+fFQESXCIoCl
	 PovDPqpHOt1vvnI/nYpT9IsNR/GBDEvKbUZFFmJxyb/yAr0Fx/tOt5yjpof9otzTQX1Pi
	 2dYRBZgRPA9oX6D0gidY212QjFjKE6G1ct5Kkp3Nw3/jwAuetnL4msGI8R/xnna91LRaT
	 L2oFlWqjjMZiEYB+kbG8wm5rIjSlDZA/RT4mWfsl0I4g0e3QudxyWpeKH1PL8Vayszg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797191148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=PQlA5Bo2Cx4zwKMOPpBrHB+3ASCaJXcAM5bUkjQzQAI=;
	b=dGSJsSMFD55S2pSaZJR1JOlwIaW8ehkYB9+actj/JQll3QvrHqwz/qhCakt2kLGnOdIK
	 MicYIaKrrflHJPCoc01Fn/mJfAat29uSBvuiZ8hWKGkdfPWrbOqNPBcqLaTgG93gTglT5
	 QP41hX+F2bjlwZDqKfJ5eWsjiftSgvPnZY248Es0VbnmmApJ0CadH3F5j6tqcMT2P8vsC
	 4+TWvSZYzR5fXkvJKVp7A9yUuXpCp804F+XPqJ4b/xEEnw/mYkqDfPsurxczaEdVNKwC9
	 KxNi4hRMh0cz9ybj8TxnwDWXerEOareNhG3LigE+3h155YM+9FEjiDt7UNQviwg5Dxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="E9/jHHON";
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B54C606A327
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 19:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B54C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E9/jHHON
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-923f5ac8741so16251386d6.0
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797191147; x=1797795947; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PQlA5Bo2Cx4zwKMOPpBrHB+3ASCaJXcAM5bUkjQzQAI=;
        b=E9/jHHONo49dXxlUztvhbwmRyvMZIJtWGC1HA5eBdLrc1f+RhAdduy5huz7+TTfV+m
         Q5hb5YuFiEiJsEfNIn3Knbu2pvs6kFkGHaLCTxeDO5RSXdxbjdytv7zKA4Zq2CFpgS/F
         j216CqqXiQSxfBM7U3UhM0r9zkHcaFzvaedXsdOyZ8dRqb6j6vZBP8wiiesnDRcQy+y7
         VftMQTbTaVIl/MP3pvQChANM43BYP5MmtKAZTy/o86Q3qvnXcmi6EtaLxmQODSF0Grid
         8TM4w4Imu6gfnWDq8K0MYuGhff0BNaZkBPgXGJwhUWm42X2MwP9A2VqbHetY0PB4V/82
         y27g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797191147; x=1797795947;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PQlA5Bo2Cx4zwKMOPpBrHB+3ASCaJXcAM5bUkjQzQAI=;
        b=iBsf3XYGxp8yPg271gcnnscAr8EvC0+7lebshjiUjns1GUIQq+TUp1suU84/JZ4wMN
         ksSayxGHdKVB4rm/eP4dbOui9cxoX/gaQOdLuEWYQUrgAInuqqCJNQCMs55aEPwRd2Rt
         sLKfd3T9virlcFVnA22TNTxpLWx3GZtZKISi+5SEDsgHYY+kV0dWw93y1XES530k4lwa
         0YaPIZUSfe9vf/wI6waN0Lea83aYxzvoM4AofdVDuZ51ii7prBRc+WcWo6bHM4xIAJT+
         RcxZzBu7LVCsoO72+nEb/M4KNHgqhe47/x9w3OnFWYBE2GhMOBQoGdIlHbCFXakqUapO
         If6A==
X-Gm-Message-State: AB4q+uE4pBwRB1+AMX/NUVqL5+m6CVrC5KEPGQajmGCLEbq7NW4X0edt
	uwNM6nlV5ZTz74tzz22M8A3aEVsE3YcU7/QIR2JUaJnqcXLjGyKFoh4o
X-Gm-Gg: AZFdTZeWUiwyI4XRXsV9XIbPG9XfAMckyU3jLptmhTAn8FFk4zrdbmZ5z5uvy3gP9pW
	e+h2FbXVWjDSuBV7fgslfZAV/9mTluxKycZz9hSb3dCG7mw9+uV/X1fsDDLm9phy6TE6H9TlDkx
	R9r3Zda9TWOo/z2dxylCwQE6VZfQT9y8FBj2ZXMxtVAlpamGFozp6mUKKzt8S0AH8lELKGg4ybG
	FmePWhjONrujBrhwFH1BfaK+A/bF+mVNww2tAXjWqll670hIV/XhxP0WJU9p44Mkd15Yp8XsuLO
	48dbHREYoN1H0gemXy00J+mIq6tlqanvyAAz6Ek15K1stfHOVryZwjvxUTOH+Yqb5WX0TIbrQok
	X+Xj/H2fTEPlf+gF9yzg4HONzS+p9SML33uHu/5e5Jz3XROdxdKwysx/uSnoRTGpJPT9SiQmYT3
	fMLpH+t0S01d9HH5iQpFOgtkPFmzdNMb2n0gmHIIg1CEIYF6cfDoKnszm+BqL6HW5tSDMsvCKiQ
	CIRv+frU2nHFpO7p2+L7oeXHlVoF1RgtcFqpgSirxwsMS/MV1fPAOgbDNyclCiarAsvxTjtsWrR
	CkTCQ/oV5GxMGB0CTusbxqMRP7ZKTw0RDZSjZ0iHIamqFcv2y2o3OaMnWU+lkOAb753VYcKaudR
	Ic4Hztz8I8va72Qea6NDNdaNxJ3UOWIVGCVnkqPZWBlrRtFMmRMgMq2T3/d/bG7d/Y/jcjfCmhA
	jOfTwLoj+BSY6/O+KdyyA=
X-Received: by 2002:a05:6214:5f07:b0:917:bfa7:2598 with SMTP id 6a1803df08f44-923f5e0516amr103079726d6.18.1797191146972;
        Sun, 13 Dec 2026 11:45:46 -0800 (PST)
Received: from [10.110.1.132] (pool-108-26-173-186.bstnma.fios.verizon.net. [108.26.173.186])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c6a392sm19141246d6.37.2026.12.13.11.45.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 11:45:45 -0800 (PST)
Message-ID: <642130c9-d5b1-4840-8b14-f3b8842580a3@gmail.com>
Date: Sun, 13 Dec 2026 14:45:44 -0500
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
Subject: Re: [PATCH] power: supply: surface_battery: report the UEFI battery
 limit
To: Emfox Zhou <emfox@debian.org>, Maximilian Luz <luzmaximilian@gmail.com>,
 Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261212093809.505987-1-emfox@debian.org>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20261212093809.505987-1-emfox@debian.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Emfox,

On 12/12/26 4:38 AM, Emfox Zhou wrote:
> The Surface UEFI battery limit is a firmware setting: when it is enabled
> the EC stops charging at 50%, when it is disabled it charges to 100%.  The
> setting can only be changed in UEFI setup; the OS cannot change it.

I gave this a test on the Surface Pro 11 (Snapdragon, X1P-64) as I was
curious if it would work on the ARM Surfaces as well. Seems like it 
does, the same variable is present with the same GUID and layout as
your SP8.

On the SP11 Snapdragon the read goes through qcom_qseecom_uefisecapp
and not UEFI runtime services. The patch works without issue on my
device:

  limit disabled: charge_type = Standard,  charge_types = [Standard] Long_Life
  limit enabled:  charge_type = Long Life, charge_types = Standard [Long_Life]

[...]

> Tested on a Surface Pro 8: with the UEFI battery limit disabled the
> properties report Standard, and with it enabled they report Long Life while
> the EC discharges to the 50% limit.

When plugged-in with the limit enabled in UEFI the battery reports 
Discharging as you described.

A few comments below.

[...]

> +	if (status == EFI_NOT_FOUND)
> +		return -ENODATA;
> +	if (status != EFI_SUCCESS || size < sizeof(u64))
> +		return -EIO;

Looking at power_supply_sysfs.c::add_prop_uevent() it only tolerates
-ENODEV, -ENODATA, -EINVAL. Returning -EIO (or -EBUSY) here would? fail
the whole battery uevent, would this stop userspace from seeing changes
in capacity/status and not just the two new properties?

[...]

>  
> +	if (psp == POWER_SUPPLY_PROP_CHARGE_TYPE ||
> +	    psp == POWER_SUPPLY_PROP_CHARGE_TYPES) {
> +		bool enabled;
> +
> +		status = spwr_battery_get_uefi_limit(&enabled);

Would it be simpler to read once at probe since the setting has to be
changed by rebooting into UEFI?

The driver could then only advertise the two properties only when it
actually exists (not sure if there's models that don't have it...)

[...]


> +	bat->psy_desc.charge_types = BIT(POWER_SUPPLY_CHARGE_TYPE_STANDARD) |
> +				     BIT(POWER_SUPPLY_CHARGE_TYPE_LONGLIFE);
[...]

Not sure if userspace UPower might treat this as charge-threshold-supported
https://gitlab.freedesktop.org/upower/upower/-/blob/v1.91.5/src/linux/up-device-supply-battery.c#L468

if there is another way to implement this without charge_types so it doesn't
trip up userspace.

Thanks,
Haipeng
