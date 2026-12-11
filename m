Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796953882;
	b=1Q2qy17hHFJokGtNsDU9pWLWhDA8KCzpRqIM93+72qZmr0QQ18i739VS4dh8a3RwOpKQ
	 GKedkAv3T8CrTKtNCvrBqivDwAayGozFIhIVlUYoKz55nItLF0mulIVSjM/LEcB+KqW4O
	 W2b9OwuJzVGeKf6Kj1E6vj/DKyTbjg6tWudBlWysJmsbJwm0KboCNcqXf5Yj5CvwF8zSy
	 hp29UgeZHW/V4CRseQqvdUhdIjuZKr3KWBF18Z/DaRNR1Uv5VMZxOLF0rvYR0IvIphxhn
	 mnLPeiZxSjzxS05j7PB2Tatuq8sTlgg43+9bw54PQzUW9jWdGQPmILrshSG9d4d4RAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953882;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lwXTTxktcEYhL3oEa0HS+QTlC6xolqMzydUPLh2i518=;
	b=y3tjrbY+kQjSnLqlIXeBiQA0XkY4vHUL59vdIC7VOIpiOdiq0i7+HPp2iQnYCtmUOnaS
	 ypXEy4n/udvwRi8D3RBKzp5RWJ8zTeWGG24MZqhUWO4xE01kWmsu2HKFc47el07KWQNtu
	 lI1Lr0/2jhENP3MlepaUKqnQzFoi26KHCDyZKlXcY/uwYgtxssNFu05zal/sux/wjMgtY
	 DkAlb20SjC8jF2wwRCVO1k5Befb6NPas6POxCq8Mc2HKgDV4T14cUW9JyBSOhw0K50hbe
	 P09JIZei63wBN5yPX/w3VtZBUsdgl6NVwgnrxTOcSFyYZx1YJ3qR9vTzTwzjN44SS1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdM1J1R8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D802D606A68B;
	Fri, 11 Dec 2026 01:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdM1J1R8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796953882;
	b=MxfXqibUwDnzbFHXPynSHyRGhPNebTf4nteKjedvSIlP1VbwRH6lf8LhwGCk/po0MPdu
	 OlQxCNRluUiF24Otg5H2dgW8Sjv2lRdP/eSdl0UbTYnflbmGrBIU1p7qzgw7MMDjlZ+HF
	 C1OXgK2Ee6jOWkDRSsCdF9ypBvJzmJ6sYyoXWqaZ4yaMkBnHzQPT+9PB7tkG044r9PB5P
	 l7cr6LP7sPYxPrxNuTXZjy09t2k0AIgl1Ryc8htdjt3EyUS9nqhuE+tsMQ1M9vS2KfXDW
	 Yd2ud4osKvPHHI85ulmmCjtarmUfJDcDdc0frUkyRj8zs3Azb4aADM58qqT9e5k9HOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796953882;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lwXTTxktcEYhL3oEa0HS+QTlC6xolqMzydUPLh2i518=;
	b=p1EYq7Spb9CvplPE3wU5VJ1T2X9+yjD6J7bGEfrReqV0K0nOX4iC1ED3xQHFNfY7TxrX
	 gFVWLjrTE1LlMlPY6Lq5z/up7ixwCYb9vGhj1EypgHkIuWpb1jtLbz9M7HNnvoUmE2AoB
	 8ehjZxP+dTJ2Ag56QotUphYArUpKXLon4msMRiYOBYGN1ZD9xu5qncCQKwSOhzVlzKKgl
	 k/OcNIUW1smOWHDNXRtzQMGSnIgkkEh11W39CrJ2XlnkVDOaYQ9798Zype7VyxhCZrZrN
	 6McQ5rkuVbOyRa7e9b/OtShQlyUmwnc+o1fGPyVcrtQO++glVWv/qCy/4BzfsYXnPGw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A98CD1F00A07;
	Fri, 11 Dec 2026 01:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953882;
	bh=lwXTTxktcEYhL3oEa0HS+QTlC6xolqMzydUPLh2i518=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bdM1J1R8kOwdz0bjTeSlqRo269axQYkLyZLNfrjvg71geocgllWyHXRUMMVZQOocg
	 xXqd4sMrSWH/32KqrMgAyrcOruG9Eb8B3VtlvhRQmchN9weUWP8EJcQKdV3MX6F1NI
	 E74evEH2FHBTMsji8+8TY6zmOHNWSuL/R0+HsGrxi1ifyGVljihdyHWZkOYDRZDDhP
	 6toCeISS7GfsNy0+9BvMRRyRFhXE0FOno2iAJygQrMyhK2YCUbVYhnU3oEuddPshhH
	 nIz94fckPqVDb0M3s5ZWe8sBxfhM6zipztV1BReTKmnhrMZFPICCSyoGg+HQXVDyuc
	 oE8jOnfPfxNMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3187A52421;
	Fri, 11 Dec 2026 01:51:20 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?= <devnull+me.dawidwrobel.com@kernel.org>
