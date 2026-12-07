Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796680978;
	b=iUqIglZYgQ2B2lLkln9ozIK9IJGXqXwOaUAzpLr0OAtseUsaw/UY/mLCM+JEHM19uyjy
	 8qkCeVcUJVUngpguTtceqaH+e/JSP6JZ/JaoOyKKfpoMRBa+cQaKrTMEV9cqLxtpWiWdK
	 MWk9WxSuhpztRWZbqSUEd97ac19ZxfZFZp+wpMel3o2gc6EqfAwZW9bcNJ7RfHQmeFdBD
	 eOW/leMazRio8a0P3/MYLCbRS4IA46PnCHSx8CqruO2yvd64FWkjH6QSNNpSm5+xXPF1B
	 KZiT5tOpstaSyazaXyZnWzgTcMko3KpM1pq43VNguQc2kKDAW9x2fF/27iqmdaLFtcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680978;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DZMcGUT9fUdyuPQbU+qX2vAN7oMKQ/HS6bJe5DgCu6E=;
	b=AoYqDxVupjEU7L4DrQb3yf4nJVP4GJQrbEMuJjfo5D0+QUk46AoiDEnA2/qezWBvjCT1
	 oFNij3LSulobtk2GSmm2Gk0c7i1ztQywK7cLlnVP5QrcmOfvumoTJTimg9vb0i+3xFGcO
	 F1mhBmcd0VJLXWEQ8i+7Q+/F6TZmr/uL7vxeQPbCNGYhPXgAkEMfyN+tNFwidshAz0t8y
	 R6I1ITkwmhAOhskd1On8vRTs0Z/YIVRxTCAEuD2mYC0jxTmuKQ7GDeXkOd+loGqzFJIG0
	 6HpZjkVOtLdJPFEPXVY+h8HOYp9Xfnjt1CW4G67ZTWyS48zcc0UWOcCYdlwiX/62bRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpESDJsO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF6D606A68A;
	Mon,  7 Dec 2026 22:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpESDJsO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796680978;
	b=y5nHN+GDPASHxK+l1MK6VLGPS0kYf7JfcMMn+KzK+kKpF8+sj66BWqW8/fuzzUX1uDjL
	 /LjkKUYYl2TOevzPgzUgPzx1jTljwZCTR7dsu05zwTXy7v+IIz1ABqU3PDLHGvPEdZshg
	 LB60/oY8X1SAmmzIiTGTPNeg6y7+RMafPZSQbfLLTehgY4bsrek8KB1VLOe4Eyx4d12or
	 oQ3vVFMteGJjbvsRWeWawlOEqIKgYu+5rAnq0tA+tkaJ2Aub6WnsUZ8+OceabvAcjKG7b
	 XwwU+Yh5wCftelBc/ykGcOXmhJNjy/U1I6+X6g1h38FqDVBnu1WGQmxggnF0eklRw9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796680978;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DZMcGUT9fUdyuPQbU+qX2vAN7oMKQ/HS6bJe5DgCu6E=;
	b=29T4y2J504Vae7SbCI1xFnrp6yoxdYP0pV56NVDZEyUSeLU5tTxIw9WCrLikgSMXNJQP
	 POnRItqqR8IO0hLCCAI482IsLEgH9UP/IyKg9VQNgkzBTBnUOx+VPVZlA6pLAVi5bqhCN
	 2PbzkDLIaaTlJKMWYyS/4f4N5oBsVuXt63MBHbctW++mgiApCjfMDOJFxMQvu/44XEj0k
	 wHnDwD9LXGNb3oNzSLq4VSTfwb/uULhU5VQVh0z9bf7ZLsgVItzr5lNe+llgaCfkIaOlS
	 05x+tUz14M9EBIzqs+ra8PQgpBZkDWiCSnDQJbyuz+L5msU5h4N7H0CnEpmVQzp9egg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 313CB1F00A06;
	Mon,  7 Dec 2026 22:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680978;
	bh=DZMcGUT9fUdyuPQbU+qX2vAN7oMKQ/HS6bJe5DgCu6E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UpESDJsOaQQ3mldV0g+0z74T1WgCl2ieR4BUc3GVtMzOyOBDtZ1HmNt79uva8DI5E
	 +ve/uIw5qxkMTGTtKNyB7QNbDafXLjH0Uo5YBJQB2vzG0eu4Ds+EWlsT6hIfFN66hY
	 WfUJulyRLKsFHoAKZqz4weYtVPiRhHLNz0NhGIjZ8e3qY7slIcp4+/Wg/B7x6D446w
	 KvjkRHVabmkpa9TDYyFjidzQAxAU8bBiCe1uNFJZa3V0ry8jB3A5m7Gc7A2V1B//3E
	 faaEG/8Rzk1JBdWkT8USPpD9TvPQxlf5rYtZ5MbSD8Qqje3wotExkxhNOm9mufSsEF
	 VY6CtZFWONUgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B31D250F4B;
	Mon,  7 Dec 2026 22:02:56 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 07 Dec 2026 22:02:52 +0000
