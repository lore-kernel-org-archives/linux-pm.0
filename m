Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015336;
	b=scye7TEC7FETGIsynWcN7sQVMrE/+BFEqlPx5n8JsxHgX3I8PogXZwVqL2+tmasgnMSL
	 aF8jkEQmGwZPytWCt5JLNIEMv/pP3TFhjNWp9QyQXHmCesxvG85SqLCLvME/oeyXcIYWm
	 VdBIHvaJB0BMdcXi7fSyzvKNl43DnZ4KpO2kTdBHjUJLIKdNDt+SFF4zxqw9zZrI1ho2L
	 aq5gS7ttwCLBo2ejASwPAlqMojpz6Z8qYXsEu42W48SyODRBwpYqhrbra6GmNRbF5fij9
	 FYdRkrjIuMLbd5g/FwqvHrdgtiV1OEtp1WsNJlq2+TVVAXtIvci7BhENThN0zLRGAfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=i0MXGvKSf4zcKhNZag0+8j3w/nv6dd0mkt9dbG/0P9c=;
	b=tekji2W+d+pDnumwPRANwwS9Saw4MP9nttvifmAp9t3NCquZghzC5V0Ct0iaLws1vZd7
	 vkqguNZ/Pwg/RL3kFmpONRjsP8jg5KcAFnDj0/y42YbvDqPoKcJ6yFTQwSCRlI5eqKN75
	 d9GfRBpRnLVaH5mIWctTCx1zFQ4bvEVV1mLw5gqd5sGgg2b0tRv7yCMmgwZBgCR6AhWqa
	 LibzkG4l9vzuEAFYBnE3gD1HeCtFI6o8EseOn1BVmtOkOiRf9CiMQE4yM34deToZZHSzk
	 HbMbIAeie4d43FjgqeyiZ+jDRdWuxdh2HDvHjAUDIOjxYPZIns6NxAR5zkj8QfmBnVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="lVKDY/FH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JH0sr0QN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A54E606A684
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 08:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A54E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lVKDY/FH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JH0sr0QN
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pR5T2805185
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 08:42:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i0MXGvKSf4zcKhNZag0+8j3w/nv6dd0mkt9dbG/0P9c=; b=lVKDY/FHibir6C89
	nshvMqmMPHIPhvKscXNfzrvi9PeChp277h00ma3PALdeThfyX11rNH4a+vFpyyFR
	K525WeSNZw+bJqS10Fn7y6PUMugOu0yY1Gtd4bJ4W/VLH6htdF7XYZ/RHt+7v42/
	0IJGsg3p/avbu+5VXqxMZJ9X8TbVfval3k5Cyu61WnvjQMlgQ8kK/z4LOlAy8gxb
	BhZ84MVhTT48KWjzCwwmLgld/g4QttxQ1RQUL7VL8zYi/Hs2doB13xHxbq5En2i4
	avBxJ81Ro0NhVmgkurjvMpz0xJQHnbQ1Ly26bhADx0CaoOZeR95Q+5N5uVC7+RKy
	6p74nQ==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5s0pp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 08:42:14 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-137ec776b84so23160c88.0
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 00:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015334; x=1798620134; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i0MXGvKSf4zcKhNZag0+8j3w/nv6dd0mkt9dbG/0P9c=;
        b=JH0sr0QNKJFxYbitZ8Noq47Ne05mrHWLwNA8+qg9GQWN5mHz2DmLydZws7/zJhfL92
         m0GuD6/KM6eLkp/7bxFx3AWk2/v9K4OmGX//HLH+IpL1aHgO6BZdnRutRwx7/vqeFf4G
         FUZbkYE7/W6H89fxWtsmEyKOTbUrpoROGXfFXyHPhM01eR4UW2VIgNdwq7t0OUCIlNn2
         E6+D4QGuz52r/b17DbM+4KYpNCmc2hsIaMFvm8xignBh6oCl6k7t6JS6fe/bWsdGNKPF
         0Q01lmmdOMYyLBygc/FcBfFex/cgqmo3bgHZkKSIb8xN8zYFau4ocN7lW4mGqzidkSRJ
         ysTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015334; x=1798620134;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i0MXGvKSf4zcKhNZag0+8j3w/nv6dd0mkt9dbG/0P9c=;
        b=cE9MxtchNZqK2TyNs/lpVfMy79ycXRtxEha8U0qD7A8bLM+0aB6I8/1BaFeK08nNzA
         /ivrMafPwjNeKi9YJCswP9cbWA+5g4Qi5sLGkX4LP9ThorZvR3I2hTY/haTAchRRFJAZ
         PO3AciTOPdSARyla3ekHqC7QbXjf29aaDHBg+BfAqTG+VW80r+Mlz7FGnAbw89NrhvHt
         0lemvgna8tr2AguPzwxCrskG3rNb1GPdsSgmr+ueXXNuaevTIGYVgJaYvcXvvPGLB5M+
         vaNwEbgmRNTOmTPBYW2aljdxSVR64E6zRkhCRJO7KqrvkHS4qEmHaGZoLztVQFjlImal
         UzFg==
