Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796341398;
	b=vF7xGvUasSTM9e4OhWp1W7kx8yeZmR842TxVw/HC+XEHRl/XouQIOng66IK47cLgtCsu
	 D7qfwSyV9s56U4Z8SCnVOqoTGOxvQ3flgKpQhp43c2Lk/5DbWaW267kYiC9/QsoNNgCjS
	 jA6sYKEQaZfwJR4+LgALRTVF+w2+P7mykPkdOF2H5yTCuGbdKf6W0T8Gc74dqGxqsel2i
	 flT0nY8ZdGejENEvS1pZo+hA/GZsXVlTorJLWGVx/qWbIuusru0sos/k78hdjUjJXhKXo
	 AuCrkHaUj65/UdhUMeGHjyHwzwqQvaLinSXQTHh4DCgAzH6C2ybvYg1yNVfE8pFueXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341398;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=8qUiNqRDTTeG9glRhfh3cc49GDSMakDjMz1EiZFqdug=;
	b=kF2XOpYxxR+ikfsLkKuQ1+Dp88NN+iQ2MLO1dMWzvF+vWRTVvJ1/3lVHnF+7bIEotOjn
	 VJpMTxuun52Im0ripElqwNvSJm20M9D4woZ2eS17nyDpCn0WSl93MX9mZawlIgsxmtE24
	 r2NXmJ2eVLnJhYCy8VeH2liPb6U377zo6gFREbxU6dwidIP0wkd5G5ttOnleIvd4rfM9R
	 D1JV1G75bYeJdsI21GXhYvHDR6FumEcTxQBfLq1AFqiptKfdOqy7YOosdakLk8c+5ggIx
	 SukSKm+MUALUVmj/rJqBZWxCP1CYy9PO/XoDm/cZjOsJGpXqlLAUYeSDfGmMil2t2JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iav.lv;
	spf=pass smtp.mailfrom=iav.lv;
	dkim=pass header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=IHAsPB26;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.15
Received: from sender-op-o15.zoho.eu (sender-op-o15.zoho.eu [136.143.169.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72FA6606A322;
	Thu,  3 Dec 2026 23:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72FA6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iav.lv
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iav.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=IHAsPB26
ARC-Seal: i=1; a=rsa-sha256; t=1796341322; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=kgQuY3qpiOBvToP8EAT9yDApttsxGEqKxSBENhcSXFM5F7O0YQROLnDf47/KSX3GnUkx9PIkBklanKC9dxtSSF8B9/87ZgsG5GO+FvGW5Z2nzy7M02hx49nTVg7BvwPbhL6TqxETRVCmcNbHzlHcc3DdH2GfneR7/4UicMyjQd0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1796341322; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=8qUiNqRDTTeG9glRhfh3cc49GDSMakDjMz1EiZFqdug=; 
	b=gLb/AWJ+0kX5mgaa1D3hV4TgwNTrHI3SR1M95nPJqfVI8FQNqQe4i1M8vV9Bqy+U0/1PfnU0BjOYXvDKClUYRi6uvHpQJXq0/7FeL8io2UuQLjAJwaSZQs0kgliTSyFU0ZG4k3N1dDcFXtbKPNWWgVB5sQCv1+SFggidLBnCYJg=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=IHAsPB26KuOw6+yjSuf4fG/PDxnQYYd/7Lq0yRAbDHHWdBMpYzzOxEgIYH0asWsVxW41YIe3Sg9YpBH8UkJKUS8Gs7s4k2MyaT6M8RKCa4queqncT3Ppnav9jy2zZ7I/qkD23MH2fKRpwIOaKC3zhl3wYj6sxy0fkbXoxxEOuYM=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=8qUiNqRDTTeG9glRhfh3cc49GDSMakDjMz1EiZFqdug=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1796341320177932.2691741071943;
	Fri, 4 Dec 2026 00:42:00 +0100 (CET)
From: Igor Velkov <iav@iav.lv>
To: netdev-bot+sashiko@kernel.org
Cc: iav@iav.lv, andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 tglx@kernel.org, linux-pm@vger.kernel.org, maxime.chevallier@bootlin.com,
 lukas@wunner.de, rafael.j.wysocki@intel.com, wei.fang@nxp.com,
 niklas.soderlund@ragnatech.se, paul@pbarker.dev, florian.fainelli@broadcom.com,
 opendmb@gmail.com, Thangaraj.S@microchip.com, shenwei.wang@nxp.com,
 Haoning.CHENG@cn.bosch.com, willemb@google.com, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v10 5/5] net: phy: postpone PHY interrupts during
 sleep with MAC-managed PM
In-Reply-To: <179632987837.3146.12860767392112121060@kernel.org>
References: <20261202-b4-phylib-mac-pm-irq-v3-v10-5-2f938d473f17@iav.lv>
 <179632987837.3146.12860767392112121060@kernel.org>
Date: Thu, 03 Dec 2026 23:28:28 +0000
Message-ID: <179634050835716.phylib-v10-sashiko@iav.lv>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

> Can this condition ever be true when phydev->irq is a nested-threaded
> child, such as regmap-irq, an I2C/SPI GPIO expander or a switch irqchip?

No. The cover letter lists this line as not covered. Enabling it in the
noirq phase is not safe: enable_irq() goes through chip_bus_sync_unlock(),
which on regmap-irq writes the mask over I2C or SPI.

> Can this enable_irq() abort every suspend with Wake-on-LAN on a
> level-triggered line?

Yes, the level-triggered case in the commit message: the PHY driver has
to restrict its interrupt to Wake-on-LAN in its suspend callback. I have
no such hardware; bcm54xx_suspend() is for a separate patch.

The two Low comments are right; I'll fix them if there is a v11.
