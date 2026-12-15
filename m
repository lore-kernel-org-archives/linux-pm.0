Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797323533;
	b=o0srJ6bZo0wFGUospuSQ72lggJWexzgmONNzZa1aW9ePApPYI9jlFiZMmi3ujhYXDVmO
	 kp4Ih3I8uhoQP+TXtGpRGdnBR96gFMYM5jdtFutslI4+m5pdife09z6/0a1aq20hXT2mB
	 jUS1jb4oGG33/wUpjd2iMFm5nrOwiY3vdAZ5tzoXjuUMX0IqiCeHnwi/ys0gEgUD+w7hc
	 B5hhfQQVHfjsMzINwtIqpTdjg6t5Q82OQKS3PKqCZobYDZiEQx5V6y6EsjcBXn02xDUP2
	 X5XD1UfY45ZOWKeq93L0vHiEmqVxkKfpDDcl/cMqE8Pd0YYn9iskbjOcEGvvML+Tsxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323533;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cb6LviHz8QZQaDuW2ZndsM+P3ugDtIsuh5FFfjb46Y4=;
	b=TO6RljWLVDEvz5PlcjtVnkbKFjyM/awhmBQbhQEo00qO6GIM4YTRPWf0QbNTfPMsktRJ
	 TEhadrIC0htNmJ/nhgFwCVw3WM/dxDrbusgFihoESApH/srzR12ci6jVXyL8DavEH6Jm5
	 xdez8aAmULlLY8yUHJ2fQ9nfty4TxMTlkHUwqpETpK4/lLkQGb74JdDA1ifcRZDy2ks00
	 nVU36EzPfdZQg/QPs6JJR3kEjFvMtfhXHzZAEE/OdwDPjNysmlX3u7HQqKtRoAYECaFPm
	 zmLggXmUQevamqqXo6pdMhko0oqHKMHZRDbRx4famHB1HntUNuUjRBWQt0aTi2DRm1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMp4kDUS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCEA606A68B;
	Tue, 15 Dec 2026 08:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AMp4kDUS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797323533;
	b=jhaOCbEc8vy+2aA1MGa1oh+WChjDa5vIpGtj16TDrKImUw9zES6djqg6vswIw+QTX0LK
	 PzGQBJIgJpi+54WBuUf+DyXDEFRBx/4ELt8XgBHdrOtBZLWIZvZTvZEmzuBO7hhBmhlK3
	 cGg5/Wl/fudfhiFa+gKsMk1Xys5OG0Nkc+Ea/t6O2IizqjEh5fjAsKlL8Oh4BiyvR0x/2
	 qRbA75/n4A21yfZUsxskPBRJaA2xWG7u54trDxpqfdlaBZUzcaDmeWudYky88nmSK/JI6
	 fgf7h6JjISiIniAO0tu9CyuXuuuCQ5Z87tXOUnI9WYsw2a03IoKcW8KtboKrGawSpjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797323533;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cb6LviHz8QZQaDuW2ZndsM+P3ugDtIsuh5FFfjb46Y4=;
	b=UrDW6UrszYPau/joHHabdsiy3FaOMq0p2n+mg57VBMcj3XZxnQ4bLuedd4pdNAYXmwqw
	 yr8p11UxSTN2VZlWk8JlaE1rtsdZuiiMaYxpv81I+d33+00vvOSaOCMuXYL33TsZru+xO
	 j9Yrhetxm0+xOwhe/quC+VPxh2uT2ZM/dDOG2Cup1cQV/ocyV9tvFJFOA4Q3WzTZJvhCl
	 47rcZ4mZBGQnMyL6NOfQ7/hQiZIkDOOMRPMoy3zcfxUq2tQT9LsXgt0QiFba2JcUoZI+3
	 76a8UIuM4P2OVebKxu2O8MqLvMdjt//JnyGzL3/c2k+mtrrQ/lwPHQwsU8OIwkzBpXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 26C781F00936;
	Tue, 15 Dec 2026 08:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323532;
	bh=cb6LviHz8QZQaDuW2ZndsM+P3ugDtIsuh5FFfjb46Y4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AMp4kDUS3UpVlwWM284dF3M80SDJhz4r+WE5E7AY5tvpWXvq9UomoqNlYbU1VMqkD
	 grJvalW9kCGWcPazTjDna6m0oTZY3dcEIfZvAUwDj/v8posM11mvkVoxk9bkif84pt
	 4rK4vzuy8FxLobp+uYHdQDcK8gJI9K+hm1AlVEG4rIfLEZ1ydq8IpAeDDOJpGl5r+O
	 5FvH+7XzYMmuod25jSMhr3e7FnaZj7Nd9tqi8DH2/Vcfo7O0+oxoMPkfmYhvgc8rZB
	 dixjebYuqlLyyKdoE4/amy8bUSMsBp/fvs461Lo2ElDuMf37pGjvutg4c8hIJMrCiI
	 wcsvm5p9YPLCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A749A54048;
	Tue, 15 Dec 2026 08:32:10 +0000 (UTC)
