Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094692;
	b=GBgV1o6TyWKaQp+EFMtMIN12QOesCQeq6KX8BdjY6GKOXhHmVYAYbHBO3VC0dVvrLm4S
	 lewwT5ntAZgnpwK2PKRgn/StRs4JSRy1jQn41Fm6+C4qbgFgcUrc+018woFsnZKZDlotN
	 N/dzpgkvamTr0D3tfnpkeRGgE01AZn5wJwtUApXuTczL7QwY7Tt13V7KtpbVbaI5MzR1F
	 2xFtBuC+HED40oh7+jLZagFGbI0PO27E5+ZYYlRhnKKKi9SAmOw05EKzrmzomw77rIQnz
	 WRrFJbJZQh32Ubc6BkrGvNhybJwpzObXRDLWxZwTbRQJXX0m0Do6XebsPH393szleEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094692;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rO1xgImxAE8hwlLn6maCXkEMTFhmOAlIq3jNCs2vmzU=;
	b=x2qHBypRKXwKFWZ0pUx6e3ZR+HObrWYM7r6mth/T8RauOZb24lrJxMur1ohNYIfuFXSw
	 fqVPUWblWaVk/XJXUL7hWvCj/SFztceOmEcmBgjdHCCOR8Hjq4i3r2e5iOrqbUrjkgKuR
	 cWjuZXDgEIHO98C5HESf5ddoTBNixBbuXx7cDUlSVdoyb22U/86w4x4NHNJrmh7aG4/+S
	 A+jDxO3LzEhoFVzSwef84MnGmVnGpE9yyI3wjc6DebIL04fOaQI040V50s6rjeOt0vj1N
	 xtr7+DXa7p5kszwQacK8amOHv9OV0SRzUvse+7Wgk2aju3rYiovrH23h7jlOpTWTt2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NnNZfWyv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M2jMrAGI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8465606A33E
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 06:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8465606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NnNZfWyv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M2jMrAGI
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SJxV804635
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 06:44:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rO1xgImxAE8hwlLn6maCXk
	EMTFhmOAlIq3jNCs2vmzU=; b=NnNZfWyv4bgNP8qXnh7AAo8NZEy/8+u+cLFbpX
	h3jx7QtomZZuKbUVhHxhOhQPwOmHHabxHGgVfYtuIFwAPcYBVW+/1GjJgfxMq/Gr
	qFNLuCiV9Ojsf4OjfAlEua55TgWUqXJrrk4Jd1UwO9H/CL9IvWbtKFrBFIGW6epZ
	XcE6RLAvJDY6gZHDYglSgmoWSX0AhDkSjf7bxPiVI/49u09frkgT7WXtvZvAXLX/
	ViJEG4E5IQ+J44cXWl4t3aycuzR/0gfCi0C5JPOEkio7jkvrSsqNMZ0bnN6jaFAB
	aAt4pZzNHWaW7eGzrr87IDxnKLKGLGqmvkSXgIIGaVjgirAw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stbw56-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 06:44:50 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a9cf1534eso2470383eec.1
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 22:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798094689; x=1798699489; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rO1xgImxAE8hwlLn6maCXkEMTFhmOAlIq3jNCs2vmzU=;
        b=M2jMrAGImfliuEU8P+xKszgyl2+M7qo3Q7g7lZgPHlexkEaV8Rq5hwOH90KOEwBGp6
         kZkrRafAW7kPqkPDvWd0XvrqYVAI2EfJ8CREFkZZOpq+7LXDF6zgpJEsF2uUp4S2m3DO
         ziHCOgiWliCG7pjOYFFaUu3f1W/pRMckCqfs4JVMeGFt8nnPsKnjWVDm9lQI57ZBjBhU
         FFdKjd2EKonhBmvXzCtRHC9DihwJFEFQQsHVEfglpcOKu518hbWxdQPZ/0ucvPwgw2i8
         EEuq4QT6yEKDssouCaLUA8Les+fX84FExTLM8wvkm5w2wgPnVEqjka4W7zGTXUWBfRMg
         r1bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798094689; x=1798699489;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rO1xgImxAE8hwlLn6maCXkEMTFhmOAlIq3jNCs2vmzU=;
        b=jtGFTPlc3vFqlcdj0kOplBI04iq5Xu6zgWKDublsUCup4mof5do8Njptw6KGJnR2th
         5r+HCHdSKNmECqGSn2sCZNW2/RUGFRxVT/zmTSXopiB6pAlbU2Um9vAFR2ROL7Tu7r3t
         tWD9XbmOEc6kHhT8lqz6E2U74UHyD2dqHjbil61ZMac/dOTGZUjQ3WqGHBITqjH3w4GT
         8Rz9knU69AFgrO+vxXroK6dWJ5I+CGX0kQO4UXroIHZIiFu2k7WA1ImYN6Jnag3xn9eF
         u1A9BZVI+992XnbGHdffJ4gJJGgZ1SODGtlhadIfElVXfQof7u+M5pMsmYYHf6yOszKK
         7StA==
