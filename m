Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796146180;
	b=fa3wqk75mqXoYiItvWRx11U+26WFvGS4gfDCUYj3fNfeC+az/JLSIor5B2fm49bvPqiz
	 vq6twcJw4T1ckLi3CUWiJWlH4b3IvuVmVzBZaSe0edvZ0LBHtGrVAsFIBvPjE5+XV80xj
	 bGwbq8ke/mnyiHN1kto+gACbMRpyxpcpknsecth4xFhRwowaBfrVf0odugSWVHZIV/3ZC
	 b/A7tJ63ssJjal2K+frOapSG04vcRoU2cezzKDgTgoDioQaQ59RlrtoC82cTCB0/5nDk1
	 FPbW/ZJ5ZYC0h6NfIy4n/TlK/YhxZaJ85YkbgxkkfC3GbtaS48PusfnTlcTt/z/rUDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146180;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CS+lv1pHnts2e5qIKqoYPsBwPqdbObgyYdHkFdZctkc=;
	b=ozTZM3KPGGtQlcIzLhEJKaGE7m7ewE8HB8MBZcfnkzWob5Vfz7eflg7Dhyt+BK9im9PU
	 9gIjDGYNEFaQVFMRvs+48byUwsnNqLahpl4CbXGTaMILl8Z2WbK2uwlqc51yOzWy4dMIJ
	 hTrqW19zzD9bWvOeA3KY7LkN+bpjS024q9pZxfaBe0CwMYYPWG3V+uA9g8oNKBBrHQxcN
	 GJj25KvWy6RJYinhERkBb+5wPvZXGNCsPt9HsVk1SbBdrHxqJ1taxs48sO4JO6Lns/gAE
	 88ehk1SZR7VV+QHm/fR2I98ult290Su+PUwd238TPFPnGb7mt4db41MgbZGp67FRIOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKPTFXfY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E54B8606A31A;
	Tue,  1 Dec 2026 17:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKPTFXfY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796146179;
	b=dUpr7Bznq9LS3pj751fd2DW/xgvkgm1fs7tiRyJr0Y5wjq72m80Gv3kCl6zpXVrfA5HO
	 ruh2N+JMYQ49L5dmU9/DDi4zTXbr8ZfBMl3t1WlX/L/v9d0vsrE5V5euEOHa2TZvti1nh
	 5bpvYe6VVhqy9UfikWGqLtnshFVLlKWSsTHuspNsc2Pei6Gifw2JGYy0DosFBXg3nUE1+
	 Uw+XhbAPH6jbwX3rNfYU+1ZRfzkSDG2Z4iPUgvrmJv3b9yzJcudpgFBqjl5AVD9cP18+R
	 Wi1wSVzghjnR6mOfInz7bdGMVVu9Z1gUs06bnuVjsVf7jzSUVOhYORVhaU9UqrRSA6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796146179;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CS+lv1pHnts2e5qIKqoYPsBwPqdbObgyYdHkFdZctkc=;
	b=2Q/4VtyYKwPIINVW0Wrbx61r5GznUwFEI1/iuOvet4jEP0xNMoRvK0rxcNZNsGozLzJD
	 VGWucbuIn9JLWhiX4JGjtPj5RpKQfrjGCuTqNRCutnJxI62Q+GJ4b6qdrrgmI803+rSvZ
	 5xSrPEXpuTbujM9OJ6QjlnOe+04auk7Z05RQoSBCJ+ECoB5+IkaglJ3tAaoSf5A7iCWQC
	 o+vQy0VsZBHzTuq0nssoLfmup8BEDP6QNi7/yhdW2ERKGGoo0f63mOyI9nxqnKsofEjpQ
	 9Qycai8+QNzI8YodN8VqdaDdheadnm2M9FPgFn90pxLkFQCdrHjgyG05T8RTPf+2tFg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD87C1F000C1;
	Tue,  1 Dec 2026 17:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796146179;
	bh=CS+lv1pHnts2e5qIKqoYPsBwPqdbObgyYdHkFdZctkc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kKPTFXfY36Ty0nm23YaMwdwmtWr7LlzGM0vUxhKOCJR/arIuVp/7l6QS2RtByt/wv
	 gyKW23jCzkpTPaNqg5q6PBmsFa7XCJlz1zi9tLSRAkTju1zL9K9xl8S8nKjCb9dhQl
	 rOPUKPRbkDMoRQJ+OUaC5/J9zl1rAHQ2+8n79IrtdNtUKgSYR7yD+I7n6HcN4lW+zl
	 iXoCi/0BFJ2lDFgbJTFFheqKd8ubCGKBg8TmC0ZXWtC0o+AUpG+Xl4HDC1NvZ8Ukq6
	 8puxXTtQOaVoISvtMyryS5CpXLqsB2Qee/vNl6xDXLJpgRfkozvc6JqXgxI7u1swmP
	 FDzEYqORyCdZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 05D844EEE0;
	Tue,  1 Dec 2026 17:29:38 +0000 (UTC)
