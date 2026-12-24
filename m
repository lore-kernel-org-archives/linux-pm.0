Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114258;
	b=dHj4FnEy8DHKtnJRFxtufsnfSp+bUDSHl46pFTwP+3aAOuI2n6azwk4B06yC1SE5scIr
	 GpruncP1AtbivXEs19HNf5c5ipg90jvtY/1b5gykiGV4WryswwEqcG53q8hBZUhU6V3O6
	 R1A48eN6jQE30at+u3M7hWg54RH9C/YAVIHCWcGmcEy4mYUtUn7IeEYjweVceQ7vDPP1f
	 nqsTX0L/kN3NUS9NWMyTBiGsYQe/CsBIfUvygoWExNwPc7PYKh2MHSNR+mKgRIPp1R42J
	 BTFTNIPNdRk7jCZNGAO2OQ5bWxWzkOwGGt0a4NnzOZ13NRr0rqnjmHtg32Y4ltejTkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114258;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Content-Type:
	 Date:Message-Id:To:Subject:Cc:From:Mime-Version:
	 Content-Transfer-Encoding:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=B3YqMgFIjnBFZmRItPqepDOisIf57nSLhPtT7IKUl0o=;
	b=0bzsUBzRuwDsCLJuzJ+5snOz5pb3/039W+wZw+/5nOEMxtGsg8dl4YBONfyJ8aazGsL4
	 nCvIsrSXTURjxznx+wvSqVt34Z4MaN9BOarsxKAihJqbOuVkMXfgSMLccfRgRdXGcKJ61
	 h5qzWiiFjWynTKiSRKU22RmsnPJFin+8chm8X8Nu5ApwAR1ATB/Y8lgNPC0i8SvmnoLG8
	 Z7YmjhaRKVYe88x4qe+bQtgrp87Zo2S8l+11yXFJjXXE4zSV4yB5Mur+WJRKt59IeA91i
	 /MGW4WttG08Ay3RDwecnRQjGMpRrq5Xd2gI8vLP48ptL/laDfIAWHm5SLgU5kgsvyZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fHsvtAFs;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED378606A31A
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 12:10:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED378606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fHsvtAFs
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C5C70C0D61A;
	Thu, 24 Dec 2026 12:10:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8847B604ED;
	Thu, 24 Dec 2026 12:10:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 65F6D103C13C8;
	Thu, 24 Dec 2026 13:10:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798114254; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=B3YqMgFIjnBFZmRItPqepDOisIf57nSLhPtT7IKUl0o=;
	b=fHsvtAFsg66XWJdnNSV1Ndp4W7TUy7mprqIEDv5c4weqLuPSant/OU7HJubVVPS79DecOO
	dK9qULnQl/w9tPzMqubq2o4xHAh/1aoNop5/xC0Xy1C9JN/FJWJsI42vGWmQ+gIHvGKAp8
	gMiH7VuEmJXabvZax+SqjVrNYlvycGHi8W6RmzqgTBhAiHEw31NZvguux0F1YIaaUMEai6
	4gOVWoZnQ7c2XY93Nja+I00pNpQEY67SA0x9Sl/8tgBi2RcqBAOLmk1WK/H9A2nLAyqoJQ
	8l+Zydi2tgiCkAwWbxOzue8mPkLn3QjDebsldWvTLCWh8rP7z4Bxb5rNJw7WzQ==
Content-Type: text/plain; charset=UTF-8
Date: Thu, 24 Dec 2026 13:10:47 +0100
Message-Id: <DNSYAXUFVX3H.3VID7KTMYRQDV@bootlin.com>
To: "Vant0m" <vantom@protonmail.ch>, "Daniel Bozeman" <daniel@orb.net>
Subject: Re: [PATCH 1/2] pmdomain/rockchip: skip QoS operations for
 idle-only domains
Cc: "Jonas Karlman" <jonas@kwiboo.se>, "Shawn Lin"
 <shawn.lin@rock-chips.com>, "finley.xiao@rock-chips.com"
 <finley.xiao@rock-chips.com>, "Ulf Hansson" <ulfh@kernel.org>, "Heiko
 Stuebner" <heiko@sntech.de>, =?utf-8?q?Alexis_Lothor=C3=A9?=
 <alexis.lothore@bootlin.com>, "linux-pm@vger.kernel.org"
 <linux-pm@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "linux-rockchip@lists.infradead.org" <linux-rockchip@lists.infradead.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
From: =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <G8-TLDaldDaTO-Pj_cGftoKbL9bUhh-e__rNgwAlmWy84F9ns8v3MogyunVsnY5_wiv1O-9SuMzX8dUjJbZM6fuvhrNhClKBcxgygxM0w9o=@protonmail.ch>
In-Reply-To: <G8-TLDaldDaTO-Pj_cGftoKbL9bUhh-e__rNgwAlmWy84F9ns8v3MogyunVsnY5_wiv1O-9SuMzX8dUjJbZM6fuvhrNhClKBcxgygxM0w9o=@protonmail.ch>
X-Last-TLS-Session-Version: TLSv1.3

Hi all,

On Tue Dec 8, 2026 at 6:11 PM CET, Vant0m wrote:
> Hi Daniel, all,
>
> On Tue, 28 Apr 2026 01:32:17 +0000, Daniel Bozeman wrote:

[...]

> Alexis Lothor=C3=A9 (Cc'ed) reported the same fault on v7.3.5 in November=
:
> https://lore.kernel.org/linux-rockchip/DN1SU0VCVFX6.IMNIIA3I6N4E@bootlin.=
com/

Thanks Sylvain for including me in this thread, I definitely missed it
when investigating this issue.

[...]

> I don't know which of patch 1 and Jonas's change is the better fix;
> that is for you to judge. I mostly wanted to say that a Zero2 with
> the mainline DT now needs one of them, and that both work here. If a
> new version comes, I'll gladly test it on both boards: after the last
> few weeks, they are used to it.

Same as Sylvain, this issue has been bothering me for many months, so
I'd be very glad to see a fix merged for this issue, as it currently
completely prevents my platform from booting.

I just pulled linux-7.4.y and tested both:
- the two original patches from this thread
- the small GENPD_FLAG_NO_STAY_ON tuning from Jonas (+ the additional
  continue on EPROBE_DEFER from Daniel, otherwise I get the same crash)

And both versions allow me to:
- boot my nanopi-zero2 successfully
- make a USB wireless adapter probe and connect to my home router

So for either one solution or the other, on top of Linux 7.4.0:

Tested-by: Alexis Lothor=C3=A9 <alexis.lothore@bootlin.com>

Thanks, and merry end of year,
Alexis

> For both patches, as rebased on v7.3.7:
> Tested-by: Sylvain LE FLOCH <vantom@protonmail.ch>
>
> Thanks,
> Sylvain

--=20
Alexis Lothor=C3=A9, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

