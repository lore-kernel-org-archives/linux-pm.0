Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706263;
	b=znaN7Wv2Rd8hHAUIiBW86LXDIJ3IvXK+rWTblRIzkwPCFe927fjS+4khpLlhA/UBZpTx
	 clhe8aeAGeiWA1NgfW6h3Gwe3VeACo4QZfM9Tb9ODuE2Zx5yB7ob4TxsmhMe+zsYV7jn1
	 OAgsBZpfgKuIJgMVVqnZ7sTQWoZJsQRi7+v1XFF6ctWhtPtYydBFVaRYiEio943Rvw4Hq
	 l8AvtUBcSISQRx0LpI2q0NEAyRVXD1cHLe8iBUvp0OX1a0ZIT7zv//UGy6RYMCxqbrTg/
	 LADttVFXg4RHtf874/civ1HOKbpN1Ny2wZCTIiOPTy5gR8vcEv9ZdvG/xboC7rhoimg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=avJiIwoq9BOYfZqIXpFjCYmSRQ4e1InZMHEKvpSMXfc=;
	b=LMLe9nrEtr5Y38f5Ykj/Vlbh05nx5uOjikI6Ek8db5R9uIrUgkF4kEqJGhwAyEY1XzEE
	 MKWkAJpZOpbWrE9DYDqQRevI6COVrfNca38kjaLoUntDbdq3YgHS7VY6o6oGGUdHfnwtZ
	 gl7ewRdpbNyKpP/bShEM8NsXJRWMTAIOBnjpmQ0kV3YjYE0wWWL+hPTa1auivlE3J52gy
	 XVrbX1gfLf+Wzzv1N1Gi0zQirR7RaHJQPFKtzj3Y/sKbuSCXd8mDilNfgqCQI0c9pMly4
	 22DQGIlqv+fH9aUDf6rGD7//1EQv850II/1gfkeFz2thNBe7d2ZC/cFQJvytqJT6ynQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=i8shPStT;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53FB8606A332
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 18:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53FB8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=i8shPStT
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1015433f8f.0
        for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 10:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797706262; x=1798311062; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=avJiIwoq9BOYfZqIXpFjCYmSRQ4e1InZMHEKvpSMXfc=;
        b=i8shPStT+Tt9zl+Mh4mUBXLKFwROP2ZjqrXsaZ0zRtL+abhEbSoQB4v6Y6leLbfn6c
         Y+MZeTX4Id3dxFb5UimItlVuAK+/zNivztid+t56uCF3yn6YIkMnYBzxxlhH8POB2r0D
         6tlJqNpDj1XHd6+d8Jhgl1TTmK8ihpiLWxGNWxnMvF5jvbEmxRBOLl0WSbw7YqQAeQq5
         fevnleTOIV/QndGl1N6L71sdxkpLAO7KEmA815c3JSrxcs0rGIuFh1MXKFRK8Cl4L7Tt
         rmOyVu+uS37KXJLAJWmCb2c9k4L6DUrw3zdd7mqu75ArWLLc175rPzDH3UheZSCNkCAT
         hQpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706262; x=1798311062;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=avJiIwoq9BOYfZqIXpFjCYmSRQ4e1InZMHEKvpSMXfc=;
        b=yrj1ImuTquq26pdzb21ifcWT3ijMtP6tZp2tLHd+VoXKvEnQ5DW4kbaKPiEhe/AuzW
         sm4hoK42usOTXJN98JnakP6mF7wPSONZciMpM4jsPeMsRHL+1o1G6kFsHbiA1LNIoy5B
         8XUzcUtoNYHAVmNS+gSn0cQOglkD5O9SJwy/67qN8ppNQ7ObYV1IzjSemLjnyzs97Trq
         3W467EaQrwRjQoNIa7OFOZpJRLdEWH8/Oqr28sg3OXp18UVmaWEtdS3NChcRqoJzRNnl
         +lPZcMHLwXiqg0x1z8hi8ym9xtbr7GWDQFUGEH7Vv2A052sG3PMS67qUY7QNOawkyEW5
         M2eg==
X-Forwarded-Encrypted: i=1; AL+hErEa3Z+jy9od+dOqEzCOIBCHem/RHeDEAFMuVLXahdoEfktLYxv6QW4iAIVmLNfUV1aRa4W6hr2srg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFdRNMD1xA2AQhCgOqT+Frr+b1nqd307MW7TcofJNlPmUamZNAP
	YT9ms6d6WaHInjNOEugdcHPTmtZ1i5NgQft8wIXHIEDYIOvt+ZJSLAzVnKc8HiOOT5I=