From: Birk Skyum via B4 Relay <devnull+birk.skyum.pm.me@kernel.org>
Date: Tue, 01 Dec 2026 18:29:37 +0100
Subject: [PATCH v3] Bluetooth: hci_qca: Reset the in-band sleep state on
 power off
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
Message-Id: <20261201-bluetooth-hci-qca-ibs-reset-v3-1-87a25a8dc998@pm.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBAF0KuUWTuQRLHiVcRFkn7NiDSaSYtQe
 vdGXb7NW0hRBErnbqGCWVTy2LDfdRSTH+9gGZrJGXe0zlgOzwk155o4ReF39CxBuUBR2Z48Ag5
 9742hNrwKbvL57Zfr3zqFB2L9lrSuG5qSp0N/AAAA
X-Change-ID: 20261201-bluetooth-hci-qca-ibs-reset-18aebe477a00
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Vladyslav Tymoshchuk <tvlad744@gmail.com>, 
 linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Birk Skyum <birk.skyum@pm.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796146177; l=5419;
 i=birk.skyum@pm.me; s=20261201; h=from:subject:message-id;
 bh=Q32ngvuAKUpFTwVoU77Hwr3o0ZoAzLgPmB+GBsve7Bc=;
 b=g1Il8H3O1EOL9UwQ93ZjtR5/6hfR1GfmWgwSpABkg6hEB31DwiQLdfHTdY8dPCdzqSK343PKD
 3TzIs1pQjBQBO1jOSz0+UevyYfNinBKKsqV0GVhFBQwBARYTIebTaoP
X-Developer-Key: i=birk.skyum@pm.me; a=ed25519;
 pk=larBsKApouuUWo4r/sm8B5rrJR9lnlpxuR0Cc29nYu8=
X-Endpoint-Received: by B4 Relay for birk.skyum@pm.me/20261201 with
 auth_id=1710
X-Original-From: Birk Skyum <birk.skyum@pm.me>
Reply-To: birk.skyum@pm.me
Content-Transfer-Encoding: 7bit

From: Birk Skyum <birk.skyum@pm.me>

qca_power_off() cuts the power of the controller but leaves the host
side of the in-band sleep (IBS) protocol as it was. tx_ibs_state and
rx_ibs_state are initialised in qca_open() only, so a controller that
qca_setup() powers on again meets whatever state the last session ended
in.

If that state is HCI_IBS_TX_AWAKE, the host sends the frames after the
next setup without a wake indication. qca_hci_shutdown() stops both IBS
timers, but the pre-shutdown command it sends afterwards goes through
qca_enqueue() and arms tx_idle_timer again for 2 s, so a power on within
those 2 s finds the state at AWAKE. On a OnePlus Pad 3 (WCN7880) this
happens with a power off and on within 2 s, and at every boot of a board
without local-bd-address when user space sets the address right after
the controller registers. The controller comes back asleep, and the
first command after it has gone to sleep breaks the link:

  Bluetooth: hci0: Frame reassembly failed (-84)
  Bluetooth: hci0: Opcode 0x0c56 failed: -110
  Bluetooth: hci0: crash the soc to collect controller dump

The timer left armed can also send HCI_IBS_SLEEP_IND in the middle of
the next setup.

If the state is HCI_IBS_TX_WAKING, the host is waiting for a wake
acknowledgment, and qca_hci_shutdown() has deleted the timer that
sends the wake indication again. The setup still works, because frames
bypass IBS while QCA_IBS_DISABLED is set. Once the flag is cleared,
qca_enqueue() puts every frame on tx_wait_q and nothing takes it off:

  Bluetooth: hci0: QCA setup on UART is completed
  Bluetooth: hci0: Opcode 0x0c03 failed: -110

