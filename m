Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797323532;
	b=iHpWPDE2XF5Zv587vD7AWukApdLdh8DLynjIz3a7WUp74Cj73qn0Zk9h+/M+2ZWiJWvg
	 uwT5igSuwlODMNzV+zpar7M3UCAEciktTcKUeCvC8sg3XAVwftH5V22gajdEipJ8x+rKb
	 sX4U6iHzTZeUEW8uTyEPo3KBBCfTkv9WjIuExfhpButitUX6QU7bL0FkUFi9GJyIxeYYI
	 l2DRx6fG4enilrffIKCOtedNEAKpbMBg6DfXxPCOhM9X5GmAg5ZgI4gPU314Cc6dyECf1
	 ZrihZTV50Pdx2OsHEFKhFYnThJ1MRvI3luM9ty2SLEvmWPqvCYTevtEkn4mU8L139NA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323532;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EVfj7Rdyydboda7HkYTTbEY0+cQ5lAf79fNoTmD0I1A=;
	b=ct3tIuc3Q/VeT6NSJVw86l7ee/d01Vj3s7elb91vzoeOm+5gk3LLXyUqPsMxcMtuHzbR
	 Bg5bdr9e68MSDdG//fGFaxgG3smn1f9jpVQJ2O4jXQ+2usVyS1qvOM6NWGFUwTc5GjqlV
	 fcxVuHgb6/Z4Hr2El26xBHoj5mv8gi0fEmPSg4b4Wy+bO57dufivIXAv9CdN8AIebwLQC
	 ljgy4Iv/iOh6ou2T3jS6+nAjnGLCzMPx8wH31ApsB0CC0DSfnLUAupM4OVmVvf670GORM
	 H1esfBBF6iEyn4Ni2KsR5Ra8L9R6CUAUuvfWKLcRnHOMtMBTZv0IsIYzSP6Vasy5O3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jZ/rgbUd";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812FF606A33F;
	Tue, 15 Dec 2026 08:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZ/rgbUd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797323532;
	b=v9HhCG8iNcdQqXCslZ0Htzt1nYi+m8RVYkvv+o1TLH5H+fzNawJqcq1gykR7hR8lvXCk
	 uNXvhT0as8tgfcdWY0gnyFISCuMQPxb9+rP1hFRAYlyRKLdXtEom19MCEE4e29uFPMGR0
	 5s+d/5LoGstHI5S+XGMLTGY4oEbCNWm41orHgfJ3J24ay+Z+0GTqB0Rkb+itOq/IDYicC
	 /eQvmCbysxm4A368R0ql36sUSnnV9RfHtoeWNfaBGpJVER3lo36JUF0DfsRAeRFfSyApk
	 WDDHCLTPaEsUCTa6SDxtDm08N553wXV7UR6KmgRi0R4jkgqAKD1ELdbsPYpN1UIAzXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797323532;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EVfj7Rdyydboda7HkYTTbEY0+cQ5lAf79fNoTmD0I1A=;
	b=Z0rjqBVd1hRXNbpATO2eZ4gfZZ6JsqScXkgkIN21nZ3KCRduZ1V3Zz35E6XBOnyhkkt3
	 SgR/OAbpHJeUurI+VS5caMjJCdF/z46fx3yo5/yfBqGaZz600yk+cNFlS+O1HjIVhrjDs
	 H3X1TVz+GABtCY9M7UYrGxYYLGjoSQm59vje7GFnljGOeybVz3MHYYEd/Flzme6FC/L++
	 SVY81FXsgXImEMLhVy6ZwEzlCdrC1cGNHYZQFMkbFLohu1+awofayjmVcy6mcn5/ehFpA
	 x/SBmbpIaOo+aU+88HPN4KdTyVwzrgtSpCaVivtD/V+crGLoQ/eBh5j4D+EjtTGanxg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 580F41F0156B;
	Tue, 15 Dec 2026 08:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323532;
	bh=EVfj7Rdyydboda7HkYTTbEY0+cQ5lAf79fNoTmD0I1A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jZ/rgbUd7ARdXHC/yWSyZ2jOHHPVkwdIM++gF2JlIvEokWnofT2Ae3QWAfSKzEIog
	 At1f6WSZBHZVdDL1NLLqGo7LK/8Rr6UxjkbJW1IoXR0rqRzpf8ZuOpgLeCLpnf8uw5
	 xlcVhuTSvZE3WfmfeP10Yfcvu5XXfhzUvf8l9ighiKKQzEL3q7UKkTTGT0wBN0rlC/
	 qDak7x0dTn2kRQZJclnPywdDzV+CcPEGYfErR6ZKXVpAgF0ozui2kYUdSG5eNIoeSi
	 IOYanY+jF8CYXtqG6rxZfaZFYTTiuzZdbbDuC43uRq0tmGNxb7QVyWxp7WStAKpH2W
	 f6xzigUKcegvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DB5675404C;
	Tue, 15 Dec 2026 08:32:10 +0000 (UTC)
