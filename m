Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797450314;
	b=rdoXwdsn7Hn+Nt8+QrBbxn0YpCL+raRxDSAyIpl/Tu9jgudqOpzTE2nYGqTdpLETheSc
	 iV2cxeZf++kVj39jZw2cTKJrthyswyzTRly7/32ZiTPDoqx4nu4oGdE2ca0A8GiM/UUXY
	 wl2zXEcdheUHN0iVVywH/vuDpaGq/heKof+jpZvgtucDz6DWC5OByImSE7JQYWEn+6nev
	 2AQnfy/SHglk+eOLYVsyn/mlX8ipmdeaiOKiyxZTtGyV1/kV31pZIO2uGXD+EYmwBD3ZX
	 Z5m7GhutZHIARGm+/3lYJgrpIlxh26WpOC85jm3Ma4AkuHfqv+7UrdpFggJJA4VuTEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450314;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/AZjXi1mF5LO4N8BdA4H8qyjVmwYCs6NOVLIh4qfW2I=;
	b=DizKN4Ime38M1R+58X8xyotM1UhVEnYKjVRr7RLsCLEPIVdnmSBEnvcUqh0IKWpGJnsC
	 siIn7/7mjaVH+b+6/hHUlblbmgnT3rVxcaU62kB5+zIfL2egcX40Nv+LtCbONJN4hvEU6
	 xaYogZnDDPNeG0KrWasHj/1Tmymqeu2bl3M3oDz1ydgWMKLyga8s2r17JbWxmEp21lhAL
	 D3vpDHOH1GcyF5/YKCiBjRPbqnXviMjwFLKVcoqU4FRlnJ+/mlb8MwjNfdogW7vQIlNAC
	 k4FooJjUOEU0UBSI2Sx0TRX5ATssn9YZim3gwHpua7mDEFK1/VyqnnOn5zqYIoadO3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=JtuehkgH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.15
Received: from sender-op-o15.zoho.eu (sender-op-o15.zoho.eu [136.143.169.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A6B606A320;
	Wed, 16 Dec 2026 19:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A6B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=JtuehkgH
ARC-Seal: i=1; a=rsa-sha256; t=1797450263; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=HJHEUij/2Dus+qlAsx7+ROkiJHFxeA8bk+bX+Ef6IWkPqJKHgG+JG63uIlPphut4ZFf9Q25OSmQnE7Qm/ZeMsP4TlrGMQ1velDDFULXNdSC32Zip+U268I6xD9P56Xf0MFMS4isoJlm8Gy1NNKRy7Zslep3xV9zuXtraWnkJKEc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797450263; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=/AZjXi1mF5LO4N8BdA4H8qyjVmwYCs6NOVLIh4qfW2I=; 
	b=IyJLcR5kUZMS+V7CS9SirOLu8p8x2TLHYidfZrz+mz3TK3T+BuTNWcL0prmJxU2YZ/ADGB00wGBO5yxdiS8YPJwdpuSp39U5tHN5a3pk9FeFOHvE4A+9KLt7GIeXzCJzUiiRRB8Qg8/Pj0kyPNTVZQZyl7e9jpiXiqh09QiTzwQ=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=JtuehkgH6vXTGjlsaLfdzriP5hC1jbL4r7OADUKoVpnE+3tL1gV2xs08ILGkwUAdBH9dmnDas9dYSWQnMNWjOWQc+h2sfdkBbdGfTrFkb8Ja4rqkPQOTqo7XlQfXNQxCiuNnxOBNG321zbImxOmqIHoUkxZn23U18nD0YpaYzRo=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=/AZjXi1mF5LO4N8BdA4H8qyjVmwYCs6NOVLIh4qfW2I=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797450261950825.8685722420456;
	Wed, 16 Dec 2026 20:44:21 +0100 (CET)
Date: Wed, 16 Dec 2026 21:44:19 +0200
From: Igor Velkov <iav@iav.lv>
To: iav@iav.lv
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Thomas Gleixner <tglx@kernel.org>, linux-pm@vger.kernel.org, Maxime Chevallier <maxime.chevallier@bootlin.com>, Lukas Wunner <lukas@wunner.de>, "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, Wei Fang <wei.fang@nxp.com>, =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, Paul Barker <paul@pbarker.dev>, Florian Fainelli <florian.fainelli@broadcom.com>, Doug Berger <opendmb@gmail.com>, Thangaraj Samynathan <Thangaraj.S@microchip.com>, Shenwei Wang <shenwei.wang@nxp.com>, Haoning Cheng <Haoning.CHENG@cn.bosch.com>, Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v12 0/5] net: phy: postpone PHY interrupts during sleep with MAC-managed PM
Message-ID: <20261216-214128-re-72cbf9ae@iav.lv>
In-Reply-To: <20261214-b4-phylib-mac-pm-irq-v3-v12-0-8fef3c4163a2@iav.lv>
References: <20261214-b4-phylib-mac-pm-irq-v3-v12-0-8fef3c4163a2@iav.lv>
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

On Mon, Dec 14, 2026 at 21:06 +0000, Igor Velkov via B4 Relay wrote:
> Tested with v11 on net-next d61ae230f2f0; v10 on 7.4-rc5 gave the same
> results in longer series:
> - Helios64: without Wake-on-LAN, 5 of 5 s2idle cycles suspended and
>   resumed; with it, a magic packet woke the board 2 of 2, and under a
>   flood of magic packets a postponed packet aborted the suspend 5 of 5,
>   2 of them after the interface went down and up.

This misstates the test setup. The kernel carried downstream patches:
the Helios64 PHY interrupt in DT, and one that keeps the Rockchip GMAC
powered with Wake-on-LAN enabled, so the Helios64 WoL results were
taken with MDIO alive. Please drop v12; v13 will correct the texts and
rerun the tests without that patch.

> Not covered: closing or opening the interface while the MDIO bus is
> powered down; races with other users requesting or freeing a shared
> line;

v13 will also describe the shared-line case Sashiko raised on patches 2
and 5 as PM ordering, not a race.

pw-bot: cr
