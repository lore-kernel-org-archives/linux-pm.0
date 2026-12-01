Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133614;
	b=4XglOQeT8AovI7axgD7eW/ik5Cm09Ndo0Kr6I6PeQwb2qiNSgmYcx69pRvG5YYBLlqzW
	 j95Fbntq5/wT8WKQ6JLLF9k+IlxCzbtoBj957gKWbJWrkBrHUfDkkz+8aka/TCTRqdKtC
	 FuLFPVtTZxze0ckhDjaNUKNNIffKg9MBhoWKQ2JW5wQGVcEOTiC7/as0KMUWK/DyscjLh
	 7Mz31YZltz6eroLc2z/FOlGRpKR81SWsvMhwqs5S8qcRmX2Mc9BsxTRld09UfQIOY9IQe
	 OgpnIGZ2T5M154Y80Z00teEvPwwKMgID3vqTqAZJBON9b4/LhRvRApqu/jh3+GxuPgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133614;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=/wPfF0nglfjKIXNfSbhX+dywoae+tT4Lr2MqIgKadGk=;
	b=J9TV6maN/iBgR7xuPCLBvZaPs6vw1uWtHzZWOGBud4obwiSM2gsKtKdiYUAoleB2zZVG
	 oqhjPIiVaJaR8Y+NLFOz9Jx3djHAxsY4pqiUCJbGkbeJGJnzN+qYSWPyPO0yWBlGUYp5l
	 w/WILf2lKQrZ/aBVYudLJcHt3qxTg/OB9/Nd3n3++35Gs4BTxrDU1az8f2FI67+8tR3b3
	 D6RtZgY19kHwhxc/gtTgAs7fPFx/7F2J4EuFqJcHH9kat79YrOz91xD8LTNkVVmSfhd6Z
	 M0pDzT8B1sYBtSq5xugLx4fzE4bu6YhLGifjhpDEdSQ2dEvWfclhw+dihxj+uLx3bgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=ZKbz66tW;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FE4606A32D
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 14:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67FE4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=ZKbz66tW
DKIM2-Signature:  i=1; m=1; t=1796133611;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:PCEmN6RJ6Cqid8ozR3P7ZGzBFDYZ
   hLZLD8Ttf6cN/UMjItoZh+yM+c6a2us504lA6P/wr4KP+FPzjq/mx3LoNLNzI9O082x0cZD0TlR
   9pxpF2LhmC2O5FBKH4RUIR/yca+jdTPAOxyOAveZtnunWuDomdIb+eY9O7TWVLDIwjle4XyCW8g
   KWmhhRgivOK5qVlErJjf0uODw9kEi/OvgKy+GWlXyXDQ2jw7Cq0c2Ds/IXApK1MEmDS69t1xHt/
   99eTLUxs/vhfabjlOBJMVNADfIgKq+PbD14XDj4vOfdmgXC4mM3OC+zu5krc1E3i/F9OmIt5T0e
   UT4/kIkyk3+60A==;
Message-Instance:  m=1;
 h=sha256:
   j3KjYWxFyaQ3KdTxdcTfoaJj2rvAZOXEvx+10QY0zs8=:
   8nQI0BxhCKXjYLGqw7YBqt491MhxwgT2y27sVs1A/qQ=,
  sha512:
   OhRBsewxyaqO7qH7ehjjZ2whl4XgHjnY1QjToIkPfSjmzYGMZaDI5UPwNxCrSJOiFnxMqLylgfpo//buh++HJQ==:
   K+IYBIOSaEQz83dbRTLMJBJHymf+mFL0JbX5Gz2IARjs/3EVjlLJWY0p0GTlPdRC5mAKBp+SwGUoFBiWK8EQ+w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796133599; x=1796738399; i=w_armin@gmx.de;
	bh=/wPfF0nglfjKIXNfSbhX+dywoae+tT4Lr2MqIgKadGk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=ZKbz66tWUw6+WTXLLarTdjP74DveCojzniNoPgiIE6Pc8Tx9ZDIm32ayHvoTqYRs
	 jEPuTmC+953Tr5tnoeBW1Ck8RdhVX4GjA3CHS79hOegg/K+Y61/PAsTGu9zdZaeYf
	 rmKE0jthH1jkLYAZwNAYThTL3LcsMrOqBmS9LQbRjf0K0lVs2A/37NT8QG9jdRmYb
	 QByDZiyPWAKf630MbXffKezwq83eSKsBjzGkcoFxXfFqVi756xHyXWfrWpuOEQHnx
	 V/u+iMfn05CVugKrNkF3snLjxGe4cOtEotVKAjddSWJEZsAaYtdFCl0hJnawu/bJB
	 uIGBAFoq5ysg8Mv3dg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N33Ed-1yUnyq46f7-00waiR; Tue, 01
 Dec 2026 14:59:59 +0100