From: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
Date: Tue, 15 Dec 2026 14:02:06 +0530
Subject: [PATCH v3 4/5] Bluetooth: hci_qca: Drop serdev based M.2 power
 sequencing code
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
Message-Id: <20261215-pci-m2-bt-rework-v3-4-f4b4640f886c@oss.qualcomm.com>
References: <20261215-pci-m2-bt-rework-v3-0-f4b4640f886c@oss.qualcomm.com>
In-Reply-To: <20261215-pci-m2-bt-rework-v3-0-f4b4640f886c@oss.qualcomm.com>
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Song Xue <song.xue_1@nxp.com>, 
 Alex Zhou <alex.zhou@nxp.com>, Amitkumar Karwar <amitkumar.karwar@nxp.com>, 
 Neeraj Kale <neeraj.sanjaykale@nxp.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-kernel@vger.kernel.org, linux-bluetooth@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-pm@vger.kernel.org, Wei Deng <wei.deng@oss.qualcomm.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Rahul Samana <rahul.samana@oss.qualcomm.com>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3803;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=VFzx1F/g1FN8AfLS1TxrxTE0TPW11/mr9gVs75p5zKI=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrIPsG7T6Xt8AKWAaRJ+eFvcTfneQTW8tO6GbKx
 5xgbk7dH7eJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayD7BgAKCRBVnxHm/pHO
 9RwwB/9JyJgYRlD1IG2DBCrm/zPTJjYZiPcXGo5ie+2YEca8UYvgll4WH8+yigMwzr91il1fshs
 RkwuGeq/JUeBP0g/eUUG1CSH/Dr+BPofTnyEZk5zzhSYibDegkHF5EQITUMQmehu9E/K5NfFD+n
 do9Iqrdu1HS3E1EjOBgVDqCl9CsMbwxDDbCBsySla3kyyBqXvk14745368/kEl9bgiXEYsg3qc5
 FdmppS6G7SDl2C8CVtQ5mSxs9gL7hH1INt09yM2UYBOnJdWKWB3pCWNBunUiDJ7mavxcMmEMsHN
 K+Urxr5DDdhAow2Vbt/1tRPah+O0WUgFqSurcgwefkmO4vpG
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Endpoint-Received: by B4 Relay for
 manivannan.sadhasivam@oss.qualcomm.com/default with auth_id=461
X-Original-From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reply-To: manivannan.sadhasivam@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

Bluetooth interface in M.2 modules is now enumerated using an auxiliary
device instead of serdev. The power sequencing driver now allocates an
auxiliary device for the Bluetooth interface whenever a compatible
M.2 module shows up over PCIe. And the auxiliary device gets bind to this
hci_qca driver using the existing auxiliary driver matching logic.

