Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015328;
	b=NjfFc11yk+3gv4MIcDGq/PgyQu3B5fIFmFoA/09njnn2w81YknzcvsqqUZpBiU/uxEh+
	 Xr5mwHGe4mgZDzKNIC6aqm6hSLFEvXfZ10RU1JGmWSeqDeIBTpCiRqrjESNpP7wU7BErx
	 V9dup0X/gPkgYpnDPASl78238Urx+JifgOEeFxCLzc+7lJZu7vuTyffHLyauwFrtqixr1
	 PFQEPrqG2Ixnjcbs4fppWW3Z8DnRUSmsp7pEhc1hr6pMw62VcAcUmQ8pRApyxdqrzNyeA
	 WFvF2dOg69fpdjUlFTcrLCeEA3g6CLn8h4sitlqxg7QVERV/ldxphc2Zi9zOTr1m9TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015328;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MBkCxv49WpMkgSwCiMI8N5jpG1/ct1MyWBHwZa6NC/E=;
	b=MYF1Edqn+WL/PJDXDR5QqEglmOKTImVQvndNmenj2YjNjeFzAwo4kGcHLkhBxguF8W8b
	 0yYcOkYm4mvktYDBRDHuTqNT3WESLzHC7Y4xFIBIuihWg0QeUrizJjrH8KvQ4KDRILwFe
	 ajP6mQX6MHuqM7sk2VMFSoIIvDuZgKmZzEWoTexLh8Q7vWq+EuYmcg/DcHMav2u59/nXX
	 iV8OTlGrxHQV5dRIV0VZ/Vv5fSP2CxwlfHymizsMz2XlTAsDK57DZEIcNHP3uXfOFRfGx
	 VVy5QcrDTCNvxMyuymAAsGfWLvpemwMynCd7BwzRIwISUFDeryCAWr3S3IOU4YppZxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RWUZ3c6g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPPGIR0q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5D4606A337
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 08:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F5D4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RWUZ3c6g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPPGIR0q
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pR5R2805185
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 08:42:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MBkCxv49WpMkgSwCiMI8N5
	jpG1/ct1MyWBHwZa6NC/E=; b=RWUZ3c6g2krfcznY1n8y7axxw1mqHYYGIbwUWm
	99mfk7fHxDFl1a0Zdclr/HF4QWRkKhqGbK+6eBqD4lUD72kjlqoMRMx5ua6DMYx7
	Qjjp04QCiebmivubG0ah4RdMVVmAVPqXSvpo9HrCL8RUWD9FvPD74eexP235K4MR
	cgMu/k/68O1b3dGWjYKLSakEOzhMAAK9bYciGX90sRvSjuw16IntecWnHm+pYX8l
	RSeLXzprAWaGH8trLRRkrKvLC7JxpHdum361eJd4Q1zRbtM1cOuprYuzALIivYcf
	/pGxoakirB2PxBLBILJyHHscBmob4pv7uj7yLc11qz88v5tA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5s0nr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 08:42:07 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38d063f057aso86201eec.3
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 00:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015327; x=1798620127; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MBkCxv49WpMkgSwCiMI8N5jpG1/ct1MyWBHwZa6NC/E=;
        b=QPPGIR0qpJH/kASpNPvzxnj1qKfvRiszzav9wWVjjo0oo7u1v4nCk6XSqjpkfX54qU
         XaXO9ehSgY1UnxtWgyvsQrhZmSTfwX7dKSGFu1RiJy8bDOFuCLuogDbW7DCkEdg3Om6p
         YDiMXAG5ebiKahPFTmrKbYKbm1wSS39f3V2tMwucw6ydTFbg9xJXuQx6yYuYCG4i54JB
         uJN6AFcZzIBRZi3c+YUnhI04RmMEtJ5yKq4o2V+9M/l5q/0O3+ao9bJfiUj1Ah6P+LPd
         X9+s50GiaeiebgaPhEIdsker57xdAAbdqlvUQ9woL1Qkw3ZD8Hu1oW0JusFglyU+luPV
         aikA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015327; x=1798620127;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MBkCxv49WpMkgSwCiMI8N5jpG1/ct1MyWBHwZa6NC/E=;
        b=AAXLG/1hozVkJTtkA2FNlbATPUsWBAjd/jtaFz79Dx7Miiy/1jIsQU36DeRaNVAq7s
         C3f2ABad82EgMCnAdZU1cNvwWjoeGYZcBPwkSzrJJEcA4dded+QbrzbkRnX5tqKZk2Me
         5FTSKhRiq2AVCUPvrRF7GiCAMtGWh4LWoqSZD0eevQtqKXxmCYdzJjMhhmZwQWBo4TDh
         fWTmg16LvTuMYS/Xr+5STb4A+nHF0HjQJ0vLsWxZOuwxGYpACdniQL+zowJtLGX9NdTi
         Pxn520KR7iSw9sYH6FAv6a4X1GsgzHjOvkvlJZUv+WuCdIERKmcwY52KmZ/RGqXGSZRv
         0q9A==