From: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
Date: Tue, 15 Dec 2026 14:02:05 +0530
Subject: [PATCH v3 3/5] power: sequencing: pcie-m2: Create auxiliary device
 for the M.2 BT interface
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
Message-Id: <20261215-pci-m2-bt-rework-v3-3-f4b4640f886c@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=11328;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=uCiLzEwK20hgs9XdjPFRspGNK+8esUwqzjpOopNuH7A=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrIPsG0qD02Nh5a7OuncG7sffTxwtoDmIEnk5R+
 qo3PBSCcb6JATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayD7BgAKCRBVnxHm/pHO
 9QbhB/47+KonAxwFNxiYmH4H50p/I/ConfSyVegQqtNk63oQiGW7xP5d2tbkXxSKjkUZc/j1BFj
 lzRhNvQBUl0Gp3Fj7BHRfT/lgd+dNSr0WDCm62afzCzq19Fan8+9UFwNFravjzGHP11jV7KuN4g
 rT/gX80jtnuNbgAS6Hwu/PphcbZIo4XGLXINn2CBJesmvsZgwBAreSf4t4RRC95bl2UUjwCHEQf
 iMPbNv4gFPBBjBGsIHFr/N0TsGIHI3elYnAi2iroRumRRtYaAfEdrP8PUOkVkbyEgtC1XR8O+vZ
 /OzMM1vJ/QYpgWvRqWNgPoM6zrBd/AeKzyEYp89jvtXc1cS1
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Endpoint-Received: by B4 Relay for
 manivannan.sadhasivam@oss.qualcomm.com/default with auth_id=461
X-Original-From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reply-To: manivannan.sadhasivam@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

Currently, the driver instantiates the BT interface of the QCA2066,
WCN6855, WCN7850 and NXP 88W8987 combo modules by creating a devicetree
node at runtime using an of_changeset, with the compatible passed through
the PCI ID table. But this method of creating a devicetree node just for
matching with the driver is not recommended.

So create an auxiliary device for the BT interface instead. The serdev
transport is still allocated here and handed over to the Bluetooth driver
through the auxiliary device, along with the power sequencing target used
to power up the controller. Also extend the provider match so that the
auxiliary device created for this connector is matched as its power
sequencing consumer.

Hold a reference on the serdev for as long as the auxiliary device exists.
The auxiliary device's parent is this platform device, so nothing else
ties the serdev's lifetime to it, and removing the UART controller reaches
serdev_controller_remove(), which unregisters the serdev and frees it. No
driver is bound to the serdev any more, so the Bluetooth driver is not
unbound first the way device_del() used to arrange, and it would keep
using freed memory. The reference keeps the serdev allocated. Telling the
consumer to unbind so that an independent UART removal is orderly needs
more plumbing and is left for later.

Since the runtime node creation is now gone, select AUXILIARY_BUS in
place of OF_DYNAMIC.

Tested-by: Wei Deng <wei.deng@oss.qualcomm.com> # QCC2072 over UART
Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 drivers/power/sequencing/Kconfig          |   2 +-
 drivers/power/sequencing/pwrseq-pcie-m2.c | 151 +++++++++++++++++-------------
 2 files changed, 87 insertions(+), 66 deletions(-)

