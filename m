Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796041204;
	b=kds6ymf7Aav7carNis36kMs3LWjx6YYkMgX7zla9NpM0z8sy2wKWis9G3ItnKuX2Y/0M
	 lRkdIqzBTf1bU2ocQo6aoC8ioKx/T3r05j9SO0RhPRSX0r3bhhFNvo616LBUXvEBuDqOV
	 DfEGFyJokeoWmR6TwbXigwi8xdnYeGtyuLjL2POIh6ai3Mnx3N3jvQ6hgEPCHKr+9ucx+
	 yJz5xX8YEnvHmOFt9EGff7xwPB4U2sTGdQZDz772LYJUGEMrE3lOnH2HNF0kpAXbyN+HO
	 gL8Y9MH7XaJjiguPqVfDLUKJsXHWWux84NV77isAnWG1JwTzadyR3MSbVgB/siAsD6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041204;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4E6Zco/Q6lm3h0OSZ/ssjY1+LtrizQbOkNSPJGuJKGQ=;
	b=wTcpW6f8BBRX/sFJcq+hKcrvClvauIRpBY6e6jk1jIexjF/w//ixJFT0jIS9Q+2JQC3z
	 3dj/WyyQLbzpIyW8ur/GDHe+cI8vbRJPdMqJGdQgXb6emTxMP0ig+4KQhJf6Tm72fPzNa
	 UZF/LUik/6V2mt/fWQXhso3UffGtF+WOTYOUY3EifeI2UcqdGtJHWTTcs5F0ISJYpl1l2
	 QsRYMYeMDT9ER7JQ0HERm0kygdsw+AkiMVuvq2GzAE4Djet1rOGHf8tMrkkwEsunjobJd
	 /j1DBHG4chbmdqasfsGqfQQeNaUSMvYaY3fkN6uo19ie1bL4+A+YRvcRJtEJTHJRp9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7HKe7F4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BD8606A33A;
	Mon, 30 Nov 2026 12:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7HKe7F4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796041203;
	b=PNXvb6iFyx4z6L1Lf7s2pkaOcqlgH/WGOtD3D8jxmI5XNYne8WT4YF9Vxn566BlMruPA
	 IEBwiyvTBxW3pz4fSGCU7F2ktiaHMA+54tYGPgJa5XTAVa1TY/tFdE0QnRa05QiPBGkoG
	 kZz2iE4Wrj1PZNKevOp6xjpxXRaagx8810x5WHYiXQwSsZkxh7OYMMXyRPf3M1tkVmn8Z
	 KCRzKUFHNULlNmD0DQCq6LuyXllfR8L6gwGxQjzXG41ZzTEnNqs+VZXJiIkTChG7A9Pec
	 oV7yzbvD1vDMRKD7zz6F0uwaY7XC2ynyMSBV4xgwzv75O1i7FqLYS3MrWkgBawVYwOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796041203;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4E6Zco/Q6lm3h0OSZ/ssjY1+LtrizQbOkNSPJGuJKGQ=;
	b=xhQ5Z3rx7lTRNDLQV73N5abNRPrZC1tzHgTwMVLokbqI0qDAjDFlX+5cJSsbkMjTNS7o
	 fF1e/Japrxa4FKQ2lhon12ZrREv8pxJv9iL8B9h3MWAU9m03mWa6sYHzFQ7uM7ctNdyDD
	 vjcrYmhZAyrDjFSkMIVeA03n1HM0MpHUXqTeJ/TfcocfJC8/hAy4vOAjXUInqsqMNbPjz
	 /74UKx9k/CLuPHVx+eCrDhholoa8JtsdIXgNRFc3BWXDdzGqmuSsMHAEBvpHtFQRONxP0
	 5C8zavDjdLRKFu9NidFkEFeWiDrXErWqxaGovqpASKoI8A6As47l6D6SheygDRAnSKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0AB8D1F0089A;
	Mon, 30 Nov 2026 12:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041203;
	bh=4E6Zco/Q6lm3h0OSZ/ssjY1+LtrizQbOkNSPJGuJKGQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=U7HKe7F4T7WBdLpNMA6Wc7sDrUOlvqSO3BY2w15JW9kJoSiNuaSqWZmd8ukKIxbN0
	 n60TPwYWBW3wVEaKUg4oI0nioGnSpCUVAvuXsaq+Lo8CYUFPz6OqwjMhkiWLoSfhaf
	 BfQ+YuBlKF/E8Sfs2sS0SteHcEGV1lPyNUfCrAliPq1zn7INyOHSJvmEQI0khpTxXh
	 tnDPmyN4ecY1e+PnXMsKZzjQN43gRGN8uMIWyJxBC7/itTKb8iwy3psWorMS946ACW
	 XYi7qeMe5iF6N3dJ+fNZVAS2lKQLVMeZbFQdl+1e1WlbQfdfQRgOrMAktlBH0tQXI1
	 ckBVURkxGBOfg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E477A4E83B;
	Mon, 30 Nov 2026 12:19:47 +0000 (UTC)
