Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175036;
	b=vXlAJTZmJUJ2l4Bbaf7cSLP0om0Sfw1FsJoYGHqpEyLIsD04zz4Al3j5q5bScDjf01vl
	 FKXjO3dNYqP7uT4XinJfugBS3U6mXJE5qGKOt06Kau30l3aSCJMyRpn9ftmqc90PuPt9d
	 gDFmAeZLYzdlmivEewZ6HJLP4QZtO9D34GzSTXxm+KAme70ACPdUxCs3heFMzQM7nRXhx
	 CYrn3md58quox44aQeZvaSkP+GFnaihQBFOv879KG9+9FrJ7xvoF1flYntomGmbufS5cX
	 SyFWoRJloWm3XWWhORl3E9To4VIMhjJtZeAFSqXGVavCPAQ3Ht+IrF5UQGiMqsqhcGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=doLula33ZWqM4fWQRabtCTUxx6BqOuHL5Wcj2fNQSF8=;
	b=Ufot5thCJkzIreWZHMlgxTzrM0SsicOouAWuaNktHxZ7GApV+PqGgFKoJM+MZDcO4Gvz
	 rbS97/+FHYJiGmYJEb5gK4+ZwdGWs0DODW4bJMC9+taqXdbuaGa4d8/UduzXEz0zhyY52
	 NGT2fOJXlWg5Sb4eQqyNmN2nT6LvvCxyl1zPd5Og1mMOFFwzjxvqKxd8sqaiH2ipU2qAo
	 jedFxhMKiA9Ob9S3U/gj/2ko8tUnnH1Rbt7ZiHBf9fERIEE4tBMFa4Xsoak/TfFo11q5/
	 XDSXdBG46OaEQszDYuubN6wgM3swZ1mv57KGZPBOE7N65cInkGUZOc7D1AyEym8jBgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sfpOgpTV;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFD2606A31F
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 05:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CFD2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sfpOgpTV
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so4116331eec.1
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 21:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798175035; x=1798779835; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=doLula33ZWqM4fWQRabtCTUxx6BqOuHL5Wcj2fNQSF8=;
        b=sfpOgpTV640acXZkia/74j41LUki94QpjCtPEu/aAdW+2bQXrFrkg/kbeMXgvfIR7+
         kGow0ekxdi1GHNMGFTE+p0/p6eK1bbLvtEttYbPz0oY6lal7RlK/zz+Q7jTToO2ACnX+
         2SO3k9e8kAHvarDFwB2ZDu1inpdklrtAM3Qh7ZEzFnzzdRwK0Zn34Hj9IRgTAkaTFozI
         xZfu3Q+StrI/ZOCOr61YYxCbEEFleEO/12Cg5E3JeiF3LmUwLPqAJhxkbAP/K4iWpCog
         2lOkq1a9E3VSqENIuaR3fG0zRQOa3UM9WJ+nrBlr4JfVNMKvh+zyZv9mznzzTZoDYCFj
         b24Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798175035; x=1798779835;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=doLula33ZWqM4fWQRabtCTUxx6BqOuHL5Wcj2fNQSF8=;
        b=NWQ6VaxyKwK76gImnyhI2G3AEVugnq4k95HHHkTvfmkonVejSt2AOgEPEaB7g5aGEA
         jOrsJuv7qimTzCN9fkTOxrPb0v2027vqZl4KNpGa+Be8ID9wwoFQy6F6iVGItoQEuAm6
         +H467+W5bPnVExN2sIWRoF51sAdv3m5JGz0haFssn1UmTK5u6hX5QdTqcCOlT6+wZZ2l
         QjFsTHQX56Ol1KdJskPO/OV59LUtNYsnt5Xc0Otau+SkyFrXz4yJwA1pwhOMBmZp7tan
         7qqe9EdfrI8Tci8FN6FfkiD/PcWv4EIzPTuv88jQ52u3h6TLiAdV6WNDarc+RfJgztuj
         3JXw==
