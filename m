Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797405986;
	b=wUa0W3LjgAi4syoolAOMacHoju2rDCz2VaLcxHFgoql2ovZEWO5x8h19nLEt8ujvujsL
	 UFzCgGVBy2x/98Dap/gSPD8V2k1cdiKZottYOm4F23Umv/NJEA4hfRVlTlzF+XqNeUEcs
	 JrYJuwSXxcbx1xjCWFLg9PqeiWH8qDnRYLcVWzkcEtsg0GWWtsNKPbtg1dZWnbkV/J+KR
	 o96p8+rw46c5/1OsY2cFXzvuu4nMXEf0qrxnXkxFjV10VHGrhuOq8jNeLf26b+MDKIcX4
	 jHsPI6dc6Pdrn8cLmzWGdYRokaQZK5OpeM183coZHAh7RVwC4wGxbVy5ARENHo5oDpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
	b=2cH0kAO+x3Qh/ry03hzgpnVX09aEMIJx5kHaBq5J6xluU5+VfR+dc22fYB+WRvgS2UT4
	 u0Pt7lvhogIxWUEQBsqfKfRebZ8vLTfeRzDuiIZo5YkHOvrM+GFaj+fsvFoPrKpMM69Jg
	 wOmMQ9WRqu4pGgmaBZT+z7PwRyC4mRZNhGTjn+6omgEgPV0Qi5qo4cNcQuqaJPIFvAx/r
	 hJw+Ua3zUYDcGm6iZmCh7XxfDKGT7NojJJty897bppPYo4bNOBlSdpyquUkFrG6Bhe+qr
	 s8knek6PTvnhURHnA4fO98GnXDeI+j9iaYCZpFTrqJUm3n+ETbT1BI5T6YbnDgAlu/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLHWOFn6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C392606A321
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 07:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C392606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JLHWOFn6
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86473d9d91eso811806a34.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 23:26:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797405985; cv=none;
        d=google.com; s=arc-20260327;
        b=BVn+MHW86x2Tb8p5IWKoJPXJC2kCAitOhMoorETfJ4tV0/7+6yM2MMzXtBG5D3Wp/A
         rh2ypZHRF+f/HwoIv64+lVuVgqr1RoNemQi6nu3qsXtiKMHn2gXRrp/4UysCzIliS2Mt
         lyweOKC1/N0MECgvw4AsgoprM+TkzyCIVtf0gRGgQVoKOpq6+2WC6qeiu9PE5FRg3B7s
         na+I4JRqZ33LTc5Hywe9GAHrNYnsa2qxSYYr70m+z1cKSKBnP9ck99QUb6WTUcE7Nvqa
         3aPV4qV0254TJXeIfoQJc9+PMmDYbCLLj4YSOLvTO+O2e2Cb/vlwR19vFrabSsDKa+fu
         Pkfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
        fh=k1ccONIZkr+dcvrPSt9WEDLCxk6hnXSebgBQLYlcvv8=;
        b=H3bAlMuA9f2MRep/KEPQdQygeT9EJLtw6abiRiZOlQxmf7M3p/DMpGtQI23LgMjqRp
         0x1C3paSs/JbEdsJzeBpV0idz5l5slYyaHA4Fpbh1bVNU5adE5xukVkoUaiKfnZiASk9
         Mcw3UKXcHtV0lsOo6Yt4WkbutzNfLPIqo16y8EzNZ4sDBP6sL3zIxDqfCj/B77BXelX6
         ic2N68jgJFKKwlu9DNLz47K5ymzFJLUD0J2V764Pjl4K6/sVILEw6uFzr6fQpA7pGWBK
         Gy1j4nLVV48D/SU7z1EqKdrxH1KJ31JRaPAnEIqCAVJpCV8mrWvbTWNT8uJKpUxIWM6Q
         RGUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797405985; x=1798010785; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
        b=JLHWOFn6JpT6TuUZAFyXR5l8po76O0/n91eDddWFs32gsWPQEnrbUrJer+dFW2upgw
         dCIAGdgR+ikKHPpRAS9f3DslpfxY3WEWP1ZG5s9f4lWhZHq5ShFw0GHBJ7ko2OqNvc4Z
         ctvnaHJjxBERQ5p7zotVg+7PtcZn8VN6TVrUY8cM/q3Wpy8ljM3T9kLRm5Wp6KoZDRaw
         I/P+CCRD4xjm1h+unbEwkrJf2cdOZtdAF+xIxhlsVuRpo/ePJf6ADjMv4+4wutZ4HBym
         SQLHxZ/gH7AbtBWxHi0e+j5aXDxIp4zalU5rBiNNzuKO/X+QefL/EZRXpCNqX9l/9yqG
         xP7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405985; x=1798010785;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=owkm3uTY8u09ft+Uz3PRsYVJEoSnbThMO0RvG/7tEGY=;
        b=YPTSsGOuskik558pHdJvMAOuKJ+vcyMJmwRDc4PLkxQRKHkwipy/M8DQ18+ccB48oM
         McvGujAMnXhJfpzpHCOVqbhHPbuVqS34NsslR7sa3H1YwdTmxOJJ+cTwmEEM7j4HFGsx
         ssBYEaLuyfE+PTRm1tCcurK3DZvP8BRK/VOkB72hXpsgTg6rvz2QdBE78VjUeF9Q+T9r
         +wJpiRo0GZMM1mdsaBF9kZZS74QLM101gH3BTdtJw8VL9hsvXG2Hi4ra/MPZsgByv5Fv
         joWX20mHh+MY7yOuwMgkuP7Oe2gSnKtc0KYRlp36sVhNxaGev/sTLbyt/2IQ+U1N+IY7
         Xqxg==
