Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192058;
	b=IyyfT6hBAMKUL0g6t/jIYWo6Y+6GLwJXDWQyXv0use15oZ54dAug7qLZHR8g/BoH9Mzf
	 NWehoDKpa1KC22e3epPyAojeLkh/dA9Y2elz/hG9Sx/o9svB0MiFOGFGzIh2TT36qQmru
	 4iSwtJfJlO6Dza4y60M97L+eGscRdYg7Wh4AskWsuq9I9cTdUZFRMY36TkxemzFHVcMjd
	 uI//tJMGTxXPlELr/JYRsBvOfxVgXm46iKrGq1pRhaT2hz2qIxYebPLUU8fYA1lR6bhpr
	 3W9GXxOYhzp91D3aXv5eQweBnOre8w05BB2sVb1GXj7HF4+GhnOfKFZH4SURhcVbqMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192058;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=50ICpSFQFNPTf769fOx0Sou4w6KOFH4OjzZ0Yh6bZCQ=;
	b=V5XTTaBjlCmXRRFcar2WGZl21XUU/J8XDficMeYmNdCww5FksTaHRabB1ov1P+YTdx6W
	 x5eBbrfK6IsORAhs1wbyMnAJU9Sna2wEnXNfMnbvDZIxGxoA4Y7c8jOpydIXxmEVo/eFm
	 t4BwEN3OB3d9uruvy/xiXCidqGC2Md1J3U7CrKAkk1xXvvJcPc1tPIxROhQTWHlLvNM9N
	 HM32diQ2HGhYZTnhQW5h774jukVlXipFGllRBKxj2S0UXJEbAnzeP2U3ETqyz+gwQDXkd
	 bFW+w2MDzn9R/TBLr3voSc+nvbvf5BDzGJKShXDY+n5VdI6mwe3qymxkfGoPlIefmSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M5ud9QSd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SWD+Mbdq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CE1606A322
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 06:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43CE1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M5ud9QSd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SWD+Mbdq
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u4Ul327184
	for <linux-pm@vger.kernel.org>; Wed, 2 Dec 2026 06:14:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	50ICpSFQFNPTf769fOx0Sou4w6KOFH4OjzZ0Yh6bZCQ=; b=M5ud9QSd5WbjinJL
	lkaiCPXPh/+n0GkbwYj2arPe+KjvpBOk3Vlczedu0/a0+3iL8mQfE7hXWXMGCv49
	RX0P9EthQUUGqNGxEyp04gZgCe4tY2Y32OrBPFL+jEtEY4dxGkayJMDQqY/UZkUl
	PrDbwvhvR4iF0+/baA8PITMH61q/YDPhpEAWy1zi5G1WZCmszlM7FvGNyVuBlB4o
	WFu4cPolGfG6X3ihfRz7cymuZseVoFw7os8P0pdsnhUE5FZ01NnnxBSWvfNP889b
	LvsKiZDU/ux1cyC34XBVSHsaLLWJZsrJCM0GBIHdHykCRURiPuXfvGS4AMkMZENV
	rbnUKA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kya3bw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 06:14:17 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1433ca9c2bfso406358c88.1
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 22:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796192057; x=1796796857; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50ICpSFQFNPTf769fOx0Sou4w6KOFH4OjzZ0Yh6bZCQ=;
        b=SWD+MbdqAs9uFZvNbKfw3iBQZHBrhure2kk8qB9C6F+mj/dWOj26ns2MupheJP0VOu
         zmQrDZ1S1CcD+/1x/+/Ccmz7is3RYtAeMth/3LwzVjl+d+3aYLe4ibdqzfp+AUQONF6Y
         DQ8taCAGbqJMY+UvjsWJKlu0jgIk8Wde7hOIsrVPuL2isoKERaGrYDDp2qdI0B9g+5Cn
         tWokd037uPOBIXMgpZJGedGPSoHajJYuMVtvw/XMS2t1/UxHyjNTeYZroIQVCSQ9/Jw7
         L3eAayhG9oMuRNk5I3YxRQPXL11pr3KWu5v+N5EGEefSk/6rLKLQ0L0RwcX2cN2BB3Fv
         yM3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192057; x=1796796857;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50ICpSFQFNPTf769fOx0Sou4w6KOFH4OjzZ0Yh6bZCQ=;
        b=10M7dV1IrrZVb5UuhlR4c1zh/3PtnwyA+kEy1kLjzyWpnRd04PWcIZycB56mYU/gsY
         A4mzUBGivtZHVwdWLdWNihYxEdawLnLm76ORn/QnCYlB9vqaMZIMjQyrY5JjJOSCGMhN
         b4epowGaGfAAdTJ7c3Cfm9rKKSjgXyoxXsa8TIXvDnFiK9A/fAG3vCAGGUZLUc6hJB9v
         RBmvaKZe9FaT072EnnM4TclPhy+QLUYHjIbH5B87oDot/iBjHTaBe1QQgBQwelJfESnL
         TQ8f42jdMdscXbYs2cTOk+dVgG7C54/VZ/2pd2J9LexCof21LUleO2FegNAQhkNo3ku0
         bm3w==
