Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797282417;
	b=b7VRICORz531ycRKB7en1qtkzfRkHbddNjs5pkSrPgW+TTdJQ4fiRPCjf2Nxpala2EUJ
	 FJrVSgoZkx8svF+t2wOhAyYRhitCZjZzKCUN8zuB7WgCVsw1e/qyRl3QfU7ZtOBttcMm8
	 PVZh0/SK0XYS+trONDpciRHfPfsGScX6L/m/Brzhg5QkB+jbNEpFz+Vq9hK/DyhG3PpWv
	 aXfTVCDq1aHe9nr0R4PRY8nkhUzWt3MumBDCqZm8z1wrpEVtba/qKGWVFsRrPtXt2kXpw
	 Q62Y5+Sf55MQa2JRhZnteYPsu5MEyZIJ+CiBO2CzBHSCmnNHhKNDLVQHwEKkuLx80yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282417;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PmjFQ0Gsc7fwzrM+3fx/Xs/wiHQmsigSC0glU0D9qE0=;
	b=lRKz5YwhqpVs8RY4SLJDXmfq1p9Sd5uEA2OYAmbxIAL3npa/c0iR1uGBSpdGwHDIGVZI
	 DoDz5HZKM4Z+/0ZVIi+Sddwbw3H08Bm8wRcUwZ/S1q8TMyLo0l0lcI2su+kqWjI4hGQRK
	 1mHWK06AHkE6Av4W3uPxbeFvNW+M/+iMTykSkvgZyrXG16sVJECP34ukviBaUsnYAqOU3
	 YwcATYnB6eot1cBpjPS4BxY7YiOgrjASZaBeT3eB86gCY1o7zV7LWDmvBJWd8dGkKHZAf
	 hN/WHrWwD0y0ZUljoVHiwQX6WbS4wYs17NvIUMjc9sVwtSmH/Gch1/WKBsCRUom/WMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6poZDzl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D88606A331;
	Mon, 14 Dec 2026 21:06:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6poZDzl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797282417;
	b=1ZSx53XnZOb+qa3IEQFyUgEIqDiJO6Ae106CZVds2dkPxs9a/zAeINkdbPdNlUxe915Q
	 kNx+34XgoTyFtPGBDRnnPpDm/U1GlJ8jVSH7RuqZR4dWbP5jgyNq3f5hAFEM/lfdGq2dw
	 YuosEFSnAueO5MLUn9sMwwKgrvoUOOoBAnAz7IPp9CjFpGpt4bnOcu9YgKJmA4jVFBXoz
	 WU8lWkQfwsDOiZljFqslUuQS7dvPST5KVMCiw8YZ7ygyZUAHpBCYYSJHIr1eCEGJwAHeV
	 UH177QndoLViyoUnOpEplz05gXArG3lJKddga/D70avINo5pC0YVs9Xi9aBc7AnNlvQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797282417;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PmjFQ0Gsc7fwzrM+3fx/Xs/wiHQmsigSC0glU0D9qE0=;
	b=lbHMO2YezgH9Y1aWR5sa6omv3+5qJuWnNSjPjUjq17YiMsqhDY36ScPhnsZMr9+34qsf
	 eX3VEoTNessvr4Dk0K5vTJsfIcuGlGHK010XueBF4N6aKSPcc8QpjTBmchFIdDyg7L2Lt
	 TYHWBVFuw7shrP6VNad1BuPvndiHBWZUhHmOX3l0kAr3yKD2rqfA9Punzb+1E07y/3oTl
	 CtZHdub82Rd86Ardf8lCLFNlzUcGkJNokUt8L3h/FfzF8MWId3wRxyLRIMCAu420601hG
	 bIvcqlg0UTA/i4wkObhGjxzZjhgozcp9IwE79OnuqSJsnMxQVlg8jWmvevmHQHaKzJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F2B7B1F00936;
	Mon, 14 Dec 2026 21:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797282417;
	bh=PmjFQ0Gsc7fwzrM+3fx/Xs/wiHQmsigSC0glU0D9qE0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z6poZDzlmRxi2PMsh3I5CHPlrneLDh8rJiX4AnxY3qrCi8el8TKzf9lWnKjKQaj/j
	 u6WxyQ9oQTvUXKnM8U+5c/VZmNWEtK/Vm/sx+YK3eAjbuUbpwWXyBudp9O35TrwmYA
	 TcIiyL0gejJyUEcrKpFjUqRVZnxHOMiVXVjIb7MG5FB3v9ifdMQhM7Mlv+XQZOplwe
	 jwE9bLORQ2t6MPQwRnKxgbu5tJdZmsX+gQgiR9NQZGWh91NnUVfWFKxbg4xiBbXCea
	 EJwK4rlCX+bmcQLgkaShs+xBLEe+XnHCRs49GW84yEllFv60VVx63atqeagvF7yNwc
	 t5kicn1Td4MNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7209953D3C;
	Mon, 14 Dec 2026 21:06:55 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 14 Dec 2026 21:06:51 +0000
