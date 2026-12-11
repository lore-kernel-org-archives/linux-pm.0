Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796953884;
	b=Z56L6I/xOMldQNs5Fnq+M5WfhoegrFCaCkkyGTO7IMS/yF2xkjXQwhDyfCTm7a4OWqP+
	 gfdcq4Onb0tGhM2jv6lUrtCT92+HtOl/QkjAUzWDHbQlVs5/W/UhxFM9OzSEls7wJA9bh
	 3qCeQhcetzg6QqnxGDRF+fU0g8XJCOOmlflLHzzqteVeJh8PI8pSoKlPyIC85SnztXDA7
	 H0xDLJpOmeX5Zr1kkEnlwC/+mvUObKm5jLIB6GyXDkxRZGvAJcSRBMXDrrBjy+EA5ZO6u
	 KWGfj3wBfgaXnYsUS6u8I/k7OMDN4VKRVJywRc6yryOEqCwOvSgN02zapUvdRr0OzTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953884;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kSEJ9bOq/Cg/gTfkeYlh/BaZgGO6Dqq+kuAsLVk96bc=;
	b=yAbisB/xmt92Or0IZwBsWrYYPQw+AUUvnaAh6EYy9ULQiElDBpGkjPraAaBpw3AlcpeR
	 Pso3nZH5LAhG8/H8tbKgQCchMmebUKTG1IM7TzYb13LK1QG8LpQUe5+VGUxlp/ncGOduI
	 ouNdkKeUyZQwM6zM+uP8U24ON1ow9QUCzfzaWrPkWZgPGFsszUJe0fg/qP0pf1hzCkvIc
	 Ly50cq8U3byLE40INDzLTAK21twK18LZRdWGnZf8ColrRm9jDXxGfUtdFOfV6jOUJL3Ej
	 VHnAAwtlXwTtY4kcEPSmwEbpRaHpkhILQuuJXlrJ5UJGzyzTOpyqKOUkpqHYsW7VcqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0wBMBDG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8398660A261B;
	Fri, 11 Dec 2026 01:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0wBMBDG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796953884;
	b=ymLdpcjBhD/M9jcVNF54VuBk3iavBEi5V5pFTKAyrTpMJWiQeixrwpXGCdsyyYddyG1I
	 4TD9TiBnfJ7D82BTrhxZ/gHwxkWE4L8rAnMzemhkmH/RCJ1KjqhsWZCh6NkkiQCpa36j9
	 1BSvDhanbuX8F2gP58gufpNoup+owaDijUbbChbmLcqgxAJE7mqvD/njqvtw0RVnGQhTH
	 PjwUgp0e34vNjg9q722b1q09gjsYKzAKlz65DJzxoFT93iOw7kCtUsInkMZpUXZNG0U0L
	 AgSC0TRs0n3HBS2IY4TkhWVPtjLOOjQj6vJkOtfcvUsIiWfSBgZrSqkk3LMYon4uceg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796953884;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kSEJ9bOq/Cg/gTfkeYlh/BaZgGO6Dqq+kuAsLVk96bc=;
	b=f3dGh/exCTnjR11MpQo19gmfO8hs2P5M64zwTIxJJf/sIW4ak8R1rYadjltjfpnrVM68
	 2Si6tk/hEn/sQ3MiIUvRwdyubSe6El0l2k8PI1tjcG/Rxpqzrk5ekLYvvxVvkyXu/ogAG
	 lVIctLCdCopVYspjd1T1Oat7bg4sHHQDSXgHCZcFbXHdOfTihyGJJ6kM4W2TfSzugs8ig
	 Qc2ojHp16AByZfWjQSVHbk02l3JmfsgBf24CtHFer50eRDCOizBj3J/i9Jhc7CwF45fbY
	 +SFbVa0uRkcWgjOvzamgx6lt3iU3L1hafNkndA/vZyt7zw5UlwSteHEmp2ksh6GoY7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B0E401F00A06;
	Fri, 11 Dec 2026 01:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953884;
	bh=kSEJ9bOq/Cg/gTfkeYlh/BaZgGO6Dqq+kuAsLVk96bc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=P0wBMBDGjX+gJEX7wbOFnFJ5K2vHkWeMV6mEYSC/nNF+zkIZrJKxciz/5e0x+QDvE
	 4ZklmdDc7Hie3wEx2E4OUlZGVbR+8xv9YMxwYFdMJvD7QAqUSkyX21FKryzyJpXyXh
	 GyJ7e11MkgZ/MI75AOWyAlPfgXL1gwV5IOl3mfC9JU7leJp8LEKase8yExhqKjfkT4
	 D7mfvSdVf0mHEPYQR0dovLcUlqz8X/7TPnrecEK3Nnu57feUi9+2EolNH4avePwS5z
	 kIClAc4C2vAG1iz6sHJZeTo2res0iwq8hosaQU6XN4Gu3kpnPFcoItMhKgnEfUxd4P
	 pQeu/IM/bVauw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B0B2C5242D;
	Fri, 11 Dec 2026 01:51:20 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?= <devnull+me.dawidwrobel.com@kernel.org>
