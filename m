Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796680979;
	b=PAjz/bS5OArCIJVdCBHZTxUW+1Qm66Fd80LPH2dW7LwWLpjPTyZDA72FLIqe4M2MjPF8
	 0AgFFofsRslokG9n1W0RAaMxnzbQ7O3uvtCuRtshLUW5/JRTCDW+ZVx40ZMv73eisIVH7
	 Zzy+eAQCLaU++XW7kBSsQ/kArWMGQX5xoGScd0XBA4YfijwT27gXWETa2VnxdZoNCYQ8s
	 Ih7xfD3gb3Jyz/IPNiRnLTHv7+8CZOnyv32YM30EO9yR25s8230yh7wDV9xAIhHI5ISO8
	 FYQx9ewHfZzI6pqAgVrCWuFV9zW6oOYXQ5CfdAmm4jrsA8VJ7X5zFyHwzmbJf+/fbGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680979;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HC9NwxESuteBuHzh9NImXIbWOipiWL+cruMKjHYoC5A=;
	b=RV7i8Zojln3stcQvKWvIgXcmxdFJ3ZZejVBOmhnLuC6khWxroZYKuyFSf7PmEci2/+Hw
	 2EPPVl8LZ21XjOZFP/T+kW2T+0z2/9+4XMQCj0pcgggFCCbK4/kJ9hY4WKj7uX1f0/+IK
	 N/772nGvUGG8qsR278xKHEJRuHeWSmtaF8Heh5hgwu5rR2XnIC48pABA+6J2WzfY4QOYa
	 Rqli3AaAw4TEpRFLWFYTr27K9BgHnieH9gzqIjAfN7qbKVMmcOPu1KnQ23tkbTPHa4xhi
	 C+CflU2kgwe0n/2mzXCLlfhqGaeVdTGf7akO9UxTcBM+ZbPwd7kOS1o/RJv03W+pnxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhHE3ubT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86175606A6BD;
	Mon,  7 Dec 2026 22:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UhHE3ubT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796680979;
	b=sPCe3Nvhzr+aFbf1LZ9/2igQRfsrRa0qkSZpvXULB/Yj7gJ5M9BwtENuSfM8ubJTUqQh
	 2WncWH7RJ+RhFOtMxbR768k0PPghw77sOXLqgcYYBNPVtGwVHeNALFp2owVJGm0gosLCV
	 ygP3WQ+L5RcyobQrCiBxpDimMKx5DH1T9xMPSi0lLi7va8zz/vziU9RzuYWXMIPwdpJjE
	 WiYTL+K9ERNrsTBx8eofE4BbItNWkSdhu7JQVkPa82n4vv47HHLxaXKTgQHeU9jyqSq5j
	 u6lqCc3T35r+Tko/apmvm3ltHm89raU6qnViLJ/rla6l+X28k4U5wldOoSoQzXUHBBw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796680979;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HC9NwxESuteBuHzh9NImXIbWOipiWL+cruMKjHYoC5A=;
	b=e4Eo4xIAMNzX1Lu4YAofvEiubyQY9n/ixm1IvIWCtSdsUjE3EghXjNbmMbgTFaeJpfVZ
	 QmCodhLvsp+X8zcGQxWSmJjeoumOCj3Gj8tlF2/n6I44NhF2azz6LrNG+W5bN2D/KNgkC
	 /A3UIedXHN+wsQSz3GQ/LvZEMt9PpjStKWrgTpveDWkaCN9Q6Y+h5D5c23/f9NC6HGv7s
	 24YePnX2OD50YywXSNS87QCsj3ogoJ+R+PLBzDVNOOGNVbeID5EH9/xT/xCw5hS2LFXb2
	 VoQkvG0oaiUe6h0hZYk/9ho/8PD+MgFZ8kn0f5Ib0G+a1dwgmPw+mCT3X/yA7IRpl2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D15501F00936;
	Mon,  7 Dec 2026 22:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680979;
	bh=HC9NwxESuteBuHzh9NImXIbWOipiWL+cruMKjHYoC5A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UhHE3ubTNMBr6tPuCpvb62mJ8Dfx+nG7MjRdvpUn8uXxyouVj/TZ5eVPB7s3zjf/R
	 SOGpZROdFjDLIZu86r8zJB/fYxxWz9zkoBhJ6JqBqhjmLa3BcxpZNzanpmYAqzFZHB
	 mg6O1Fyo51XgVX44/f6dNcIbUpVLI/Fv56rDrjDqJJAIya/YOLZqKHEgSCPKU0r+D8
	 aQXuFWrAKCCMEhBuAgkfAUAaxL4NF2shV5MH/KiTbmbHKjhpALh4XNSY7IS/kZ5wwX
	 Znioy0uJFp8BUzBiZM2EpCVDDPl+x1hUFpUfdxULULOBHYcuTbcCEBrIXJi2+Q906S
	 cHHuf/b14r7eg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 42E9D50F57;
	Mon,  7 Dec 2026 22:02:57 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 07 Dec 2026 22:02:55 +0000
