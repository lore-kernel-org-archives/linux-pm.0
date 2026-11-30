Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796022288;
	b=tM1NB8TwyAfl29MKMGbQpmcFKZXCJceApDr10ZwWbS3d6nTaGH2KJMxkZTRST3WZWQjs
	 uJhxkHmoZRTt8fFRcbkoEvNl5orZrPEkgLZjApRfQuuBJkGhFiX9dbJ1nPGz4wAM7ED0k
	 5mORZvfkrYIVv19WfYB6Cvznp0Z55XzQk2Gtjb5eaYLX979tanA6E4ICQjSvFWB3y6P0Y
	 nga/ougOzZ9lfCvBEmwL9Z6V8AgtTtDzDmMW0yNbABdZ8izlBsaLHKoDkdjlnWkJklDDg
	 l5ekhG9uyU5X52Ykf+rlWPHnJENbtf53tiEupFJ5xIjR9nnwp7AG3N854JYcZOTDI8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022288;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZUkxj060fNSRzkGNIQMGtir7UuqMH4GvHsp5MU4Rvxc=;
	b=cAFkNljzKdYtMrfwvagcYPANfS9KOoD1wXP1Osb3An98D5PkvrdKQ+CkFjWbh3zDyXUf
	 i2Z8xItYd48UVtyRaTxe/lwglAVVfi7rA5fcjFiYtYWGopus35XIISdi9XhmM2kBd6wA7
	 CxmcVtbjHCZ+M6d8K/EV8nyS+9nnKF4/bEkWToHEQ+cCtfHlBozcWRi31XD3qANKEbBIZ
	 6KgmV+i4EPRcX8c/mVVGitOg2aZqeTnpEde9HRqGjtJ1H7sAzQNLAkBF2AKcFR3l3Pp1N
	 5uqlqf2Fvw6UpE4mMyi9Qk0nsJtuNLsLEkvXn7bS/j5ZHRo32ZphDhj+GTsDmrS4pbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lYHtH/Yb";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF27606A31C;
	Mon, 30 Nov 2026 07:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYHtH/Yb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796022288;
	b=1wzNXgO/2/jCOtMwRyZe1+sXwun4IdIZjKxKv9xF8WuGSEFEZqhq6GQvGC9a2SXUU1Mj
	 DjaW6OzMl2ze4YomZrqUHdo+eT1aF9pi705b1IVomVWtdcFk1JNX58HNZ0Rkk+TcUBMSH
	 Kp1Whiu4ZKcM9ya6VBXX3U3LlStuewy8JzBk9Xi8wXrk2u2tKxLGbqJnKmhZ+F5eX37/b
	 89QRcc1/pb5gN2FiP7oCfyYIgcVgYKQsiEryzUwNZi5cga/g2GYRA3cvF+j4qcUwmqetB
	 2RvmdYRyfZ2PYCnrHPeiMyJd17wtBDnRoiIIAc69aWt1y7CK/KnsCbnzarkVMcaXJFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796022288;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZUkxj060fNSRzkGNIQMGtir7UuqMH4GvHsp5MU4Rvxc=;
	b=papIOjJsu9YQFh+2yZ754aazud1zoyj0ZLmKg2DqtVvJ1qSLjbblNi3j6wjPJvweG5St
	 zuTXP/gT4ll6HRCK2OpBxkT/3d+BXqSfxJj4rxQigl8AgODwN8R6hryj9panOXhAVwpQ9
	 9cK5JUEjOWE8TNfLqmj6wsYvlZG91yAuyjpOZVGnkXDmLI+mEy3txixKcGPJEwne+tcC/
	 0GVBeYZI4+M/3LWpqfyJz9GdiYBj/SZypGRymAxCWqRwPV3l8sCvg/T8sQ1beLQI3HLcL
	 IcKLQ52qIP61HEUsq9e9C/DLCEOkjA1vlq1JVTlkEQkD+vJoNqDH4lDqb0YM7pO/Vsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3C1411F00896;
	Mon, 30 Nov 2026 07:04:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796022287;
	bh=ZUkxj060fNSRzkGNIQMGtir7UuqMH4GvHsp5MU4Rvxc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lYHtH/YbzKfMowgHohcU+2d1Js6h3z6hHEPQCxVBzsNt40Hb21GfpCA78yBkGy59u
	 cYw8vrF39tUZ2Dxk5ePXVDPLkSgOc1COwECEskyCxIl+weN8kd+tPDqxBpqLth6Zrl
	 PLPK3Jed+cOAr1FUQf693KoJUssda4+/9K3KYslsBNfWj1XqoBHGnfWLBJRDW1ylq4
	 bvgkKPFSBCTt7E1DQHVUPy+2HakA/nsnjFyGQ/t/97dvLiDeZ8+xXojP9nK57uJcHV
	 at9/rVPxvx9F32MLqREtY1fQj6BIzQ+m1snwaIo7K6eu1X9OXVjl9VlhqWt3tqvNfg
	 HTMGjBLcnJu3Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BA6094E736;
	Mon, 30 Nov 2026 07:04:44 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 30 Nov 2026 07:04:35 +0000