X-Forwarded-Encrypted: i=1; AL+hErFFqIzFF8HpkgcgaWTGuUgnWiy+1+yOfkjfDIIWpM+dwax5HAZgKeemz+gVBbjexAj+gqk1EYBdKg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFmgeQFcJSgJxHfPQH+fCSqalnG0yib+99cREXikwUPgitZTQ9v
	mO0SLcWKZ3sZTYfRWpn1h4Og7feEtoDHXZ/JU/svxQ3tY41t+XCuR61hihSsnDaWwxiKc4BDo5D
	N8WdZeXmOIaup/W5nvGZf3oZvfaAYAIg=
X-Gm-Gg: AZFdTZdLFCTnfJ8TxL2WKBm5YP5SIQpczUPvaXmIA/gMUyc5vh4JrbCYu0a73p3OgaR
	PHKI00qv4cD/RjzBmBn8H0PzGKcUUQH23RgNh8As8rrAFlYHO+h7mbH0iMMQ5arWV6sF9fK8mXw
	fBRpLk3NolEN9gnHKrDxA9ux15jxdDslUcXBSdXCJ6IAAaEO8pn5B5ylaaOLIy9/6lFwHaSzPlo
	5U+na8EKyvLxbKvOU7eEXD6QWwCtZQWqyFB7VtkxPGv12CR5RvRkvC10SWWi97d8BPXq/7J8R2w
	BoupiFN/neD4uD8ZI3IzPzGeHeLkI1gx6hAqBkym4D9zUjRmnjYCeiuhZ88i2WditXFKU8Rlh6C
	OOtnJwxdLde+w569Yq+qfWZAaMTAr9dfFrr9d4Y5SfooKcto9xZjxdzGiqBy8hDqbeSE8VE9Rhe
	1eIAusrkpfvW1gpze1iDqsfrXs0y9uHMm92Qe5lhrwOIexMek=
X-Received: by 2002:a05:6820:624:b0:716:d887:17c6 with SMTP id
 006d021491bc7-71fe49e348emr1237722eaf.10.1797405985413; Tue, 15 Dec 2026
 23:26:25 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213113411.2139181-1-wafgo01@gmail.com> <CABOQOSW5NmM6i3NanagqRQgHJAoNK7hQjVaU80V4BTT9n8f7yg@mail.gmail.com>
 <20261214072718.2754386-1-wafgo01@gmail.com>
In-Reply-To: <20261214072718.2754386-1-wafgo01@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 15 Dec 2026 23:25:49 -0800
X-Gm-Features: Aa3M54pc4W8EoWKY5mDSy1pKeTuoE12sH01r_B4LXwVFs6D4fPM5_3fp5nBHMJI
Message-ID: <CABOQOSUQ4Kd4nuE=zg-kZBw_NrmakvGDr8Vk1N-U53nrcmJBPw@mail.gmail.com>
Subject: Re: [RFC PATCH 00/25] wifi: brcmax: Add driver for the BCM47622
 802.11ax MAC
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-wireless@vger.kernel.org, 
	Arend van Spriel <arend.vanspriel@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <zajec5@gmail.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Ulf Hansson <ulfh@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	bcm-kernel-feedback-list@broadcom.com, brcm80211@lists.linux.dev, 
	brcm80211-dev-list.pdl@broadcom.com, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 13 Dec 2026 at 23:27, Wadim Mueller <wafgo01@gmail.com> wrote:
>
> Hi Jie,
>
> On Sun, Dec 13, 2026 at 12:38:17PM -0800, Jie Feng wrote:
> > I have something similar, but completely clean room, not sure if
> > disassembly is going to be a problem.
>
> It is not a two-team clean room. I read the disassembly of wl.ko and
> compared with register dumps of the running vendor driver. I did not
> use vendor source code. If this is a problem for upstream, I want to
> know it early, so maintainers please say so.
>
> > Very big patch, recommend splitting it into:
> >
> > 1. pmb support
> > 2. bcma support
> > 3. small wifi driver.
>
> Agreed. v2 will be three series: bcm-pmb, bcma (with the brcm,bus-axi
> binding), and the driver as RFC with the DT nodes.
>
> > - I have set of patches in
> > https://github.com/openwrt/openwrt/pull/27323/changes/4d3fd7e6dee27e214276e145f0f855e48d082869
>
> I looked at them. We fix the same three things (revision >= 128, slave
> port at 0, window translation), only the code is different. Mine also
> resets the second master wrapper and pulses FGC for d11 rev 128-132,
> the 802.11 core needs both here. Two bcma series for the same fix make
> no sense. Do you plan to send yours to wireless-next soon? Then I can
> rebase on yours and send only the wrapper and FGC parts on top.
> Otherwise I send mine and Cc you. Which way do you prefer?
Doesn't make sense to have two people send it. You can add my
signed-off-by for the patches I put on openwrt.

> For PMB I extend the existing bcm-pmb driver (PMC3 keyhole for the
> two WLAN domains). Your bcmbca-pmb in OpenWrt is a different driver,
> so I keep the mainline one unless the pmdomain people want something
> else.
>
> > Naming wise, it doesn't use brcmutil and the structure looks very
> > b43-like, recommend putting it out of brcm80211, and beside b43, maybe
> > change the name to b67 like b43?
>
> Fine with me, I have no strong opinion. I keep brcmax for v2 and
> rename/move it when Arend or Johannes say where it should go.
>
> Thanks,
> Wadim
