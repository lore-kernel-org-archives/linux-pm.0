Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796242586;
	b=rTMLVdUcs44e/A4ior5M+fbZO57YTQZIvRjWCJSOMyC0Ecy0VTNQ9EcivDRUo8JCeawN
	 xRxdSV9FPNN7PY9sQTVechxKehUoYFeNqDVafXzrsoir1/n2rOUPoTCOiou+ACrIuI6om
	 lHpbInk2iJm1JEkA+lm4BCPyISyrmoaSIGcxcs96CTOm46xYGQXv6E5GNZsBG5wRbq6r1
	 7uyJlni94UVy3wgxtJEUgQX363uZDkq3t1TAtSCyBUvhP30VyHuz5JI1cS2vDv/OeFjUz
	 qFU1diQQj+AzgLhmLkbtfg4cgFHZNTh5XlAcVE+uiRZVYW0BPVA1E74KOdB3rXk53GQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242586;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6qycfNdsjX4QLBwgQfMQ4alQxFVNkc/BlhUz6Alxg1k=;
	b=cyvVU8EDcWboNFECJjNYWvwv9qoiNO7pYxxAWkKmgs6GtS5J6o3blJExiKiN4/pvhIgF
	 g5unDUlVpS78/9Zl8YyjZzYW0ci+YBmceSQVYPUcbomkfwBppcOj++uzhSk+ZQW5Q7t2H
	 XWg6qq46mdGW1sjnfd2bzSl78VW4+KEYpL2sQG10hQ6HacSBykS/PhNT+ibVxh8d6SIHl
	 iWnajsBKEg5bbKwhRUb9Zhy6uUsSzYurpIAFSE9ggHPoOUODOAeRyrXEj8yyrhe4LqcY6
	 dzTJaqhgpE0NeARWP+ttqMw866f8WgOu8MuH4Kpc448xvJ6SsW8AbV6InL7EkauEt0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKpi13dV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18721606A682;
	Wed,  2 Dec 2026 20:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKpi13dV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796242585;
	b=dX1F95cejAqcBzEpcMdy3pdlW52i86nv1ow5PMBwyucWqmu0KxJKxzbMKUsHgByWcDfj
	 fWo8H0Y26KTjfBm/Vbrjlgq1bCzZMU1/eWxkqD4B3tfW1lPG/nx2sXUTGz7IR9AVPnQH2
	 xO3wf3M/2LPSdPFI9wF914i1AoWLcJwwhcbo4Sz3hxvEb9SJ+xDF/+wKZouILQVJrzdoC
	 1oBj3gTCoZauNU/a7GWUHAzLzqNOIWmoJRsqGSgvFYMfM23fA7dJtRPNdE6G5z+Vkg3dC
	 to5HI1LZeOqkCmstf5HMNc+BhcsW702xRKRjaWhAZSl+1sUiVErlcaE3nbkv6RGNp+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796242585;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6qycfNdsjX4QLBwgQfMQ4alQxFVNkc/BlhUz6Alxg1k=;
	b=yV+0kQva4sl4Zr/uxxiT+n8TQDnPsbDWfwSZ3FVgOtZI3RsHsvi1xFQmk2604JO7zlpX
	 Zju56tLixZft4BftAteKFSb4MB/shkbfw2oUKiM2u5tMP4nr9bg9b9ksEC/SoskvJLEMs
	 C9nMxSsWn/YuVU9k/qirAjoBHeKf84yMFRS7Drs0fWqZUbVtQX068AwBkVfOBel0Itl9d
	 qAop4Pq7i9X+oSGL+xVq+dBexnDoaubCKGoLzViAZBc2fJJ1JTOcG7YMjz1TTRkeRztTz
	 NDp4p4VCPQlOcaQlugZb9SSPf/WFo+75RN+cTIUw/07ylhEjo9mAY/JXVoWSsFEU3xA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9976A1F00923;
	Wed,  2 Dec 2026 20:16:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242585;
	bh=6qycfNdsjX4QLBwgQfMQ4alQxFVNkc/BlhUz6Alxg1k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IKpi13dVYQokhdi6EXbGEXb7tzw6YBP46rY0pnLeCH/cFivb+r2Dwxi7yb1iIYZjp
	 Des5tL9eFaYJai2DGrQUB2+ot5OGyxDhHhpjhuvI7txpv00eAbISF6zwnG7zfQjuDj
	 kBQLcQpJ3cZd2DSK4m6MJrpHlyqNhPSPJVtshEa7eazAPdC/U/EoGXTWDLkznwKjiK
	 E31kzPUdrehBzK6sfLsXslhwsJMgg8xP21ziQL6WohImh70wa6xtK+NijBT90yrBxs
	 cR3ZnjhgPhsTq6jl1E05Ha2OPVHSSLZScEJj7k/YbJHH2wVMb/Icxf3s9ccwh7tHeD
	 TLqT8rTfuZy6A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29AAC4F650;
	Wed,  2 Dec 2026 20:16:23 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 02 Dec 2026 20:16:14 +0000