Subject: [PATCH net-next v11 2/5] net: phy: fix three paths that unbalance
 a postponed PHY interrupt line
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
Message-Id: <20261207-b4-phylib-mac-pm-irq-v3-v11-2-599e85d37092@iav.lv>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8995; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=j7C6dAt8YUQrTYuSYWpT7y9N2zOGkBLSxdd643Xeeig=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNniuryNJ+1P8/O/8lN4mOjAeaxZ8bFN8MatvH4OYU+8r
 /7wuvC/o5SFQYyLQVZMkWXCIY1bGUuu/vX3MH8AM4eVCWQIAxenAExk1RqG/5Uac26tN87cq7j5
 0o6+wNlMzk73dhm3rFo2Yd/Bm/+SFhgw/NP67afRPG8NS8aq/QIxn8JU/qr+E1O1P80yZcIDHut
 VeWwA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

A postponed PHY interrupt sets irq_rerun and disables its line, and
mdio_bus_phy_resume() enables the line once and reruns the handler.
Three paths leave the line unbalanced:

- an edge that arrives before disable_irq_nosync() runs the thread
  again, and the second run disables the line again;
- phy_free_interrupt() before resume: once the line has no users it
  restarts at depth 0, and the enable_irq() after resume is unbalanced;
- a PHY that has fallen back to polling skips enable_irq(), and other
  users of a shared line stay disabled.

MAC drivers that close the interface in their suspend callback, such
as cpsw, and ravb with Wake-on-LAN off, reach phy_free_interrupt()
through phy_disconnect().
They set mac_managed_pm, which the last patch brings under postponing.

Let only the run that sets irq_rerun disable the line, and record that
line. Clear irq_rerun where the line restarts at depth 0; otherwise
enable the recorded line after resume, also for a polling PHY. Add
irq_pm_lock so that requesting and freeing the interrupt do not change
irq_rerun during that enable. Move the postponing and the rerun into
helpers, and mark the irq_suspended accesses with READ_ONCE() and
WRITE_ONCE().

Races with another user requesting or freeing a shared line can still
leave the enable unbalanced.

Found by code inspection and an AI review agent, not reproduced.
Tested with the series on Helios64 and ODROID-HC4.

Fixes: 1758bde2e4aa ("net: phy: Don't trigger state machine while in suspend")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/net/phy/phy.c        | 24 ++++++++++++++++---
 drivers/net/phy/phy_device.c | 57 ++++++++++++++++++++++++++++----------------
 include/linux/phy.h          | 12 ++++++++--
 3 files changed, 67 insertions(+), 26 deletions(-)

diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index 4c415766f7ba..85d1b7e10d51 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -1423,7 +1423,7 @@ static irqreturn_t phy_interrupt(int irq, void *phy_dat)
 	/* Wakeup interrupts may occur during a system sleep transition.
 	 * Postpone handling until the PHY has resumed.
 	 */
