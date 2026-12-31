Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798751933;
	b=u4XdNMN3D4b9yl/OOhYFfvfIiJOvcNG+mqU9QKTY+bIZSO3k8zEcQJEZNChEyv8YTDwO
	 kcckflmXg0QQkcbFmLR2wOeo6KEgKsszo/9pQlD5Cz90TDlYh64v/44dMSjT3MFuEFEee
	 eVLdL3ECLjH/4M+AtTDAvl44dA31JqjZFNHqZsmjlEKhmeliA0NKVqoxI3nYnksYkJUhc
	 kRQPAs6UYfkfXy/4u+ty4Z2BoHkfYq9s8M/duJXAD5mmGwuXxKtaH2CnDDFJ2XZceZ0mL
	 CNKhZyNUYu9UUhruC0omtuQFPJ48+nXAbs9QV5kuMNk8SodwpDHty6bbpbQQ3LhWdkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751933;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+bqrpi11WbLQmjezNP7Bs6UJi41bMggAx3/24gEsBxI=;
	b=pEx0Zd34Z8sz03vMUlNd1Zn0A8y4KRqNMqipsM8zSeQghqJr/x2JCu/slkcTL8jD6Ibo
	 C3v/+VnPY48P7dahiO/PJM0Op94nBsfAq3jEDlsAx4f99lHYELg4d16yKyvq6cYR5WmF6
	 dj7HqDNgxBo90Wzt/ZRzOXr4NdgDeIfSXBygjvQIfZctqacreU6RZJgeNpYAzwGORYAqb
	 Otf460gXeMv+8GqN+DHwkL5y2UoPpkM6O2YbqkbIhx5JjtxhtWG+9RMINIVKkKiAz60Bl
	 3pn43jLP3TmnbwobYjHoAtNq7q64F42Y+cSSnjWQhwUO0/L1C+/2jAsq3+hIlCmDLKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNoXbbi2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC4B606A31F;
	Thu, 31 Dec 2026 21:18:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VNoXbbi2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798751933;
	b=2X2Tqc6+He5QTRwVvAekOSmtCK++Phrtk14BWbpXvwBqg2AZoEKab+HSTIZdjqIW062M
	 rCkS/T2XXq8h/mGigoIES0YpQ1qcKKUqAYmaEWDJGzQ/foJoFI4geBi1WIGGCefciJem0
	 GmnhDLr6bdEU1pMCxQ2mGRK7DseITQb4IfakOpAQQ4LYTQZvoSNbfUS9hkbv80In0WmK5
	 U40IN4Uiw4F2Su25DayfbPYb/6VxqPt8p1r3GekvZu65nUtd4Fc5MZIgOnQEFnvRItkBq
	 809HnHwg43JLlo2SY2yekTgARERGaIzV3VOEJTsR3KeqFdTf6gErH1lYkyF5Yzxrlxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798751933;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+bqrpi11WbLQmjezNP7Bs6UJi41bMggAx3/24gEsBxI=;
	b=w5ieqrD0Tisv2q2gEmfm0Yw7qSImhtkGUVTThMb8Nv7I5Y8LxiROnrJCUjPGdwlLYD0H
	 iqD56b2LByxhu93kk0QG5H1All9evh6PrHrL+ng+AVFc4KsPWwdb3vnzVlrjCuIkDFEYk
	 /nnmxb7PAvEIwEQnVca64holLfB9Y4JcMHGYn6Q4rkw/CSASFwyrv++OJ0sOvJgXM2yKf
	 F/sdI4wj/AdKDdPd31/Qmr6AwVkY2rAbPbn3vCRbNOVxpZTGuxkkeg/J6QVQidrS5fnpY
	 MpFIqy8kp42tCwCdLZYh7QJSaK+s3IERezKtSgyBjtKRFy5LbEZ6Ov9D7aKbL7sZRuw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 562881F000CA;
	Thu, 31 Dec 2026 21:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798751933;
	bh=+bqrpi11WbLQmjezNP7Bs6UJi41bMggAx3/24gEsBxI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=VNoXbbi23XXp7MY3p6YHcAIWyBbXUbcX+qV8yJK0RHPiwyVWcayPyeCDLvIESpxPO
	 AkwkX8IvUrYm5i19qPJ8unI+Rx3HYHrFtqCdtxUGXgTtX7kZLcsdwpOtmF1auQKp5X
	 1RYSL8tESRWKcS92BkdDbcbQIzqrl7v2PT6by0ezfZvRX0+A1ya6HoxbSmBY7is8wR
	 H2LA/lhE3V0h2Z+CzbhM093+XwVNE+f9GjpMV8fQ5sUoGNX81PwlQJdb7T75Z/naaw
	 GW9z/EBRPmVhtdFuANry/tqU2vwcSS4V7a1XTgmE+prVFLZg+rSiUUd4tvXDZieZZu
	 FpSkTRVG4oH0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 89A5654EEA;
	Thu, 31 Dec 2026 21:18:51 +0000 (UTC)