Date: Fri, 11 Dec 2026 02:51:13 +0100
Subject: [PATCH RFC 2/7] bus: mhi: host: pci_generic: add a DT-selected
 flashless SDX55M profile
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
Message-Id: <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7190; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=JU6nADn3UcbBN34Dn2QfZhHPmspHEvLIkMLaJMdI+Pk=;
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWRLh4vuLA03vG2w1XLvZFf2RcdfyJivKWL+bfJ+3xu3Z
 q7V6eUuHaUsDGJcDLJiiix6aUF7rIJffn/34nc4zBxWJpAhDFycAjCRWeEM//RcV+7zdDUoYF/B
 JhX0+0H5IdaczKuT/lRpHVvu1nvUdDcjw/7AVWvNTuXdzqxhNpyR8PdJ29KP4sZH3u0q5uOp6OT
 L4QYA
X-Developer-Key: i=me@dawidwrobel.com; a=openpgp;
 fpr=B64A778E0E64049A70C831C8B7B81FA12B282A92
X-Endpoint-Received: by B4 Relay for me@dawidwrobel.com/default with
 auth_id=901
X-Original-From: =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Reply-To: me@dawidwrobel.com
Content-Transfer-Encoding: 8bit

From: Dawid Wróbel <me@dawidwrobel.com>

Embedded SDX55M modems without flash of their own boot from the host:
MHI pushes sbl1 over BHI, and SBL then requests the rest of the boot
chain from the host over Sahara on channels 2/3. These modems report
the same PCI IDs, including the subsystem pair 17cb:0306/17cb:010c, as
the on-board SDX55 of the SC8280XP CRD, which boots from its own flash,
so the PCI ID table alone cannot tell them apart.

- Add a flashless SDX55M profile with the SAHARA channel pair and the
  image table the downstream mdm_helper uses.
- Route its channels to event rings as downstream does, because the
  modem does not complete QMI control transfers on the shared control
  ring 0.
- Select the profile when the endpoint's DT node has "qcom,flashless",
  while other devices keep their PCI ID match.

Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
---
 drivers/bus/mhi/host/pci_generic.c | 119 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 118 insertions(+), 1 deletion(-)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index dcd49cd15074..55af4ea0a252 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -11,6 +11,7 @@
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/mhi.h>
+#include <linux/of.h>
 #include <linux/module.h>
 #include <linux/pci.h>
 #include <linux/pm_runtime.h>
@@ -340,6 +341,40 @@ static const struct mhi_pci_dev_info mhi_qcom_qdu100_info = {
 	.reset_on_remove = true,
 };
 