-	if (IS_ENABLED(CONFIG_PM_SLEEP) && phydev->irq_suspended) {
+	if (IS_ENABLED(CONFIG_PM_SLEEP) && READ_ONCE(phydev->irq_suspended)) {
 		struct net_device *netdev = phydev->attached_dev;
 
 		if (netdev) {
@@ -1437,8 +1437,12 @@ static irqreturn_t phy_interrupt(int irq, void *phy_dat)
 				pm_wakeup_dev_event(parent, 0, true);
 		}
 
-		phydev->irq_rerun = true;
-		disable_irq_nosync(irq);
+		/* Disable the line only once: an edge can rerun the thread. */
+		if (!phydev->irq_rerun) {
+			phydev->irq_rerun_line = irq;
+			phydev->irq_rerun = true;
+			disable_irq_nosync(irq);
+		}
 		return IRQ_HANDLED;
 	}
 
@@ -1487,6 +1491,12 @@ void phy_request_interrupt(struct phy_device *phydev)
 {
 	int err;
 
+	/* A line without users restarts at depth 0, so our disable is gone */
+	mutex_lock(&phydev->irq_pm_lock);
+	if (phydev->irq_rerun && !irq_has_action(phydev->irq_rerun_line))
+		phydev->irq_rerun = false;
+	mutex_unlock(&phydev->irq_pm_lock);
+
 	err = request_threaded_irq(phydev->irq, NULL, phy_interrupt,
 				   IRQF_ONESHOT | IRQF_SHARED,
 				   phydev_name(phydev), phydev);
@@ -1514,7 +1524,15 @@ EXPORT_SYMBOL(phy_request_interrupt);
 void phy_free_interrupt(struct phy_device *phydev)
 {
 	phy_disable_interrupts(phydev);
+
+	mutex_lock(&phydev->irq_pm_lock);
 	free_irq(phydev->irq, phydev);
+	/* free_irq() shuts down a line left without users and the next request
+	 * resets its depth; mdio_bus_phy_resume_irq() enables a shared line.
+	 */
+	if (phydev->irq_rerun && !irq_has_action(phydev->irq_rerun_line))
+		phydev->irq_rerun = false;
+	mutex_unlock(&phydev->irq_pm_lock);
 }
 EXPORT_SYMBOL(phy_free_interrupt);
 
diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index 0ace770f24a6..a608910a2eb6 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -332,6 +332,39 @@ static bool mdio_bus_phy_may_suspend(struct phy_device *phydev)
 	return !phydev->suspended;
 }
 
+/* Wakeup interrupts may occur during the system sleep transition when
+ * the PHY is inaccessible. Set flag to postpone handling until the PHY
+ * has resumed. Wait for concurrent interrupt handler to complete.
+ */
+static __maybe_unused void mdio_bus_phy_suspend_irq(struct phy_device *phydev)
+{
+	if (!phy_interrupt_is_valid(phydev))
+		return;
+
+	WRITE_ONCE(phydev->irq_suspended, true);
+	synchronize_irq(phydev->irq);
+}
+
+/* Rerun interrupts which were postponed by phy_interrupt()
+ * because they occurred during the system sleep transition.
+ */
+static __maybe_unused void mdio_bus_phy_resume_irq(struct phy_device *phydev)
+{
+	WRITE_ONCE(phydev->irq_suspended, false);
+
+	mutex_lock(&phydev->irq_pm_lock);
+	if (phy_interrupt_is_valid(phydev))
+		synchronize_irq(phydev->irq);
+	/* The PHY may have fallen back to polling since it disabled the line */
+	if (phydev->irq_rerun) {
+		phydev->irq_rerun = false;
+		enable_irq(phydev->irq_rerun_line);
+		if (phydev->irq == phydev->irq_rerun_line)
+			irq_wake_thread(phydev->irq, phydev);
+	}
+	mutex_unlock(&phydev->irq_pm_lock);
+}
+
 static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
 {
 	struct phy_device *phydev = to_phy_device(dev);
@@ -339,14 +372,7 @@ static __maybe_unused int mdio_bus_phy_suspend(struct device *dev)
 	if (phydev->mac_managed_pm)
 		return 0;
 
-	/* Wakeup interrupts may occur during the system sleep transition when
-	 * the PHY is inaccessible. Set flag to postpone handling until the PHY
-	 * has resumed. Wait for concurrent interrupt handler to complete.
-	 */
-	if (phy_interrupt_is_valid(phydev)) {
-		phydev->irq_suspended = true;
-		synchronize_irq(phydev->irq);
-	}
+	mdio_bus_phy_suspend_irq(phydev);
 
 	/* We must stop the state machine manually, otherwise it stops out of
 	 * control, possibly with the phydev->lock held. Upon resume, netdev
@@ -393,19 +419,7 @@ static __maybe_unused int mdio_bus_phy_resume(struct device *dev)
 	if (ret < 0)
 		return ret;
 no_resume:
-	if (phy_interrupt_is_valid(phydev)) {
-		phydev->irq_suspended = false;
-		synchronize_irq(phydev->irq);
-
-		/* Rerun interrupts which were postponed by phy_interrupt()
-		 * because they occurred during the system sleep transition.
-		 */
-		if (phydev->irq_rerun) {
-			phydev->irq_rerun = false;
-			enable_irq(phydev->irq);
-			irq_wake_thread(phydev->irq, phydev);
-		}
-	}
+	mdio_bus_phy_resume_irq(phydev);
 
 	if (phy_uses_state_machine(phydev))
 		phy_start_machine(phydev);
@@ -711,6 +725,7 @@ struct phy_device *phy_device_create(struct mii_bus *bus, int addr, u32 phy_id,
 	dev->max_n_ports = 1;
 
 	mutex_init(&dev->lock);
+	mutex_init(&dev->irq_pm_lock);
 	INIT_DELAYED_WORK(&dev->state_queue, phy_state_machine);
 
 	/* Request the appropriate module unconditionally; don't
diff --git a/include/linux/phy.h b/include/linux/phy.h
index 37196eba7173..4d5063aeb17d 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -652,8 +652,8 @@ struct phy_oatc14_sqi_capability {
  * @interrupts: Flag interrupts have been enabled
  * @irq_suspended: Flag indicating PHY is suspended and therefore interrupt
  *                 handling shall be postponed until PHY has resumed
- * @irq_rerun: Flag indicating interrupts occurred while PHY was suspended,
- *             requiring a rerun of the interrupt handler after resume
+ * @irq_rerun: Set by the postponed interrupt that disabled the line
+ * @irq_rerun_line: The line the postponed interrupt disabled
  * @default_timestamp: Flag indicating whether we are using the phy
  *		       timestamp as the default one
  * @interface: enum phy_interface_t value
@@ -676,6 +676,9 @@ struct phy_oatc14_sqi_capability {
  * @n_ports: Number of ports currently attached to the PHY
  * @max_n_ports: Max number of ports this PHY can expose
  * @lock:  Mutex for serialization access to PHY
+ * @irq_pm_lock: Held where the PM callbacks and the requesting and freeing
+ *               of the interrupt test and clear @irq_rerun;
+ *               phy_interrupt() never takes it
  * @state_queue: Work queue for state machine
  * @link_down_events: Number of times link was lost
  * @shared: Pointer to private data shared by phys in one package
@@ -732,6 +735,7 @@ struct phy_device {
 	 */
 	bool irq_suspended;
 	bool irq_rerun;
+	int irq_rerun_line;
 
 	unsigned default_timestamp:1;
 
@@ -809,6 +813,10 @@ struct phy_device {
 	struct delayed_work state_queue;
 
 	struct mutex lock;
+	/* Held where the PM callbacks and the requesting and freeing of the
+	 * interrupt test and clear irq_rerun
+	 */
+	struct mutex irq_pm_lock;
 
 	/* This may be modified under the rtnl lock */
 	bool sfp_bus_attached;

-- 
2.43.0