Earlier the same modules were brought up by fabricating a bluetooth
node under the UART controller, so that the serdev bus matched this
driver, and qca_serdev_probe grabbed the "uart" sequencer when the M.2
connector was reachable over the OF graph. That node is no longer
created, so the serdev driver never binds for an M.2 module.

Hence, remove the serdev based M.2 power sequencing code.

Tested-by: Wei Deng <wei.deng@oss.qualcomm.com> # QCC2072 over UART
Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 drivers/bluetooth/hci_qca.c | 56 ---------------------------------------------
 1 file changed, 56 deletions(-)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index 8bcc484b8af9..7dcc9b088d37 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -26,7 +26,6 @@
 #include <linux/gpio/consumer.h>
 #include <linux/module.h>
 #include <linux/of.h>
-#include <linux/of_graph.h>
 #include <linux/acpi.h>
 #include <linux/platform_device.h>
 #include <linux/pwrseq/consumer.h>
@@ -2453,49 +2452,6 @@ static int qca_init_regulators(struct qca_serdev *qcadev,
 	return 0;
 }
 
-/*
- * A BT device attached through an M.2 Key E connector is described by an OF
- * graph link from the serdev controller to the connector node. Resolve the
- * remote endpoint instead of merely testing for the presence of a local
- * 'port', as some device trees carry an unconnected port anchor which must
- * not be mistaken for an M.2 connector.
- */
-static bool qca_serdev_is_m2(struct serdev_device *serdev)
-{
-	struct device_node *connector __free(device_node) =
-		of_graph_get_remote_node(dev_of_node(&serdev->ctrl->dev), 0, 0);
-
-	return !!connector;
-}
-
-static void qca_serdev_put_pwrseq(void *data)
-{
-	pwrseq_put(data);
-}
-
-static int qca_serdev_get_m2_pwrseq(struct qca_serdev *qcadev)
-{
-	struct serdev_device *serdev = qcadev->serdev_hu.serdev;
-	struct pwrseq_desc *pwrseq;
-
-	if (!qca_serdev_is_m2(serdev))
-		return 0;
-
-	/* The pwrseq is looked up on the serdev controller (which holds the
-	 * OF graph to the M.2 connector), but its lifetime must follow this
-	 * serdev consumer device, not the controller. So acquire it with the
-	 * non-devres pwrseq_get() and release it via a devres action bound to
-	 * &serdev->dev instead of using devm_pwrseq_get(&serdev->ctrl->dev).
-	 */
-	pwrseq = pwrseq_get(&serdev->ctrl->dev, "uart");
-	if (IS_ERR(pwrseq))
-		return PTR_ERR(pwrseq);
-
-	qcadev->pwrseq = pwrseq;
-
-	return devm_add_action_or_reset(&serdev->dev, qca_serdev_put_pwrseq, pwrseq);
-}
-
 static int qca_serdev_probe(struct serdev_device *serdev)
 {
 	struct qca_serdev *qcadev;
@@ -2526,17 +2482,6 @@ static int qca_serdev_probe(struct serdev_device *serdev)
 	else
 		qcadev->btsoc_type = QCA_ROME;
 
-	err = qca_serdev_get_m2_pwrseq(qcadev);
-	if (err)
-		return err;
-
-	/*
-	 * A module behind a connector is powered entirely by the
-	 * connector's power sequencer.
-	 */
-	if (qcadev->pwrseq)
-		goto power_ctrl_done;
-
 	switch (qcadev->btsoc_type) {
 	case QCA_WCN3950:
 	case QCA_WCN3988:
@@ -2637,7 +2582,6 @@ static int qca_serdev_probe(struct serdev_device *serdev)
 		}
 	}
 
-power_ctrl_done:
 	if (qcadev->pwrseq) {
 		bt_en_available = pwrseq_is_controllable(qcadev->pwrseq);
 		if (!bt_en_available) {

-- 
2.53.0


