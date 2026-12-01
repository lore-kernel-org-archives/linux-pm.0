Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134793;
	b=xryv4ykL5Ef0zJAZsY84MCLs0pz0kwbgBltGaEbFONs7zNAWfjgXms/WrHHQVzZKL6sA
	 u0o69S0+zjmy9j2nxMmr/W+4P5uVwjfDWA287gyt6hJv6CTVNKfXnZnKtL5VCYzGiqKn6
	 XN1M79V3KtTXGT3urxqAb2+Wduxlmkc2swDJVb8IRjAonFRXLQJfOW8oM0Xy0poFcacnD
	 USaTaifjhMcmEd51miaZfqKJAVqseQ1UvO5lp9DxrmGsnV9vIMTUe0g/8aBakkn+5B0sV
	 xlOoFljx7gOLB2uy/kmKPoz0ZlLLe7oEYZQGySARHNjwSfMEJqR24F5iDVdbWEwRLIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134793;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=epeGCG1rL2WD2BUM1+m2e2QI7KwTu1ywD7/bvueFxQA=;
	b=HdvOSmnCN2MquYI9svNQXNQCqJMn7m432DAUnvF5XCEVDwD8mxnAPvL+hTHhmlsTWSss
	 2DYRqWYqx1auPElr0Ets9rAGF8hwnU4VeDTka4dVHzL7OHSQbO7K36DWY/p8NNrMjRYrm
	 /EFY9gnYK0SVUmH7ASdDs/sX1J4GLthMPSKy0JkGPMJunKhUwv8NzNnDOYAs/ewtBOF29
	 XrjQlKqrT0g+rlSfi9jPrWUVIERh3pr9Po08ggO5mCNaKY2wZaCmG8IuAtqU2H9m2vtzv
	 rPWBm2TPzIJnC+tF1uoIir4yt5zQTodXwQAseyfwXQDeuzRgw5fEWAdecR1c8N5kOQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Cl99XM31;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45C01606A339
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 14:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45C01606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Cl99XM31
DKIM2-Signature:  i=1; m=1; t=1796134790;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:JYfqoS/G27/yZZ0dr2ezH+BZE0Ts
   6DXTlOM3/4WWBe4rn9tGZjJq7YIutwtpyNxSVqdrAdbpQHB7YEDrO5wKG4dh4OrXfJ+sqRtcTKp
   jw0X09UrNWqbn6KRvHpSfAUDbO5x24H8rCD/gaUGUP2bav3T7dxl+7N4s0zpromLCdun9E1Ysfa
   UR/fRvqyyHYkSiIyf26EAj1E3LQLpk3GIOzArxgusQgwLPArphG0IIdtr1nckETX/25Tp1Euwp4
   U2MtIWEWtiYb++Z8BQv4MQGsPeN/dS7FhtlvddNWDqwO6zsK6idRvXm9qVtmwKUhOamQOwiVZrW
   HdW2GjqKnilKIA==;
Message-Instance:  m=1;
 h=sha256:
   SYCnk7yb5WgOq+ZE0nVaFsDvISbCPcr0L5Bg7+RGKnQ=:
   KHx9h+pYStMvFqqE51wxjwqDI9qPtwo05NurQpHdCvQ=,
  sha512:
   2Wd611r+k0bS7tOHzJKt3Lex4ISi6qBftnAY6FvoPTtprNxeEStcAdzrFoM0dpsZtVrJ0/N5GWikfNbSl89KJA==:
   sM3+KugQg0T81sU6bfL0ORUAaKooeQY6AuRGnz5Xi76t0NdwKch55wyx8H6VryBiJL3A/xhpTGAhjHBBpWft2w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796134786; x=1796739586; i=w_armin@gmx.de;
	bh=epeGCG1rL2WD2BUM1+m2e2QI7KwTu1ywD7/bvueFxQA=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Cl99XM31Oi8vivjtXSJaMWxFunjud0omY8kwnyWQWVYpZecYfuzQY9cHH/xt9q4j
	 Bpo0qMV6qeMsTQkN12A/skp88R48bUD31NIqEkjngpdzSYyc8cRFXuRPD9gOPoFx2
	 +4ZyZKNquuXScj74RJs0Vy9JVPKU1qUfvkGIR7x/aKP2OY/yDDdPpS4diZ1izlRzp
	 LH1DocTD0IUO0KVCNPFOeSUGdIa7Gzjkd+uMxBkbPwK0+bSoc7yI01TFRVNTPLkY3
	 pUEmamKAIeWwxdX0kjIno71XUFgGmS1zhq5uW8gg4Q9Me7CNsXsHtmC0p234IsFiO
	 VvRKOxkcJ/uJu3nvlw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N79uI-1yYuP01OF2-00vPIP; Tue, 01
 Dec 2026 15:19:46 +0100
