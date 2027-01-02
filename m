Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798899105;
	b=NttEUw184w/9IEIMyDn9SZJyekleGg8yh5NcUcWO4v5SBSWzYZ7uN19DA8mgHQLi729L
	 f4jUVnV0kh+8e8BU3hdjj5jREvds0zZr9xOXM8SCVcHsaTzwJQ6cVpZazxwYHc47CeN9f
	 JpkCaY9E1xQ+YZ314tBfe53ojwdi3buaVzK9R26af8qjs5XA+L5poacN2Su/a4RzSGim5
	 +dBg1J+B89gFdiBXKCZ1u/puTY88CB1Pc1TmqKLcsxFHGGZnUhWbg7kIppcFsiOZCARtW
	 LkmHuP9qSmh/I66umXfo5pjPV4I2u9Ue9KRz9wSjg5uI1JdpZsAo9q/H4g8ju82dpSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
	b=tDT54G/IC6t7mpxrnNCeK72mWBjeR5TUGf58zgvDwOTaMXmxfAApoPrT9Wu6vkWqoFJz
	 +3GjrIpu20zlgeE5itzWiqt9hNsPUpmQd8t206P8bgSF3sJm7YHOs8AKsZ1ikhtswY8As
	 fNpXrqSC60PFHrEZO+YcmqwNIFyZVMhi5a67cUtLXJ5uR/4Sr/CH614V05pIkscpB3xay
	 tm7SJcbkv8rzB2tLqul8sY6PZD8/mo3cIJaUqrPAjeVVCl00xxOxHVrHZu19UdNbGJfLS
	 j1k1fssy7ihakCJqLJYaRQmNttrzyubCdFG+N3thvRT7A1m/PxAw/DP2oDWvKMg1xFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceuhcuPb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1A6606A68C
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 14:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A1A6606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ceuhcuPb
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71e0105c82aso4872815eaf.0
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 06:11:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798899104; cv=none;
        d=google.com; s=arc-20260327;
        b=YorDwrgrILHu7ZJeEL1wngQ+WHFjtCBKQIk9ENPErqiNW+O6kD0TE26FmNiUwgVOFc
         6Fj4aqSGCsLGxUyRFA8Hzo7AJt8VbQi4J7GiNiptT5GmnFcVWR6vvXaQmzPSjNOVcu5u
         FgaPuCAJFAR6XEXnL1UL4+FHdN8ENV1yyJeCoMJD4qzyE2LjR3ejC8q1TJO/eIHMfALV
         hxPLDu7yN3wUl05eZv1xyPx3+4QyM57Z7RZ3ZYe0F0YfHP+GcaN8XZbgrQy+w5RTFatX
         bkpaWCAHvBTM+EB7qTZyTsvIAC9BvMDjnEX04rsMsUfPiMPdtqkYaE1OVxdrMIt9uWel
         2Wtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
        fh=9ZiIH8pB/471yBArO8ADPrDB/jNY5bSb3NzcrCgb1NY=;
        b=BIR4IJw+wqdDncoS8R9D+xb9uE8sHlhEOF9hDRPDs7sQ9JQgzxl5EQKVQxri8awPjc
         NpifbvOl3PZnqSQqy+u9Ok9mZd7MmDU9+kyxc5CVUjtyewcJjUOzsbaZ5e5hJ0aMbzG8
         iVVwwNfj2NM8NKHU3ae/Nda+fv7+2cEnlQw7bRE7DrlH1qUO4U3mDZcQRk9/yZIAtHoI
         bIclctGd7yQTMGBW1VAR1lqXD1cTlOgrwFR+hAPsLcknTf2fsJSGuMhKOc2lqV+8toYi
         d+CcrNbwsRVLh7OTggx3HNvCzor/oD+UrPUGooEGWR69by8PU8Luc8r0+GpzCtlvXA/U
         NvDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899104; x=1799503904; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
        b=ceuhcuPbFfZ2SCjCBo3JpIKsgwKK1Bp/DUT32cjoTkOK3nc0AohHBG1zAIcD6fcfsX
         gjJuvFHw0jpTdGan1wN8cFOlhhuPE2BwWoAmadQh/5lhoOn6vX7+EASZWYr1G6o1EDdM
         QuLivlBcNUGzK1dvMyU7r1K1rkYdJAAUey6AdQMR8NWk02XX1H5BYFlJHIATZGkDS4GQ
         w3W9YEJTD00tm4+ZC0yUbdkzzQeW/VbOd26f+mp+88v5wE5GSuDfHlVgn90CoIX8Ng2N
         EMYZNXb/QDTcet3F8C4TPRzgb+ltWr5gHvxXFh0TlKmksAVt6kQ18AkCOBn8OFxSxChx
         PmDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899104; x=1799503904;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GAzzYBBo8DkQCzrNakTSOEd7Gw2UUpY9S91bUnaY3n0=;
        b=E2yaJKwSnlXvO3R8Kj+4qypUUhSF1lSt0AVXw8FizhTNic5Ck3CxQ/E4nj+YEJ/N6j
         FrSQptbQ/Qi+IR1ZCJmlm8gklv49AdKUIQF79MpylFvFqlBpGt6QbH9hx3Em8CtOxErF
         /NlWQ8L14OtqAc23pbQmcR/cnXDqVIZ5NYrrLmz5HsBwPtxjFd67khJPc+lwvMSNuw5c
         FsIqkWwHC/EeKXRcL2uxGT1RjPUFFdIolnt8/rxTUBivwBFV8JFJmaHmrhH4oIylDN5o
         PiwFr7X/DiPAg6FeFsrapBqF1uVC9QuGx1Pnmf5KojaEugIwBtRMyM786wPvu0u52E/L
         txqQ==