Subject: [PATCH net v10 4/5] net: phy: run a postponed PHY interrupt
 handler directly on resume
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
Message-Id: <20261202-b4-phylib-mac-pm-irq-v3-v10-4-2f938d473f17@iav.lv>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5865; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=MvhLGwGvovpP43emQOP3KZ/BIaSG3tp9dOOwD/EbBj4=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkCNVPmvGdPaLzf365axDnji4bOfIE/XddZ9pwU/N9k7
 xi0YStLRykLgxgXg6yYIsuEQxq3MpZc/evvYf4AZg4rE8gQBi5OAZjI/uuMDK3XeApqi7lC91rb
 TOPI2bVzVYW8W/nR3lQ9rQbei6yT7jH8Zp8rZxx98kiXou7Ruav/t52ojtud+PcGa4nJwoYtx7M
 3cgMA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

mdio_bus_phy_resume_irq() reruns a postponed interrupt with
irq_wake_thread(). A PHY interrupt behind a nested threaded interrupt
controller, such as an I2C or SPI GPIO expander, has no interrupt
thread, so irq_wake_thread() does nothing and the postponed interrupt
is lost: the PHY keeps its status latched and its INT line asserted.

For a PHY that the MDIO bus suspended, mdio_bus_phy_resume() calls
phy_init_hw() before the rerun, and config_intr() there acknowledges
the latched status in drivers such as realtek. A PHY that the bus did
not suspend, as with Wake-on-LAN enabled, gets no phy_init_hw() and
loses the interrupt today. A later patch brings PHYs with MAC-managed
PM under postponing, and stmmac, for one, does not call phy_init_hw()
on resume.

Call the PHY driver's handler from mdio_bus_phy_resume_irq(), as
phy_interrupt() does, but only for a PHY that has its interrupt
requested: on a shared line irq_rerun outlives phy_free_interrupt(),
and the handler would run on a PHY that no longer uses the line.
Hold irq_pm_lock across the call and around phy_disable_interrupts()
in phy_free_interrupt(), so that the free waits for the handler, as
free_irq() waits for the thread.

The interrupts flag does not tell whether the interrupt is requested:
some drivers, such as dp83867 and micrel, set it in their resume
callbacks. Add irq_requested for that; only phy_request_interrupt() and
phy_free_interrupt() write it, under irq_pm_lock held across
request_threaded_irq() and free_irq().

Fixes: 1758bde2e4aa ("net: phy: Don't trigger state machine while in suspend")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/net/phy/phy.c        |  8 +++++---
 drivers/net/phy/phy_device.c | 13 ++++++++++---
 include/linux/phy.h          |  7 +++++--
 3 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index b91723867892..6dce49f01d2b 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -1488,11 +1488,13 @@ void phy_request_interrupt(struct phy_device *phydev)
 	mutex_lock(&phydev->irq_pm_lock);
 	if (phydev->irq_rerun && !irq_has_action(phydev->irq_rerun_line))
 		phydev->irq_rerun = false;
