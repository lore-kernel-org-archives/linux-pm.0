Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797282417;
	b=zO/musbs3ksLZ2dCJdvcDAk22WMEWsZ2qNJ1/NL826td/m5cax3nyK9Mj3d3z806zDyI
	 ROcIPyUsgCsitIS7p0pP8oBp9So57YaHws7yl4RQ10/q2EyQQr1CqvWncMu2PPc3Ja0f6
	 Rec6qZ0ZrixhSsaXZiPNGapaYbqDUqXXzZ6Zr/1JdifuSbgsZuToDUMQcFSB6BXemsda+
	 gJPKzayMPFH9VKM9RBL5FXQPAuZSirGVIsXkhZZo7g4xpKWdCy/kSc8yGZB/vy8xI3VMx
	 Op+JqsEnHL/baVJEZwLbV54A1L9Erla5JBd+eRpNX7yX5NhmPd0yOH19oVMPwPlv7Mw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282417;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Kr6OdOYWEjIDLdTYbhX1LYqfgQmLkxyJ1HuWR6AEebo=;
	b=RndW/3jVjsBff07WpnfK+e9COCAPM4/yEdYTMIo0aVkYE039wPD+2FqcMprsB2xcIZnw
	 YFLubjRrXlnHpIde/0pq0FMi49GngcgqIJPElOCpC9XoIGOO21gIcuudM+yttXyd1eQGF
	 FuB/NJGnjMaE5OqioqyDIc2jPIb2g3T+G80K/xZ1BudJ34OI96XXW5Tx5EJ726SsfSoRH
	 M84jGbiOMKADWnK95sY7YsNZ0CO0bgHv8/ldiAFoi/mtFiWvD0ww1QanYiVTi9DcMcDDv
	 DZ0beoO9fE0JDcr+1URl2vuPrK1KOsSR29L6mfEaBvWgO1fXsv1mGDCz2bHMCF36B7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bIiGE++i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7F1606A69B;
	Mon, 14 Dec 2026 21:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bIiGE++i
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797282416;
	b=w/dxb1Y2KX19Cmqdn0atcDpWzz6vWbo9rB+kY1+V+2ye4L1ttCuRRAhndyDy9VjeDuIh
	 clCZhNzptVFAakz8BSA4yevA53zIK4ONPchKjHTBIxG7PK1P7D8x4WLaeGAffdFWwnKHx
	 02DIkAtJms2LDfQUG2cx9NYCi0KoaYe3OYTPknfAbBrfPfTfuEpJcmmFtNVeHGiYBmV6q
	 mUYhVPWucqB/UnXNVorN9sDQAjpg1drjQJojE5rD3xy/vVosYPjaU1pqdd/ZdXu5/q5Vz
	 e1tMrEMt7Sqeq1EJwZ3HpR3zfCyo02ug48gkmQ6rVReGm4KOtF9EzyR5KJG6RZ2aS9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797282416;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Kr6OdOYWEjIDLdTYbhX1LYqfgQmLkxyJ1HuWR6AEebo=;
	b=isRworlvDlzCfEcR5f0UahTNu45/6zzAPy7tD4Jgcq0otbd+xELnTkGrrlgcxRnhbwl7
	 NTqrPBbeGWc1MpzwsFThLVc+G7BXkpFoqI+2lG0Epub1yEwCVPJ7G4W0E1lkd2WUT2xxo
	 7M5+rG+DWjOpdY6ndE3JSIyJnVk1F3KbxiEq8ZLJRfLPN/UhzEkkPug2AQAmmXXOLgwbU
	 r8WkdwUzs1kO3AFR5rQ0QMsmgZFGtcOTpOQmqAXCm8R0YhlnadznMsChoEcCp0Tp60A7S
	 q7po+pe6Tmu8grLP28zIyhjBzeOv9cS1HrFO8gdflKSdF5b2mGcukD90vcM680tijJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AC89D1F01567;
	Mon, 14 Dec 2026 21:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797282416;
	bh=Kr6OdOYWEjIDLdTYbhX1LYqfgQmLkxyJ1HuWR6AEebo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bIiGE++iOuLGuV6ZW20eKbI+4Vn3Bs7ifdA3l9QzAykmjAFBz9EWQeAullqx9iEyN
	 s1A9IpQtEwrqRzltcUV2EW6itkFEJIJ0vzxBH59BxeyrXl4I6Dey8324LiiyXuJRBT
	 rB19hBYQM0A8KqDTxzBkFahlQllN/0viYYpEJWtyfbsLis+s7Fbsx3bOgtuiH4AUCu
	 LOsB6GqmLk01lRsbd5/JodjGp7zf45Sod05p1iij7/qjxqPg+9kTkkYkFesA36xs4n
	 8jp/EYthCJId/4QegfqmBoGJMyy/gthBg3/rERF7Xh7x1DecTqC0dG4RJuaPhi2dbY
	 988yxqoGVavsQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 373D553D38;
	Mon, 14 Dec 2026 21:06:55 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Mon, 14 Dec 2026 21:06:50 +0000