X-Forwarded-Encrypted: i=1; AL+hErFkw/zhWeZxZxtyv/J8rbu3GnVeGe9r1MFyrDoIG8n0+0dylpnU8d6h5ksWApbW0JEYZGF7F4m7IA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEpPhT2BahaJYQZEVSJTuwcVXdLRUqda/cF02/Gnz3146kD/vXv
	RRXL5BcQPlSDdR/5ZAvM6C/xZHPz1LlkhFkkFfxQOWh69aHX1sZT5RPv
X-Gm-Gg: AZFdTZclimhyBs9PmHLljRcII8VbhJ6yoewKz52+ZegUYAAxnuSqTFrrPtTM29q/KQG
	O2mjFSsMTHqf9IhEOZbQZBuO8M7A6mKtbsx2XaacSbwyKutfsDyRWtXqOtF9Eipqa55yxvuYxT3
	CPvfztML3mbNM1m1rl8/DgvAxNmUt/OuEc0B+ZanpWKLCkmR/ZSMrgGHg+MDoBfPedkbhFE9ViQ
	bQkp7iCg1Zhw1euL8WBvNtbT6NQLYZhUexXUUnIG/V9vRGFSdBBLKGEHVLkpY0LJhu7vFRELvF4
	Dpvu0b2STtezLvxgLSYT4bYXMz+mySYXVSPQL+bxwTBwkVd8KhtFiQyHainuUHiMD1z9qTkBBaF
	d2GPPOZTxkntTJZJ0Zd3sFI3K2dIQJRmFXOon/eb1uEqKxhHuggCOal4uCrrsCZSibvRTIMLKgF
	lX32FA/yfoMjMvksnAH9DmwcsNmxDqGvpQIm16LSv/0183I3cWN++QQDQNN7/GaaKoj11TGlJY/
	EiYf9/McKivyisouh03mpBX2+dQPPYbnllsu7G4shvI/r7ik3YBqG3qOTNidrgDW+cF8rsdiVDK
	OHU/vqcO77x/xCeAEywVxtvI7dOkBgWFOJWatZxRTP2gmBVd9CEjpcVZRLEA6c1SPnSf
X-Received: by 2002:a05:7300:2d07:b0:38d:1765:c190 with SMTP id 5a478bee46e88-38d1765c3c2mr7559432eec.28.1798175035123;
        Thu, 24 Dec 2026 21:03:55 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm53721991eec.4.2026.12.24.21.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:03:54 -0800 (PST)
Date: Fri, 25 Dec 2026 13:03:29 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 2/3] thermal/drivers/spacemit/k3: Add temperature
 sensor support
Message-ID: <pfpe3625k2auikn6yvm2cyvtisslmo4d6urx64hxktdtivh3ub@w5btukyo4yay>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-3-duge1256@gmail.com>
 <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <197f7871-8021-41dd-92c2-24840455e52c@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:55:45PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +static void k3_tsensor_init(struct k3_tsensor *ts, u8 trim)
> > +{
> > +	u32 val;
> > +
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_EN_REG);
> > +	writel(K3_TSENSOR_INT_MASK_ALL, ts->base + K3_TSENSOR_INT_CLR_REG);
> 
> Writing all-ones to K3_TSENSOR_INT_EN_REG looks a bit ambiguous at first
> glance, as it reads like enabling all 32 interrupt sources rather than
> masking them.
> 
> Could you clarify the intended behaviour of this register, or perhaps
> add a brief comment explaining its polarity? If the hardware behaviour
> is not fully confirmed yet, it might also be worth checking alongside
> CFG bits 25/26 with SpacemiT.

SpacemiT confirmed that writing 1 to an INT_ENB bit masks the
corresponding interrupt. There is no separate global interrupt
enable bit.

INT_CLR is write-one-to-clear.

I'll add comments explaining the semantics of both registers in v1.

Best regards,
Jiayu Du