X-Forwarded-Encrypted: i=1; AL+hErFdCH83X9/Z8uC5AVPHhQ4F4Ot0Rycz36+adYU5S26I/SMGAWkhPGXYkInAouub7DGb0dRieq69tA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJg8dqQlVSlYXnSdkzWhFBLIWCmM+4h/mwAy3iiZwgn0LIO9Jn
	r+SQwDdp4fsfiaIrB/al4IX7J5h97c8H86eWM3mi0QKCtoTZBTHvAAaqt2BUOxOGBQsQbi0K1Ro
	2Yrn+A8HgpkCiyQGGanAA1EPe3CVZtWqLVcYDSGyAmsMgcq0DAUdxODLJMBOKVg==
X-Gm-Gg: AZFdTZdOV11fsgFFcd3TGC3tZo9nhr6zR5xr9BOkDZ55VfzofHdmoLvdKYDme5jWESF
	iY/7H41dY9QkSYesx4eFsMEjbZPi/IltvK2/zN5WTmUVKYE9/4yJaEETo6FEdVni/Ei0CER3vhx
	bgChdYJgPqJUEFJXt8j+xnQa1hOzNy06L1m3EUCLBXU14qJ8jYWastP4EPoCrFmtFM4+Myw8wLU
	HYpK4lGXVRLx5A4zvqLEu62/dSIJQcvo04K9Y3XOMIBRmk6gC2/fnSqTBjrOL5+zJZqWM5M1nV1
	zx72uLrxVeMBkLkOuMc7ChCSReR0DAUdlaZjU96ObJGS7hcyJsLL/fDscMYfCVG4M6uO9EyWeGf
	Qc6wSkB4s3hf/nnM80y3y8e/Wf/OZSEBkssD3/5boMNCq4+Z4cntDfK4/qzgn9inUBa96vUbBbC
	BYnIaMsM9/V0EKm1U=
X-Received: by 2002:a05:7022:b149:20b0:1c2:a14d:7ea6 with SMTP id a92af1059eb24-1c8b5f01f37mr8853681c88.6.1798094689425;
        Wed, 23 Dec 2026 22:44:49 -0800 (PST)
X-Received: by 2002:a05:7022:b149:20b0:1c2:a14d:7ea6 with SMTP id a92af1059eb24-1c8b5f01f37mr8853664c88.6.1798094688868;
        Wed, 23 Dec 2026 22:44:48 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm52205088c88.8.2026.12.23.22.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:44:48 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 14:44:43 +0800
