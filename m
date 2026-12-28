Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492688;
	b=ztWgw6V2CWvFn7nlFf/IvZ6VUIamvm676V1uX1aZQwBkIatWpeR1QpSOlRKqAmINKgwa
	 hN9eL/akrgOyBJZS+pU1sujQlAbnDho90AQxDOsCDcDPlbBqt3iGlmCMqCq++un+2WYfH
	 pbOHANN6fzrjnFM+49Myhts97hQKg/SA15iT8SdHt3X7RahVrclfyeD6C7ytHaZWBjhNp
	 cGeXZL9QEXvkQWptPhHrd5X1A3G0zV/i2y7mhDKNS28Sq93Su/a8i1aC7WDo5qoFSbFgL
	 iWahTkVdLaYWKXMmtdCYW2NdhiLqiu+cOTUhSebDOMnOi5qi6WX6jXBUEeERWjLLNKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=;
	b=l8Jy3xp6B/iKN8athzo1HegZ/7XsQiAMV2I2/SS9GKoFVL1qXxNJTizppSGueEmwm/Jl
	 cAa+YTVMXmhf7IxN2YcPYcR/SgzzHGihFUK62z2o3Mc6sbShn3k8LbJ9WqTphyjqR4iLN
	 UMYSVi2McB84JFVuGPcRTbsCIRwxSGJKcS5B4S93O4DM5rwDl+DA+U6kTIzgtHBcLjCUF
	 McdZGJgDt5i0RHBDhOS1O9z7mrB4ASkCZdFhEWYwhSokpL7ZPJD1EefAMfjFf2giiT96E
	 0qIOOTqbZcqCY3q7C0acVFwFUj0YxgKjka9EMKf645Ug+AmPue41UIZVbfhBPiKR0kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zWIfEIY2;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88AE7606A690
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 21:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88AE7606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zWIfEIY2
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bf2c07f124so10430855e9.0
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 13:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492686; x=1799097486; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=;
        b=zWIfEIY2M1YWVXtU9KbcNgaK9sVIFvdzplNslv5NEykmUNHRKb3oU2yDkFzTar6BX+
         DDADZiOtxkLDfORurHFsVNpXxsAA/a7sFue76F7ycbcrNcZPylLHwOx9wFt74KIdEXp6
         ioOXFsEa9dMjei+b+3A/Gh4YbIjKBAKtRT0HMNNkl4GmxIykVNOfektgvlmAWKrhuhpQ
         tBXSSdE9RFXyIiXme0IFkBtgGzSPL1Yfsfu2NykdLvlx9HEI7Dnmk9I6YnbZ7c6Gx6bQ
         FSCt/SHXcSawrd5kJ23+K0KOxqyKD5uco3WM2WSVpWcSDr9ic+z92R/OQhgpgdSxNVVQ
         DV1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492686; x=1799097486;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qhSD14/DGmxiZq9MjO42PUBA+TZD3RBMBP+9C30oKoM=;
        b=JQnZ2BUBt5l3UKKLUqORk1GUKu7bxBJBfpxAnVypfp1wJeOqadMNIFWdrtmVb5d0nV
         eJOkvk4SjjLFQ8tPt7kCKJboGCBacrwW8Swzuk5KPE08sc34DNzjaXGWEY+U4JUK6lGX
         a55K5L//3+nTUdg7di9b8EH8nazKPP95ztewL7lE7F8QxlzOU45uON32MAwnpCYzkUvE
         YPGqBHXQiwdtBpKC3bAZ1DrUTqC2JRMJLurHxBMBf8mIVyDw+ikJfHphtojxqi/iziWR
         3K0pYFxBmoXnFmNOHVHC9plMG4jU5A/uE30c5RD8frAvhUsmDR4ko1+VDhwGy7eOhC6c
         iOcQ==
X-Forwarded-Encrypted: i=1; AL+hErEg591lIkl940hEm5XFBH9nJCk35SZfgzw+qi9oUvEni7pbjiqL8xB9h8oN1l7fLkC5NQB5fy3l9w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHy9/CxT7a212HCSkWMsb8QMc/stl69ErZ8G43VIqudGq40dEGI
	+invPuSagAKRj95uINl1F2G9fXlEveBEUN9GBwfC/AduUl2ycZy9D863