From: Hugo Sales via B4 Relay <devnull+hugo.hsal.es@kernel.org>
Date: Thu, 31 Dec 2026 21:18:51 +0000
Subject: [PATCH] PCI: pciehp: Don't add devices while the port is being
 suspended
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
Message-Id: <20261231-pciehp-no-hotadd-in-suspend-v1-1-f177211a5855@hsal.es>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAwA0F8ZORuwVTrwV8RD16Q2HtrSbEMY+
 /d1enyXt4FyE1Z4DBs0XkWl5A5zGSAkn9+MQt1gr9YZezNYg3CqmAumMnsilIy6aOVMOLopjtZ
 58vEOfaiNo3x/+/P1ty7Th8N8lrDvB3LDG+9/AAAA
X-Change-ID: 20261231-pciehp-no-hotadd-in-suspend-76bf726adaf4
To: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Mika Westerberg <westeri@kernel.org>, 
 Mario Limonciello <superm1@kernel.org>, Marco Sousa <marcomsousa@gmail.com>, 
 linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Hugo Sales <hugo@hsal.es>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=11300; i=hugo@hsal.es;
 h=from:subject:message-id;
 bh=yil0fAqMdQQxdNvfjElDUDpsPKNYASQuXbQDWKI7VKA=;
 b=owJ4nJvAy8zAJVbLU7f+5A3TBYyn1ZIYss2O7Uqdue5hTF2G9N1pz96JCP1YZsg+e9FZJTPDN
 9fk5hWUuFR0lLIwiHExyIopsuje8GRgmTh5Zk7R8yUwc1iZQIYwcHEKwEQ0tjEy7Hy7flnLpLk3
 7ZLVbjH/0Uld7GQdJsb7eel5TTsz3o1J5owMTYfPilw7v/8W17VA+YdV2a9nvrmz76vyE74CifQ
 fk17HMQAAhsBLsA==
X-Developer-Key: i=hugo@hsal.es; a=openpgp;
 fpr=193D095149CF7E8737B39064D912B0DB205A91C1
X-Endpoint-Received: by B4 Relay for hugo@hsal.es/default with auth_id=1417
X-Original-From: Hugo Sales <hugo@hsal.es>
Reply-To: hugo@hsal.es
Content-Transfer-Encoding: 7bit

From: Hugo Sales <hugo@hsal.es>

If a card shows up while the system is going to sleep, pciehp can add it
below a port that is already being suspended. Nothing saves the new
device's config space, so if the port goes to D3cold, its BARs are zero
after resume and its driver fails to probe

This happens on an ASUS ROG Flow X13, where the internal GPU and an
external one share a slot. When the external one is unplugged, the
firmware connects the internal one again:

  pcieport 0000:00:01.1: pciehp: Slot(0): Card present
  pcieport 0000:00:01.1: pciehp: Slot(0): Link Up
  pci 0000:01:00.0: PM: parent 0000:00:01.1 should not be sleeping

Add ->prepare() and ->complete() callbacks for port services. In
->prepare(), pciehp stops adding devices and waits for one that is
already being added. It adds an ignored card on resume, or in
->complete() if the transition was aborted before the port suspended

The PM core holds the port's device_lock during ->prepare(). Error
recovery can wait for that lock while it blocks the device from being
added, so return -EAGAIN after 5 seconds to have the PM core drop the
lock and try again. Abort the transition after 20 seconds

