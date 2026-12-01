Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137385;
	b=Qe6JGLFEYSfYvnVoZL7PTGiauIe5PBw97Qc1OiuHKACkf6K3onZDoorRqqKZh6GagkfU
	 SXcH/mGuLnXz1OKbZM8vqn5M8ANa6a4wokG6o+QEsuMm7PAKF54W3qbYXI2brVZJxtmjW
	 x1SWVp1NI5cJ+Wadc/gb9JvHa6ig1UP+Nn00w0J0F4TGSvvjBjwo1DeXGR4Tv3FqCXNOA
	 rZgwuZGt2pDiVWlQZx+6RYO5GeC7BzO+QzT0dCv/kZlV04oi8lmKNfW90uxJLNWHUquhP
	 odg7NvBzIr2gIo9/96AHnfS7OlcTu6bWpMNceBOXK10e+MUavcIfWMbmNAHy9uQtV1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137385;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=ghEAouMhwVEUmGEj1Zkl9S91OPd2PglYe2uXv1e1Zc8=;
	b=s4LqTCOm/bdYJIysoMvw0qkP1iM31dNUsTsjuPNiYrNMGzXkHziypKp3Auvm1p+Gm/LW
	 wBGUNLQEr8BGIQmoaFhb0JnbI6A+qmw6v6bUtF2h34PMR6JFSX81uK7gV6E3LXYNNc/p5
	 EK7HfiClD91wEKfISRLq+fziYcRxIPrW6H6mZRQ/9NznKV0jbZ4syefgzWAui52DasUh1
	 z1tearZTMhUqbxESxfPYeqaOM1kJ68x6W2WHsTGiLDrRTWER/sjo8M7DBMXGJIDDA0KQ9
	 5Fhj0EGlmGbnsMNe57r+dKx2qhUxqoimdUMw3uPCpYBE44iorzfrpiQYIPe+b+IlW3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b="RezSaHn/";
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA15606A338
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 15:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA15606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=RezSaHn/
DKIM2-Signature:  i=1; m=1; t=1796137382;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:U5y/4FHp9z9AWAoThqCuxTvJVkUb
   HuanuJxlvJV2S3+Wf4dVAbfO+kMkb1Ks8gn5FWJe/FmjE6ASN5k84w0HCGxcpYZaKyT/vxGsL13
   +E2x27pfcynQCqS5UcI2SUM2OSvXSRzXXSXnE8PZoxzznFMStabGdz5hPGaLN0CeWDAijdiHl7d
   1DV9BjAXcB8PVIXAVG71u073ycRpmbAt6JKySr51RwUDF9aus9o4slDQhw8Ii0el1Vjkk4NhtJU
   LO+D62yt76dLRONHt9MIRNCfHZhH6LpMiLq/+mkg+gkpLkvwr3ag516S4drlNss6xv11kkR0O2M
   mKIpj6DuaYtBuQ==;
Message-Instance:  m=1;
 h=sha256:
   3ydtnp3b8ks1tiEHiCsRMN5Vx5RuP1N9Ejqd21G913s=:
   csIoPoM/i8kVdY2Gl/vPxo4/qNXlap/wC+0maVhJvEg=,
  sha512:
   CnDxeM4jWoNSKIffBygeN+VKlvNUatGr91IdaRYyr8QviX9oZLfjoYtof9+NsUc+nfMCSs4uhEh6j+zBgAS8ww==:
   fPSfZ/fGqsMyFDSA/3CJFr/QWrsE8dV5DzwnsVGhIiHw9ws0lAcXG4PHbuxv3olUZ6MUP/RkWBoVRjdsEnXSBw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796137334; x=1796742134; i=w_armin@gmx.de;
	bh=ghEAouMhwVEUmGEj1Zkl9S91OPd2PglYe2uXv1e1Zc8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=RezSaHn/5h8u2iIW3mwQ9W0EzPxDcCpQMFzqqxiqwISnUXIwlJImcD6LQLXLRzvD
	 Zz4H22WcXX28eVuoBujkbau1eLwAm8VziwX38Cvh4Q7iQOqYmEjzOymXlKz97/q0I
	 8+ZPNLJ+5x3oFub8bHxa7HuRJDrQqvEF8LB8uoHoDeQZbtNLF/CGV4BU1DnviYuQe
	 /ND33skma1P9T3Z+jk+K0obqlTWYEPNCEADOTergJs0j2WJ6pSeqRmWdWHASBTft+
	 /eLx745fUQaF4faC51xbV0n3AWMskHADmLGLThQTJk/wKz2kp9i+ughpLJ9bpDYTN
	 Aze1S5aqbDsxR4YTWA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mkpex-1yCfnN0cbX-00qgfR; Tue, 01
 Dec 2026 16:02:14 +0100