Subject: [PATCH net-next v11 5/5] net: phy: postpone PHY interrupts during
 sleep with MAC-managed PM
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
Message-Id: <20261207-b4-phylib-mac-pm-irq-v3-v11-5-599e85d37092@iav.lv>
References: <20261207-b4-phylib-mac-pm-irq-v3-v11-0-599e85d37092@iav.lv>
In-Reply-To: <20261207-b4-phylib-mac-pm-irq-v3-v11-0-599e85d37092@iav.lv>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=9806; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=paXRd2NyIJVrDGosKBd+coF2QH2bTtVMBGse4D7/Sm8=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNniunwFbHzqtXumi8/V6TmXN/VaoeqWVz7sAdcj/v448
 6igoIm9o5SFQYyLQVZMkWXCIY1bGUuu/vX3MH8AM4eVCWQIAxenAEyk4Rcjwzfxn4Vz/j6WNtVZ
 c/5FAl91xPwF7/iWH7vJ9M7V+4+WbDLDb7Z/VvsXuXkxfVzpd+CdFluLzvdjAdKiKfe+Z960atO
 dywoA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

mdio_bus_phy_suspend() and mdio_bus_phy_resume() return early when the
MAC driver manages PHY PM, so the interrupts of these PHYs are not
postponed. Their handler then reads the MDIO bus while the MAC has it
powered down. On Helios64 (dwmac-rk, RTL8211F) this hangs the board on
suspend and on resume.

Postpone them from the prepare callback, which runs before any MAC
suspends, also where the MAC suspends first behind a device link, as on
ODROID-HC4 (mdio-mux-meson-g12a). Replay the postponed interrupt in the
complete callback, after the MAC has resumed. A postponed interrupt of
such a PHY reports no wakeup: it cannot tell Wake-on-LAN from a link
change that the MAC causes. Doing this in phylink_suspend() would miss
macb, which sets mac_managed_pm but suspends with phylink_stop().

suspend_device_irqs() leaves a disabled wake line disabled unless the
irqchip sets IRQCHIP_ENABLE_WAKEUP_ON_SUSPEND, and the PHY could not
wake the system. For any PHY, enable the line a postponed interrupt
disabled in the noirq suspend callback while it is armed for wakeup,
and disable it again in the noirq resume callback.

Found by the hang on Helios64. Tested on Helios64 and ODROID-HC4 with
s2idle and hibernation, with and without Wake-on-LAN.

Fixes: 1758bde2e4aa ("net: phy: Don't trigger state machine while in suspend")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/net/phy/phy.c        | 16 +++++++---
 drivers/net/phy/phy_device.c | 76 ++++++++++++++++++++++++++++++++++++++++++--
 include/linux/phy.h          | 19 +++++++----
 3 files changed, 98 insertions(+), 13 deletions(-)

diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index 48c3dc87291f..bf2a5795bf33 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -1421,12 +1421,16 @@ static irqreturn_t phy_interrupt(int irq, void *phy_dat)
 	irqreturn_t ret;
 
 	/* Wakeup interrupts may occur during a system sleep transition.
-	 * Postpone handling until the PHY has resumed.
+	 * Postpone handling until the PHY has resumed, or with MAC-managed
+	 * PM until the complete callback.
 	 */
 	if (IS_ENABLED(CONFIG_PM_SLEEP) && READ_ONCE(phydev->irq_suspended)) {
 		struct net_device *netdev = phydev->attached_dev;
 
-		if (netdev) {
+		/* With MAC-managed PM, a postponed interrupt cannot tell
+		 * Wake-on-LAN from a link change the MAC causes.
+		 */
+		if (netdev && !phydev->mac_managed_pm) {
 			struct device *parent = netdev->dev.parent;
 
 			if (netdev->ethtool->wol_enabled)
@@ -1493,8 +1497,10 @@ void phy_request_interrupt(struct phy_device *phydev)
 
 	/* A line without users restarts at depth 0, so our disable is gone */
 	mutex_lock(&phydev->irq_pm_lock);
-	if (phydev->irq_rerun && !irq_has_action(phydev->irq_rerun_line))
+	if (phydev->irq_rerun && !irq_has_action(phydev->irq_rerun_line)) {
 		phydev->irq_rerun = false;
+		phydev->irq_wake_enabled = false;
+	}
 
 	err = request_threaded_irq(phydev->irq, NULL, phy_interrupt,
 				   IRQF_ONESHOT | IRQF_SHARED,
@@ -1532,8 +1538,10 @@ void phy_free_interrupt(struct phy_device *phydev)
 	/* free_irq() shuts down a line left without users and the next request
 	 * resets its depth; mdio_bus_phy_resume_irq() enables a shared line.
 	 */
-	if (phydev->irq_rerun && !irq_has_action(phydev->irq_rerun_line))
+	if (phydev->irq_rerun && !irq_has_action(phydev->irq_rerun_line)) {
 		phydev->irq_rerun = false;
+		phydev->irq_wake_enabled = false;
+	}
 	mutex_unlock(&phydev->irq_pm_lock);
 }
 EXPORT_SYMBOL(phy_free_interrupt);
diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index 328a3c8c47b5..3bddc3e5feb3 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -18,6 +18,7 @@
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
+#include <linux/irq.h>
 #include <linux/kernel.h>
 #include <linux/list.h>
 #include <linux/mdio.h>
@@ -334,7 +335,8 @@ static bool mdio_bus_phy_may_suspend(struct phy_device *phydev)
 
 /* Wakeup interrupts may occur during the system sleep transition when
  * the PHY is inaccessible. Set flag to postpone handling until the PHY
- * has resumed. Wait for concurrent interrupt handler to complete.
+ * has resumed, or with MAC-managed PM until the complete callback. Wait
+ * for concurrent interrupt handler to complete.
  */
 static __maybe_unused void mdio_bus_phy_suspend_irq(struct phy_device *phydev)
 {
@@ -372,6 +374,34 @@ static __maybe_unused void mdio_bus_phy_resume_irq(struct phy_device *phydev)
 	mutex_unlock(&phydev->irq_pm_lock);
 }
 
+static __maybe_unused int mdio_bus_phy_prepare(struct device *dev)
+{
+	struct phy_device *phydev = to_phy_device(dev);
+
+	/* The MAC can suspend the PHY or power the MDIO bus down before our
+	 * suspend callback runs, so we postpone interrupts from here on.
+	 */
+	if (phydev->mac_managed_pm) {
+		mdio_bus_phy_suspend_irq(phydev);
+		phydev->irq_prepared = true;
+	}
+
+	return 0;
+}
+
+static __maybe_unused void mdio_bus_phy_complete(struct device *dev)
+{
+	struct phy_device *phydev = to_phy_device(dev);
+
+	/* With a device link the MAC resumes after the PHY, so we rerun the
+	 * postponed interrupt only once all devices have resumed.
+	 */
+	if (phydev->irq_prepared) {
+		phydev->irq_prepared = false;
+		mdio_bus_phy_resume_irq(phydev);
+	}
+}
+
 static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
 {
 	struct phy_device *phydev = to_phy_device(dev);
@@ -446,8 +476,48 @@ static __maybe_unused int mdio_bus_phy_resume(struct device *dev)
 	return 0;
 }
 
-static SIMPLE_DEV_PM_OPS(mdio_bus_phy_pm_ops, mdio_bus_phy_suspend,
-			 mdio_bus_phy_resume);
+static __maybe_unused int mdio_bus_phy_suspend_noirq(struct device *dev)
+{
+	struct phy_device *phydev = to_phy_device(dev);
+	struct irq_data *d;
+
+	mutex_lock(&phydev->irq_pm_lock);
+	/* We enable the line a postponed interrupt disabled if the irq core
+	 * armed it for wakeup, so that it wakes the system.
+	 */
+	if (phydev->irq_rerun) {
+		d = irq_get_irq_data(phydev->irq_rerun_line);
+		if (d && irqd_irq_disabled(d) && irqd_is_wakeup_armed(d)) {
+			enable_irq(phydev->irq_rerun_line);
+			phydev->irq_wake_enabled = true;
+		}
+	}
+	mutex_unlock(&phydev->irq_pm_lock);
+
+	return 0;
+}
+
+static __maybe_unused int mdio_bus_phy_resume_noirq(struct device *dev)
+{
+	struct phy_device *phydev = to_phy_device(dev);
+
+	mutex_lock(&phydev->irq_pm_lock);
+	if (phydev->irq_wake_enabled) {
+		phydev->irq_wake_enabled = false;
+		disable_irq_nosync(phydev->irq_rerun_line);
+	}
+	mutex_unlock(&phydev->irq_pm_lock);
+
+	return 0;
+}
+
+static const struct dev_pm_ops mdio_bus_phy_pm_ops = {
+	.prepare = pm_sleep_ptr(mdio_bus_phy_prepare),
+	.complete = pm_sleep_ptr(mdio_bus_phy_complete),
+	SET_SYSTEM_SLEEP_PM_OPS(mdio_bus_phy_suspend, mdio_bus_phy_resume)
+	SET_NOIRQ_SYSTEM_SLEEP_PM_OPS(mdio_bus_phy_suspend_noirq,
+				      mdio_bus_phy_resume_noirq)
+};
 
 /**
  * genphy_match_phy_device - match a PHY device with a PHY driver
diff --git a/include/linux/phy.h b/include/linux/phy.h
index ade07860644b..720896bcf005 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -650,11 +650,16 @@ struct phy_oatc14_sqi_capability {
  * @mdix_ctrl: User setting of crossover
  * @pma_extable: Cached value of PMA/PMD Extended Abilities Register
  * @interrupts: Flag interrupts have been enabled
- * @irq_suspended: Flag indicating PHY is suspended and therefore interrupt
- *                 handling shall be postponed until PHY has resumed
+ * @irq_suspended: Flag indicating a system sleep transition, so interrupt
+ *                 handling shall be postponed until the PHY has resumed,
+ *                 with MAC-managed PM until the complete callback
  * @irq_rerun: Set by the postponed interrupt that disabled the line
  * @irq_rerun_line: The line the postponed interrupt disabled
  * @irq_requested: Set while the PHY has its interrupt requested
+ * @irq_wake_enabled: Set while @irq_rerun_line is enabled for the noirq
+ *                    phase, as it wakes the system
+ * @irq_prepared: Set for a PHY with MAC-managed PM from the prepare callback
+ *                until the complete callback
  * @default_timestamp: Flag indicating whether we are using the phy
  *		       timestamp as the default one
  * @interface: enum phy_interface_t value
@@ -678,9 +683,9 @@ struct phy_oatc14_sqi_capability {
  * @max_n_ports: Max number of ports this PHY can expose
  * @lock:  Mutex for serialization access to PHY
  * @irq_pm_lock: Held where the PM callbacks and the requesting and freeing
- *               of the interrupt test and clear @irq_rerun;
- *               protects @irq_requested; taken before @lock;
- *               phy_interrupt() never takes it
+ *               of the interrupt test and clear @irq_rerun and
+ *               @irq_wake_enabled; protects @irq_requested; taken before
+ *               @lock; phy_interrupt() never takes it
  * @state_queue: Work queue for state machine
  * @link_down_events: Number of times link was lost
  * @shared: Pointer to private data shared by phys in one package
@@ -739,6 +744,8 @@ struct phy_device {
 	bool irq_rerun;
 	int irq_rerun_line;
 	bool irq_requested;
+	bool irq_wake_enabled;
+	bool irq_prepared;
 
 	unsigned default_timestamp:1;
 
@@ -817,7 +824,7 @@ struct phy_device {
 
 	struct mutex lock;
 	/* Protects irq_requested; held where the PM callbacks and the interrupt
-	 * request and free paths test and clear irq_rerun
+	 * request and free paths test and clear irq_rerun and irq_wake_enabled
 	 */
 	struct mutex irq_pm_lock;
 

-- 
2.43.0