X-Forwarded-Encrypted: i=1; AL+hErGrxRedgHHvsLw5ZBMkdBvIpuSxutzQoxh3veJu5S33xHjHWd8iDxiLeFjfFMj0t475hhSfr8/pcw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFF+9HpId2Efzat4/2bNIWpivGL73DhiMeElVvkAtT6+6Ehw8v/
	ZQ/T3WLZHwZBL51iIqh15Dur+H3cVmnuw+lTw/OIhnPkJgtx+SEYwg0epn4Dj2gDI3Z4Sd0P0oE
	qBES9NCx4cFXoSqdWoHdMrNJk5HOjwKKVO2zMpaguVbFNjqv6BsUSQvAz1yURiw==
X-Gm-Gg: AZFdTZfjdBgQg+pPdi15omU+CVucl3aRP/KwZR2Y3RfJxXsl5qbgWwXoVv1lMLFCV7V
	cXrpqb5S3szNqgHP8JlekKphCtXaZmmeHcFcyd0vAY19wGAzQoK9J3fiw+lxS9l/tHNGTGXDz8d
	W+Ckqa0uxTncRfNnb6a9Tou1ucIvmli2JzlBmN7F7xU49PPWoruMvH2BdG8A1cztYMbAgluudzW
	alNcK225OTVjwcmzgXA+0wdIAKoxI/mUgKrVM8RGq6bgkzW8r+mHIQCQElK4SvZW243XcsishG9
	ArsFhI0pJtCEdL4XsQ+CE1cON9uovUGCZjXCnlon8yLa/mn5upHS90PVqz37u9nC4MTzGx18iLP
	neWnyZNog4diOGecf7OyYdBNOYTGgD42nMxRhY5LtWewEBfZWt1S8DzogI9RZXnZNECCRdcA4zc
	pTOr/Ssow=
X-Received: by 2002:a05:7300:434b:b0:38a:7b8c:f0ca with SMTP id 5a478bee46e88-38b277ec1d9mr8321612eec.1.1798015326501;
        Wed, 23 Dec 2026 00:42:06 -0800 (PST)
X-Received: by 2002:a05:7300:434b:b0:38a:7b8c:f0ca with SMTP id 5a478bee46e88-38b277ec1d9mr8321547eec.1.1798015325714;
        Wed, 23 Dec 2026 00:42:05 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm15227221eec.15.2026.12.23.00.41.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:42:05 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Subject: [PATCH v2 0/3] Bluetooth: qca: Add QCC2072 support over the M.2
 auxiliary driver