Message-ID: <b9f85ed2-0075-4951-ab5d-69b17a220d2a@gmx.de>
Date: Tue, 1 Dec 2026 14:59:36 +0100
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
Subject: Re: [PATCH v2 1/9] power: supply: core: Add
 power_supply_has_property_direct()
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>, bifangknt@qq.com,
 nicokessler@icloud.com, sre@kernel.org, linux-pm@vger.kernel.org,
 wse@tuxedocomputers.com
References: <20261110165318.631010-1-W_Armin@gmx.de>
 <20261110165318.631010-2-W_Armin@gmx.de>
 <1bea8907-a958-0f4c-3340-f7b0bde58435@linux.intel.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <1bea8907-a958-0f4c-3340-f7b0bde58435@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:vio4h+nNMy35XadLZlAKLXhZrvoixxFESKoCPoKQDh2RP7mEA82
 AE1cwQ6rFeSyqALF7d3pOUtGLNRI6J7SQwn/B9EaYTHnaB+zwd9wnXfYonEx8TC+wGaVr/w
 /yKMtnpU9a9Wz0/Z/srjPfaBZA4ymzLgNdVineCOvpO/tkWWX5xM5kPd/gfkitapWHPWM/2
 tfnEwTHZKeo7taWcl/YLA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:BX9OclFlC3M=;Szu0AGhq8QG8yFiO9nQPQWTXvSE
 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
 4LnuU61Airdjs9CYmMdRY=

Am 01.12.26 um 13:29 schrieb Ilpo J=C3=A4rvinen:
> On Tue, 10 Nov 2026, Armin Wolf wrote:
>=20
>> Providers of power supply extensions might want to check if a given
>> power supply supports a given property in order to select a suitable
>> extension to load.
>>
>> Add power_supply_has_property_direct() to enable such use cases.
>>
>> Signed-off-by: Armin Wolf <W_Armin@gmx.de>
>> ---
>>   drivers/power/supply/power_supply_core.c | 26 ++++++++++++++++++++---=
-
>>   include/linux/power_supply.h             |  1 +
>>   2 files changed, 23 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/s=
upply/power_supply_core.c
>> index 1cc203f2780b..75b53aec5db4 100644
>> --- a/drivers/power/supply/power_supply_core.c
>> +++ b/drivers/power/supply/power_supply_core.c
>> @@ -1367,17 +1367,35 @@ bool power_supply_ext_has_property(const struct=
 power_supply_ext *psy_ext,
>>   	return false;
>>   }
>>  =20
>> -bool power_supply_has_property(struct power_supply *psy,
>> -			       enum power_supply_property psp)
>> +/**
>> + * power_supply_has_property_direct - Check if a power supply property=
 exists without checking
>> + *				      for extensions
>> + * @psy: The power supply
>> + * @psp: The power supply property to check
>> + *
>> + * Check if a given power supply support a given power supply property=
 without taking into account
>> + * any power supply extesions registered on said power supply. This is=
 mostly useful for determining
>> + * if a power supply extension should be registered for the power supp=
ly or not.
>=20
> Please fix the minor errors mentioned by sashiko.
>=20
> It would save me some time if you'd proactively look at sashiko's
> reports for your own work and fix obvious findings without me having to
> specifically ask for that. It's much more useful way to spend time when
> than pinging me. ;-)
>=20
> I'd also prefer the comment is limited to 80 chars.
>=20
> For the entire series once this is fixed:
>=20
> Reviewed-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
>=20

Sorry for wasting your time, i assumed that complains from Sashiko are=20
delivered via mail. It seems that only some mailing list have this, so
i wrongly thought that everything was fine :/

I will fix any findings and send a v3 series.

Thanks,
Armin Wolf