From: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
Date: Mon, 30 Nov 2026 17:49:44 +0530
Subject: [PATCH v2 5/5] Bluetooth: btnxpuart: Drop serdev based M.2 power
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
Message-Id: <20261130-pci-m2-bt-rework-v2-5-922fcad88987@oss.qualcomm.com>
References: <20261130-pci-m2-bt-rework-v2-0-922fcad88987@oss.qualcomm.com>
In-Reply-To: <20261130-pci-m2-bt-rework-v2-0-922fcad88987@oss.qualcomm.com>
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
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 Sherry Sun <sherry.sun@nxp.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3281;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=pa1WhS1hcEdVKydr3A4Dy3sipT7H98x4i3e7/R/U6+E=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrDWnhU8xgoxt2aAWbgyTgf35jX2lJNKeb/WsKA
 8UNNPIaOkuJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaw1p4QAKCRBVnxHm/pHO
 9fjyB/95uaa0uJkAv/Xn7Ak8hJgqOx2foLEYVJMxgb62muSAnvZeHIW4+oJ/GkLicpeUotk/i3D
 eLHCLVdcPeIXk/kQEvbzP37O4ocJtILVINhEmsjPFHdLww5T8u3bw1BBRFPnpQ9HSs+YIqCUKrr
 k45ga8MoiGyqcpeWvmaemzGAFTHGC/YRWuhAj3Cjnjj47iRbnQ26ie9i7DiV/W+ECG7pzEbR7rC
 X35RWBNBdnQCQV7okMqApwaELrxGnHEUjDpcJdoKbMCoPKTQajOz6CcenF280vf2DXO8tNoVumv
 xPOdibcNnz/DG7MVB0xbPsXCW5jAA1QxShYRIPy4leBO0OS6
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
btnxpuart driver using the existing auxiliary driver matching logic.

Earlier the same modules were brought up by fabricating a bluetooth
node under the UART controller, so that the serdev bus matched this
driver, and nxp_serdev_probe grabbed the "uart" sequencer when the M.2
connector was reachable over the OF graph. That node is no longer
created, so the serdev driver never binds for an M.2 module.

Hence, remove the connector helper and the serdev power sequencing code.

Tested-by: Sherry Sun <sherry.sun@nxp.com>
Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 drivers/bluetooth/btnxpuart.c | 48 +------------------------------------------
 1 file changed, 1 insertion(+), 47 deletions(-)

diff --git a/drivers/bluetooth/btnxpuart.c b/drivers/bluetooth/btnxpuart.c
index c7209b3b59aa..daaefcc8f891 100644
--- a/drivers/bluetooth/btnxpuart.c
+++ b/drivers/bluetooth/btnxpuart.c
@@ -10,7 +10,6 @@
 #include <linux/auxiliary_bus.h>
 #include <linux/serdev.h>
 #include <linux/of.h>
-#include <linux/of_graph.h>
 #include <linux/pwrseq/consumer.h>
 #include <linux/pwrseq/pcie-m2-bt.h>
 #include <linux/skbuff.h>
@@ -1820,28 +1819,6 @@ static void nxp_coredump_notify(struct hci_dev *hdev, int state)
 	kobject_uevent_env(&serdev->dev.kobj, KOBJ_CHANGE, envp);
 }
 
-/*
- * Check if the remote M.2 connector device linked via OF graph is present
- * and available. This is used to determine whether the pwrseq path should
- * be taken. When the remote connector node is disabled (e.g., by a DT
- * overlay switching from PCIe WiFi to SDIO WiFi), the pwrseq path is
- * skipped, allowing the BT driver to use a direct bluetooth child node
- * instead.
- */
-static bool nxp_m2_connector_is_available(struct device *dev)
-{
-	struct device_node *ep __free(device_node) =
-		of_graph_get_next_endpoint(dev_of_node(dev), NULL);
-
-	if (!ep)
-		return false;
-
-	struct device_node *remote __free(device_node) =
-		of_graph_get_remote_port_parent(ep);
-
-	return remote && of_device_is_available(remote);
-}
-
 static int nxp_register_dev(struct btnxpuart_dev *nxpdev)
 {
 	struct serdev_device *serdev = nxpdev->serdev;
@@ -1964,30 +1941,7 @@ static int nxp_serdev_probe(struct serdev_device *serdev)
 		return err;
 	}
 
-	if (nxp_m2_connector_is_available(&serdev->ctrl->dev)) {
-		struct pwrseq_desc *pwrseq;
-
-		pwrseq = pwrseq_get(&serdev->ctrl->dev, "uart");
-		if (IS_ERR(pwrseq))
-			return dev_err_probe(&serdev->dev, PTR_ERR(pwrseq),
-					     "failed to get pwrseq\n");
-
-		nxpdev->pwrseq = pwrseq;
-		err = pwrseq_enable(pwrseq);
-		if (err)
-			goto err_pwrseq_put;
-	}
-
-	err = nxp_register_dev(nxpdev);
-	if (err)
-		goto err_pwrseq_put;
-
-	return 0;
-
-err_pwrseq_put:
-	if (nxpdev->pwrseq)
-		pwrseq_put(nxpdev->pwrseq);
-	return err;
+	return nxp_register_dev(nxpdev);
 }
 
 static void __nxp_remove(struct btnxpuart_dev *nxpdev)

-- 
2.53.0


