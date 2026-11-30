Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796041192;
	b=NuU1V6m3m9eKi3BSvPiCFWT4NrVAMQ8DIpMFfRUP5vWhZTdVtTyA/zbkGa7DdJMWD7Lq
	 cxayurQTp3MtlmEO5eB95CrnpmDR5vC9EZBdlS33hLlx+S1OWmOtUBGOedEUD+z2QoxgF
	 ZL7fy0Rd3FWkClIRY89wtLN7OkGywGFfaDCh1kXPrG8sLWs76wO7egt1J0wD7poI1rMFa
	 l1Hu4uZXwp/VmWhosA729gZduThM6edhfk6P8B6cw/6iriT5yIKjodW4N2kpOa2ThK3TD
	 jguY30HHuezPuB6ymNJHFJVhZp/9DeUt62eKUUpI8uLE0IDuCBLT1A0u5yNE1Krvx1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041192;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=+Ka+t5zaemsYpD1WleUCqZciEwwCV6gjgqhXqYzvp9Y=;
	b=3My/l7bcwMniaowMEwuj5MjyxnawPsn/MyGDrhSv3kEeHkrzAKcF17qn97DrjroyqcIc
	 JYtRAAHjghdgL6AjderdJwabh0dEVGsIxBDvJjjPfQ8y0ZSOgPJ4ES2rRplzOfqhCJIu4
	 tt08f6ZFyWUwQOJJG0Qnvo28p4BO9b//JlAHjqlrCfykVd+hNUwq6z6q13RoSJ1fNIQbG
	 AYiV+AzZM/S81Jk9h5gJF6uMy0uUxrYImShd4sUlrDuDQvqJMEFVWfGjxg8rc7fkPSNZ2
	 bVGJrBEqTTOnQyc9dSb9agz0/d1FFSQMwi9LwrDSd/opkrEPLbl0N0tJqKASmWgErmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnLPx5Ot;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00A3606A31C;
	Mon, 30 Nov 2026 12:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnLPx5Ot
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796041192;
	b=qR4e0H5ktepg/XzuItfXTNvyxv8Javb58k3PBjIJ0VQ8mIRYWyGZ9sLmkrkYwMS40CNa
	 HqTcNJYGj/U7jg+ucXS/0tCFkCaKbON5z7OddP/+tP2SNDpj82hwcjLkXe8KpgYjRYjaj
	 0MF6no5jD9HTAGSof6G8LF3CyElW/dGbBHiAxg2WzoZRk85GvZXzz+qDXrQ0haD/URONw
	 /o4OfV8koDCy8D96jkNuxHg9MU2aOOCh/j3FBqUXOFGU+9+DHIK1akaIbXKlnEAaSCLCe
	 3uzi1LKfu2EfOhXCs3oYbYo6NszTS4+DvtCE5orSxFMpkjLJcTXFbMaCBWGFjRsDqXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796041192;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+Ka+t5zaemsYpD1WleUCqZciEwwCV6gjgqhXqYzvp9Y=;
	b=aGTpYkWNoFZ1LQlSWtNBQ4bzkf3QPHrEtpdI+I3woVNbtOrWPHaWDtu/z4udKc3zKZrf
	 h6ZHsMAU/pP0e3HQ1kl+Rm09RkVjKMleHzORmcM0GTnok/rHaTFQtETyk4V8NpQLokzAt
	 yn/4upIvOt9X9AShT9fH390sNM2zcNbp5cY5VAeGT444G5IfwLQJnd9ZhZPHgSn6gfvp7
	 TY3MNMw0N9OotHlKGxEcxSHZbn6bKVBC21qmC2Sx8+p0Z59tBt47hs3z9xRsD6ZyP27Pd
	 Fdg4qcP7RPWNHggMiwaRVHBPodQXtzjZto9+Fq0E84upG9WqCcL8Pqmoy0UmueEAP/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D77A91F0089A;
	Mon, 30 Nov 2026 12:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041192;
	bh=+Ka+t5zaemsYpD1WleUCqZciEwwCV6gjgqhXqYzvp9Y=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=CnLPx5OtDNL9lAAQjMoAWruD2LdR9aLOWy9cuTJpAp6VYvHNky1Ieh0y0EUrSVfKj
	 3WaCSREEeO2//vcj+FWxfOeGAcf1180WQeQU/CEiZszuNzFLtRU35eHTqe8YrFMkuh
	 0VWM+zKsowYNf2l0842jIFiKGRiDby68F3/uYNdRrGCXUpzv751liWxPZFsoVmA2AD
	 N/vlQHy6d5/A9rj+t4I5hhk75t3BeIoefWp6gzHc0eA/WeiZ3QaylJpckhSGTss/kM
	 F+R0cjzuGrR0sS9lna4c/n32pjCL+nMYWzv85UUkplz+UodKB5PSH3Ld15DsdYS6M5
	 uPFvK7ffPHyFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A4F54E82B;
	Mon, 30 Nov 2026 12:19:47 +0000 (UTC)