+/*
+ * Flashless SDX55M modems pull their whole boot chain from the host over
+ * Sahara after MHI has pushed sbl1 via BHI. The image IDs match those the
+ * downstream mdm_helper passes to its Sahara server; images 16, 17, 20 and 34
+ * live in dedicated partitions on such devices (the modem EFS and the DDR
+ * training data), so userspace has to stage those as firmware files.
+ */
+static const char * const sdx55m_image_table[] = {
+	[6]  = "qcom/sdx55m/apps.mbn",
+	[8]  = "qcom/sdx55m/qdsp6sw.mbn",
+	[16] = "qcom/sdx55m/efs1.bin",
+	[17] = "qcom/sdx55m/efs2.bin",
+	[20] = "qcom/sdx55m/efs3.bin",
+	[21] = "qcom/sdx55m/sbl1.mbn",
+	[23] = "qcom/sdx55m/aop.mbn",
+	[25] = "qcom/sdx55m/tz.mbn",
+	[29] = "qcom/sdx55m/acdb.mbn",
+	[33] = "qcom/sdx55m/hyp.mbn",
+	[34] = "qcom/sdx55m/mdmddr.mbn",
+	[36] = "qcom/sdx55m/multi_image_qti.mbn",
+	[37] = "qcom/sdx55m/multi_image.mbn",
+	[38] = "qcom/sdx55m/xbl_config.elf",
+	[40] = "qcom/sdx55m/apdp.mbn",
+	[41] = "qcom/sdx55m/devcfg.mbn",
+	[42] = "qcom/sdx55m/sec.elf",
+};
+
+static const struct mhi_sahara_fw_table sdx55m_sahara_fw = {
+	.image_table = sdx55m_image_table,
+	.table_size = ARRAY_SIZE(sdx55m_image_table),
+	.fw_folder = "sdx55m",
+	.non_streaming = false,
+};
+
 static const struct mhi_channel_config mhi_qcom_sa8775p_channels[] = {
 	MHI_CHANNEL_CONFIG_UL(46, "IP_SW0", 2048, 1),
 	MHI_CHANNEL_CONFIG_DL(47, "IP_SW0", 2048, 2),
@@ -413,6 +448,58 @@ static const struct mhi_controller_config modem_qcom_v1_mhiv_config = {
 	.event_cfg = modem_qcom_v1_mhi_events,
 };
 
+/*
+ * The channels of modem_qcom_v1 without DUN, plus the SBL-mode SAHARA
+ * channels a flashless SDX55M requests its firmware images on, with the
+ * ring sizes and event ring routing of the downstream SDX55M
+ * configuration.
+ */
+static const struct mhi_channel_config mhi_qcom_sdx55m_channels[] = {
+	MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 128, 1),
+	MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 128, 1),
+	MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
+	MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 3),
+	MHI_CHANNEL_CONFIG_UL(12, "MBIM", 4, 0),
+	MHI_CHANNEL_CONFIG_DL(13, "MBIM", 4, 0),
+	MHI_CHANNEL_CONFIG_UL(14, "QMI", 64, 1),
+	MHI_CHANNEL_CONFIG_DL(15, "QMI", 64, 2),
+	MHI_CHANNEL_CONFIG_UL(20, "IPCR", 64, 2),
+	MHI_CHANNEL_CONFIG_DL(21, "IPCR", 64, 2),
+	MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
+	MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
+	MHI_CHANNEL_CONFIG_UL(46, "IP_SW0", 64, 2),
+	MHI_CHANNEL_CONFIG_DL(47, "IP_SW0", 64, 3),
+	MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 512, 4),
+	MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 512, 5),
+};
+
+static struct mhi_event_config mhi_qcom_sdx55m_events[] = {
+	/* first ring is control+data ring */
+	MHI_EVENT_CONFIG_CTRL(0, 64),
+	/*
+	 * As downstream routes them: SAHARA and the DIAG and QMI UL channels
+	 * use ring 1, QMI DL and IPCR ring 2, and DIAG DL ring 3. The modem
+	 * does not complete QMI control transfers on the shared control
+	 * ring 0, and ring 1 must hold the Sahara driver's 64K firmware
+	 * buffers.
+	 */
+	MHI_EVENT_CONFIG_SW_DATA(1, 256),
+	MHI_EVENT_CONFIG_SW_DATA(2, 256),
+	MHI_EVENT_CONFIG_SW_DATA(3, 256),
+	/* Hardware channels request dedicated hardware event rings */
+	MHI_EVENT_CONFIG_HW_DATA(4, 1024, 100),
+	MHI_EVENT_CONFIG_HW_DATA(5, 2048, 101),
+};
+
+static const struct mhi_controller_config mhi_qcom_sdx55m_config = {
+	.max_channels = 128,
+	.timeout_ms = 120000,
+	.num_channels = ARRAY_SIZE(mhi_qcom_sdx55m_channels),
+	.ch_cfg = mhi_qcom_sdx55m_channels,
+	.num_events = ARRAY_SIZE(mhi_qcom_sdx55m_events),
+	.event_cfg = mhi_qcom_sdx55m_events,
+};
+
 static const struct mhi_pci_dev_info mhi_qcom_sa8775p_info = {
 	.name = "qcom-sa8775p",
 	.edl_trigger = false,
@@ -457,6 +544,20 @@ static const struct mhi_pci_dev_info mhi_qcom_sdx55_info = {
 	.sideband_wake = false,
 };
 
+/* Flashless SDX55M, selected from DT by mhi_pci_get_dev_info() */
+static const struct mhi_pci_dev_info mhi_qcom_sdx55m_info = {
+	.name = "qcom-sdx55m",
+	.fw = "qcom/sdx55m/sbl1.mbn",
+	.edl = "qcom/sdx55m/edl.mbn",
+	.edl_trigger = true,
+	.config = &mhi_qcom_sdx55m_config,
+	.sahara_fw = &sdx55m_sahara_fw,
+	.bar_num = MHI_PCI_DEFAULT_BAR_NUM,
+	.dma_data_width = 32,
+	.mru_default = 32768,
+	.sideband_wake = false,
+};
+
 static const struct mhi_pci_dev_info mhi_qcom_sdx35_info = {
 	.name = "qcom-sdx35m",
 	.config = &modem_qcom_v2_mhiv_config,
@@ -1420,9 +1521,25 @@ static int mhi_pci_generic_edl_trigger(struct mhi_controller *mhi_cntrl)
 	return ret;
 }
 
+/*
+ * Modules and embedded modems built around the same Qualcomm chip can
+ * share the exact same PCI IDs (including the subsystem IDs) while
+ * needing different firmware. On DT platforms the endpoint node tells
+ * whether an SDX55M has no flash of its own.
+ */
+static const struct mhi_pci_dev_info *mhi_pci_get_dev_info(struct pci_dev *pdev,
+					const struct pci_device_id *id)
+{
+	if (pdev->vendor == PCI_VENDOR_ID_QCOM && pdev->device == 0x0306 &&
+	    of_property_read_bool(pdev->dev.of_node, "qcom,flashless"))
+		return &mhi_qcom_sdx55m_info;
+
+	return (const struct mhi_pci_dev_info *)id->driver_data;
+}
+
 static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 {
-	const struct mhi_pci_dev_info *info = (struct mhi_pci_dev_info *) id->driver_data;
+	const struct mhi_pci_dev_info *info = mhi_pci_get_dev_info(pdev, id);
 	const struct mhi_controller_config *mhi_cntrl_config;
 	struct mhi_pci_device *mhi_pdev;
 	struct mhi_controller *mhi_cntrl;

-- 
2.56.1