Date: Wed, 23 Dec 2026 14:11:55 +0530
Message-Id: <20261223-b4-qcc2072-aux-v2-0-477c63dbf9fc@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFOJK2sC/3WP3W6DMAxGXwXleq6SkL+iaep7VL0IiVmjlaYkw
 DpVvPsCXE67sfxZ8vHxi2RMATNpqhdJOIcc4r0E/lYRd7X3T4TgSyaccsVKgVbA4BynmoOdnqC
 lV/JojTNKkbL0SNiF5wY8X/accJgKd9yHpLUZwcW+D2NTUaedkUwyajm1ujRIfaeEUQx9bWjHN
 FLt3YruMWe7CTXV++7DJDxcgL5ojZDwO6YvmGug0IlWKEE7Y5Q7xZwPw2Rv69FDKR9kNbuGPMb
 0s30+s03tvydnVpBHFHVtFErB9B8kuSzL8gt3VTc8TQEAAA==
X-Change-ID: 20261202-b4-qcc2072-aux-75d659a8c866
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX5nJCTfarmwb2
 hN+YlFPrjsJnM4vAO5uoqG3IN+y9zkydCSYVu9Bog0aEjuuiMUMWaCJdBDkFdE4wEZNVrSiwPYK
 7FfTpMMNxteBSETrByYFvkv0ulg2S3UBWY9IiIgh8eBMSS3xtY/achUkQkD2UZmsnvE9mRAWh04
 DU+UTFCRc+pA6uKUfsM1BGz+Cf3dF5kQnpKyuO0LuSj3cYynC2/CVN6AlLfSNe+Iq4r8omqmyLd
 aZBuaiDYvRS27qPRK8tgAJt+IHF9adqIW0XD0d745OTG/qtGCIU2TB3DbbB+CuracJmp9Nv/DLW
 EC85dJawi/IOzSU9Vb04VaRFwdo+LsxV6//xOadT63bRzawdoGN9XKcq9Ju7VIZdAORKIq9ZMqO
 4gxJC8VU1+HBd9Xef6MF/KoVGlcSBJhScMGYfl4KyVVyYmjem/yHY3M21xMwvu8ksnD1EofegGy
 P/tk++qT6Q6wSAGh/Dw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfXyEcHrH579cN+
 /F46MJ8kS+0JiPtv9dd5iXNPxMxCPI1nNUHremgnMbtTvUyDo0mccioGBP1RM1rdQB5kNLSsAn9
 DEIgUwWiafEYUgCURl7S6cY+qn4Zpck=
X-Proofpoint-GUID: xfkNRwMHRB36QJgqlbfjI-30ohZz08t0
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2b895f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Q4ADRHCt9l04Z3JgEkEA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: xfkNRwMHRB36QJgqlbfjI-30ohZz08t0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230032

The QCC2072 combo module is attached over PCIe and exposes Bluetooth over
UART. Like the other M.2 modules handled by the power sequencing driver, it
is not described in firmware and is discovered at runtime over PCIe.

This series adds QCC2072 on top of Manivannan's rework that instantiates
the M.2 Bluetooth interface as an auxiliary device, instead of creating a
devicetree node at runtime [1]. Since no devicetree node is involved any
more, there is no qcom,qcc2072-bt binding or compatible. Patch 2 uses a
plain auxiliary device name as the PCI ID driver data, and patch 3 matches
it in the hci_qca auxiliary driver.

Patch 1 adds the QCC2072 firmware naming (ORN) and the NVM + BCS
calibration handling in btqca, and routes QCC2072 through the same setup
paths in hci_qca as the other recent Qualcomm controllers.
Patch 2 adds the QCC2072 PCI ID to the M.2 power sequencer.
Patch 3 adds the QCC2072 auxiliary device ID to the hci_qca auxiliary driver.

History
=======

This series continues the QCC2072 enablement work previously posted by
Vivek Sahu and Yepuri Siddu.

Vivek posted the initial QCC2072 binding and driver support up to v5 [2].
Siddu later posted the RB3 Gen 2 Industrial BT-over-UART use case with
QCC2072 driver additions and NVM + BCS calibration handling (the first
of four patches is [3]). Rahul Samana carried that work forward in two
versions [5][4], based on creating the Bluetooth devicetree node at runtime
from the power sequencing driver.

