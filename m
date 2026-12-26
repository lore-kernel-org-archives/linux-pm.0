Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.46.175.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251506;
	b=IX2vZsenFfxZ/kJUVo7PDbwz3VjLglDaKxqCaAn9XfrJ7QOutBIItW5H0JE/anh8YbBd
	 9SlArO8mkAiXwFXULl7XH3bYr9Ago2t+Z7X7FX8EUMnS7LrxBPplgndx+CrdlBoxAISG+
	 WDeJBI+8leJjkZREqfj7O2xq9manp70UTBkJwWssmBjczQSoPN8zQNas86KwGGiTusPPz
	 5sU+gkMaFcZhsIuKyXbjR0ahfFo2ThRjY+rdA9EPC9s1kYpdkhaJ+rp7/20MEo+/TP4kw
	 JyDfGk83LbtA5aj24ZuOL89bDTOfJxb42vImR1fLUyS5VHYoFObAbgT7dn4AbVFBhlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251506;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=/316ZFHaqCGmezNsbXCZrt1zC3ALaSfe4W86lHnvCKg=;
	b=3gYzuDFq7G3LRN5hnCE/lVqk3iZFcLhDsTtLdaryITeI7xWBI0P8pDqO+q2cTxMT/qc8
	 96bUoizVWTQ1D81lLWDWWlRkoWxy/Yzo+Ky2WoP3FfZ5O0e+K9vxVNHo6mNV2WTO7UhJT
	 cip5E0iQC8lobRQhkEdSChTdOyi5I2O/T0hBLVP8WJptPGou320ZY67rp3r2dDsfyX4Bh
	 skHRjK7jJIdNFcQ1b2A4Qx7RWW77BsD5ZuiPrp6s3rstbgcR64aMGE9c+3wsNhErdzjeM
	 45L9lYRGvaeAYEgRFzkPvy5G70LFgWUObEuRKfUS887Qo8xQ/knEqHQjkVgeztDyaXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucidmail.xyz;
	spf=pass smtp.mailfrom=lucidmail.xyz;
	dkim=pass header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=AajPhV8q;
	arc=none smtp.remote-ip=78.46.175.68
Received: from mail.lucidmail.xyz (mail.lucidmail.xyz [78.46.175.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E86606A31F;
	Sat, 26 Dec 2026 02:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E86606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucidmail.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lucidmail.xyz header.i=@lucidmail.xyz header.a=rsa-sha256 header.s=dkim header.b=AajPhV8q
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 443BE17803E;
	Sat, 26 Dec 2026 03:18:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lucidmail.xyz;
	s=dkim; t=1798251502; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=/316ZFHaqCGmezNsbXCZrt1zC3ALaSfe4W86lHnvCKg=;
	b=AajPhV8qGyvFtxrd2OumPT4WWAqtoePJ/aHLexMeSL+IahaMHZ1beOPnDA714ea/rPvnVV
	BEduVCDyoqcBUZMcsLRRyL2XAbj2DpU/ldGy72EWs36ne9wULJj5xJcVWN6Jxg/lusQku0
	E/lslWEkU9Nsvl4J82UR80T6dLtIvy5+Wgr5kUu1UM5lu+9s63LDZ24Nu/beY2Zj7S3m2O
	5Or/Pvhq3R/2qDJ0p+TlwEFqJmURyn+Khgg4CHPa79quk0nJFUwhs0gbX0LjtMhm2A0kn7
	1SXT9g8fgtf6oZZSSZ2EOkt3ze0L/jK4S7ZG+eUdxq7UEaAVQWXI7uhIdO7mOg==
From: Leonard Widler <leow149@lucidmail.xyz>
To: Rajan Yadav <rajanyadav0307@gmail.com>
Cc: Andre Przywara <andre.przywara@arm.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Yangtao Li <tiny.windzz@gmail.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Cody Eksal <masterr3c0rd@epochal.quest>,
	Paul Kocialkowski <paulk@sys-base.io>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/6] sunxi: A133: Add CPU speed grade detection and OPP table
Date: Sat, 26 Dec 2026 03:18:15 +0100
Message-ID: <20261226021815.451136-1-leow149@lucidmail.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261118-a133-series-v2-0-8bcec9c9aadf@gmail.com>
References: <20261118-a133-series-v2-0-8bcec9c9aadf@gmail.com>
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
X-Last-TLS-Session-Version: TLSv1.3

Hi Rajan,

> - A133P: the TrimUI Smart Pro (an "A133 Plus") stock kernel selects a
>   grade named "c0", which neither vendor table I have contains. I found
>   no published table or selection rule for it, so the A133P is not
>   covered; it can be added when such data appears.

I have a TrimUI Smart Pro and can provide both.

Selection rule, from disassembling the stock kernel: if the marking ID
(low 16 bits of the SID word at 0x00) is 0x8000, it uses c0, regardless of
the bin. My device reads 0x8000, with die revision 6, and the stock kernel
logs "using table: c0". If I read patch 3 right, it would treat this chip
as a normal part and use one of a3-a6.

The c0 voltages, from the device tree of the running stock kernel
(target, min, max in uV where it lists three values):

   408 MHz   900000
   600 MHz   900000
   816 MHz   900000
  1008 MHz   900000
  1200 MHz   937500  937500  940000
  1416 MHz  1020000 1020000 1025000
  1608 MHz  1100000
  1800 MHz  1180000 1180000 1187500
  2000 MHz  1250000 1250000 1257500

There is no 1320, 1464 or 1512 MHz in c0.

I use this table up to 1800 MHz on my device, with a 7.4 based kernel. It
passed short load tests with checked results, but no long-term tests. I
left out 2000 MHz, because 1.25 V is above the 1.2 V recommended maximum
for VDD_CPU in the A133 datasheet. I haven't found a datasheet for the
A133P.

The CPU supply on this device is a TCS4838, not the PMIC. It has 12.5 mV
steps, so I had to allow 1025000 as the target for 1416 MHz.

Would you like to add this to your series? Otherwise I can send a patch on
top of it. I'm happy to test either on my device.

I used an AI assistant (Claude Code) to analyze the stock firmware and to
draft this mail.

Thanks,
Leonard