X-Forwarded-Encrypted: i=1; AL+hErENyipZ9o23xnF1nSP0AA95z3+DfUXXkQUt1ziaBDLsKYwsNo5WNQMCiJe3pwrLMjf6vfOi2wXWfQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEXpout91ij4pw3hPnMSX/AfNzxotw63y8d/Or3hHCy9g2gJo0d
	AmD0aDM9ClgS5G/FY3Ki0KfhktXrN4Qo0XDBCZn6lL/IZt+HX701l/XUW2u9lxoNOz+vhFqkhho
	3+rJqZRnHKKum3SuA+wSkM6Gh129+leYzGfUr0Dn5pfThtLgRkfMVqHQ6jmOjcg==
X-Gm-Gg: AZFdTZfvPVp3qoaxZBwqZIWZSASzjsxTFl+eFGg2AzM+WC8YGmkFwOM8sclcbYYaiYS
	T8Uf9FH02WYmYSUMyH6m6M3A8Dw75e588Vf69b6wYa3T1aS+cwFPqW3AivsOKPdBm0lhRRkvOYc
	HrwhucATFetVQJU6dvygSql13Tjj6EJWWwn2jk42MOImkhZ+JD999Eg6a1kWf0WUuKTdLJbPQXU
	oOfA58BBiVcxO0sEBHCX8PFBnBbbaRqQz5f8ieJO4QnqI4MVkgcOio2ez/ZZwBLs+MrdjhZh5HZ
	RWKcDAU2/lwCAsfYMzNOoU0mcVK/7do8d9hm+Qco9Sg4y5etJ0JierIg3Z/ECwoSGSBJgqUojdE
	Q68mTEw8ry7vDCxBz1w2pGGtw6Po6d814geB7j1KMjBnjduZFB6quQUB9oGDQ+Tymx35YykVVrl
	y3HztaOGw=
X-Received: by 2002:a05:701a:cbe2:10b0:146:ffa9:2117 with SMTP id a92af1059eb24-1c9b4e5b12bmr6168285c88.1.1798015333817;
        Wed, 23 Dec 2026 00:42:13 -0800 (PST)
X-Received: by 2002:a05:701a:cbe2:10b0:146:ffa9:2117 with SMTP id a92af1059eb24-1c9b4e5b12bmr6168249c88.1.1798015333203;
        Wed, 23 Dec 2026 00:42:13 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm15227221eec.15.2026.12.23.00.42.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:42:12 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 14:11:56 +0530
Subject: [PATCH v2 1/3] Bluetooth: qca: add QCC2072 support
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
Message-Id: <20261223-b4-qcc2072-aux-v2-1-477c63dbf9fc@oss.qualcomm.com>
References: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
In-Reply-To: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX28kttkUCbLTS
 ei+PYcedSMHiBEvxqSou5n7qqC5qcCXIrfP9oE8X2x022dK9xF5zgH9cE+zJ76x0a539HIiuTqc
 uOrel8yQyf1Yr5iXjL7qJ4ByLK+4I7d7Bop8lAMqxaU5BpMDXasDDnHyTGRzyjonNQjYVL6HUuf
 3Ha7KaY6QuSMVI3FqCEn8rndQzzhd0e5ocEvgMCwqzRHtGTpHw6hn6VBCSqhOrBIgx7LsU9aPzN
 JYVvhgJKCX5/awEUPu9UnudQ2vBCI6gPi9tBHxrzMtJzTwx+7w+bljYoF9+CGISQ7ij2wxFPKHV
 j5U58RP0lsqh33cLf5WyvihUICEFn55EfThZso6u4J5bV4uUr2hFbpA8B8yHdcM8XyyJrJPFgwu
 YaMsW+tuTCN2vChW4xJamW9Eq4BdCz+QMR4ByzokVQC9MAXEOGvOvIkK7GMtdtTFzJbR94u+fw9
 MAL7PNzYp8aL1vXjx4g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX+2VGwUkjFzF0
 Zqoroj3KW9wUdscXOCdq0ZkUZK/D0HQXMjMCbcUnDx9hH6aauZWNV69/9Srfp3N/ewjTUqXsH0+
 aNjCZ3EBuH46MJ1cE06gJ5coNr0ralE=