Date: Fri, 11 Dec 2026 02:51:16 +0100
Subject: [PATCH RFC 5/7] bus: mhi: host: pci_generic: keep the flashless
 SDX55M out of runtime M3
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
Message-Id: <20261211-work-sdx55m-rfc-b4-v1-5-760486466777@dawidwrobel.com>
References: <20261211-work-sdx55m-rfc-b4-v1-0-760486466777@dawidwrobel.com>
In-Reply-To: <20261211-work-sdx55m-rfc-b4-v1-0-760486466777@dawidwrobel.com>
To: Manivannan Sadhasivam <mani@kernel.org>, 
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>, Bjorn Helgaas <bhelgaas@google.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Abel Vesa <abelvesa@kernel.org>, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Kishore Batta <kishore.batta@oss.qualcomm.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Chris Lew <christopher.lew@oss.qualcomm.com>, 
 Daniel J Blueman <daniel@quora.org>, 
 Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
 Johannes Berg <johannes@sipsolutions.net>, mhi@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3284; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=cNaIMalrZn2tdFf3HQ4eTXwRT14XuR7NS05sO4kK0Kw=;
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWRLh4tZfaydLvxRmDnpjc+abd8azhrLxSYdnvRuY9Ou3
 kLbusy5HaUsDGJcDLJiiix6aUF7rIJffn/34nc4zBxWJpAhDFycAjCRshxGhobAPz0av+NenutQ
 sFSTmOj9a+Orw/fd7ZczXjFPEn/zvo6R4WeZzXFDa0nB9cV7v9+1uM1fe+0ls4bAhszHpQ3qFzb
 NYwMA
X-Developer-Key: i=me@dawidwrobel.com; a=openpgp;
 fpr=B64A778E0E64049A70C831C8B7B81FA12B282A92
X-Endpoint-Received: by B4 Relay for me@dawidwrobel.com/default with
 auth_id=901
X-Original-From: =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Reply-To: me@dawidwrobel.com
Content-Transfer-Encoding: 8bit

From: Dawid Wróbel <me@dawidwrobel.com>

In D3hot the flashless SDX55M does not signal a WAKE# edge; it asserts
WAKE# only from D3cold. No DT host controller supports runtime D3cold
yet, so runtime suspend can only put the modem in M3 and D3hot with the
link up, and when an EFS sync happens during runtime M3, it is not
delivered, and the modem dies with ERRFATAL.

Add a no_runtime_pm flag that turns runtime PM off for a profile while
keeping M3 for system suspend, and set it for the flashless SDX55M
profile only, not affecting other SDX55M.

Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
---
 drivers/bus/mhi/host/pci_generic.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index 3ca79bc1f399..5931ca50d9df 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -47,6 +47,7 @@
  * @sideband_wake: Devices using dedicated sideband GPIO for wakeup instead
  *		   of inband wake support (such as sdx24)
  * @no_m3: M3 not supported
+ * @no_runtime_pm: never runtime suspend, but keep M3 for system suspend
  * @reset_on_remove: Set true for devices that require SoC during driver removal
  * @sahara_fw: Sahara firmware mapping
  */
@@ -64,6 +65,7 @@ struct mhi_pci_dev_info {
 	unsigned int mru_default;
 	bool sideband_wake;
 	bool no_m3;
+	bool no_runtime_pm;
 	bool reset_on_remove;
 };
 
@@ -575,6 +577,7 @@ static const struct mhi_pci_dev_info mhi_qcom_sdx55m_info = {
 	.dma_data_width = 32,
 	.mru_default = 32768,
 	.sideband_wake = false,
+	.no_runtime_pm = true,
 };
 
 static const struct mhi_pci_dev_info mhi_qcom_sdx35_info = {
@@ -1275,6 +1278,7 @@ struct mhi_pci_device {
 	struct timer_list health_check_timer;
 	unsigned long status;
 	bool no_m3;
+	bool no_runtime_pm;
 	bool reset_on_remove;
 };
 
@@ -1605,6 +1609,7 @@ static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	mhi_cntrl->sahara_fw = info->sahara_fw;
 
 	mhi_pdev->no_m3 = info->no_m3;
+	mhi_pdev->no_runtime_pm = info->no_runtime_pm;
 
 	if (!pdev->is_virtfn)
 		mhi_pdev->reset_on_remove = info->reset_on_remove;
@@ -1658,8 +1663,12 @@ static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (!pdev->is_virtfn)
 		mod_timer(&mhi_pdev->health_check_timer, jiffies + HEALTH_CHECK_PERIOD);
 
-	/* Allow runtime suspend only if both PME from D3Hot and M3 are supported */
-	if (pci_pme_capable(pdev, PCI_D3hot) && !(info->no_m3)) {
+	/*
+	 * Allow runtime suspend only if both PME from D3Hot and M3 are supported,
+	 * and the profile does not opt out of it
+	 */
+	if (pci_pme_capable(pdev, PCI_D3hot) && !info->no_m3 &&
+	    !info->no_runtime_pm) {
 		pm_runtime_set_autosuspend_delay(&pdev->dev, 2000);
 		pm_runtime_use_autosuspend(&pdev->dev);
 		pm_runtime_mark_last_busy(&pdev->dev);
@@ -1694,7 +1703,8 @@ static void mhi_pci_remove(struct pci_dev *pdev)
 	}
 
 	/* balancing probe put_noidle */
-	if (pci_pme_capable(pdev, PCI_D3hot) && !mhi_pdev->no_m3)
+	if (pci_pme_capable(pdev, PCI_D3hot) && !mhi_pdev->no_m3 &&
+	    !mhi_pdev->no_runtime_pm)
 		pm_runtime_get_noresume(&pdev->dev);
 
 	if (mhi_pdev->reset_on_remove)

-- 
2.56.1