X-Forwarded-Encrypted: i=1; AL+hErGlCpuc7lv+ExJivAIozWzcvU+85eDAnaJl9HnU71YnTQTgYkmbhSiPCcO4sqWAbpC9l3zC/m6TFw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFoZblwqzkBE5YmbYbsH4/P7Ji7ADiCmBuD0TwhqZ9vnWF+aMst
	ogRDWxkBT/j7wP+/vd1WCBnNT0lQ6/wyjUl0EkG7Jyi/9z76InvWIyn3a7cKrtojc7A8TYzBP/H
	cnZUnSGjlEaO6iQVuXneK5H99rDqsRKo=
X-Gm-Gg: AZFdTZc5z6UbudlIWGI3CKFdMsF609yGdOwMUk+7RzIPdlX8Ra1NmYanoHLHd1tPSKI
	hLDh6GnEdqrY8/N1/mEwiuhOkWgJx8FpAXgiGacj6fMl4/YL0SOTlj0H988N7MAt+Am7R9HGKXH
	4gWLvh/minFPKiKrPKHVS8t90vI5aphkdvfGaS2CkwcZQpJN98iQjwW+Ayuyaqpz3eI1KfcegTb
	ydCkREOPyEQe0ljbB3wWKGbsVuquZj/LLYOdsElZb7JmTVQBfRunK2cOKe6HobQmzfAUsYNOMyK
	Aqt81UhXsPpRPvxtH1VHGtzVJd6KTIQY7pxomnmRtcIyVceoXx9uXjjehkT5WkUkjzizln14zGO
	TdBYdCREpFndnNsBWOP6hdJ3TkUx88F5Xut9W9a4byB08670GFkd61z1sYNmysqlRIt9NhyX2Xt
	/MgefG45qt/s39KsmHSsy8XLRq1F11Ag7Gn76KHSS2zOfpG+BSrQMi
X-Received: by 2002:a05:6820:3385:20b0:71c:2198:c597 with SMTP id
 006d021491bc7-73abd9df875mr20276342eaf.8.1798899104315; Sat, 02 Jan 2027
 06:11:44 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224073316.285601-1-hjf3108@gmail.com> <20261224073316.285601-8-hjf3108@gmail.com>
 <852ba3c3-29cd-42d9-a321-bfca47e19426@broadcom.com>
In-Reply-To: <852ba3c3-29cd-42d9-a321-bfca47e19426@broadcom.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Sat, 2 Jan 2027 22:11:08 +0800
X-Gm-Features: Aa3M54p2U8INH3hYYLnAdpAQcoqk5VSDPN4WwSFpdwsU6ypWnVQBeYA_l7aQ9t8
Message-ID: <CABOQOSVMYsEnfz6p_T9_46Mit==6x70o1HWvHJw8fFqmp3jWgg@mail.gmail.com>
Subject: Re: [PATCH 7/7] ARM: dts: broadcom: bcm47622: Add PMC
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 01:28, Florian Fainelli
<florian.fainelli@broadcom.com> wrote:
>
>
>
> On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> > The BCM47622 has a PMC3 complex with the Power Management Bus.
> >
> > Add it with its own specific data.
> >
> > Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
>
> OK, this one will have to go through the same tree as the binding, I
> could take patches #1 and #7, or provide a tag for this one, which ever
> way works best.
Thanks for the review. I think the tag works best, since the binding
it extends is only in Lee's MFD tree so far.
> Acked-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
I take this as an Acked-by: in v2.
> --
> Florian
>
