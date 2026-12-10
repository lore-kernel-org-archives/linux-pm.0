Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864684;
	b=UEn2SYSf9NKfiqj5A9Xw5h+fv1UqZ0XTw3yXI0OnDDdERpN3BwhkeVkg3hDXVqJMNAkh
	 atXvRn6Nrbj3dB9T3HxOUzeC7jCod5mQF3F05iYM1wyo/q38unwz2ZIgw4ItYtPbbWPbZ
	 LXGqHn06kwReiNnx/+GDBjvrpy4oGbMnFj71bB88gJzeZT2fldzIT49zHz01A+Mr6n8L/
	 ut9ibSFl6K2Jk4GYsxwL2n78UC2GYDD5Nug76nRXvLvfN6Dh318Hd1GB0dPlrTAK5Hiax
	 nFeNFeE3pf2NM25WECQrV3QCfZ8APqz+5RO7yhT697R+7H7bmGl7K0JRZa50YvZCPIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864684;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qU2FZAs7jNmhjwhloAeK9+qwk2/XUUpJoQb1sK3i8/4=;
	b=lbyMvnvRq0yCIB6ZF7cgHadiT6KWFrRvg0TV+c4vKckVtOIKReEuBb7z0yPqccJsYRsV
	 P2b0z7xNhgA8hjaZubu0+qG/IRgh90TwPy9zmdBmEqjOUi2/suKqHlIdEfcGQLQDpJ+xH
	 lbYyzKjetLbOp7GeXquH35K9E0UqyjFKf8ZjR79U+gbeZNegCv83mFyfhHSIZ8dRaXUzT
	 53M/P9C27+ddfei3odOCwrUqOLDc/sWocWFMawmvFPjRdvL8HDmJTFg06aBNTQc6g3Ksp
	 hu2KpC9bLMhJQv8xlJ7AIE44U93px1juEXTHJkUDnbOyU0B19ajuHHdbJBmpXoxzKQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GkzbUK0G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2560A606A331;
	Thu, 10 Dec 2026 01:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GkzbUK0G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0FF01F00A12;
	Thu, 10 Dec 2026 01:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864684;
	bh=qU2FZAs7jNmhjwhloAeK9+qwk2/XUUpJoQb1sK3i8/4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GkzbUK0G7vSp8MP1Kd/9ZAgiPeSTQIhkp2F0THS53lBxx1roqg+8g84TrWXKsiQsT
	 lQnlNC867ilx36ZnEIU7dVI3j54helkPdpsb64JzSAiBK1SJ5MQnLSB3qEaoH8Jb9H
	 Zamroxk0LVqTa0op+GHal+9mtvOarO5mUmSTSv8kcLh/uhfQkkPwpRC2Txzm0B5ZSQ
	 Z+WBSfW12aZkUq97lQUpLYP9AeAE9hBbBvWruP8U1PfP114yRnE3B0MG2pvvUCHQ8s
	 QczGuGKzKaVtfhT4iXYh+SM4QpWmhyL1Fq3w8MxbaYemEVv5Hag46T8Oy5q7JQfopo
	 o5cZaBy2Y36FQ==
Subject: Re: [PATCH net-next v11 3/5] net: phy: stop postponing PHY interrupts
 when phy_suspend() fails
From: netdev-bot+sashiko@kernel.org
To: iav@iav.lv
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 tglx@kernel.org, linux-pm@vger.kernel.org, maxime.chevallier@bootlin.com,
 lukas@wunner.de, rafael.j.wysocki@intel.com, wei.fang@nxp.com,
 niklas.soderlund@ragnatech.se, paul@pbarker.dev,
 florian.fainelli@broadcom.com, opendmb@gmail.com, Thangaraj.S@microchip.com,
 shenwei.wang@nxp.com, Haoning.CHENG@cn.bosch.com, willemb@google.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 01:04:42 +0000
Message-ID: <179686468219.3148.2414302734350991211@kernel.org>
In-Reply-To: <20261207-b4-phylib-mac-pm-irq-v3-v11-3-599e85d37092@iav.lv>
References: <20261207-b4-phylib-mac-pm-irq-v3-v11-3-599e85d37092@iav.lv>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new error path in mdio_bus_phy_suspend()
  (drivers/net/phy/phy_device.c, the `if (ret)` branch after `ret =…

--

net: phy: stop postponing PHY interrupts when phy_suspend() fails

This patch changes mdio_bus_phy_suspend() so that a phy_suspend() failure
is handled. On failure it undoes the interrupt postponing and restarts the
state machine, since the PM core will not call the resume callback. It also
sets suspended_by_mdio_bus only after phy_suspend() succeeds.

> diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
> index a608910a2eb62..ca9b7bc4e06a9 100644
> --- a/drivers/net/phy/phy_device.c
> +++ b/drivers/net/phy/phy_device.c

[ ... ]

> @@ -385,9 +386,20 @@ static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
>  	if (!mdio_bus_phy_may_suspend(phydev))
>  		return 0;
>  
> +	ret = phy_suspend(phydev);
> +	if (ret) {
> +		/* The PM core skips the resume callback of a device whose
> +		 * suspend callback failed.
> +		 */
> +		mdio_bus_phy_resume_irq(phydev);
> +		if (phy_uses_state_machine(phydev))
> +			phy_start_machine(phydev);
> +		return ret;
> +	}

[Severity: Medium]
This failure path restores phylib's software state. Does it also need to
undo hardware changes that the driver's ->suspend() made before it failed?

Since mdio_bus_phy_resume() will not run, nothing here calls
phy_init_hw(), which re-runs config_intr, or __phy_resume(), which calls
drv->resume.

Take dp83867 as an example:

drivers/net/phy/dp83867.c:dp83867_suspend() {
	/* Disable PHY Interrupts */
	if (phy_interrupt_is_valid(phydev)) {
		phydev->interrupts = PHY_INTERRUPT_DISABLED;
		dp83867_config_intr(phydev);
	}

	return genphy_suspend(phydev);
}

dp83867_config_intr() writes MICR = 0, which masks every PHY interrupt
source. genphy_suspend() then does:

	return phy_set_bits(phydev, MII_BMCR, BMCR_PDOWN);

Suppose that MDIO read-modify-write fails. Then phy_suspend() returns the
error, and the new branch unmasks the host IRQ and restarts the state
machine in interrupt mode. The PHY's own interrupt mask stays all-off, and
phydev->interrupts stays PHY_INTERRUPT_DISABLED.

Would link up/down events then be lost after the first state machine pass,
until an ifdown/ifup calls phy_start()->__phy_resume()->dp83867_resume()?

Before this patch the PHY was also unusable after a failed suspend, so
this is not a new breakage. The -EBUSY WoL return from phy_suspend()
happens before drv->suspend runs, and this change fully handles it. The
gap is only for drivers whose ->suspend() changes several registers and
fails partway through.

Would it make sense for this branch to also reinitialize the PHY, for
example through phy_init_hw() and phy_resume(), or should drivers be
expected to roll back their own partial changes on failure?

> +
>  	phydev->suspended_by_mdio_bus = 1;
>  
> -	return phy_suspend(phydev);
> +	return 0;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-b4-phylib-mac-pm-irq-v3-v11-0-599e85d37092%40iav.lv