diff --git a/drivers/power/sequencing/Kconfig b/drivers/power/sequencing/Kconfig
index b6a9f25fe3e3..9b44082348b7 100644
--- a/drivers/power/sequencing/Kconfig
+++ b/drivers/power/sequencing/Kconfig
@@ -50,7 +50,7 @@ config POWER_SEQUENCING_PCIE_M2
 	depends on OF
 	depends on PCI
 	depends on SERIAL_DEV_BUS
-	select OF_DYNAMIC
+	select AUXILIARY_BUS
 	help
 	  Say Y here to enable the power sequencing driver for PCIe M.2
 	  connectors. This driver handles the power sequencing for the M.2
diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/sequencing/pwrseq-pcie-m2.c
index 56c5d51293c1..43eab3582d53 100644
--- a/drivers/power/sequencing/pwrseq-pcie-m2.c
+++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
@@ -4,16 +4,18 @@
  * Author: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
  */
 
+#include <linux/auxiliary_bus.h>
 #include <linux/device.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
+#include <linux/idr.h>
 #include <linux/list.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/of_graph.h>
-#include <linux/of_platform.h>
 #include <linux/pci.h>
 #include <linux/platform_device.h>
+#include <linux/pwrseq/pcie-m2-bt.h>
 #include <linux/pwrseq/provider.h>
 #include <linux/regulator/consumer.h>
 #include <linux/serdev.h>
@@ -21,7 +23,7 @@
 
 struct pwrseq_pci_dev {
 	struct serdev_device *serdev;
-	struct of_changeset *ocs;
+	struct pcie_m2_bt_auxdev *bt;
 	struct pci_dev *pdev;
 	struct list_head list;
 };
@@ -196,6 +198,14 @@ static int pwrseq_pcie_m2_match(struct pwrseq_device *pwrseq,
 	struct pwrseq_pcie_m2_ctx *ctx = pwrseq_device_get_drvdata(pwrseq);
 	struct device_node *endpoint __free(device_node) = NULL;
 
+	/*
+	 * The Bluetooth function is represented by an auxiliary device created
+	 * by this driver. It has no OF node, so match it by verifying that it
+	 * is a child of this connector.
+	 */
+	if (dev_is_auxiliary(dev) && dev->parent == ctx->dev)
+		return PWRSEQ_MATCH_OK;
+
 	/*
 	 * Traverse the 'remote-endpoint' nodes and check if the remote node's
 	 * parent matches the OF node of 'dev'.
@@ -210,82 +220,100 @@ static int pwrseq_pcie_m2_match(struct pwrseq_device *pwrseq,
 	return PWRSEQ_NO_MATCH;
 }
 
+/*
+ * The Bluetooth interface of a supported module is exposed as an auxiliary
+ * device. Its name (combined with this driver's module name) is matched by
+ * the Bluetooth driver. Store that name as the PCI ID driver data.
+ */
 static const struct pci_device_id pwrseq_m2_pci_ids[] = {
 	{ PCI_DEVICE(PCI_VENDOR_ID_MARVELL_EXT, 0x2b43),
-	  .driver_data = (kernel_ulong_t)"nxp,88w8987-bt" },
+	  .driver_data = (kernel_ulong_t)"88w8987-bt" },
 	{ PCI_DEVICE(PCI_VENDOR_ID_PHILIPS, 0x3003),
-	  .driver_data = (kernel_ulong_t)"nxp,88w8987-bt" },
+	  .driver_data = (kernel_ulong_t)"88w8987-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1103, PCI_VENDOR_ID_QCOM, 0x0108),
-	  .driver_data = (kernel_ulong_t)"qcom,qca2066-bt" },
+	  .driver_data = (kernel_ulong_t)"qca2066-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1103, PCI_VENDOR_ID_FOXCONN, 0xe105),
-	  .driver_data = (kernel_ulong_t)"qcom,wcn6855-bt" },
+	  .driver_data = (kernel_ulong_t)"wcn6855-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1103, PCI_VENDOR_ID_QCOM, 0x337e),
-	  .driver_data = (kernel_ulong_t)"qcom,wcn6855-bt" },
+	  .driver_data = (kernel_ulong_t)"wcn6855-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1107, PCI_VENDOR_ID_QCOM, 0x337c),
-	  .driver_data = (kernel_ulong_t)"qcom,wcn7850-bt" },
+	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1107, PCI_VENDOR_ID_LENOVO, 0xe0e9),
-	  .driver_data = (kernel_ulong_t)"qcom,wcn7850-bt" },
+	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1107, PCI_VENDOR_ID_FOXCONN, 0xe0ee),
-	  .driver_data = (kernel_ulong_t)"qcom,wcn7850-bt" },
+	  .driver_data = (kernel_ulong_t)"wcn7850-bt" },
 	{ } /* Sentinel */
 };
 
-static int pwrseq_pcie_m2_create_bt_node(struct pwrseq_pcie_m2_ctx *ctx,
+static DEFINE_IDA(pwrseq_pcie_m2_bt_ida);
+
+static void pwrseq_pcie_m2_bt_release(struct device *dev)
+{
+	struct pcie_m2_bt_auxdev *bt =
+		to_pcie_m2_bt_auxdev(to_auxiliary_dev(dev));
+
+	put_device(&bt->serdev->dev);
+	ida_free(&pwrseq_pcie_m2_bt_ida, bt->adev.id);
+	kfree(bt);
+}
+
+static int pwrseq_pcie_m2_create_bt_aux(struct pwrseq_pcie_m2_ctx *ctx,
 					struct pwrseq_pci_dev *pci_dev,
-					struct device_node *parent,
 					struct pci_dev *pdev)
 {
 	const struct pci_device_id *id;
 	struct device *dev = ctx->dev;
-	const char *compatible;
-	struct device_node *np;
+	struct pcie_m2_bt_auxdev *bt;
 	int ret;
 
 	id = pci_match_id(pwrseq_m2_pci_ids, pdev);
 	if (WARN_ON_ONCE(!id)) /* Shouldn't happen */
 		return -ENODEV;
 
-	compatible = (const char *)id->driver_data;
-
-	pci_dev->ocs = kzalloc_obj(*pci_dev->ocs);
-	if (!pci_dev->ocs)
+	bt = kzalloc_obj(*bt);
+	if (!bt)
 		return -ENOMEM;
 
-	of_changeset_init(pci_dev->ocs);
+	ret = ida_alloc(&pwrseq_pcie_m2_bt_ida, GFP_KERNEL);
+	if (ret < 0)
+		goto err_free_bt;
 
-	np = of_changeset_create_node(pci_dev->ocs, parent, "bluetooth");
-	if (!np) {
-		dev_err(dev, "Failed to create bluetooth node\n");
-		ret = -ENODEV;
-		goto err_destroy_changeset;
-	}
+	bt->serdev = pci_dev->serdev;
+	bt->pwrseq_target = "uart";
+	bt->adev.id = ret;
+	bt->adev.name = (const char *)id->driver_data;
+	bt->adev.dev.parent = dev;
+	bt->adev.dev.release = pwrseq_pcie_m2_bt_release;
 
-	ret = of_changeset_add_prop_string(pci_dev->ocs, np, "compatible", compatible);
-	if (ret) {
-		dev_err(dev, "Failed to add bluetooth compatible: %d\n", ret);
-		goto err_destroy_changeset;
-	}
+	/*
+	 * The UART controller can go away independently of this driver, which
+	 * frees the serdev while the Bluetooth driver is still bound to the
+	 * auxiliary device. Keep it allocated for the auxiliary device's
+	 * lifetime.
+	 */
+	get_device(&bt->serdev->dev);
 
-	ret = of_changeset_apply(pci_dev->ocs);
-	if (ret) {
-		dev_err(dev, "Failed to apply changeset: %d\n", ret);
-		goto err_destroy_changeset;
-	}
+	ret = auxiliary_device_init(&bt->adev);
+	if (ret)
+		goto err_put_serdev;
 
-	ret = device_add_of_node(&pci_dev->serdev->dev, np);
+	ret = auxiliary_device_add(&bt->adev);
 	if (ret) {
-		dev_err(dev, "Failed to add OF node: %d\n", ret);
-		goto err_revert_changeset;
+		dev_err(dev, "Failed to add bluetooth auxiliary device: %d\n",
+			ret);
+		auxiliary_device_uninit(&bt->adev);
+		return ret;
 	}
 
+	pci_dev->bt = bt;
+
 	return 0;
 
-err_revert_changeset:
-	of_changeset_revert(pci_dev->ocs);
-err_destroy_changeset:
-	of_changeset_destroy(pci_dev->ocs);
-	kfree(pci_dev->ocs);
-	pci_dev->ocs = NULL;
+err_put_serdev:
+	put_device(&bt->serdev->dev);
+	ida_free(&pwrseq_pcie_m2_bt_ida, bt->adev.id);
+err_free_bt:
+	kfree(bt);
 
 	return ret;
 }
@@ -333,17 +361,17 @@ static int pwrseq_pcie_m2_create_serdev_one(struct pwrseq_pcie_m2_ctx *ctx,
 		goto err_free_pci_dev;
 	}
 
-	ret = pwrseq_pcie_m2_create_bt_node(ctx, pci_dev, serdev_parent, pdev);
-	if (ret)
-		goto err_free_serdev;
-
 	ret = serdev_device_add(pci_dev->serdev);
 	if (ret) {
 		dev_err(dev, "Failed to add serdev for PCI device (%s): %d\n",
 			pci_name(pdev), ret);
-		goto err_free_dt_node;
+		goto err_free_serdev;
 	}
 
+	ret = pwrseq_pcie_m2_create_bt_aux(ctx, pci_dev, pdev);
+	if (ret)
+		goto err_remove_serdev;
+
 	serdev_controller_put(serdev_ctrl);
 
 	pci_dev->pdev = pci_dev_get(pdev);
@@ -354,15 +382,11 @@ static int pwrseq_pcie_m2_create_serdev_one(struct pwrseq_pcie_m2_ctx *ctx,
 
 	return 0;
 
-err_free_dt_node:
-	device_remove_of_node(&pci_dev->serdev->dev);
-	of_changeset_revert(pci_dev->ocs);
-	of_changeset_destroy(pci_dev->ocs);
-	kfree(pci_dev->ocs);
-	pci_dev->ocs = NULL;
+err_remove_serdev:
+	serdev_device_remove(pci_dev->serdev);
+	goto err_free_pci_dev;
 err_free_serdev:
 	serdev_device_put(pci_dev->serdev);
-	pci_dev->serdev = NULL;
 err_free_pci_dev:
 	kfree(pci_dev);
 err_put_ctrl:
@@ -374,16 +398,13 @@ static int pwrseq_pcie_m2_create_serdev_one(struct pwrseq_pcie_m2_ctx *ctx,
 static void __pwrseq_pcie_m2_remove_serdev(struct pwrseq_pcie_m2_ctx *ctx,
 					   struct pwrseq_pci_dev *pci_dev)
 {
-	if (pci_dev->serdev) {
-		device_remove_of_node(&pci_dev->serdev->dev);
-		serdev_device_remove(pci_dev->serdev);
+	if (pci_dev->bt) {
+		auxiliary_device_delete(&pci_dev->bt->adev);
+		auxiliary_device_uninit(&pci_dev->bt->adev);
 	}
 
-	if (pci_dev->ocs) {
-		of_changeset_revert(pci_dev->ocs);
-		of_changeset_destroy(pci_dev->ocs);
-		kfree(pci_dev->ocs);
-	}
+	if (pci_dev->serdev)
+		serdev_device_remove(pci_dev->serdev);
 
 	pci_dev_put(pci_dev->pdev);
 	list_del(&pci_dev->list);
@@ -545,6 +566,7 @@ static int pwrseq_pcie_m2_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	platform_set_drvdata(pdev, ctx);
+	ctx->dev = dev;
 	ctx->of_node = dev_of_node(dev);
 	ctx->pdata = device_get_match_data(dev);
 	if (!ctx->pdata)
@@ -592,7 +614,6 @@ static int pwrseq_pcie_m2_probe(struct platform_device *pdev)
 
 	mutex_init(&ctx->list_lock);
 	INIT_LIST_HEAD(&ctx->pci_devices);
-	ctx->dev = dev;
 
 	/* Create serdev for available PCI devices (if required) */
 	ret = pwrseq_pcie_m2_create_serdev(ctx);

-- 
2.53.0