Subject: [PATCH net v9 1/5] net: phy: move irq_suspended and irq_rerun out
 of the bitfield
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-b4-phylib-mac-pm-irq-v3-v9-1-7b9c3c9ac9f7@iav.lv>
References: <20261130-b4-phylib-mac-pm-irq-v3-v9-0-7b9c3c9ac9f7@iav.lv>
In-Reply-To: <20261130-b4-phylib-mac-pm-irq-v3-v9-0-7b9c3c9ac9f7@iav.lv>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: Thomas Gleixner <tglx@kernel.org>, linux-pm@vger.kernel.org, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Lukas Wunner <lukas@wunner.de>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, 
 Wei Fang <wei.fang@nxp.com>, 
 =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>, 
 Paul Barker <paul@pbarker.dev>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Doug Berger <opendmb@gmail.com>, 
 Thangaraj Samynathan <Thangaraj.S@microchip.com>, 
 Shenwei Wang <shenwei.wang@nxp.com>, 
 Haoning Cheng <Haoning.CHENG@cn.bosch.com>, 
 Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3402; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=1XHRI0Nw53btbb+MtVePkDjlCIGcBTaEMAyG/nk44DY=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNm8Cpz3rmZ/qRa0Sv15OD3+17fVPeU/9i77aOl7JPcrw
 +vOPW+ndpSyMIhxMciKKbJMOKRxK2PJ1b/+HuYPYOawMoEMYeDiFICJnBJiZJgsk+b8V8vrT4R6
 tJJSoXljAZfHX5+H3cuPrFU/c8bh5XuGf+pTmR4eK2d4v+uA2wPpRZwSOvZemwStZKtv/DbSbw1
 N5gYA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

irq_suspended and irq_rerun share a word with link, autoneg_complete
and interrupts. phy_interrupt() sets irq_rerun from the IRQ thread
without phydev->lock, while the state machine writes link and
autoneg_complete under it and phy_request_interrupt()/
phy_free_interrupt() write interrupts, so one read-modify-write can
undo another. A lost irq_rerun leaves the PHY interrupt disabled after
resume, as phy_interrupt() has already disabled the line.

The last patch of this series sets irq_suspended for PHYs whose MAC
driver manages PHY PM; with stmmac that happens before the MAC stops
the PHY, which widens the window.

Taking phydev->lock in phy_interrupt() alone does not close it:
phy_suspend() stores suspended in the same word and cannot hold the
lock across phy_may_wakeup(), which may take it, and phy_init_hw() and
mdio_bus_phy_suspend() write the word unlocked too. Locking every
writer, MAC drivers included, is a wide audit, and one missed now or
added later reopens the race.

Make both flags bools.

Fixes: 1758bde2e4aa ("net: phy: Don't trigger state machine while in suspend")
Tested-by: Haoning Cheng <Haoning.CHENG@cn.bosch.com>
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/net/phy/phy.c        | 2 +-
 drivers/net/phy/phy_device.c | 6 +++---
 include/linux/phy.h          | 7 +++++--
 3 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index fce9bc7be330..9af303d60bd6 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -1430,7 +1430,7 @@ static irqreturn_t phy_interrupt(int irq, void *phy_dat)
 				pm_wakeup_dev_event(parent, 0, true);
 		}
 
-		phydev->irq_rerun = 1;
+		phydev->irq_rerun = true;
 		disable_irq_nosync(irq);
 		return IRQ_HANDLED;
 	}
diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index b39e945cebd7..1791d578f4dd 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -344,7 +344,7 @@ static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
 	 * has resumed. Wait for concurrent interrupt handler to complete.
 	 */
 	if (phy_interrupt_is_valid(phydev)) {
-		phydev->irq_suspended = 1;
+		phydev->irq_suspended = true;
 		synchronize_irq(phydev->irq);
 	}
 
@@ -394,14 +394,14 @@ static __maybe_unused int mdio_bus_phy_resume(struct device *dev)
 		return ret;
 no_resume:
 	if (phy_interrupt_is_valid(phydev)) {
-		phydev->irq_suspended = 0;
+		phydev->irq_suspended = false;
 		synchronize_irq(phydev->irq);
 
 		/* Rerun interrupts which were postponed by phy_interrupt()
 		 * because they occurred during the system sleep transition.
 		 */
 		if (phydev->irq_rerun) {
-			phydev->irq_rerun = 0;
+			phydev->irq_rerun = false;
 			enable_irq(phydev->irq);
 			irq_wake_thread(phydev->irq, phydev);
 		}
diff --git a/include/linux/phy.h b/include/linux/phy.h
index 21afc2082b17..23539e90c987 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -726,8 +726,11 @@ struct phy_device {
 
 	/* Interrupts are enabled */
 	unsigned interrupts:1;
-	unsigned irq_suspended:1;
-	unsigned irq_rerun:1;
+	/* Not bitfields: a bitfield store rewrites the whole word and can undo
+	 * a concurrent store to another of its bits
+	 */
+	bool irq_suspended;
+	bool irq_rerun;
 
 	unsigned default_timestamp:1;
 

-- 
2.43.0