X-Forwarded-Encrypted: i=1; AL+hErFuqJcIr+IDBtsAyhEUb7Ho3xtl22ce6IAZIbIuCLVFOu2eesFyf0h7PNyWSpQjiMSN1frIrEI6OA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+rZs1CPBlf5nMJCP36KeRQgEVWOhyQlQPp3bPBQoM2uEaX0F4P
	CmJPtGkBV3Vn8hSqQPlwSw4IZ39EvCrz4Gw4+sN6jkXX+EteyWlcjUuK91CRUr4+R0aRAwUzmoD
	Xi3O1ML9yJSrlVEI+tSOZkY5R5vOHwVxyGosNC5p1dhOTC8BT0hwjJY1nY4CgeA==
X-Gm-Gg: AZFdTZcxbKCJMrOUMl/LSg3Lzonyr8dYFpaFyZAWSgEb3MIY4TG18r2LJh+nR8PEfXL
	NVTddisB+01qeXjNY7hX9RYUB2WTLbPSX11GEwV8vGXCs29QRdY+MEUhM5ioxlGeEr7lH/HyyOP
	343RLQEk4bswM/QjPj17UBfJKZzI9Lqz9WW6wa1GX8rhJssPZ2JoH/fNVqJCXjbdkNdXgg7p3my
	qCuAZcHw4Oe1t94kRYdiwDgFdfG860HfLef2otKFknn1+7tBNg5VGJswHlB6ry07U95ug2NIycI
	iNNzkIfQhI8+5j0yOROy03fpvh7bvRKDeaQHo08oVzx6N2NXoPrdcpKIO9zFneWltMvqMQV4od9
	KRnbbnJ7raDGkoDqRa4CxDcYG4RNT0y04dtce1Mq8FypHZ8Pai/IC9If1URMAmq/ShPCYUl/+
X-Received: by 2002:a05:7301:2624:b0:385:1a45:47b3 with SMTP id 5a478bee46e88-3856e24682amr64415495eec.1.1796192056758;
        Tue, 01 Dec 2026 22:14:16 -0800 (PST)
X-Received: by 2002:a05:7301:2624:b0:385:1a45:47b3 with SMTP id 5a478bee46e88-3856e24682amr64415437eec.1.1796192056136;
        Tue, 01 Dec 2026 22:14:16 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm127308756eec.26.2026.12.01.22.14.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:14:15 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 11:44:03 +0530
