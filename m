Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797323533;
	b=lqizxacY3gDELT7wPzy0nrvrnpsBZ/VTOR8TOR2VBhdBsW3AtK6XG7SOZ6V+3VR3W3o4
	 BkplH3Ubb5jFsL5XUmpFIqWubuFgul7ReXT2jTI/1+Pt62IRf1tVeRxJhqNeFddO3aTXU
	 iocY7pEyzrj4c4oXQ2naCYoF4hT/V3xUUieWQN4NwzDGlKaeIvhof5rpKuJ6rbg/c/ti4
	 azuEKhXeziXMbqv0jpwKvGmxL4sljOI9oLRUg5OZepGrxkuzkRZzif5EwtaaJeQjqslnV
	 ViUBfmiTYohHkhJY6ryuSE5cOw4QrxhK0nGMUeGbJZIN2C4nhzZFmKlFg3zLJtkXVag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323533;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4FSYxEd2bjLXdf8VH4TcrDaTI6ERlFU3CmIerRHqLR0=;
	b=PMFyzykVdVkkgMViLhYsQkdEyOgQ1qUJFXeu8XSTx9CmFpvKTROlhzvut2zmoDbaot96
	 hMRwxsJESsvb0idLUxTvb0ImiJrgtjBHhIhT5CCfjf0uKSYzdZGID2MIrlQzM3xTbb3PB
	 KPMZ1PD+S6D0ufGtQJudcbIQ1iFjF/YTpd4cLSJANwEvLX8GTPu7BaTHAevWkTevx2xnY
	 TgzAmjqEUHwjB5s+qaEggYttSSbL6Xz1y3Mr1DDI4zcTn8FdqMYoNPthS5R9dennGiDj/
	 GOsBmOtefgPdNu/MEb2HNbJBEOhEbUx5ZTm5mi/5xb3FWqOPW0tB4kObGyKMACAsCmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eoKwo43S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3681606A68A;
	Tue, 15 Dec 2026 08:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eoKwo43S
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797323532;
	b=1xRv8flRsIGVb7yxV6Ozy55FqyoLRGzn3Uf9uOmM/d1+GV3IyA1KE1NaeUxta+zTYUDs
	 SqHF7vmwqYn2X89Y/hgxuLbZPu11nnETdLe3N0Z501FOAl3shj+cNNeMKV0JyNVGo8PzN
	 ZhlxSCmMPLaJhqE8EjHEjJRltp2TuxiDt7weOesACnjoLwNEGImDJw7/AAgtx2dJqDpLX
	 47B31gpddNvYG8r4t6+9Hc5fndZCRclMsUCm79ZV4fg0fI4c73CRbeSfWaLIpSZatQXRf
	 2yt2zToYu/RItDzR1D+xjk1vH9CP9XmPENWqCxMkQo3QL/JDqGN5qVJuwV2tJALTwQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797323532;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4FSYxEd2bjLXdf8VH4TcrDaTI6ERlFU3CmIerRHqLR0=;
	b=q66uEWuYhXCtR/2IEvMbHLRNn2CCpsHa3IMDI1MRoVxOadOn8KIsd5e0wArdturazppQ
	 ECBV60igzJHBO46Bmv9PZNphxlOuzpiXiAFMonik+g4dGECNy9XFTrPKFOcfL4UkZfgGj
	 QjYcecn6LKUuwkH4FTqRu0RVQ9Y20m7TgEokGCqnIH1aMlbCtaziDG9GDNnsmFHnqJueK
	 pQPzvsO76vIxyT7AxN3KfPq55dc+hMii/pODB5jEko7i/ghv1GTnTD/wdjwaHewp5n22H
	 FBw1nJ24idlYsd01ZFoRWc7nnlRGU4aVAlGUyRq8pneSB6xaejOy/tYvT72Bwoc6d5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F6731F01569;
	Tue, 15 Dec 2026 08:32:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323532;
	bh=4FSYxEd2bjLXdf8VH4TcrDaTI6ERlFU3CmIerRHqLR0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eoKwo43Sqqw1OdrysdRBN3t8OMT6ywdxilCMY5CgVecgbGyrMCNXmbpBw870jNDS7
	 ykz6Epd5x2sFvqnvOipGV6Tms6V2oAWhfDc8etG4nd+Mv9Hz6kvqVgX3bxCpa3sOzi
	 V3OWqbWlsrfY9vilYGA+dSUkb+WQwnhvVxsHmS8iRtZPg9hIDMr/7hJmHB1v7ey/gQ
	 MFN4pdaVvyzB8HV0k3LsMHe0xJB+whJVCCJGkLUUFOP/kSvL5hk3mAIFA3LAKYShMJ
	 UomUuo7IZh2njhFpJgepVnM47NH519v9DClYHzTWgwYkz5MuuqH+OeWtBD7pPq9e2d
	 i1+d8HhjMJfXA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1B09F5404F;
	Tue, 15 Dec 2026 08:32:11 +0000 (UTC)
From: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
Date: Tue, 15 Dec 2026 14:02:07 +0530
Subject: [PATCH v3 5/5] Bluetooth: btnxpuart: Drop serdev based M.2 power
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
Message-Id: <20261215-pci-m2-bt-rework-v3-5-f4b4640f886c@oss.qualcomm.com>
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
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 Sherry Sun <sherry.sun@nxp.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3281;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=1XID9+9oC+LbALOme1y/t9qghpwtMXfwbOM3+/HnkAY=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrIPsHawy+VY0p+bKJuAMJPKLGx60NLyqEdQCFn
 lZqoKbTUVyJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayD7BwAKCRBVnxHm/pHO
 9W9RB/9I2FXthS+oRJtpSq7Gp363vQzV0bsN9IUvWwarp2x43umK36RQd3dOm8HQntJDZdVElEp
 tr6Zbguz8QGxIgCglRGHYSoYbnRc9m0mi3rnh/g1SZyi1CuCmVDCskx+q87HxywRzKx8mEZocDC
 UEYd3gtekEXqcO3Zgilc5eeoKjmmZDtZu86Kqacvn+IN55+yUky+Igmy3Gxf2cU74VxLhBtUDBi
 hXpZ56e/ntQf2H/mSsCWMR2rZdz/Gc7WooL4FXCFEqwt0XJecbxg/r/izBLh3X2L44/BFg18Zeg
 ot0s8LInxCQv6adixJ/hD2jmBYvvimrDjffQnPwmOiq2oAsb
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
index 482992e64477..cec8a9496f28 100644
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