A restore from hibernation gets there on a Lenovo Yoga Slim 7x
(WCN7850). The controller has been through a power cycle, while the
restored kernel holds the state from before the image was taken. Its
wake indications go unanswered, the commands behind them time out, and
the core closes the device and sets it up again. From then on
tx_ibs_state reads 1 in debugfs and Bluetooth stays dead until hci_uart
is reloaded.

When the controller loses power, cancel the IBS work, wait for the IBS
timers, drop what was queued and put both sides back to asleep, which
is where qca_open() starts. The timer callbacks take hci_ibs_lock, so
the timers are deleted outside of it. All callers of qca_power_off()
can sleep, and the work items do not call it.

Fixes: 3e4be65eb82c ("Bluetooth: hci_qca: Add poweroff support during hci down for wcn3990")
Cc: stable@vger.kernel.org
Co-developed-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Signed-off-by: Birk Skyum <birk.skyum@pm.me>
---
Changes since v2:
- Rebased onto bluetooth-next (e0e943a9d) after the qca_serdev refactor
- Dropped Assisted-by: trailer per Bartosz Golaszewski's review
- No functional changes from v2
- v2: https://lore.kernel.org/r/20261014180201.57109-1-birk.skyum@pm.me

Changes since v1:
- Cancel both IBS work items and wait for both timers before the reset,
  with the timers deleted outside hci_ibs_lock, and flush after that, as
  the Sashiko review of v1 pointed out (Vladyslav)
- Describe the AWAKE trigger next to the WAKING one
- Add Fixes: and Cc: stable
- v1: https://lore.kernel.org/r/179163212446.46972.2306254853726299632@pm.me

Testing notes (carried from v2, identical code):
- Vladyslav tested this patch on a OnePlus Pad 3 (SM8750, WCN7880): in
  five quick power cycles, four fail without it and none with it [1].
- On a Lenovo Yoga Slim 7x (X1E80100, WCN7850) with v7.3-rc7, debugfs
  reads tx_ibs_state=2 and rx_ibs_state=1 after power off on stock and
  0 and 0 with this patch.
- Compiled cleanly on arm64 against bluetooth-next with W=1.

[1] https://lore.kernel.org/r/20261014162025.3733-1-tvlad744@gmail.com
---
 drivers/bluetooth/hci_qca.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index d51db761f..835874260 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -2265,12 +2265,25 @@ static void qca_power_off(struct hci_uart *hu)
 	bool sw_ctrl_state;
 
 	/* From this point we go into power off state. But serial port may
-	 * still be open, stop queueing the IBS data and flush all the buffered
-	 * data in skb's.
+	 * still be open, stop queueing the IBS data.
 	 */
 	spin_lock_irqsave(&qca->hci_ibs_lock, flags);
 	set_bit(QCA_IBS_DISABLED, &qca->flags);
+	spin_unlock_irqrestore(&qca->hci_ibs_lock, flags);
+
+	/* The controller loses the IBS state with its power and comes back
+	 * with both sides asleep, as qca_open() assumes. Stop the IBS work and
+	 * timers, drop what they queued and start over from there.
+	 */
+	cancel_work_sync(&qca->ws_awake_device);
+	cancel_work_sync(&qca->ws_awake_rx);
+	timer_delete_sync(&qca->wake_retrans_timer);
+	timer_delete_sync(&qca->tx_idle_timer);
+
+	spin_lock_irqsave(&qca->hci_ibs_lock, flags);
 	qca_flush(hu);
+	qca->tx_ibs_state = HCI_IBS_TX_ASLEEP;
+	qca->rx_ibs_state = HCI_IBS_RX_ASLEEP;
 	spin_unlock_irqrestore(&qca->hci_ibs_lock, flags);
 
 	/* Non-serdev device usually is powered by external power

---
base-commit: e0e943a9dbcd7675652e2900d09e8595f28f724e
change-id: 20261201-bluetooth-hci-qca-ibs-reset-18aebe477a00

Best regards,
--  
Birk Skyum <birk.skyum@pm.me>