Subject: [PATCH 1/3] Bluetooth: qca: add QCC2072 support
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-b4-qcc2072-aux-v1-1-9e43386e5417@oss.qualcomm.com>
References: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
In-Reply-To: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-pm@vger.kernel.org, quic_chezhou@quicinc.com,
        cheng.jiang@oss.qualcomm.com, shuai.zhang@oss.qualcomm.com,
        jinwang.li@oss.qualcomm.com, xiuzhuo.shang@oss.qualcomm.com,
        mengshi.wu@oss.qualcomm.com,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>,
        Vivek Sahu <vivek.sahu@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fb739 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=bBbZijagYEdtm7BDMOcA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfXz1gSm9LmKKf+
 xrgsmJdfaK/5L/2wpvs0jjFLBErzerYGMX3kDFhDR4jquy7OSDyWuYL+Ig09/Jsw84Eh+O6v5y1
 z1945k4KzfunqzhjeSkaLNR4TGIAzyw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX86LI0yvwx3r3
 5JuHpQXA5fbHS8KgBiR1gGkx8tqW0VbE96PkOzL8OkIGMReTFYlSTNwyEfUYtnNnq7+poaYRwHL
 9nkT4XIwmfUOiCg7qQay5j5sGDggb5u/mC6xJoU9wHS6K76eB1iT4+FZxI3DYmKA7c+knvVGfFN
 JBXnIQp+aS1iJiRrGSWcdaGrkkoWDbi7OlAZyYu+xvr96QRnj4ko/0GbcPfgAiJcmdRr53Jp6vp
 V/h76+trNZxVH2prnLwJWkbLh73n+ixYffYDMJyNPyqddVMftaRoUIPXRvSVulu/cAfnMhztK+C
 0g5SWb/pl/WjaEmCiNhpHrLfx+bcwO8UjZbCP6pRhBrJiKp3qBwuSWklF3Io75ARjNjLBfjT6xW
 fstAwaJVoqjtiL89McRifTtUT+93+YylgmK2UpmIEVCyKbYxMJiZ2bFdIN5dekV5aH/DMejEKju
 OTaISS0WT09/P0GhOLQ==
X-Proofpoint-ORIG-GUID: LLqFj_fcVQbCU-ZbzyeJYcQU_ACPmNmf
X-Proofpoint-GUID: LLqFj_fcVQbCU-ZbzyeJYcQU_ACPmNmf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

From: Vivek Sahu <vivek.sahu@oss.qualcomm.com>

QCC2072 uses the ORN firmware and NVM naming scheme. The tested RB3 Gen 2
Industrial BT-over-UART setup also needs the BCS calibration TLV to be
combined with the selected NVM before download.

Keep the BCS/NVM combination in a helper so missing calibration data or
allocation failures can fall back to downloading the NVM alone without a
local skip label.

Select the NVM file and BCS calibration file using the controller board ID
when available, with fallback to the default files. Initialize the BCS
calibration filename independently of the NVM filename source so custom NVM
firmware-name paths do not leave it unset.

Route QCC2072 through the same UART setup, speed switching and
power-control paths in hci_qca as recent Qualcomm Bluetooth controllers.
The controller sits on an M.2 module and is instantiated as an auxiliary
device by the power sequencing driver, so no devicetree compatible is
registered.

This continues the QCC2072 enablement work previously posted by Vivek Sahu
and later extended by Yepuri Siddu for the RB3 Gen 2 Industrial
BT-over-UART use case.

Signed-off-by: Vivek Sahu <vivek.sahu@oss.qualcomm.com>
Co-developed-by: Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>
Signed-off-by: Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>
Co-developed-by: Rahul Samana <rahul.samana@oss.qualcomm.com>
Signed-off-by: Rahul Samana <rahul.samana@oss.qualcomm.com>
[wei: drop the devicetree compatible and keep the QCC2072 case labels sorted]
Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/bluetooth/btqca.c   | 72 ++++++++++++++++++++++++++++++++++++++++++++-
 drivers/bluetooth/btqca.h   |  2 ++
 drivers/bluetooth/hci_qca.c | 18 ++++++++++++
 3 files changed, 91 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btqca.c b/drivers/bluetooth/btqca.c
index 2b186de8f64d..1e77c364f413 100644
--- a/drivers/bluetooth/btqca.c
+++ b/drivers/bluetooth/btqca.c
@@ -551,6 +551,54 @@ static int qca_inject_cmd_complete_event(struct hci_dev *hdev)
 	return hci_recv_frame(hdev, skb);
 }
 