-	mutex_unlock(&phydev->irq_pm_lock);
 
 	err = request_threaded_irq(phydev->irq, NULL, phy_interrupt,
 				   IRQF_ONESHOT | IRQF_SHARED,
 				   phydev_name(phydev), phydev);
+	phydev->irq_requested = !err;
+	mutex_unlock(&phydev->irq_pm_lock);
+
 	if (err) {
 		phydev_warn(phydev, "Error %d requesting IRQ %d, falling back to polling\n",
 			    err, phydev->irq);
@@ -1516,10 +1518,10 @@ EXPORT_SYMBOL(phy_request_interrupt);
  */
 void phy_free_interrupt(struct phy_device *phydev)
 {
-	phy_disable_interrupts(phydev);
-
 	mutex_lock(&phydev->irq_pm_lock);
+	phy_disable_interrupts(phydev);
 	free_irq(phydev->irq, phydev);
+	phydev->irq_requested = false;
 	/* free_irq() shuts down a line left without users and the next request
 	 * resets its depth; mdio_bus_phy_resume_irq() enables a shared line.
 	 */
diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index 2d2058c29f30..16b398794486 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -355,12 +355,19 @@ static __maybe_unused void mdio_bus_phy_resume_irq(struct phy_device *phydev)
 	mutex_lock(&phydev->irq_pm_lock);
 	if (phy_interrupt_is_valid(phydev))
 		synchronize_irq(phydev->irq);
-	/* The PHY may have fallen back to polling since it disabled the line */
+	/* The PHY may have fallen back to polling since it disabled the line,
+	 * or freed its interrupt while another user keeps the line.
+	 */
 	if (phydev->irq_rerun) {
 		phydev->irq_rerun = false;
 		enable_irq(phydev->irq_rerun_line);
-		if (phydev->irq == phydev->irq_rerun_line)
-			irq_wake_thread(phydev->irq, phydev);
+		/* A nested threaded line has no thread; we run the handler */
+		if (phydev->irq == phydev->irq_rerun_line &&
+		    phydev->irq_requested) {
+			mutex_lock(&phydev->lock);
+			phydev->drv->handle_interrupt(phydev);
+			mutex_unlock(&phydev->lock);
+		}
 	}
 	mutex_unlock(&phydev->irq_pm_lock);
 }
diff --git a/include/linux/phy.h b/include/linux/phy.h
index 42004e45fb3a..23d88cfa858b 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -653,6 +653,7 @@ struct phy_oatc14_sqi_capability {
  *                 handling shall be postponed until PHY has resumed
  * @irq_rerun: Set by the postponed interrupt that disabled the line
  * @irq_rerun_line: The line the postponed interrupt disabled
+ * @irq_requested: Set while the PHY has its interrupt requested
  * @default_timestamp: Flag indicating whether we are using the phy
  *		       timestamp as the default one
  * @interface: enum phy_interface_t value
@@ -677,6 +678,7 @@ struct phy_oatc14_sqi_capability {
  * @lock:  Mutex for serialization access to PHY
  * @irq_pm_lock: Held by the PM callbacks, and by the requesting and freeing
  *               of the interrupt where they test and clear @irq_rerun;
+ *               protects @irq_requested; taken before @lock;
  *               phy_interrupt() never takes it
  * @state_queue: Work queue for state machine
  * @link_down_events: Number of times link was lost
@@ -735,6 +737,7 @@ struct phy_device {
 	bool irq_suspended;
 	bool irq_rerun;
 	int irq_rerun_line;
+	bool irq_requested;
 
 	unsigned default_timestamp:1;
 
@@ -812,8 +815,8 @@ struct phy_device {
 	struct delayed_work state_queue;
 
 	struct mutex lock;
-	/* Held where the PM callbacks and the requesting and freeing of the
-	 * interrupt test and clear irq_rerun
+	/* Protects irq_requested; held where the PM callbacks and the interrupt
+	 * request and free paths test and clear irq_rerun
 	 */
 	struct mutex irq_pm_lock;
 

-- 
2.43.0


