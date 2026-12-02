Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242584;
	b=jp38zx5JfYB9JofQ/YbRxF/fPUhzAPe1M/hUK3qTeN2OuRaMXZYdjm28Ng4qNkdaATct
	 RTpnoMcbRVxOCnozt8/1dKwQsFLBip/AjcWmHgKAdCEh2KswkX+Az8ItjQcIfw1ruG6iZ
	 E/6RZvmy4pX6DtARJbhtlBRbwu/CKlawunqGe2htnntV+kvzgIXAIAf2a1zw5xMALy8uj
	 eiRsDo+HTCez4nrpbu9w1eOxlCvJEiNvr3TXU9vzNLBPSZgHJd2UcoLhKZiY3fEb+On21
	 ji4Y/aIPBW5I8/Hbj9JBbcORfKXNxEpWvAVyFAkcr9Qv7h3N6aWDTuwmOQD6r0sjP7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242584;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZUkxj060fNSRzkGNIQMGtir7UuqMH4GvHsp5MU4Rvxc=;
	b=yJUuE/7P66hOObAQvKg+GG7ls8rDRMRYVNZH+apujNS88NURuYaLEFh/4JMOnDCwy4Lf
	 EiWSscz2AinZfdNWsJBk7KwkrKg+T/17CwcGe0CBS3rD0wZ4yYdW/Lg79EVx1toFEdf97
	 dJDgNuT013iLM9A6KF213cdefoTodb1dtgvDLPkYEGYx+l8bEHlJ5ijKTDwoDTyr71Gvd
	 6RpQ7qLKmtQwTWz1/qvs0gTIJzlLIamR32ReaswadxiFK3EBL/TavF+z6l4P5S+cNLEBN
	 WwBLG1p+EgyV8a7SmspBgsuNJfWvOLCmD1Y2nZS8kZnTXT9dZEZOeoXvKap1Ys7CNYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYVEdhuG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46989606A322;
	Wed,  2 Dec 2026 20:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYVEdhuG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796242583;
	b=COBjoC+v3k5K/fqmSLA8DvxT+Un0SDJUeY8MUd/JNcGW5fwttRDghjWVaE/aB7LRjBvk
	 rVPgS02CW210DhFrSzsFcyA6/1oQPQ0JbwkHyG0ZAxl3v5wARxcQxc2rWB+QpI6WdKYU/
	 MmPwnziUEoNgeX9HTo/+emPQWjp7lWEqPHjcxE+h/t+xZioh5U7qEknGOiGN2hrxF6PH9
	 5j7z3IgpXHauNJFOwmM4Xu3hoE4htapCjpXFNd6wk9KuT3bYvRgu0FUx/Cg4iFd5kVitn
	 QxGRx/EAIT8KSgIc0ebg2ZRSU9mupnRSv1PXaPC4K9kl5k6rHgDSVajFE21gt5AXEXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796242583;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZUkxj060fNSRzkGNIQMGtir7UuqMH4GvHsp5MU4Rvxc=;
	b=okvCikjxY+EIm8YnxkOVkr1U8FpQHQF6uXibEJ+bu0QMHDDe8I7vSY3AN/E3uf8gKxDh
	 t0rjg50K9mdGeIXPe3QaKYaIfSWBBwADfomWQZrx7UCw7iIK24owFwbi8zG5FcuxP3uw/
	 LEky5DydALkKZr+MHCYT5Y/dr0SaUwVU5Il79HfedXuGOZ4+5tPkI/NhASMNzv4xGE3Tl
	 ZE9orC+P0+UXbh7LP6jJxVqtRb4lk9ow5tYwo3g47Jx2H+ipnM8BystIyTZpTcnRKbRJ0
	 eir9lG5Vjg5K6+aVwDVVzWC1wi9gsCNerCvSd+wZFMigltwxLAzp/smcOERA4vfP3FA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2EF781F0089C;
	Wed,  2 Dec 2026 20:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242583;
	bh=ZUkxj060fNSRzkGNIQMGtir7UuqMH4GvHsp5MU4Rvxc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WYVEdhuG/zLdcpk6Y36VGxymdK3/qT07/DLdfd7f3vBBMxEnYG/zgCWb6LUHlWwBX
	 byvgQxD4WkrGRaLonUDEBegl+Q5HsVdAAu377X5zKoePGd6Dz2KvBE3sqhgqzkevla
	 5hKBKcJP7s/KcQ1hEIRwyeyKEcSAipFHyZJhTxC/HjNHWY2nFURN6fqC8M6KsdEDmq
	 ctl/awPN1FkSahB3fx08hhd7gtiuLnQEh7NUkkQnGcfURTSFDZix5XsxDUkeKPiqFp
	 qj6YtLQMqfxc7jVTT5vJ7j+9RRbERDSzNYNfO5nLF6E+CXjnRjEHRSQLngImnInnCb
	 UfGGSmN2XOxeg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B112E4F63B;
	Wed,  2 Dec 2026 20:16:22 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 02 Dec 2026 20:16:11 +0000
Subject: [PATCH net v10 1/5] net: phy: move irq_suspended and irq_rerun out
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
Message-Id: <20261202-b4-phylib-mac-pm-irq-v3-v10-1-2f938d473f17@iav.lv>
References: <20261202-b4-phylib-mac-pm-irq-v3-v10-0-2f938d473f17@iav.lv>
In-Reply-To: <20261202-b4-phylib-mac-pm-irq-v3-v10-0-2f938d473f17@iav.lv>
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
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkCNZMSRfmEYlpsVnbO35+45caHv6dLqiPq5PatWtCuk
 7vp7tc5HaUsDGJcDLJiiiwTDmncylhy9a+/h/kDmDmsTCBDGLg4BWAifccZGY5rx+v9L3R48KH6
 y+aiWT81Hx3IMVmnU9nMwfd4//e6/SsZGebwPujOK9CZ+i4ho6VQc/uu2jlSDdNYzMzy5vl3BS5
 /yQ0A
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