Subject: [PATCH net-next v12 5/5] net: phy: postpone PHY interrupts during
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
Message-Id: <20261214-b4-phylib-mac-pm-irq-v3-v12-5-8fef3c4163a2@iav.lv>
References: <20261214-b4-phylib-mac-pm-irq-v3-v12-0-8fef3c4163a2@iav.lv>
In-Reply-To: <20261214-b4-phylib-mac-pm-irq-v3-v12-0-8fef3c4163a2@iav.lv>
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
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=10127; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=wDrZ37gRlc9YVHQBQjILXwd3aeFE0QT5VyO2ha2bI5E=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkKUTlsUy/PjlhjddbS0DnXjO9L2fcZTQW3LB+yFHEf+
 99dw2LXUcrCIMbFICumyDLhkMatjCVX//p7mD+AmcPKBDKEgYtTACby+C0jw9lfpUU+8lLcO2fc
 epDTJD/ntuzq77P/LndROeaRHRS3qp/hv/N61kD9TvXnS2ov6vKZ1ExymLF2+65iL7FTUmvWXlV
 uYQIA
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
suspends, also where a device link makes the MAC suspend first, as on
ODROID-HC4 (mdio-mux-meson-g12a). Replay the postponed interrupt in the
complete callback, after the MAC has resumed. While it postpones,
phy_interrupt() reports no wakeup for such a PHY: it cannot tell
Wake-on-LAN from a link change that the MAC causes. From its first
interrupt in that window until the complete callback, a shared line
delivers no interrupts to its other users; a level-triggered one is
delayed, not lost. Doing this in phylink_suspend() would miss macb,
which sets mac_managed_pm but suspends with phylink_stop().

suspend_device_irqs() leaves a disabled wake line disabled unless the
irqchip sets IRQCHIP_ENABLE_WAKEUP_ON_SUSPEND, and the PHY could not
wake the system. For any PHY, the noirq suspend callback enables the
line a postponed interrupt disabled if it is armed for wakeup. A
level-triggered line still asserted then wakes the system, whatever the
PHY latched. An edge-triggered line does not: the postponed interrupt
consumed the edge, and a PHY that holds the pin asserted until its
status is read gives no new one, so Wake-on-LAN can be lost for that
sleep cycle.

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
index 9c716bca306c..60b8fbb22f6b 100644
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
 static void mdio_bus_phy_suspend_irq(struct phy_device *phydev)
 {
@@ -372,6 +374,34 @@ static void mdio_bus_phy_resume_irq(struct phy_device *phydev)
 	mutex_unlock(&phydev->irq_pm_lock);
 }
 
+static int mdio_bus_phy_prepare(struct device *dev)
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
+static void mdio_bus_phy_complete(struct device *dev)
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
 static int mdio_bus_phy_suspend(struct device *dev)
 {
 	struct phy_device *phydev = to_phy_device(dev);
@@ -446,8 +476,48 @@ static int mdio_bus_phy_resume(struct device *dev)
 	return 0;
 }
 
-static DEFINE_SIMPLE_DEV_PM_OPS(mdio_bus_phy_pm_ops, mdio_bus_phy_suspend,
-			 mdio_bus_phy_resume);
+static int mdio_bus_phy_suspend_noirq(struct device *dev)
+{
+	struct phy_device *phydev = to_phy_device(dev);
+	struct irq_data *d;
+
+	mutex_lock(&phydev->irq_pm_lock);
+	/* We enable the line a postponed interrupt disabled if the irq core
+	 * armed it for wakeup, so that it can wake the system.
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
+static int mdio_bus_phy_resume_noirq(struct device *dev)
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
+	SYSTEM_SLEEP_PM_OPS(mdio_bus_phy_suspend, mdio_bus_phy_resume)
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(mdio_bus_phy_suspend_noirq,
+				  mdio_bus_phy_resume_noirq)
+};
 
 /**
  * genphy_match_phy_device - match a PHY device with a PHY driver
diff --git a/include/linux/phy.h b/include/linux/phy.h
index ade07860644b..ebac1918992f 100644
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
+ * @irq_wake_enabled: Set while we keep @irq_rerun_line enabled across the
+ *                    noirq phase, so that it can wake the system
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
2.53.0