Message-ID: <32f46149-beb1-4589-a0cc-8a15cf2595f4@gmx.de>
Date: Tue, 1 Dec 2026 16:02:12 +0100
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
Subject: Re: [PATCH v3 0/9] platform/x86: uniwill-laptop: Complete battery
 support
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 hansg@kernel.org
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org,
 bifangknt@qq.com, nicokessler@icloud.com, sre@kernel.org,
 linux-pm@vger.kernel.org, wse@tuxedocomputers.com
References: <20261201143645.312632-1-W_Armin@gmx.de>
 <179613668114.15932.1622977449455458005.b4-ty@b4>
Content-Language: en-US
From: Armin Wolf <W_Armin@gmx.de>
In-Reply-To: <179613668114.15932.1622977449455458005.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:TkuGIl+enK1eXmZy3yAunUoO2LpVlxSK0i0y1RtqAdJXUA/jQzv
 cvXEMKGoT6VjoY9eM6+N70zzV9uNsv00Bvu7Mm11eki1DpYrHSKR2BqhF+kdV76xYPPpdQ4
 ON6tOjoZAWajM1S9wQjU6OIy2fAJ881UN7oaGIYWaf6/JaQi57dtN7bc+7ct7nu10yZMKJf
 lgYg9euYMMWhrwBkiEFkQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:aVCVFghK/Zs=;pAWFPg8snWOtjsw/twSZ0/XSx8m
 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
 ncW0KsAUiUUNRQvnDao3s=

Am 01.12.26 um 15:51 schrieb Ilpo J=C3=A4rvinen:
> On Tue, 01 Dec 2026 15:34:36 +0100, Armin Wolf wrote:
>=20
>> According to the work item for upstreaming the out-of-tree
>> tuxedo-drivers package, the mainline uniwill-laptop driver still does
>> not allow userspace to read the cycle count and raw capacity of the
>> battery, preventing Tuxedo Computers from switching over to the
>> mainline driver (among other things).
>>
>> This patch series aims to add the missing battery-related bits. The
>> first two patches extend the power supply subsystem, while the third
>> patch uses the new API to expose the battery cycle count on devices
>> where this not already being done by the ACPI firmware itself. The
>> fourth patch also exposes the raw battery capacity using a custom
>> sysfs attribute below the battery power supply device. The fifth
>> patch only does some generic sysfs-related cleanup, while the last
>> three patches add support for new devices based on user reports.
>>
>> [...]
>=20
> Thank you for your contribution, it has been applied to my local
> review-ilpo-next branch. Note it will show up in the public
> platform-drivers-x86/review-ilpo-next branch only once I've pushed my
> local branch there, which might take a while.
>=20
> FYI [if applicable to your patch], as per Linus' policy change, also
> fixes are mostly routed through for-next unless the fix is for a
> commit introduced in the most recent cycle or is clearly a regression
> fix.

Thank you very much :)

>=20
> The list of commits applied:
> [1/9] power: supply: core: Add power_supply_has_property_direct()
>        commit: 96da94ed9f797cb321b19b1426e574ad4da97c46
> [2/9] power: supply: Enable struct power_supply_ext to be construct dyna=
mically
>        commit: 0a5c3cb2db75977d42578f9036ad644f9fd86146
> [3/9] platform/x86: uniwill-laptop: Report battery cycle count
>        commit: 1498e7b84d927a40dd591c41e119b777c682cba4
> [4/9] platform/x86: uniwill-laptop: Expose battery health and cycle coun=
t on all devices
>        commit: 6deeee91f4c90d55fb71d09d0b46015720ae311f
> [5/9] platform/x86: uniwill-laptop: Expose raw battery capacity to users=
pace
>        commit: 781e13fcbe23fad2306193bea667ebde4cc88fe3
> [6/9] platform/x86: uniwill-laptop: Mark sysfs attributes as const
>        commit: a38f5af3193a7eb32c4bb9f2666214921feae221
> [7/9] platform/x86: uniwill-laptop: Add support for MECHREVO Yilong15Pro
>        commit: ce1d614080afb563e98bf0d55ee0cec332e17f76
> [8/9] platform/x86: uniwill-laptop: Add MECHREVO JIAOLONG Series-X6xR55x=
K
>        commit: 86fe4a255edc288a9023022879dec029b5b9df36
> [9/9] platform/x86: uniwill-laptop: Add support for XMG EVO 14 (E25)
>        commit: f09fec5a32d43dd3f9e32d531d05422a9f6191d0
>=20
> --
>   i.
>=20
>=20