+static void qca_combine_nvm_calib(struct hci_dev *hdev, u8 **data,
+				  int *size, char *calib_name,
+				  size_t max_size)
+{
+	const struct firmware *calib_fw;
+	struct tlv_type_hdr *outer_hdr;
+	size_t inner_len, combined_size;
+	u8 *combined_data;
+	int err;
+
+	err = request_firmware(&calib_fw, calib_name, &hdev->dev);
+	if (err) {
+		if (qca_get_alt_nvm_file(calib_name, max_size))
+			err = request_firmware(&calib_fw, calib_name, &hdev->dev);
+
+		if (err) {
+			bt_dev_err(hdev, "QCA Failed to request file: %s (%d)",
+				   calib_name, err);
+			return;
+		}
+	}
+
+	bt_dev_info(hdev, "QCA Downloading %s", calib_name);
+
+	inner_len = *size + calib_fw->size;
+	combined_size = sizeof(*outer_hdr) + inner_len;
+	combined_data = vmalloc(combined_size);
+	if (!combined_data) {
+		bt_dev_warn(hdev,
+			    "QCA Failed to allocate memory for file: %s",
+			    calib_name);
+		release_firmware(calib_fw);
+		return;
+	}
+
+	outer_hdr = (struct tlv_type_hdr *)combined_data;
+	/* high 24 bits = payload length, low 8 bits = type */
+	outer_hdr->type_len = cpu_to_le32((inner_len << 8) | 4);
+	memcpy(combined_data + sizeof(*outer_hdr), *data, *size);
+	memcpy(combined_data + sizeof(*outer_hdr) + *size,
+	       calib_fw->data, calib_fw->size);
+	release_firmware(calib_fw);
+
+	vfree(*data);
+	*data = combined_data;
+	*size = combined_size;
+}
+
 static int qca_download_firmware(struct hci_dev *hdev,
 				 struct qca_fw_config *config,
 				 enum qca_btsoc_type soc_type,
@@ -596,6 +644,11 @@ static int qca_download_firmware(struct hci_dev *hdev,
 	memcpy(data, fw->data, size);
 	release_firmware(fw);
 
+	if (soc_type == QCA_QCC2072 && config->type == TLV_TYPE_NVM)
+		qca_combine_nvm_calib(hdev, &data, &size,
+				      config->calib_name,
+				      sizeof(config->calib_name));
+
 	ret = qca_tlv_check_data(hdev, config, data, size, soc_type);
 	if (ret)
 		goto out;
@@ -793,6 +846,10 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 			snprintf(config.fwname, sizeof(config.fwname),
 				 "qca/htbtfw%02x.tlv", rom_ver);
 			break;
+		case QCA_QCC2072:
+			snprintf(config.fwname, sizeof(config.fwname),
+				 "qca/ornbtfw%02x.tlv", rom_ver);
+			break;
 		case QCA_WCN3950:
 			snprintf(config.fwname, sizeof(config.fwname),
 				 "qca/cmbtfw%02x.tlv", rom_ver);
@@ -860,7 +917,8 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 	/* Give the controller some time to get ready to receive the NVM */
 	msleep(10);
 
-	if (soc_type == QCA_QCA2066 || soc_type == QCA_WCN7850)
+	if (soc_type == QCA_QCA2066 || soc_type == QCA_WCN7850 ||
+	    soc_type == QCA_QCC2072)
 		qca_read_fw_board_id(hdev, &boardid);
 
 	/* Download NVM configuration */
@@ -886,6 +944,11 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 			snprintf(config.fwname, sizeof(config.fwname),
 				 "qca/htnv%02x.bin", rom_ver);
 			break;
+		case QCA_QCC2072:
+			qca_get_nvm_name_by_board(config.fwname, sizeof(config.fwname),
+						  "ornnv", soc_type, ver,
+						  rom_ver, boardid);
+			break;
 		case QCA_WCN3950:
 			if (le32_to_cpu(ver.soc_id) == QCA_WCN3950_SOC_ID_T)
 				variant = "t";
@@ -927,6 +990,12 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 		}
 	}
 