X-Gm-Gg: AZFdTZfNRB5zyvD96X9jg4LOvyCzri9MMNmdAaJ6I9aMy1QDOnn8AZvxaUN9wROhGDm
	zfszGmxLJSaVWGXQh8qwkNkyc2kvc6U50f8qi3cIOL78JuZ4Z+rm5cxOhD7RZ2okJcCeZuRNllN
	XzdoWr0uK9Ii0K5CwaP0m8+BtpvXE8IFwkAs9c+Rcwmpl4HDvhDTjlv7ZVHaJIYmZ8pAOpYoi8S
	x4eyNDkX5sgqmotzPuETCZs+6yrlY2uPxll3y6OmSLmqWTeRviymPx8M3RCaBM4tI9Ix9qQWlqx
	3uyGoufdhSVgKsyGo74Erg8a/IO5aIq7QPxyVqh7AnH8vxX1KqAUUXtw/XYa4KnEzsdn/pLBzNQ
	K8wK4dtsjOz/e7LfjUgdxO3khUzk0T/hc1zG505jCKD1VFRe5GMozVqMhq6WfDhATO18YiTc0lZ
	0KymG0wk74kdk/N6t23oTEIrGwNBxdWyXqCTZhNkDwmzhwNLC7h47xj0nUlDIE8XRyRF4YZybIM
	GC/T6R/rDK6P7RP9bkfK89T/G3AcjcgoqXP15YdDIDIRYXVgjlohpZiUrg2+ykysg/O+gtGGv0B
	LeTLqBU0STITJd76aypSRyzFJKfBPwSYn/N5BYuJ/x1xIf1nfqGpbO5YmaebNdumR8Wdu1q8Omv
	7FkjEs6LfDiP9X2NEHQXqxZhxfDWHO8F9Igm42anFOIBQNlyx0jTTnQ==
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bdcf8dc30bmr336332745e9.27.1798492685986;
        Mon, 28 Dec 2026 13:18:05 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm575783645e9.1.2026.12.28.13.18.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:18:05 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alastair@d-silva.org
Cc: wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	sboyd@kernel.org,
	ulfh@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	jbrunet@baylibre.com,
	p.zabel@pengutronix.de,
	junhui.liu@pigmoral.tech,
	andre.przywara@arm.com,
	linux-sunxi@lists.linux.dev,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: allwinner: sun60i-a733: Add MSI-Lite power domain nodes
Date: Mon, 28 Dec 2026 23:18:03 +0200
Message-ID: <20261228211803.467648-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220222937.3460442-5-alastair@d-silva.org>
References: <20261220222937.3460442-5-alastair@d-silva.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Alastair,

I tried the series on an Orange Pi 4 Pro (8 GB, Rev B). The domains and
the clock tree work, but it's worth knowing that anything behind
MSI-Lite0 has to reference the domain, otherwise it stops working.
mbus-msi-lite0 is only turned on by the domain now, and it ends up gated
after boot.

With Jerome's DMA patch (dma0 node as posted, no power-domains) on top:

  0x020025e0 = 0x40000000
  dmatest: dma0chan0-copy0: summary 20 tests, 20 failures

Same kernel, with only bit 29 of that register set by hand first:

  dmatest: dma0chan0-copy0: summary 20 tests, 0 failures

And with this in the dma0 node instead:

  power-domains = <&msi_lite0>;

the domain comes up on its own and it's again 20 tests, 0 failures. So
the DMA node needs that line. I think the DMA binding also needs
power-domains added for it.

Ethernet is similar. With Jerome's v3 driver and a gmac0 node of my own,
opening the interface fails with "Failed to reset the dma". With
power-domains in that node it comes up and links at 1 Gbps. I don't get
any received packets on this linux-next build, also with
clk_ignore_unused, so that's something else that I haven't tracked down.

This is next-20261218 plus posted A733 patches. I haven't run it without
your series, but from the code mbus-msi-lite0 isn't critical there
either. I only tried memcpy on one DMA channel, nothing with SPI or the
crypto engine. SD card reads were fine.

For the series:

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander
