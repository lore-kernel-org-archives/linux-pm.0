Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796041209;
	b=1aPwSTyg32hivbs5ORlFzVJVKC0xxefTK2osug63+CLrIeXs9VHyrjd4Kx0ayDbJ64jn
	 nJHpiyXdEb8YhM9+f0LT6/EnjButTJjpa79OSSL8JHx1R7wCrDR7RJHMOwbY8eY5JeZYI
	 8pZGSzfC9Tpld6GAdXhB8oA5swgPdcPYbbll1yamF6qVeDoB6CoW/xY1XVKupL+fr5eni
	 zn6LFiZiKNAiQcJx6jUs/8kcl33zL2hCr7ds9DZsDRdvjTD1opZd4ybNMOvMWXIxgO5Fm
	 8FU02h1qtmPwyBotzQ1ExGERQmR6Ej1tYa2RUMOxSdXuc4Qt/l9hl1WHC3wWbxNtThA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041209;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nwoUDFy285+sBxMGRuUWpcS+tUPk8UwiqXCOAGwlkXc=;
	b=r/7E3k7Qx3WG4UfZiK+iKwkpU9iA5w4XxkDXpuVuR1+ncY19CuZEtxy8Ep9m6L2lDb+d
	 ZP5OB1KyjoN/NKsN25iwUf2JCBZZv61pLX+eQU10PkOzmr8vpr1QXLJAOmAqU6nedxzgw
	 SMVox1lYAtl/DaNS4GyOR+PCTqKVx+X6VDJNPr0NZ8Ar66/lV257ZGftj4KfL4KU8OFbk
	 dUXEipSiJ+vwPjFMxHUaZqsq32r6dkv3iiCkeVbxnxoGZsv4y2t2/wGo5Md4WV5z+V9Rh
	 rcgc0CwAJx6agJNnI+xVN0l6btcaVh6KozC79XGYDgspaHNXhtjMItsr7oGXNVmfulw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyhDnFOW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74704606A330;
	Mon, 30 Nov 2026 12:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyhDnFOW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796041209;
	b=SrXXDCvUpcu0fX2Ov+VwEzqGpJY4gODxUBbgtOxvag8uAXuu9bnLnYipDKwUGUJ5Xur5
	 G0+y5E5k9gp5b67XoJFk2Uda42jcIRH8zJeVnZo8rmLJ0SzqrGRh6mT+WdqRgQEGXU09X
	 giFbAgocG8b0NycdZrwRmhanTazoE1LLzhkoFZHaKUNAP9BdNRB2gba3u8FEWZ5HyyOWV
	 Oq8CeVV8PaSWKkaLYSqhmAWSZVuMu1KOtpgD5i/LSYetGw6zv8q7IMAyKXtNqgstLXrCR
	 TRTugAY0D5HTp5R0lFB1EIpAbi3ntQStxiAs3qMSURkme0coOp9uZXg0nwBHs2w5oxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796041209;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nwoUDFy285+sBxMGRuUWpcS+tUPk8UwiqXCOAGwlkXc=;
	b=uVofdgcQUxv9iFSp8wWkTBcmkJfQvME5HVcMDQIwxiBauE6tA1xYzKYGvnJjb/jodPgW
	 YPaAnIPiBwTwlDAhPaRzdYZ3iieEjU1sw9/ElOIbxCddRGU+QBNtdZ1tNruwD8asGJ5nP
	 PPA14lk6VzAGgSY4KGskqf9w7sllPdEB9A8XDmeCPCqNYmniO0TmE2kP1VVBw4mQPgLNz
	 zlmN1R6Q5COulj/5N5HKPTe0av3qFqsBBZpdK48PcXRFxOXwYpv2CeczFJi7p6bl8NA+S
	 +kihuhwbRMK3/jkFEZJtveATKJv4nBFRw7VnyTtkMnXkfcIZWAeAwzihr/UtjCmN5/g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1CA571F00898;
	Mon, 30 Nov 2026 12:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041209;
	bh=nwoUDFy285+sBxMGRuUWpcS+tUPk8UwiqXCOAGwlkXc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nyhDnFOWSSbP9zI4ddazl69Vj0JMp50EM+SRgydTBT7oZXlUF/lfgRXpeLcJUbeFr
	 h5uAbG6w3avqb+6a8z/wAOSEwtejAyohxmMFyjskG88KQ8MkKhCQDqFDkWEYWcW3zD
	 g9Wzy14Hml+up0zWHphkcATE+9/XPcacoPA3LlOm1Y76d/4a0umc/6o7e7YoWi7+uU
	 at6mN08PStUCsTL87L2VFWw3NSmBMfriEKOZ+tjMrA/6g0SGSeH4Q74R8clQlD1bK+
	 dYaWtqJPzxoaI1XujCNH5p56OLqxM/mUxFDbe9/gvxcamr0LKOrgdGYaDqhWI0Ubl/
	 /7D/UipRl570Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A0CC74E833;
	Mon, 30 Nov 2026 12:19:47 +0000 (UTC)
From: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
Date: Mon, 30 Nov 2026 17:49:42 +0530
Subject: [PATCH v2 3/5] power: sequencing: pcie-m2: Create auxiliary device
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
Message-Id: <20261130-pci-m2-bt-rework-v2-3-922fcad88987@oss.qualcomm.com>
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
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10325;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=dR+77FZGB6/Jfj8eSJPqXhoGBzzpqyRC7uRQFFcpo6Q=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrDWngAC0d25XF4aB9qzq/yAeGGPr6PlNZz5Go4
 k4LoTv7RAmJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaw1p4AAKCRBVnxHm/pHO
 9TQXCACPev1ESCFgJfIx3SnRsBMuD9gJGlD5K7wSSfTvmJkmKPecsW43cJhXebC4ZGAENfULrsv
 QsPUl53jVwZcSk8B7GF2Vkbgu0dtUimQqtagjBTRX13suF54cjxkdLc4qZGZFSSqsOet8UxMwOo
 XOIRk93qCkrJ+8Wv8NmT6AdcNxIehsiJg1DWHc8bi1l4ngkkZ74RfB8mu8LOjAukYmNAuN4EBGu
 Iz3iFSgSmHSnBhuYP/W8hHJP0xR9QmXptXTyPOC71h5f5CmPsM5UaSB0nLuvjc0wUYy6qxvORuz
 wkFc3dT2J/L/19QckZbGOh0whgS+lGbVZCMNdF14bAl9/EqW
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Endpoint-Received: by B4 Relay for
 manivannan.sadhasivam@oss.qualcomm.com/default with auth_id=461
X-Original-From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reply-To: manivannan.sadhasivam@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

Currently, the driver instantiates the BT interface of the WCN6855 and
WCN7850 combo modules by creating a devicetree node at runtime using an
of_changeset, with the compatible passed through the PCI ID table. But this
method of creating a devicetree node just for matching with the driver is
not recommended.

So create an auxiliary device for the BT interface instead. The serdev
transport is still allocated here and handed over to the Bluetooth driver
through the auxiliary device, along with the power sequencing target used
to power up the controller. Also extend the provider match so that the
auxiliary device created for this connector is matched as its power
sequencing consumer.

Since the runtime node creation is now gone, select AUXILIARY_BUS in
place of OF_DYNAMIC.

Tested-by: Wei Deng <wei.deng@oss.qualcomm.com> # QCC2072 over UART
Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
 drivers/power/sequencing/Kconfig          |   2 +-
 drivers/power/sequencing/pwrseq-pcie-m2.c | 141 ++++++++++++++++--------------
 2 files changed, 77 insertions(+), 66 deletions(-)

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
index 56c5d51293c1..3ff21fa33e3e 100644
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
@@ -210,82 +220,90 @@ static int pwrseq_pcie_m2_match(struct pwrseq_device *pwrseq,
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
+	ret = auxiliary_device_init(&bt->adev);
+	if (ret)
+		goto err_free_ida;
 
-	ret = of_changeset_apply(pci_dev->ocs);
+	ret = auxiliary_device_add(&bt->adev);
 	if (ret) {
-		dev_err(dev, "Failed to apply changeset: %d\n", ret);
-		goto err_destroy_changeset;
+		dev_err(dev, "Failed to add bluetooth auxiliary device: %d\n",
+			ret);
+		auxiliary_device_uninit(&bt->adev);
+		return ret;
 	}
 
-	ret = device_add_of_node(&pci_dev->serdev->dev, np);
-	if (ret) {
-		dev_err(dev, "Failed to add OF node: %d\n", ret);
-		goto err_revert_changeset;
-	}
+	pci_dev->bt = bt;
 
 	return 0;
 
-err_revert_changeset:
-	of_changeset_revert(pci_dev->ocs);
-err_destroy_changeset:
-	of_changeset_destroy(pci_dev->ocs);
-	kfree(pci_dev->ocs);
-	pci_dev->ocs = NULL;
+err_free_ida:
+	ida_free(&pwrseq_pcie_m2_bt_ida, bt->adev.id);
+err_free_bt:
+	kfree(bt);
 
 	return ret;
 }
@@ -333,17 +351,17 @@ static int pwrseq_pcie_m2_create_serdev_one(struct pwrseq_pcie_m2_ctx *ctx,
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
@@ -354,15 +372,11 @@ static int pwrseq_pcie_m2_create_serdev_one(struct pwrseq_pcie_m2_ctx *ctx,
 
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
@@ -374,16 +388,13 @@ static int pwrseq_pcie_m2_create_serdev_one(struct pwrseq_pcie_m2_ctx *ctx,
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
@@ -545,6 +556,7 @@ static int pwrseq_pcie_m2_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	platform_set_drvdata(pdev, ctx);
+	ctx->dev = dev;
 	ctx->of_node = dev_of_node(dev);
 	ctx->pdata = device_get_match_data(dev);
 	if (!ctx->pdata)
@@ -592,7 +604,6 @@ static int pwrseq_pcie_m2_probe(struct platform_device *pdev)
 
 	mutex_init(&ctx->list_lock);
 	INIT_LIST_HEAD(&ctx->pci_devices);
-	ctx->dev = dev;
 
 	/* Create serdev for available PCI devices (if required) */
 	ret = pwrseq_pcie_m2_create_serdev(ctx);

-- 
2.53.0


