Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864680;
	b=fj1+MfO8CCXmMNmfPQppjjUK7xCYutVJe/TXY9DLsiBNaGKzymdWH40EdFetcE3XtH1F
	 7uAi1s9mlaigD9MtTOlAfToF9YixqTCt5AhcRQR9pP/qDGt7FltFspLkLMm3GXEp1CszN
	 CixpVDZp0dTsU3bqClq7mry5Z9vEgL/hMkD9FaVxNxZvLwdqRmwBapW35PTVgbR1pcObN
	 B3MAkGnw1EZoZVMJEaAlmy5UcaotNXo21FTzoSeB+CJm9HRmkCt5up9RLHThDvEMtQVx+
	 F8RZdBgpWHXkkFLd0JrJ2O9Na8MBKR7Qa77ox6rDKzHv98u4kSikPNg1lvvEBrtzdZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864680;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5MivPVNoRikgF/tLUnWHdXc3sT7+ZK8jGu6rOl20eyo=;
	b=B7zjNelPEobs71vBoEmZXdWclQG5ni/WOkJYxkjPCAbmbvXF5fYRdI99PfX3he6JEm5w
	 y03o6swwPHaIMWf1pLb+voa1qlE8zrvFsvWmGzAbNQbOZUIPiUkz7tkZ81dW2ZzqYWJqQ
	 0YB6ZTFWSIPvYqQaKdFIWSPP0wHJSlUeTvD+CIxFOJ2YvFWU6JMZkyIINmOlSnSrZ4Aqm
	 Iq4Wrg7QhEZ+3DIhBiVLWqJDokiRZIbTlSCp6nMSQrWIqLsBG54xb7QxhFIFfZ+eUS7Xa
	 Rokxj1Y0Ae/4Xmh08+BIjjGR5JkD90vg9LxDmHLN/7Cr9rG3xI2PGbJ6T5yUhpEVY8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Sns/DF7O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975D4606A31A;
	Thu, 10 Dec 2026 01:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sns/DF7O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C16CD1F0092B;
	Thu, 10 Dec 2026 01:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796864680;
	bh=5MivPVNoRikgF/tLUnWHdXc3sT7+ZK8jGu6rOl20eyo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Sns/DF7OVvANei86mcj0N+YEZLRruVH3ASvsXtLT+awAOh/AlZw+2x3bEQ4shKWRo
	 C+q6rehPYVrGcUQ743TT3BG7Dc+CF+3ltRsQfRfoM34O2R5LWjsukEXkeQJlr+ygqp
	 AmJiFDylJJbVlUWlUIwy8CQkkZngreqYiN++WJYMVhJjeU3luI34wE7McEu0ZAQCGg
	 ySdl8yL2/eLXQ5LaYZBhwpd0Ie45HZGvs1TkzdqVzCOjaYvpcNBGROHVXhEDyxHbzV
	 0A2jLSZ9l9HKlCZ64U0ePt4DbngtjqPz0ySDy8nkjP+Whcr5RhNUQ9hoyDqtNWJ2Wv
	 FWScseHY3u7uw==
Subject: Re: [PATCH net-next v11 1/5] net: phy: move irq_suspended and
 irq_rerun out of the bitfield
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
Date: Thu, 10 Dec 2026 01:04:38 +0000
Message-ID: <179686467832.3148.5914697008573848831@kernel.org>
In-Reply-To: <20261207-b4-phylib-mac-pm-irq-v3-v11-1-599e85d37092@iav.lv>
References: <20261207-b4-phylib-mac-pm-irq-v3-v11-1-599e85d37092@iav.lv>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message does not fully describe the race this commit
  fixes.

--

net: phy: move irq_suspended and irq_rerun out of the bitfield

This commit turns irq_suspended and irq_rerun in struct phy_device from
bitfields into separate bools. phy_interrupt() sets irq_rerun without
phydev->lock, and a concurrent read-modify-write of the shared bitfield
word can undo that store. The code change looks correct. The comment
below is only about the commit message.

> irq_suspended and irq_rerun share a word with link, autoneg_complete
> and interrupts. phy_interrupt() sets irq_rerun without phydev->lock,
> while other paths write the word under the lock or without it, so one
> read-modify-write can undo another. A lost irq_rerun leaves the PHY
> interrupt disabled after resume.

[Severity: Low]
Could this description name the writers that actually race with
phy_interrupt()?

In the base tree, struct phy_device has every adjacent bitfield from
is_c45 through irq_rerun in one memory location. That includes
suspended, suspended_by_mdio_bus and wol_enabled.

link and autoneg_complete are unlikely to be written in this window.
mdio_bus_phy_suspend() has already called phy_stop_machine() by then.

The stores that can overlap with phy_interrupt() are in the suspend path
itself, after synchronize_irq() has returned and the line is still
enabled:

drivers/net/phy/phy_device.c:mdio_bus_phy_suspend() {
    ...
	if (phy_interrupt_is_valid(phydev)) {
		phydev->irq_suspended = 1;
		synchronize_irq(phydev->irq);
	}
    ...
	phydev->suspended_by_mdio_bus = 1;

	return phy_suspend(phydev);
}

phy_suspend() then writes phydev->wol_enabled and phydev->suspended with
plain stores, and phydev->lock is not held for either of them.

The race also goes the other way. If the IRQ thread's stale store of
the word lands after suspended_by_mdio_bus = 1, then
mdio_bus_phy_resume() takes this path:

	if (!phydev->suspended_by_mdio_bus)
		goto no_resume;

That skips phy_init_hw() and phy_resume(), so the PHY could stay powered
down after system resume. This is a different outcome from the lost
irq_rerun case the message describes.

Whether the whole word or only a byte is rewritten depends on the
compiler and architecture. arm64 often uses 32-bit container accesses
for unsigned bitfields.

The patch closes both directions, since irq_suspended and irq_rerun no
longer share a memory location with the other bits. Would it help
stable backporters if the message named suspended_by_mdio_bus (and
suspended/wol_enabled in phy_suspend()) as the concurrent writers, and
mentioned that the PHY might not be resumed?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-b4-phylib-mac-pm-irq-v3-v11-0-599e85d37092%40iav.lv