Signed-off-by: Hugo Sales <hugo@hsal.es>
---
Documentation/driver-api/pm/devices.rst makes drivers responsible for not
adding children after ->prepare(), so I did this in pciehp and not in the
PM core

Marco Sousa reported the same "should not be sleeping" message on an ASUS
Zenbook S 16 with a Thunderbolt dock, where s2idle then hangs. I don't
have one, so I don't know if this fixes it:
https://lore.kernel.org/all/CAHRsBfbYF3wocif+a0FRyBBkhcL+FtKF2qm=ne0jgLCzL8cH9w@mail.gmail.com/

Tested in a VM with pm_test, on suspend, aborted suspend and hibernation.
Without the patch, the card is added mid-transition. With it, the card is
added afterwards

On the Flow X13, I ran an earlier, unposted version on 7.4 through 6
unplugs around sleep and 10 while awake. There was no hang, and the
internal GPU came back and worked after all 16
---
 drivers/pci/hotplug/pciehp.h      |  8 ++++
 drivers/pci/hotplug/pciehp_core.c | 84 ++++++++++++++++++++++++++++++++++++++-
 drivers/pci/hotplug/pciehp_ctrl.c | 20 ++++++++++
 drivers/pci/pcie/portdrv.c        | 24 +++++++++++
 drivers/pci/pcie/portdrv.h        |  2 +
 5 files changed, 136 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/hotplug/pciehp.h b/drivers/pci/hotplug/pciehp.h
index debc79b0adfb2..e4410d0d1c65d 100644
--- a/drivers/pci/hotplug/pciehp.h
+++ b/drivers/pci/hotplug/pciehp.h
@@ -72,6 +72,11 @@ extern int pciehp_poll_time;
  * @state: current state machine position
  * @state_lock: protects reads and writes of @state;
  *	protects scheduling, execution and cancellation of @button_work
+ * @no_hotadd: whether to ignore new cards until the system has resumed;
+ *	protected by @state_lock
+ * @missed_hotadd: whether a card was ignored because of @no_hotadd;
+ *	protected by @state_lock
+ * @prepare_tries: how many times in a row pciehp_prepare() timed out
  * @button_work: work item to turn the slot on or off after 5 seconds
  *	in response to an Attention Button press
  * @hotplug_slot: structure registered with the PCI hotplug core
@@ -108,6 +113,9 @@ struct controller {
 
 	u8 state;				/* state machine */
 	struct mutex state_lock;
+	bool no_hotadd;
+	bool missed_hotadd;
+	unsigned int prepare_tries;
 	struct delayed_work button_work;
 
 	struct hotplug_slot hotplug_slot;	/* hotplug core interface */
diff --git a/drivers/pci/hotplug/pciehp_core.c b/drivers/pci/hotplug/pciehp_core.c
index a25fbd9954247..3eb3794b749c0 100644
--- a/drivers/pci/hotplug/pciehp_core.c
+++ b/drivers/pci/hotplug/pciehp_core.c
@@ -315,7 +315,7 @@ static int pciehp_resume_noirq(struct pcie_device *dev)
 }
 #endif
 
-static int pciehp_resume(struct pcie_device *dev)
+static void pciehp_enable_and_check(struct pcie_device *dev)
 {
 	struct controller *ctrl = get_service_data(dev);
 
@@ -323,10 +323,86 @@ static int pciehp_resume(struct pcie_device *dev)
 		pcie_enable_interrupt(ctrl);
 
 	pciehp_check_presence(ctrl);
+}
+
+#ifdef CONFIG_PM_SLEEP
+static int pciehp_resume(struct pcie_device *dev)
+{
+	struct controller *ctrl = get_service_data(dev);
+
+	/* Not in pciehp_runtime_resume(), which can run after ->prepare() */
+	mutex_lock(&ctrl->state_lock);
+	ctrl->no_hotadd = false;
+	ctrl->missed_hotadd = false;
+	mutex_unlock(&ctrl->state_lock);
+
+	pciehp_enable_and_check(dev);
+
+	return 0;
+}
+
+/*
+ * pciehp_resume() doesn't run if the transition was aborted before the port
+ * suspended, so check for an ignored card here
+ */
+static int pciehp_complete(struct pcie_device *dev)
+{
+	struct controller *ctrl = get_service_data(dev);
+	bool missed;
+
+	mutex_lock(&ctrl->state_lock);
+	missed = ctrl->missed_hotadd;
+	ctrl->no_hotadd = false;
+	ctrl->missed_hotadd = false;
+	mutex_unlock(&ctrl->state_lock);
+
+	if (missed)
+		pciehp_check_presence(ctrl);
 
 	return 0;
 }
 