In that thread Krzysztof objected to the qcom,qcc2072-bt compatible, since
a node created from driver code cannot be validated against a binding [6].
The same concern led to the revert of the QCC2072 PCI ID that had been
applied from Krishna Chaitanya Chundru's Eliza EVK series [7].

With the auxiliary device approach the name stored in the PCI ID table is
internal to the kernel and is not a devicetree compatible, so neither the
binding nor a devicetree change is needed. Compared to Rahul's v2, this
series therefore drops the binding and keeps only the driver changes, with
the QCC2072 case labels kept sorted as requested by Dmitry [4]. The
RB3 Gen 2 Industrial DTS patches from that version do not depend on how the
driver is matched and will be posted separately to the Qualcomm DTS tree.

Dependency
==========

This series depends on Manivannan's v3 series [1], which is not merged yet,
and does not apply to bluetooth-next/master without it. The dependency is
recorded in the base-commit and prerequisite-message-id trailers at the end
of this cover letter, so b4 can fetch and apply [1] automatically.

Testing
=======

Tested on lemans-evk with a QCC2072 M.2 module over UART, on top of
Manivannan's v3 series. The controller loads the ORN firmware (rampatch,
NVM and BCS calibration), hci0 is created and Bluetooth powers on and off
repeatedly.

[1] https://lore.kernel.org/r/20261215-pci-m2-bt-rework-v3-0-f4b4640f886c@oss.qualcomm.com
[2] https://lore.kernel.org/all/20260218114955.3970974-1-vivek.sahu@oss.qualcomm.com/
[3] https://lore.kernel.org/all/20260529175342.3363935-1-yepuri.siddu@oss.qualcomm.com/
[4] https://lore.kernel.org/all/20260727-rb3-industrial-bt-uart-v2-0-2d100f30e202@oss.qualcomm.com/
[5] https://lore.kernel.org/all/20260723-rb3-industrial-bt-uart-v1-0-3c8e580c09d1@oss.qualcomm.com/
[6] https://lore.kernel.org/all/9cc5af16-d95e-4f10-8b4a-5e29c136079c@kernel.org/
[7] https://lore.kernel.org/all/20260703-eliza_evk-v1-3-7624440bd76d@oss.qualcomm.com/

Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
Changes in v2:
- Rebased on top of Manivannan's v3 series (was v2), and made the
  dependency explicit in the cover letter and in the b4 prerequisites,
  as asked by Bartosz
- Retested on lemans-evk on top of v3
- Link to v1: https://lore.kernel.org/r/20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com

---
Krishna Chaitanya Chundru (1):
      power: sequencing: pcie-m2: Add QCC2072 BT PCI device ID

Vivek Sahu (1):
      Bluetooth: qca: add QCC2072 support

Wei Deng (1):
      Bluetooth: hci_qca: Add QCC2072 to the PCIe M.2 auxiliary driver

 drivers/bluetooth/btqca.c                 | 72 ++++++++++++++++++++++++++++++-
 drivers/bluetooth/btqca.h                 |  2 +
 drivers/bluetooth/hci_qca.c               | 22 ++++++++++
 drivers/power/sequencing/pwrseq-pcie-m2.c |  2 +
 4 files changed, 97 insertions(+), 1 deletion(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261202-b4-qcc2072-aux-75d659a8c866
prerequisite-message-id: <20261215-pci-m2-bt-rework-v3-0-f4b4640f886c@oss.qualcomm.com>
prerequisite-patch-id: 1e9e68adf383d74da46eca3d724a051c302f81c1
prerequisite-patch-id: 17970fdb050e995b4f7d90e3f481162a06328b3d
prerequisite-patch-id: f2b9f24213de8c5a3346bacb0df2149fffb77973
prerequisite-patch-id: b3eb209167b4803fbf56f120c0604fab82cad817
prerequisite-patch-id: 13448a34222daaaa8a3a66c779b5bd1355d191af

Best regards,
-- 
Wei Deng <wei.deng@oss.qualcomm.com>

