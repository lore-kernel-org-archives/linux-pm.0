Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797323530;
	b=5iQLPA1f4iLGwkel/NJ5q7jKSpwGkDK0hLMd/ej+suvGegoXlco9QQO2j8zMXGsoytye
	 zo+XZByuX1b1DHEnRz3/Rnz9JZy2Cf0P2cYdXnsFOXeZuJiwwmTgkUFTnlymcwax5x41c
	 6UIQconEHEQePVDiBpucLcfAWyXp6ro6MfzNTpzj/rABJ34T3hE8kJeEaWs5TwuuX5mJN
	 tyoIHPBQZrjebGkTkTQQCwIQei1bvvnWHpw7jVhxDgr93fVQHIi65t6krNrH5GNnGnBkg
	 tXxBfrnJ+phUgIROOKwVBIatSku2nIJhAuPeEmnrBg0f78v48wN6UXYK57x/OYfDbRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323530;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=NSPyJ1soboHE6YbCn5dEV/aoWs6uLRkYR81ET4SK6Ws=;
	b=4JTuT7s3AS0LuUi3XWq9zlYqxe5ZQSoCWYCP5/COb/ioWvxoOi9DpNuZiTT1Rs4vstdv
	 mo7gAHZ5MheF196XUM/1FXN3Ojomgw274x5fKnpmMNrOamFTY/F33XVTgRyb6VXo2d0do
	 y8z5d0RkSZqeBEYeMpuOl14i8Mj/RETrmHX6YNQnUKBk4VwmnIbKAeY7ewjYS3KZ3r0rW
	 d9bRnPWNUEr54aULRM1v7G5uijBECkZE5oPJHqpmtLjqZpuB4J5yqhQekdKIPsX05vwjG
	 iiERtkkn80EHAb4jkrEjtupY99wp+do/alaEB/Zih6hm3OYu7BAv1BtWz0h4eP12udw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnoAW0y1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD34E606A327;
	Tue, 15 Dec 2026 08:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnoAW0y1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797323530;
	b=e4Rqw6/FlFwiTKuVyn7vU2Z6ydMjZUT7ZEDnRI+W4YbJVYnPQS+yNlkh9NbtsMjliTRo
	 2zhMkQjuwJrfExbv4wa7e7FZiUik5HTN3z6FhA1wPoU9UUkojjclvDGYO8uZdE3EUrfv7
	 6ChAed5NM5qHGn3sKA0zELo/MIO6ZoAJAPk/ReDx/WVpMmK4UVa0eEmbJTamxMHAH7/Xj
	 bL+6HkNbgZhheQOXMSt8pKY2tmLVjjh0W/fOhmzCzimO8Lm3J0TvyZsTCRDlU3+SsyD1t
	 dtk/oF9UYNU4JpbfLdQYpYP7anTZ6ydgKUaj2q5UPVuwufqiHYBptRPQ5RkCjxAKOiA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797323530;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=NSPyJ1soboHE6YbCn5dEV/aoWs6uLRkYR81ET4SK6Ws=;
	b=HVopzkEgfcsqpOV+NZwpdL+5dK0mKQihwdgOydzmM/a0jx5J2f720S/iior2o5ZQxgWb
	 R0rbcicqLnnDpkiZ9YQIxCpBSnu85KYNyfsPDFaAi9X48UhKoUvG5ylI1171rpwq+Lc3X
	 FkahWCPrgNr1rMAGYQm5XFUwOwPjT2g+1DzWVeXyYJmG/vE8qJ0qo0FVRGP4VHewZ46V6
	 22Olcy8AaiX1pyPcb8uOYFL/8at9LF7A3YdrYBhC4WT8LZ8KOqBSIaeNvISbs483/qa6i
	 DvJClHzOLwTXHf2SvzFigxHrRjitGBpd0h2+bkkLL4OZoKQ1OuMDqkzJfD0nSFAEWSw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1D3F21F00936;
	Tue, 15 Dec 2026 08:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323530;
	bh=NSPyJ1soboHE6YbCn5dEV/aoWs6uLRkYR81ET4SK6Ws=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=cnoAW0y1MdLxl+N89/erofZL9CYc97mLzwEQrn86QG+JmgT03qD9P0Xd5FVTvoQbn
	 J+yUcGoTBoMzIRl7loiBjIf6u2dfqU4DK2jHb4oyA+96SNppxEegVnhuA29yHbOI+a
	 iq7Upn/M4QtZaY8JuZZps8dkUqwin3iuQCNvHIu3d+xA+azm/mnUX52qDjYZQE0xlH
	 xYcCVJ45gdmj89IWJ/4y5goWGEiywjyo5lchFUUsgNSYW1Ob0dQnBaxQdsDeaLxyg2
	 CTwKyU7WFvuWLW7+nzE4peG/V4NTljPgrE40Ry/Q2lmk9VZfdj8hMvfGWIoRzw78q1
	 huFd6UtbHACfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6EAEE54040;
	Tue, 15 Dec 2026 08:32:09 +0000 (UTC)