+/*
+ * Nothing may be added below the port after ->prepare(). Wait for a card that
+ * is already being added, so that the PM core suspends it too
+ */
+static int pciehp_prepare(struct pcie_device *dev)
+{
+	struct controller *ctrl = get_service_data(dev);
+
+	mutex_lock(&ctrl->state_lock);
+	ctrl->no_hotadd = true;
+	mutex_unlock(&ctrl->state_lock);
+
+	if (wait_event_timeout(ctrl->requester,
+			       READ_ONCE(ctrl->state) != POWERON_STATE,
+			       5 * HZ)) {
+		ctrl->prepare_tries = 0;
+		return 0;
+	}
+
+	/*
+	 * Undo the above, the PM core only calls ->complete() if ->prepare()
+	 * succeeds
+	 */
+	pciehp_complete(dev);
+
+	/*
+	 * Error recovery can block adding the card with pci_bus_sem while it waits
+	 * for the port's device_lock, which the PM core holds here. On -EAGAIN,
+	 * the PM core drops the lock and tries again. Give up after 20 seconds,
+	 * because the card's driver may be waiting for frozen user space
+	 */
+	if (++ctrl->prepare_tries < 4)
+		return -EAGAIN;
+
+	ctrl->prepare_tries = 0;
+	ctrl_warn(ctrl, "Slot(%s): Card is still being added, aborting suspend\n",
+		  slot_name(ctrl));
+	return -EBUSY;
+}
+#endif
+
 static int pciehp_runtime_suspend(struct pcie_device *dev)
 {
 	pciehp_disable_interrupt(dev);
@@ -346,7 +422,9 @@ static int pciehp_runtime_resume(struct pcie_device *dev)
 	     pme_is_native(dev))
 		pcie_clear_hotplug_events(ctrl);
 
-	return pciehp_resume(dev);
+	pciehp_enable_and_check(dev);
+
+	return 0;
 }
 #endif /* PM */
 
