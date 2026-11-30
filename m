Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796041199;
	b=1m0gdz880Ayb/U5IKnx2r4EPgNhrNni5iCUupcfH0ZTMfJJqPiwWMdVBQH/Cv9lrdZYU
	 MxQWWj1JYfDbDS+6+U4Y94MktS28nSLKxPqu+uHcAK7SXvqO7xW1/4+ZmR8J7J7pmAXEk
	 4B/QS4ZYjFvmr/LmzC86FP8a41Id4Abn37za19muYCIZQW5ZvRIvWLupjNnnfF/DNTUjq
	 7VNkr4g5+St4KRhTxXFPPfc78wEMp9fWQGCu8VnoTycQjrSSzDJset9D/CQCbC2KOSP7t
	 A/Xzp9TAr3QGPg1XWhz78/CNgI9bRnIgFmxjSYCT98NGArskOMe0jS+rfJ6Fr0WIOow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041199;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/nSwaHAmT67r3prOOGPmyWSaJ5ANjPB/KX3/XHK2bks=;
	b=t3n+/7bsNS0iRDG0cQzvw+S7rG9sNMfj74pxnLSaZehRMGQDO+qMnGSVyBgbT03rkQZk
	 FZf5IG1bwTRbAIfMa7yYhlhxtnef3emVPINr7ZAZk7XRE6NHboEQZzpRm1J+U8y06ioNY
	 6brla/AYCnsQUZM1ShpaP21/nuRlin5HsjGewwbQmenUzWuzWT3le/AfsEqDQqu2wBboB
	 bT2HG8tvHFU2v3Oow80ZBnfIBAEEZp9VrS6pgfsHjxf+WW8eD2s1mQD0EJpAYkEC3mjwd
	 cDLlRuR2e4cfynz6o12Br6CITC333vkNsEqkjZUeom6ab0KOwmCfCUTedvAYh8jHPww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLP56k+2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C54F606A32E;
	Mon, 30 Nov 2026 12:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLP56k+2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796041199;
	b=0ugUU9mQAbbscqCOUFU0MRDyedxA0Y/1pmfwd2tgSkBWrKaRXYkI4W7LojrVEKLq7JYx
	 I89aWYcxdwoVqKhOx74Jq6Qx3Ul6YOz27sC7XCdOD1hEdX3SMHG4KmKXNT5Me82ei+fNf
	 RF6DdUYUiedM5lplQWkYTmRNHCq+uWish+Bh42vc0WHKVUwoWIHCq1EdBUAvEJy2wl/0i
	 amZV5RGGSY+LEpwz1wfkdvwnBOeyOTvVF8u+0+Re7mQL373Z8bKnLtOCgawEeRaYobkBj
	 FyFo4mBLePWXlOeWGDgcsJCRISKktlKf01aKi9FjuuYRUyneiLWPRQyKZJbZBME6c6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796041199;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/nSwaHAmT67r3prOOGPmyWSaJ5ANjPB/KX3/XHK2bks=;
	b=PspgGYLpsUF+zIWj1WFqNSxqBVbyK2DeUEui+JbhUpRuhu72vqB51i11IjFCP7+pNIcN
	 CxjcverWhCSkW5CHSWxxaAJO29h/iUJhyU8lY3ixULOQPK+NG5boooOCpMogcGguzIFY/
	 +W1jSjmYLNkpwzM6XvjFSNcAHLjWwwGOr/gtmX/08WcsixhJnHL16sKqXiDtmlsQM2lU0
	 hbtCN6mjG+nBWDgPvZ3QejniLNZP46+YuTHhjvPw47zUDZrz+wQPM60/SbPTQzMwnvqJf
	 qxU0CIdXddEsw+SkoNSzVGcrDqNUXYFxUSfn75rAvB3oLnq4Z02qb1nEIznBa8LtbKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 401C11F0089F;
	Mon, 30 Nov 2026 12:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041199;
	bh=/nSwaHAmT67r3prOOGPmyWSaJ5ANjPB/KX3/XHK2bks=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MLP56k+2+umd3j6s1/UVaExhyCiM2BW5brglrxJyvNynkjBRaH63wbS+eGy5zJdMQ
	 lUuFQDDP41JqpPu6OC/6Yk1Ed1AZiqK8563fwkBt1p15+1UqgzbdhQnec6pOxq+Lsf
	 sNtJ4OQpFUv2hH62fByraTL2gFDQzL3z+ivhIhQmGkE+owBTg80H+73xACyNJV5Kdh
	 7o38qSH4bYO/RO/Vyv/Sb5XYMAAihB/Zh6SM+NbQc3wbOLSwSGNgdODPOWti4h+XVA
	 o6UzTrybVwErKH8xbY5VCzVThP9NdbFJPSmt+5A2r1xB2FaFnlO6QvwlHz8PWm3YFv
	 HAY2cNwLQg+6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C295F4E837;
	Mon, 30 Nov 2026 12:19:47 +0000 (UTC)
From: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
Date: Mon, 30 Nov 2026 17:49:43 +0530
Subject: [PATCH v2 4/5] Bluetooth: hci_qca: Drop serdev based M.2 power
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
Message-Id: <20261130-pci-m2-bt-rework-v2-4-922fcad88987@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3803;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=RZnU/JuDugSA8WpMa/BKiD9x2d+BJwtM5xDQC/d/FBU=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrDWngjglSZ3ODrojoZvMcfp1FrMrLsXd3IVIcB
 u0ZzD0qGcuJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaw1p4AAKCRBVnxHm/pHO
 9RlQB/9SQDR1sWDJAI/UjsXmkzIQDTMY8MrJugtAWLgrQryArdYc/0WEhFgcrxVRUmHlQh7UB6V
 sD29kwy3ifwqSE3W4DdyYZd9nc7vYq88R7aVpAEL2+WpXTE/2kWDZtc9d9dsGvgVTTPMZKQsiI0
 HWd4xvU6qcHvLD9P7lYIvf53jaxlH4bh60+7d3m4OyvkgPSePFhx7yjrOl3IQ1N1/g7JUN3dAxl
 CN3yTtsoRv+mTqoUz2op/p7DsNL7Ei92nn0OZig+CsMjpx9oCWvPMJ4ZPVls+a6bmszISVEirEa
 uGi+/HJGZ3D1pOj8xfz7Ru9lKV5C9SoiPoD0AC13Ga1cJ+4/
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
index 1212520ab6f0..7599ead74287 100644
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
@@ -2429,49 +2428,6 @@ static int qca_init_regulators(struct qca_serdev *qcadev,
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
@@ -2502,17 +2458,6 @@ static int qca_serdev_probe(struct serdev_device *serdev)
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
@@ -2613,7 +2558,6 @@ static int qca_serdev_probe(struct serdev_device *serdev)
 		}
 	}
 
-power_ctrl_done:
 	if (qcadev->pwrseq) {
 		bt_en_available = pwrseq_is_controllable(qcadev->pwrseq);
 		if (!bt_en_available) {

-- 
2.53.0