+	if (soc_type == QCA_QCC2072)
+		qca_get_nvm_name_by_board(config.calib_name,
+					  sizeof(config.calib_name),
+					  "ornbcscal", soc_type, ver,
+					  rom_ver, boardid);
+
 	err = qca_download_firmware(hdev, &config, soc_type, rom_ver);
 	if (err < 0 && !firmware_name && soc_type == QCA_WCN6855) {
 		qca_get_nvm_name_by_board(config.fwname, sizeof(config.fwname),
@@ -985,6 +1054,7 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t baudrate,
 	case QCA_WCN3991:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
+	case QCA_QCC2072:
 	case QCA_WCN6855:
 	case QCA_WCN7850:
 		/* get fw build info */
diff --git a/drivers/bluetooth/btqca.h b/drivers/bluetooth/btqca.h
index 8f3c1b1c77b3..425133096eda 100644
--- a/drivers/bluetooth/btqca.h
+++ b/drivers/bluetooth/btqca.h
@@ -94,6 +94,7 @@ enum qca_tlv_type {
 struct qca_fw_config {
 	u8 type;
 	char fwname[64];
+	char calib_name[64];
 	uint8_t user_baud_rate;
 	enum qca_tlv_dnld_mode dnld_mode;
 	enum qca_tlv_dnld_mode dnld_type;
@@ -158,6 +159,7 @@ enum qca_btsoc_type {
 	QCA_WCN6750,
 	QCA_WCN6855,
 	QCA_WCN7850,
+	QCA_QCC2072,
 };
 
 #if IS_ENABLED(CONFIG_BT_QCA)
diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index 7599ead74287..a39015290890 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -1378,6 +1378,7 @@ static int qca_set_baudrate(struct hci_dev *hdev, uint8_t baudrate)
 
 	/* Give the controller time to process the request */
 	switch (qca_soc_type(hu)) {
+	case QCA_QCC2072:
 	case QCA_WCN3950:
 	case QCA_WCN3988:
 	case QCA_WCN3990:
@@ -1466,6 +1467,7 @@ static unsigned int qca_get_speed(struct hci_uart *hu,
 static int qca_check_speeds(struct hci_uart *hu)
 {
 	switch (qca_soc_type(hu)) {
+	case QCA_QCC2072:
 	case QCA_WCN3950:
 	case QCA_WCN3988:
 	case QCA_WCN3990:
@@ -1510,6 +1512,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		 * changing the baudrate of chip and host.
 		 */
 		switch (soc_type) {
+		case QCA_QCC2072:
 		case QCA_WCN3950:
 		case QCA_WCN3988:
 		case QCA_WCN3990:
@@ -1546,6 +1549,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 
 error:
 		switch (soc_type) {
+		case QCA_QCC2072:
 		case QCA_WCN3950:
 		case QCA_WCN3988:
 		case QCA_WCN3990:
@@ -1891,6 +1895,7 @@ static int qca_power_on(struct hci_dev *hdev)
 
 	switch (soc_type) {
 	case QCA_QCA6390:
+	case QCA_QCC2072:
 	case QCA_WCN3950:
 	case QCA_WCN3988:
 	case QCA_WCN3990:
@@ -1979,6 +1984,10 @@ static int qca_setup(struct hci_uart *hu)
 		soc_name = "qca2066";
 		break;
 
+	case QCA_QCC2072:
+		soc_name = "qcc2072";
+		break;
+
 	case QCA_WCN3950:
 	case QCA_WCN3988:
 	case QCA_WCN3990:
@@ -2014,6 +2023,7 @@ static int qca_setup(struct hci_uart *hu)
 	clear_bit(QCA_SSR_TRIGGERED, &qca->flags);
 
 	switch (soc_type) {
+	case QCA_QCC2072:
 	case QCA_WCN3950:
 	case QCA_WCN3988:
 	case QCA_WCN3990:
@@ -2048,6 +2058,7 @@ static int qca_setup(struct hci_uart *hu)
 	}
 
 	switch (soc_type) {
+	case QCA_QCC2072:
 	case QCA_WCN3950:
 	case QCA_WCN3988:
 	case QCA_WCN3990:
@@ -2210,6 +2221,12 @@ static const struct qca_device_data qca_soc_data_wcn3998 __maybe_unused = {
 	.num_vregs = 4,
 };
 
+static const struct qca_device_data qca_soc_data_qcc2072 __maybe_unused = {
+	.soc_type = QCA_QCC2072,
+	.num_vregs = 0,
+	.capabilities = QCA_CAP_WIDEBAND_SPEECH | QCA_CAP_VALID_LE_STATES,
+};
+
 static const struct qca_device_data qca_soc_data_wcn6750 __maybe_unused = {
 	.soc_type = QCA_WCN6750,
 	.vregs = (struct qca_vreg []) {
@@ -2314,6 +2331,7 @@ static void qca_power_off(struct hci_uart *hu)
 		qca_regulator_disable(qcadev);
 		break;
 
+	case QCA_QCC2072:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
 	case QCA_WCN6855:

-- 
2.34.1

