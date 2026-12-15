Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.199.235.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318633;
	b=hP/8mjhd0vXPoLJ5nI49Bp5n/W+rSBH463mXmuOHG9SD046K6rYXcIItzSjJ/okWIXoC
	 kjH/UQu82NWSIYJGBUPO/D77Dp55GPfqrZk77VWzQZk28OeCEi5ZuJmP4L+tPI9CsH14r
	 +jVKBFp1+EIkJmH5qckjvqqUt7+77yZ8a9Lgnc67G5lkumR+0x30WzsnxGr+O+HE8zi2c
	 DJNWdoV4LzGQM4flJ5gRAO7yNk+NMNWevwe9ogmO6ALUf3cmnzuFoNkxEaKQu2ya0Aa17
	 5faOmLph9rK4x/s7BXVGvrmotAQPolqJrqoHcM1jC6T+GpUU4jiYmiC1vp399Cc47zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318633;
	h=DMARC-Filter:Received:Received:DKIM-Filter:DKIM-Signature:
	 X-Virus-Scanned:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kpNLWwDLIVMUvlxTyO9GA6bzJCCaLbycAEERSb0RNPs=;
	b=hiqFszTC2yEkZh3ucE9CJ38KySCxuNP29xrY/7HIDi5D+TD7ROmtlzXCbvZqIK+wu3Z0
	 8357tKkuEG9Y1s7+wlsPsLyAKZWE3lQKt1w5qWTFaZPHPx0dNNvTJpRO3sRBrzRtswJDJ
	 kMuB/yZbM+SMDxnpppA9ePyFjE8VkhzN+MxXZh90ra6iycJVW8NobmE7VSj59pBJ/owoJ
	 /hanbof1cyBNTX7T/ANJI6Le6FJ7c1nXGMdJNw1ntKwPspU8u+MNFrL3aXJWof02NgDv8
	 Gpr+2ACqN3IqVOPyQxWkD1pZAT1HMyS7/G7uTr9RPhDwfReUAgMqUXsIzc2yJFYEX0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cirad.fr;
	spf=pass smtp.mailfrom=cirad.fr;
	dkim=pass header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=T++uAg6Z;
	arc=none smtp.remote-ip=194.199.235.221
Received: from retz.cirad.fr (retz.cirad.fr [194.199.235.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A32606A31D;
	Tue, 15 Dec 2026 07:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A32606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cirad.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cirad.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=T++uAg6Z
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id DD83A20D17EB;
	Tue, 15 Dec 2026 08:10:24 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id B6B7F20D4CB7;
	Tue, 15 Dec 2026 08:10:24 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr B6B7F20D4CB7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1797318624;
	bh=kpNLWwDLIVMUvlxTyO9GA6bzJCCaLbycAEERSb0RNPs=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=T++uAg6Z6CffKTrckKyCcDVv2RH24r9BjHSr0geo9qxomqVAbAJDcbiRAiyLk7FyV
	 zpKnR7AeeY6Xe9vNYq5cxaC3NnSEzxYbeydMLrQAkOGoKZvYf1/oZf3SwBcaykBuTC
	 Ws70tmIAtjKrv6bfG23T+IaxamWsvbb/nBzF2Og7uvoiFVGD5xsIZRFeiwRcqOb2a1
	 OfBxN7MiYewsQzyZR6IiAWNzDlyRnItYqpyRHa1nZNYYcusUvEan4AXDMDbvaD8nMg
	 2Vv1fSmqtFkVw5cuRaf40q5qoyQhJq7ZQX5GVKHIusXeF/oMafFKh2p6z51KsgWaKr
	 FujaptyidLLHw==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id Ogd6j9NY3kxL; Tue, 15 Dec 2026 08:10:24 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id 0A66620D17EB;
	Tue, 15 Dec 2026 08:10:23 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Yixun Lan <dlan@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Shuwei Wu <shuwei.wu@mailbox.org>,
	Andre Heider <a.heider@gmail.com>,
	Vincent Legoll <vincent.legoll@gmail.com>,
	spacemit@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-clk@vger.kernel.org
Subject: Re: [BUG] SpacemiT K1 (Orange Pi RV2): crashes and hangs with cpufreq-dt DVFS, stable with a single OPP
Date: Tue, 15 Dec 2026 08:09:59 +0100
Message-ID: <20261215071001.1281091-1-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214095908.40719-1-varadi@v-m.hu>
References: <20261214095908.40719-1-varadi@v-m.hu>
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
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 10:59:08AM +0100, Imre V=C3=A1radi wrote:
> - Has anyone seen this on other K1 boards (BPI-F3, Jupiter, Muse Pi)?

Not on a Banana Pi BPI-F3 (16 GB) so far. Mainline v7.4-rc6 with the
SpacemiT dt-for-next DT (same k1-opp.dtsi, cpu-supply =3D buck1), vendor
OpenSBI (SBI implementation version 0x10003, like yours), cpufreq-dt,
your "churn" load:

- schedutil, 60 min: ~945k transitions (both clusters), no fault
- userspace governor, random OPP on both clusters in a tight loop
  (~240 changes/s), 30 min: ~200k transitions, no fault
- schedutil + churn started 31 s after boot: 5 min clean
  (one boot only, not a boot series)
- schedutil + churn, 12 h: ~10.5M transitions, no fault, nothing on
  the serial console

buck1 follows the faster cluster as expected: 0.95 V up to 1228.8 MHz,
1.05 V when either cluster is at 1.6 GHz.

So either it doesn't happen on this board, or it needs more time or
something in your setup (the Armbian 7.3.5 patches, 4 GB RAM, the
board's PMIC/buck1 behaviour). I can run something else on the BPI-F3
if it helps.

Fr=C3=A9d=C3=A9ric