From: Manivannan Sadhasivam via B4 Relay <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org>
Subject: [PATCH v3 0/5] Rework M.2 Bluetooth instantiation using the
 auxiliary bus
Date: Tue, 15 Dec 2026 14:02:02 +0530
Message-Id: <20261215-pci-m2-bt-rework-v3-0-f4b4640f886c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNwQ6CMBBEf4X07JK6JFA8+R+GAyyLrArFFlBD+
 HcLHr1M8pKZN4vy7IS9OkWLcjyLF9sHSA6RorbsrwxSB1aoMdVGpzCQQIdQjeD4Zd0dMlMTUo5
 po7UKs8FxI+9deSl+7KfqxjRunq3Rih+t++yfM269XX88JvpfPyNoyBEbKmtjcpOdrffxcyofZ
 LsuDqGKdV2/JUT3oMkAAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2878;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=KUY9yNRB/LjoLaVQssk8klrIvelhBeQncIod9/zwtqc=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrIPsEtqfBnDgSH0wEaAKbxnvH5sfpQj7OtmfP1
 uIqTs0o/ZuJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCayD7BAAKCRBVnxHm/pHO
 9Z3rB/0VxEzA5sq5VXabOcBFhKFZgSRm+OHsg4Db/T9Nzw9CkBUrwHIhMIlzw1f7D0r38MPW+Vv
 qM3sMB1F+YSKqKDkEJpOVP7gkF6afX5TNQF9Gwl4luiYvedDqP58qF5PAZBBHSDQATZPbMBG9Sn
 6rhnTNa5NaVQPvnMhwdEVPFiwBIUpsxG5XifHcvo9lAYXmtRX47A2qhQdAejeHUbP6NyAuEC8+l
 ILoKp6vpZ93rY1JwO7ybDhys1a+oOXN4gUW0EsS+75EcgOlgrI+1XKQErQb91oUaUYyAZupIY0w
 hc3EKbaV1Fb/FGaPchyB9FV9URazcx2f2nVwN9eC67URKw2m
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
Changes in v3:
- Fixed NULL deref in qca_dmp_hdr()
- Added the missing PM and coredump callbacks to both auxiliary drivers
- Held a serdev reference for the lifetime of the auxiliary device
- Checked the registration return values in qca_init()
- Rebased on top of bluetooth-next/master
- Link to v2: https://patch.msgid.link/20261130-pci-m2-bt-rework-v2-0-922fcad88987@oss.qualcomm.com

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
 drivers/bluetooth/btnxpuart.c             | 220 ++++++++++++++++++++----------
 drivers/bluetooth/hci_qca.c               | 198 ++++++++++++++++++---------
 drivers/power/sequencing/Kconfig          |   2 +-
 drivers/power/sequencing/pwrseq-pcie-m2.c | 151 +++++++++++---------
 include/linux/pwrseq/pcie-m2-bt.h         |  38 ++++++
 7 files changed, 406 insertions(+), 206 deletions(-)
---
base-commit: 9e5794dc5cbaf0469998cc094aa6c567e73c7484
change-id: 20260806-pci-m2-bt-rework-78dc2c926f00

Best regards,
--  
மணிவண்ணன் சதாசிவம்