X-Proofpoint-GUID: QZvcl-lQcedoJDpIP3KxawfAnQeCZOfP
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2b8966 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=bBbZijagYEdtm7BDMOcA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: QZvcl-lQcedoJDpIP3KxawfAnQeCZOfP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230032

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
index f8a5048e6c8a..c0361dc0d960 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -1383,6 +1383,7 @@ static int qca_set_baudrate(struct hci_dev *hdev, uint8_t baudrate)
 
 	/* Give the controller time to process the request */
 	switch (qca_soc_type(hu)) {
+	case QCA_QCC2072:
 	case QCA_WCN3950:
 	case QCA_WCN3988:
 	case QCA_WCN3990:
@@ -1471,6 +1472,7 @@ static unsigned int qca_get_speed(struct hci_uart *hu,
 static int qca_check_speeds(struct hci_uart *hu)
 {
 	switch (qca_soc_type(hu)) {
+	case QCA_QCC2072:
 	case QCA_WCN3950:
 	case QCA_WCN3988:
 	case QCA_WCN3990:
@@ -1515,6 +1517,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 		 * changing the baudrate of chip and host.
 		 */
 		switch (soc_type) {
+		case QCA_QCC2072:
 		case QCA_WCN3950:
 		case QCA_WCN3988:
 		case QCA_WCN3990:
@@ -1555,6 +1558,7 @@ static int qca_set_speed(struct hci_uart *hu, enum qca_speed_type speed_type)
 
 error:
 		switch (soc_type) {
+		case QCA_QCC2072:
 		case QCA_WCN3950:
 		case QCA_WCN3988:
 		case QCA_WCN3990:
@@ -1904,6 +1908,7 @@ static int qca_power_on(struct hci_dev *hdev)
 
 	switch (soc_type) {
 	case QCA_QCA6390:
+	case QCA_QCC2072:
 	case QCA_WCN3950:
 	case QCA_WCN3988:
 	case QCA_WCN3990:
@@ -1992,6 +1997,10 @@ static int qca_setup(struct hci_uart *hu)
 		soc_name = "qca2066";
 		break;
 
+	case QCA_QCC2072:
+		soc_name = "qcc2072";
+		break;
+
 	case QCA_WCN3950:
 	case QCA_WCN3988:
 	case QCA_WCN3990:
@@ -2027,6 +2036,7 @@ static int qca_setup(struct hci_uart *hu)
 	clear_bit(QCA_SSR_TRIGGERED, &qca->flags);
 
 	switch (soc_type) {
+	case QCA_QCC2072:
 	case QCA_WCN3950:
 	case QCA_WCN3988:
 	case QCA_WCN3990:
@@ -2061,6 +2071,7 @@ static int qca_setup(struct hci_uart *hu)
 	}
 
 	switch (soc_type) {
+	case QCA_QCC2072:
 	case QCA_WCN3950:
 	case QCA_WCN3988:
 	case QCA_WCN3990:
@@ -2223,6 +2234,12 @@ static const struct qca_device_data qca_soc_data_wcn3998 __maybe_unused = {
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
@@ -2340,6 +2357,7 @@ static void qca_power_off(struct hci_uart *hu)
 		qca_regulator_disable(qcadev);
 		break;
 
+	case QCA_QCC2072:
 	case QCA_WCN6750:
 	case QCA_QCA2066:
 	case QCA_WCN6855:

-- 
2.34.1