Subject: [PATCH] pwrseq: pcie-m2: add QCA6595 support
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
Message-Id: <20261224-qca6595-pwrseq-v1-1-b22d16c4fe78@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAFq/LGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMT3cLkRDNTS1PdgvKi4tRC3SRLA5MkCwtjI3OTFCWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgDBuh4KcgAAAA==
X-Change-ID: 20261224-qca6595-pwrseq-b904b883274d
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798094686; l=1651;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=R70nWKMEhHy9GjynYXpOgSxURhDTDPLlQYSY5+woTvk=;
 b=+chiCI5U7XaiFGMUYfGC2dWQLCxQBM9u5a0/Hksj8W/LvD4Cz5TVYPad8/BzC8dPQvXzkRQGY
 1MZYkEqr1qXDsICY5ovJPsiedGOhhyV3b8CjtPanw4S6R17DKaYOL8H
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNiBTYWx0ZWRfX7YorQKiO5n9P
 cCDm6uDtzQOFylp4O75xknvnxfkhaeO4fzgJoQHfT2bYxntZQUq6/CX+5xxE3/yyM+eATAFZ1W+
 CkcGK+7LtN6gfiOWviCG2CXvlUoj6Uk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNiBTYWx0ZWRfX8lbGmwCJSN4g
 8nX9C+mjDBadNZbVn0f4U8VuleMZKgE3Wmnsy4ob1qc6vq53yKt6JCH2fpHzZI095S7+5E8421h
 ustk2J4EC0lHqjEAX82PoaTw7fsnZmHD3uk0BTk/H8m3HMbTOrMjUvbFdbk2vxh5UuckrP/EEFm
 C41NH9ZFY80tzzgp/lXkMjlkI8KR54uDLXKTtdgaSwOp67Seri3msbXBXOkPBRUB1S3J4m+lWt0
 YK3AYqYM7RhuQm226Wc4W6fmsMS8FSuIkbmg18N5xBXfu7ubxsH083uK7kWqhm8h/hit8XTtssz
 Pjzy4DvQQI5vJmV0WmkNi6oHdTEXAX2MeCLByEtzcyknTGtbJ9exf0EQy+r+8oBTE6y/MW5y3N6
 MX9rx4cFuqNtaJeuPbCKSyywlVkLXMuxajfgGWfMY51k98oRaeUQea99y0gSiTLtHCAwY4sD62y
 lUEetEQOsaN0no124Sg==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2cbf62 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ohc_vuBGHJ6k7NFuzkMA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: 9eOElG65UPHWMRwTVP48iVYkAZIGAUbQ
X-Proofpoint-GUID: 9eOElG65UPHWMRwTVP48iVYkAZIGAUbQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1011
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240026

Add the PCI device ID (0x17CB:0x1102) for the Qualcomm QCA6595 (Genoa)
combo chip to the pwrseq_m2_pci_ids table. When PCIe enumerates this
device, the driver will dynamically create a serdev node with
compatible="qcom,qca6595-bt", allowing the hci_qca driver to probe
the Bluetooth function over UART.

The entry is placed before the 0x1103 entries to maintain numerical
device ID order.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
Add PCI device ID (0x17CB:0x1102) for the Qualcomm QCA6595 (Genoa)
Bluetooth controller to the pwrseq-pcie-m2 driver.
---
 drivers/power/sequencing/pwrseq-pcie-m2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/power/sequencing/pwrseq-pcie-m2.c b/drivers/power/sequencing/pwrseq-pcie-m2.c
index 56c5d51293c1..48f437c86795 100644
--- a/drivers/power/sequencing/pwrseq-pcie-m2.c
+++ b/drivers/power/sequencing/pwrseq-pcie-m2.c
@@ -215,6 +215,8 @@ static const struct pci_device_id pwrseq_m2_pci_ids[] = {
 	  .driver_data = (kernel_ulong_t)"nxp,88w8987-bt" },
 	{ PCI_DEVICE(PCI_VENDOR_ID_PHILIPS, 0x3003),
 	  .driver_data = (kernel_ulong_t)"nxp,88w8987-bt" },
+	{ PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x1102),
+	  .driver_data = (kernel_ulong_t)"qcom,qca6595-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1103, PCI_VENDOR_ID_QCOM, 0x0108),
 	  .driver_data = (kernel_ulong_t)"qcom,qca2066-bt" },
 	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x1103, PCI_VENDOR_ID_FOXCONN, 0xe105),

---
base-commit: fd2d5e9417a86d015a4c7b9759d2d3d6182fcd7b
change-id: 20261224-qca6595-pwrseq-b904b883274d

Best regards,
--  
Junlin Zhang <junlin.zhang@oss.qualcomm.com>