Subject: [PATCH net-next v12 4/5] net: phy: run a postponed PHY interrupt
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
Message-Id: <20261214-b4-phylib-mac-pm-irq-v3-v12-4-8fef3c4163a2@iav.lv>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4967; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=fAzFpUa/gzkEtgDPA/ByT5DpisKzFN6Yl7x/Pg/U3og=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkKUTkpSvJub06udg+06dl5nuGvzfa/Roa7S1bNffSId
 avecuPejlIWBjEuBlkxRZYJhzRuZSy5+tffw/wBzBxWJpAhDFycAjCRTf4M/9RWXKp0VbB30O2r
 TbmQ8nzzzp66Xe/+HfHM3/3g5+nZM5gYGf7OXFjOv+ZphndffO6lKcwiMZ/qMmpmPjQV7Ndelmi
 9igkA
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

mdio_bus_phy_resume_irq() reruns a postponed interrupt with
irq_wake_thread(). A PHY behind a nested threaded irqchip, such as an
I2C GPIO expander, has no interrupt thread, so the interrupt is lost
and the PHY keeps its INT line asserted.

Call the PHY driver's handler directly, as phy_interrupt() does, and
only for a PHY that has its interrupt requested. Track that in
irq_requested: some drivers set the interrupts flag in their resume
callbacks. irq_pm_lock covers the call, and phy_free_interrupt() takes
it, so the free waits for the handler.

Found by an AI review agent, not reproduced. Tested with the series on
Helios64 and ODROID-HC4.

Fixes: 1758bde2e4aa ("net: phy: Don't trigger state machine while in suspend")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/net/phy/phy.c        |  8 +++++---
 drivers/net/phy/phy_device.c | 13 ++++++++++---
 include/linux/phy.h          |  7 +++++--
 3 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/drivers/net/phy/phy.c b/drivers/net/phy/phy.c
index 85d1b7e10d51..48c3dc87291f 100644
--- a/drivers/net/phy/phy.c
+++ b/drivers/net/phy/phy.c
@@ -1495,11 +1495,13 @@ void phy_request_interrupt(struct phy_device *phydev)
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
@@ -1523,10 +1525,10 @@ EXPORT_SYMBOL(phy_request_interrupt);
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
index f6aa84e4facc..9c716bca306c 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -355,12 +355,19 @@ static void mdio_bus_phy_resume_irq(struct phy_device *phydev)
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
+		/* Call the handler: a nested threaded line has no thread */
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
index 4d5063aeb17d..ade07860644b 100644
--- a/include/linux/phy.h
+++ b/include/linux/phy.h
@@ -654,6 +654,7 @@ struct phy_oatc14_sqi_capability {
  *                 handling shall be postponed until PHY has resumed
  * @irq_rerun: Set by the postponed interrupt that disabled the line
  * @irq_rerun_line: The line the postponed interrupt disabled
+ * @irq_requested: Set while the PHY has its interrupt requested
  * @default_timestamp: Flag indicating whether we are using the phy
  *		       timestamp as the default one
  * @interface: enum phy_interface_t value
@@ -678,6 +679,7 @@ struct phy_oatc14_sqi_capability {
  * @lock:  Mutex for serialization access to PHY
  * @irq_pm_lock: Held where the PM callbacks and the requesting and freeing
  *               of the interrupt test and clear @irq_rerun;
+ *               protects @irq_requested; taken before @lock;
  *               phy_interrupt() never takes it
  * @state_queue: Work queue for state machine
  * @link_down_events: Number of times link was lost
@@ -736,6 +738,7 @@ struct phy_device {
 	bool irq_suspended;
 	bool irq_rerun;
 	int irq_rerun_line;
+	bool irq_requested;
 
 	unsigned default_timestamp:1;
 
@@ -813,8 +816,8 @@ struct phy_device {
 	struct delayed_work state_queue;
 
 	struct mutex lock;
-	/* Held where the PM callbacks and the requesting and freeing of the
-	 * interrupt test and clear irq_rerun
+	/* Protects irq_requested; held where the PM callbacks and the interrupt
+	 * request and free paths test and clear irq_rerun
 	 */
 	struct mutex irq_pm_lock;
 

-- 
2.53.0