From: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
Subject: [PATCH v2 0/5] Rework M.2 Bluetooth instantiation using the
 auxiliary bus
Date: Mon, 30 Nov 2026 17:49:39 +0530
Message-Id: <20261130-pci-m2-bt-rework-v2-0-922fcad88987@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CQAxA4auQrm3SdDH8XMW4gFK0EIF0UEgId
 2fE5bd4b4eobhqhynZw/Vq0aUzgWwbyqsenorXJwMSBCgo4i+GbsVnQdZ18wLxohaXk0BFBymb
 XzrZreX/8HT9Nr7L8PnAcJ9b3Zzl0AAAA
X-Change-ID: 20260806-pci-m2-bt-rework-78dc2c926f00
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
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Sherry Sun <sherry.sun@nxp.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2477;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=USbS3QWd/qMC9tEOzSI2qS7ekbx1CY9P0vx8u4W9NiE=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrDWneCh3d9XGdo+qowWgHjKyP+I/Sj4e4m3NLr
 NVITIOesqKJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaw1p3gAKCRBVnxHm/pHO
 9XWGCACOeueZ3w2RVUoMcWzPijwjA7RQ+dZr1JdPdqBMUdB9GNDemlHHykwFQbRUCW24P+msrji
 w4KYMNgclYn2f6f5njHDC6Cz4daSNLPsQEuK+Kd5MJBGjWXCtibs/VdkUV6mzSiPhAWo9Fox4oR
 H2yD/yQ2JxiXNWvJ9BXzKWjcjqaPfx3yLW0+Q0dp7ex+x3s2KI8SFFzAgItSzca8f5LQ0oJktM8
 oMhGgUkbM5r/sNt0uHQJGMX50tEuRRCErK7QYzTPw/jx5DupLdG53ebYY9JDzRKucEqxV3as6RS
 dbiMqid8xl3yd2Ugiz2VPPY3rhWMaO0+/XwzfcOOeaZcUdOu
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Endpoint-Received: by B4 Relay for
 manivannan.sadhasivam@oss.qualcomm.com/default with auth_id=461
X-Original-From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reply-To: manivannan.sadhasivam@oss.qualcomm.com

Hi,

This series reworks the PCIe M.2 Bluetooth instantiation using the auxiliary
bus.

The Bluetooth interface of the QCA2066, WCN6855, WCN7850 and NXP 88W8987
M.2 modules is accessed over UART, but the modules show up at runtime over
PCIe and are not described in firmware like devicetree. To make the serdev
bus match the Bluetooth driver, the power sequencing driver creates a
devicetree node at runtime using an of_changeset. But, creating a node just for
driver matching is not recommended as per Krzysztof.

So this series reworks the instantiation to use the auxiliary bus instead. The
power sequencing driver still allocates the UART serdev, but now hands it over
through an auxiliary device along with the power sequencing target. Add
auxiliary drivers to hci_qca and btnxpuart that bind to this device and
bring up the controller over the existing UART transport. Then drop the
serdev based M.2 code that is no longer reachable.

Dependency
==========

This series applies on top of bluetooth-next/master.

Merge Strategy
==============

All patches should go through bluetooth tree due to dependency.

Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
---
Changes in v2:
- Rebased on top of bluetooth-next/master
- Incorporated comments from Andy on patch 2 and implemented the same for patch
  1
- Collected tags

---
Manivannan Sadhasivam (5):
      Bluetooth: hci_qca: Add auxiliary driver for PCIe M.2 modules
      Bluetooth: btnxpuart: Add auxiliary driver for PCIe M.2 modules
      power: sequencing: pcie-m2: Create auxiliary device for the M.2 BT interface
      Bluetooth: hci_qca: Drop serdev based M.2 power sequencing code
      Bluetooth: btnxpuart: Drop serdev based M.2 power sequencing code

 MAINTAINERS                               |   1 +
 drivers/bluetooth/Kconfig                 |   2 +
 drivers/bluetooth/btnxpuart.c             | 215 +++++++++++++++++++-----------
 drivers/bluetooth/hci_qca.c               | 161 ++++++++++++++--------
 drivers/power/sequencing/Kconfig          |   2 +-
 drivers/power/sequencing/pwrseq-pcie-m2.c | 141 +++++++++++---------
 include/linux/pwrseq/pcie-m2-bt.h         |  38 ++++++
 7 files changed, 363 insertions(+), 197 deletions(-)
---
base-commit: f57f78086ab54f3b3122fbaeba2c842ba7bb6d00
change-id: 20260806-pci-m2-bt-rework-78dc2c926f00

Best regards,
--  
மணிவண்ணன் சதாசிவம்