@@ -360,9 +438,11 @@ static struct pcie_port_service_driver hpdriver_portdrv = {
 
 #ifdef	CONFIG_PM
 #ifdef	CONFIG_PM_SLEEP
+	.prepare	= pciehp_prepare,
 	.suspend	= pciehp_suspend,
 	.resume_noirq	= pciehp_resume_noirq,
 	.resume		= pciehp_resume,
+	.complete	= pciehp_complete,
 #endif
 	.runtime_suspend = pciehp_runtime_suspend,
 	.runtime_resume	= pciehp_runtime_resume,
diff --git a/drivers/pci/hotplug/pciehp_ctrl.c b/drivers/pci/hotplug/pciehp_ctrl.c
index 7805f697a02ce..5b35bd4fe5d7b 100644
--- a/drivers/pci/hotplug/pciehp_ctrl.c
+++ b/drivers/pci/hotplug/pciehp_ctrl.c
@@ -200,6 +200,7 @@ void pciehp_handle_button_press(struct controller *ctrl)
 				  slot_name(ctrl));
 		} else {
 			ctrl->state = OFF_STATE;
+			ctrl->missed_hotadd = false;
 			pciehp_set_indicators(ctrl, PCI_EXP_SLTCTL_PWR_IND_OFF,
 					      PCI_EXP_SLTCTL_ATTN_IND_OFF);
 			ctrl_info(ctrl, "Slot(%s): Button press: canceling request to power on\n",
@@ -286,6 +287,25 @@ void pciehp_handle_presence_or_link_change(struct controller *ctrl, u32 events)
 		return;
 	}
 
+	/*
+	 * The port may already be suspending. A card added now wouldn't suspend
+	 * with it and would lose its config space in D3cold. pciehp_resume() or
+	 * pciehp_complete() checks the slot again
+	 */
+	if (ctrl->no_hotadd) {
+		ctrl_dbg(ctrl, "Slot(%s): Ignoring card until resume\n",
+			 slot_name(ctrl));
+		if (ctrl->state == BLINKINGON_STATE) {
+			ctrl->state = OFF_STATE;
+			cancel_delayed_work(&ctrl->button_work);
+			pciehp_set_indicators(ctrl, PCI_EXP_SLTCTL_PWR_IND_OFF,
+					      INDICATOR_NOOP);
+		}
+		ctrl->missed_hotadd = true;
+		mutex_unlock(&ctrl->state_lock);
+		return;
+	}
+
 	switch (ctrl->state) {
 	case BLINKINGON_STATE:
 		cancel_delayed_work(&ctrl->button_work);
diff --git a/drivers/pci/pcie/portdrv.c b/drivers/pci/pcie/portdrv.c
index f1beb440a3dce..5c82615fc44ee 100644
--- a/drivers/pci/pcie/portdrv.c
+++ b/drivers/pci/pcie/portdrv.c
@@ -393,6 +393,17 @@ static int pcie_port_device_iter(struct device *dev, void *data)
 }
 
 #ifdef CONFIG_PM
+/**
+ * pcie_port_device_prepare - prepare port services for a system PM transition
+ * @dev: PCI Express port to handle
+ */
+static int pcie_port_device_prepare(struct device *dev)
+{
+	size_t off = offsetof(struct pcie_port_service_driver, prepare);
+
+	return device_for_each_child(dev, &off, pcie_port_device_iter);
+}
+
 /**
  * pcie_port_device_suspend - suspend port services associated with a PCIe port
  * @dev: PCI Express port to handle
@@ -419,6 +430,17 @@ static int pcie_port_device_resume(struct device *dev)
 	return device_for_each_child(dev, &off, pcie_port_device_iter);
 }
 
+/**
+ * pcie_port_device_complete - end a system PM transition for port services
+ * @dev: PCI Express port to handle
+ */
+static void pcie_port_device_complete(struct device *dev)
+{
+	size_t off = offsetof(struct pcie_port_service_driver, complete);
+
+	device_for_each_child(dev, &off, pcie_port_device_iter);
+}
+
 /**
  * pcie_port_device_runtime_suspend - runtime suspend port services
  * @dev: PCI Express port to handle
@@ -649,6 +671,7 @@ static int pcie_port_runtime_idle(struct device *dev)
 }
 
 static const struct dev_pm_ops pcie_portdrv_pm_ops = {
+	.prepare	= pcie_port_device_prepare,
 	.suspend	= pcie_port_device_suspend,
 	.resume_noirq	= pcie_port_device_resume_noirq,
 	.resume		= pcie_port_device_resume,
@@ -657,6 +680,7 @@ static const struct dev_pm_ops pcie_portdrv_pm_ops = {
 	.poweroff	= pcie_port_device_suspend,
 	.restore_noirq	= pcie_port_device_resume_noirq,
 	.restore	= pcie_port_device_resume,
+	.complete	= pcie_port_device_complete,
 	.runtime_suspend = pcie_port_runtime_suspend,
 	.runtime_resume	= pcie_port_device_runtime_resume,
 	.runtime_idle	= pcie_port_runtime_idle,
diff --git a/drivers/pci/pcie/portdrv.h b/drivers/pci/pcie/portdrv.h
index e1b6a8af6f712..47e657dbab8ae 100644
--- a/drivers/pci/pcie/portdrv.h
+++ b/drivers/pci/pcie/portdrv.h
@@ -77,9 +77,11 @@ struct pcie_port_service_driver {
 	const char *name;
 	int (*probe)(struct pcie_device *dev);
 	void (*remove)(struct pcie_device *dev);
+	int (*prepare)(struct pcie_device *dev);
 	int (*suspend)(struct pcie_device *dev);
 	int (*resume_noirq)(struct pcie_device *dev);
 	int (*resume)(struct pcie_device *dev);
+	int (*complete)(struct pcie_device *dev);
 	int (*runtime_suspend)(struct pcie_device *dev);
 	int (*runtime_resume)(struct pcie_device *dev);
 

---
base-commit: 82b2a2eebcde98efd5791b269cb9b037b57da4f9
change-id: 20261231-pciehp-no-hotadd-in-suspend-76bf726adaf4

Best regards,
--  
Hugo Sales <hugo@hsal.es>