Message-ID: <e18146de-495a-4569-9199-817ba3410604@gmx.de>
Date: Tue, 1 Dec 2026 15:19:44 +0100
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
 <b9f85ed2-0075-4951-ab5d-69b17a220d2a@gmx.de>
 <ce521af1-511f-d158-1055-b5bc5f276db5@linux.intel.com>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <ce521af1-511f-d158-1055-b5bc5f276db5@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Joe+UircORtYfMsX7Q1/VTSm0UaDNrD+1ukF916wNdO+VofGHSf
 ehb/vSooZAQtE91KV7P7qwfVYRvLSRIWNF8bfWOJXM50AKfndU+numrrUtl7xgbDpdrtZLF
 0ip9AmiOSgxWXAWdgteZOdha7pKJ/Tkky8vRroRV82eaMRvbAA+yX0H1wACFqoc+1JzaN7E
 Qhyh4L9LpqOEllXQkXXLw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:QBbQVhU2fDc=;HX9DYoT5DSxSbuV1wSCpXyXoMSe
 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

Am 01.12.26 um 15:14 schrieb Ilpo J=C3=A4rvinen:
> On Tue, 1 Dec 2026, Armin Wolf wrote:
>=20
>> Am 01.12.26 um 13:29 schrieb Ilpo J=C3=A4rvinen:
>>> On Tue, 10 Nov 2026, Armin Wolf wrote:
>>>
>>>> Providers of power supply extensions might want to check if a given
>>>> power supply supports a given property in order to select a suitable
>>>> extension to load.
>>>>
>>>> Add power_supply_has_property_direct() to enable such use cases.
>>>>
>>>> Signed-off-by: Armin Wolf <W_Armin@gmx.de>
>>>> ---
>>>>    drivers/power/supply/power_supply_core.c | 26 ++++++++++++++++++++=
=2D---
>>>>    include/linux/power_supply.h             |  1 +
>>>>    2 files changed, 23 insertions(+), 4 deletions(-)
>>>>
>>>> diff --git a/drivers/power/supply/power_supply_core.c
>>>> b/drivers/power/supply/power_supply_core.c
>>>> index 1cc203f2780b..75b53aec5db4 100644
>>>> --- a/drivers/power/supply/power_supply_core.c
>>>> +++ b/drivers/power/supply/power_supply_core.c
>>>> @@ -1367,17 +1367,35 @@ bool power_supply_ext_has_property(const stru=
ct
>>>> power_supply_ext *psy_ext,
>>>>    	return false;
>>>>    }
>>>>    -bool power_supply_has_property(struct power_supply *psy,
>>>> -			       enum power_supply_property psp)
>>>> +/**
>>>> + * power_supply_has_property_direct - Check if a power supply proper=
ty
>>>> exists without checking
>>>> + *				      for extensions
>>>> + * @psy: The power supply
>>>> + * @psp: The power supply property to check
>>>> + *
>>>> + * Check if a given power supply support a given power supply proper=
ty
>>>> without taking into account
>>>> + * any power supply extesions registered on said power supply. This =
is
>>>> mostly useful for determining
>>>> + * if a power supply extension should be registered for the power su=
pply
>>>> or not.
>>>
>>> Please fix the minor errors mentioned by sashiko.
>>>
>>> It would save me some time if you'd proactively look at sashiko's
>>> reports for your own work and fix obvious findings without me having t=
o
>>> specifically ask for that. It's much more useful way to spend time whe=
n
>>> than pinging me. ;-)
>>>
>>> I'd also prefer the comment is limited to 80 chars.
>>>
>>> For the entire series once this is fixed:
>>>
>>> Reviewed-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
>>>
>>
>> Sorry for wasting your time, i assumed that complains from Sashiko are
>> delivered via mail. It seems that only some mailing list have this, so
>> i wrongly thought that everything was fine :/
>=20
> It's a balancing act. Auto-sending reports is not currentlt enabled
> because I don't want newcomers to face massive reports about pre-existin=
g
> issues. I've considered asking this to be changed because sashiko has
> gotten significant better in not reporting gazillions of old issues for
> every patch (many of which are low value anyway relating to rollback and
> remove corner cases).
>=20
> We have lots of first time submitters compared to other areas as there a=
re
> plenty of devices we cannot test ourselves and having them fight with an
> AI review bot that never tires in finding more and more pre-existing
> issues might quickly become counterproductive.

I understand, personally i have no problem with manually checking the=20
website.

Thanks,
Armin Wolf

>> I will fix any findings and send a v3 series.
>=20
> Thanks.
>=20