X-Gm-Gg: AZFdTZcNWqECgYH3uHfLlzITbEHYx3FATyl/90YHmdkwmSp9GWthRku2dVVWRcJK5Z2
	19J6A2KG0rk8coFJrOmfx9TQ0rnvbmrGXS66LZallACPIaB7bfATcRpSB6KTZMxYaY6YrpfMX1G
	85bLsxNRAiKtykqAg1JeZcsRCc33ByLB0U3x0NovfeHKPKQWKlw7RonCxwGdQhrPLr6Kox0sUaf
	+EctgTepawtPac8WlRnsZCypJH0SYUBZNQGBhOU6MU2DaTKNhGUVfFKe2KRzni67iM/C2UpjdY+
	atQrltZfnjU8JkjQcjZUjnpFN0KwzUdx8haR1S/VwXX9zpFgn80anvhukByp+FHVKMdnDzxwbTD
	wU6OgdaCAsBRbRXuS2s/32sCwtyRIfXdPJTxGkrLaRHeKmqKeRyk26PiauBpGtez94V9rpXCevq
	crYLdA4sGTEvQowWDYYuWP0qH+9oQdRgu04YyQH+HFrveXNqlLFbO7pqANdOQTWyyvSXfHTDeNu
	m/LgAtPzdYFJ0JWlg65DZorA5aLjWkLRRpMnqNYbaGjp8bD7biLt41zieI7h5fBXvszbETN3THV
	/vBxbK53AgIqm9O2tZOJl/+H5oPbTYco7/QdD+A97W2loREHYbMhAmrkVLIdIJSNYcbzBiejY5C
	8BBi5S1D/hwUka/NA9SPAsuioeX3fi92pUIlg5NrSt0ZgQnNdZqw=
X-Received: by 2002:a05:6000:616:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4ee50514436mr8106506f8f.1.1797706260788;
        Sat, 19 Dec 2026 10:51:00 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a452sm5745413f8f.32.2026.12.19.10.50.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 10:51:00 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Shuwei Wu <shuwei.wu@mailbox.org>
Cc: Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Andre Heider <a.heider@gmail.com>,
	Vincent Legoll <vincent.legoll@gmail.com>,
	=?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Natanael Copa <ncopa@alpinelinux.org>,
	spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [BUG] SpacemiT K1 (Orange Pi RV2): crashes and hangs with cpufreq-dt DVFS, stable with a single OPP
Date: Sat, 19 Dec 2026 19:50:54 +0100
Message-ID: <20261219185054.96141-1-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215222341.64978-1-varadi@v-m.hu>
References: <20261215222341.64978-1-varadi@v-m.hu>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Shuwei,

Results from my board (Orange Pi RV2, 4 GB) with your series, as
promised. All runs are on my 7.3.5-based tree.

1. Your series, stock OPP table, schedutil

   - Your reproducer: no fault.
   - Boot series: 12/12 clean boots (6/13 without the series). So the
     series fixes the boot-time faults for me.
   - Churn load (the two dd loops from my last mail): silent hang after
     18.8 h. Same signature as before: no Oops or panic in ramoops,
     netconsole stops at the same point, then the hardware watchdog
     resets the board. For comparison, the stock table without the
     series hung after 14.6 h. One run each, so I would not read
     anything into the difference.

   During that run I recorded cpufreq and regulator trace events for
   20 s every hour (19 samples, about 0.5% of the run, roughly 2000
   switches to 1.6 GHz per sample). I never caught a cluster at 1.6 GHz
   while BUCK1 was below 1.05 V. The coverage is too thin to rule that
   out, but it fits the all-OPPs-at-1.05 V hang from my last mail.

2. Single OPP at 1228.8 MHz, 1.05 V, both clusters

   Same kernel without your series, DTB with one OPP per cluster
   (1228.8 MHz, CPU clock from pll1_d2_1228p8, 1.05 V), so no frequency
   or voltage transitions. Churn load for 48 h: no fault. The board was
   still up with the load running at 71 h, when I stopped it.

So far, then:

  fixed 1.6 GHz, 1.05 V                       48 h, clean
  fixed 1228.8 MHz, 1.05 V                    48 h, clean (71 h up)
  stock table + schedutil                     hang at 14.6 h
  stock table + schedutil + your series       hang at 18.8 h
  all OPPs at 1.05 V + schedutil              hang at 37 min

Both fixed frequencies are stable and neither the voltage nor the
1228.8 MHz clock setup alone triggers it. The hang needs frequency
transitions, and your series does not remove it on my board. With
Frédéric's clean 12 h BPI-F3 run in mind, this may still be specific to
my board or tree.

I am keeping the board on the single 1.6 GHz OPP in production. If you
have a debug patch or a tracepoint set you would like me to run, I can
do another 48 h churn run with it.

This reply was drafted with the help of an AI coding assistant (Claude,
Anthropic); I have reviewed the content.

Thanks,
Imre
