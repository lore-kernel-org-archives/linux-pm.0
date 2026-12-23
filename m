Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015351;
	b=fkqTxw78k7iMdajKuKhlbJ/lPiL2PGfWnUN61NpH76evpyryBeUAky4egPTxAeZQ3RHu
	 rEoG0gEoop++le0yNpXErHLwGbOwgBD3fesB9+d6FFE2J0XdGztEhfLM5Np3mKTqIN0H1
	 84T/AWSSRlLNxTy0TlT5CghIKvT15JkFESmOp97GXBBXohqnDdEvd7A/GimBczX4130bH
	 LFS11sIPksHSvu2sU9un6yxOzYtud52QsXkPQo2L/jUiKjvU7uMJ4cD7k4w4RWz6XSKAN
	 njpWFz9YHxl9PnxWxbvwhSpKgRmVbV16TkDh2NNfDMYTT/BfjpzEpeo5xv+C/MVEQgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=;
	b=J+WwQNM4q8/maQ5V2vQQfkqXvdp52FjPavzveqGtL27XYsaZ5EV3DSZxifC9uG4MZfXl
	 LTNcV+FgLqpvsKzA+M8Mppcxz3PHldpOHefF2TY1dOtD1PNw0j06IoCf3OD4Ig7enYVFT
	 NEbYP5GdRgXaSJb+9x3mjiS7MGaeDeZ1nJemrvgsJYR6HA+KGBAlDUQ55v/ers3aXqqlY
	 BDvWDqzupkKFXCWgxGTbL1hxSZEzE3fs4TjflROkNzkMtIr6QrpYnnON7F7LPEPProYu8
	 PUpyyEPg+G+kjYQ4Kj19fUANJWQgsyzmtbtVRbVYnVH21tljqbzZ6MOH7ZhgZ14LJYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KTxnaga9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDeG9zqk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E067606A33F
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 08:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E067606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KTxnaga9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDeG9zqk
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pP61872367
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 08:42:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=; b=KTxnaga9Dhb3Lmt+
	/ChGg5s7i4PL4X/LsDoH1kM0M6MPxuAhmhyZau+cP512mRIlPj+Ovt2XKNGvgv81
	NX/h7aeJFBITynkfm3UGWQ6UKjRpTbbDKUjnJgEOSVxqaI2P8n+/5FXysXc7uHES
	ZegNtMmV/kClVs7wHWHKNkeJ8trU09EnHFfB9j/s4GNAyGCnxjTxNCvZoXwdlbaP
	tDW5gQtvPA6B09pi6YmTSbz1F98QuVjFmCrZjYgfNKe2d4kD1xQLkv6HzjlvJcWV
	xnanOnxziG+ZKpw402IJPjN/vjhsIlDUfmQZfL3pjjCtgqlNgd5pBAxWapmpksYm
	U59jNg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj3br8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 08:42:28 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38711d03e80so199110eec.2
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 00:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015348; x=1798620148; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=;
        b=eDeG9zqk/jvgnBe8zbWBL0rv/0alhGVmN3DpBvtx6yA3bnyU7XWSf3xz1zqpHAeU/J
         XiEoHThM+O3LUwCMZPCDhaPfgLeme+uJ/+bhkr4D7+S728awYn2nm4x8HHhw49LqmXc1
         XPRptY4G0U3FZXVn/nmRaG5j6fAKVxhKG7OB9OhTA+wJJkS2QT66XDvScVtvbXNDIRyv
         q/JoFdgLb9677IhLkwhyyKY4lXMhg8DPGXDnI6xBiEzW2mVsuOGPOzse7VYRauHoy1UI
         1ditEgJz5NE5jRW2bHm0esnDqsbupCWSq/cFVce6ly2nPYQ7ORh0Nr8IApvkMm16jgKp
         M1tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015348; x=1798620148;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YgDzBTM08Ucc3qBwH7n3TaOMgqHAQ/G+AhafGKBGp/k=;
        b=jAysAq2HDFGETdX3+MuCsV1gNJD8WZFfLWJSd5InsgfnM3vdjuEp0kaYuQnv9rVH10
         KsURG4vsyPtYtb1vSKmDx2zJUUTbDwALPWlBPr4MpxR1sTbVDuQpPYGeGKCnm/pDAMtB
         rRlcPyVy3xLQYuEubkv/16sgtpLUqGMXw5qIH4vm1jm/p/0fDtYuhch8AZWGdOyUBojC
         yS6UZvWdTmJ1vWOo9pdwV9yZedSTOcOt6Y0BkLP1msqZcsPwuAnRZB9BedP1piCepyZU
         JiPLF3P3vQAFjAJn2snioygCh3PyK0oinsrLYdr3q3w2fYw60PS+hSKRwXWCayF92dAI
         EcEQ==
X-Forwarded-Encrypted: i=1; AL+hErGPdZFS2SikMp9kDMModPMhqQ/TQc3PVZF8sbLc9Ux4IUeex7SV7xbMaD/IK4V1hnqv2NO+iPd4Vg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2pCVZY9gkTa+OT25AaQrr04DxcbwNnPBRoyGZGbNUvD5LGiZd
	AIkuokkhbrJLEtyoS//ydPMZx9UWWMFTLFd8Vt8r7jDPcNlJ4ZfKgtG+HpjZkUwIFD8Au+hwHdh
	1fJM9mGPc452u7Rq7TktD31abSwYDP8kWyxp8nMmlu2/wMOsVnEb3NBp1b+p7xQ==
X-Gm-Gg: AZFdTZfns0Ik2rjztzYWc6G1xSIAS0gBWnHs1ZE9SQEGsIRgAFEqLWqggBO084TrGre
	tPomOtJ1qGL9P6uDiCEp0+b4b6X4c9J7oivBTMPepSuOCx0sH/Sp4dARgqgpIne9dDy/tNmE2dJ
	1tdoMLIo4tWj1nLwcEZE89TThV6rzFE6r8uNUIUPVazSe4yutniuZyi0zxtVzIupoqIu9JpcmMy
	NUt2Pal70FmBDiWGxf20SHArtJMljifgSq1bcvkKexXu0uC7fLAoxk0Zs7aMpxy5B1jUrjInljq
	Hk/JUxBeEL/XAAN+d6BCotGgEJGZg7H6d8pgmVvKwhnsOdxFmAm7HwKvFWOndeoqh3fU5YbaxbJ
	K9mqoamLXpA2+jdfRWA/cKYK42VOsLvhsBAQF+cb3rY/Nek6kl/OrUg8zSvpwHM908Fu2wPXrWZ
	t82uA/tak=
X-Received: by 2002:a05:7301:428c:b0:38a:b758:a26f with SMTP id 5a478bee46e88-38b27838a6cmr5775497eec.2.1798015347922;
        Wed, 23 Dec 2026 00:42:27 -0800 (PST)
X-Received: by 2002:a05:7301:428c:b0:38a:b758:a26f with SMTP id 5a478bee46e88-38b27838a6cmr5775474eec.2.1798015347450;
        Wed, 23 Dec 2026 00:42:27 -0800 (PST)
Received: from hu-weiden-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm15227221eec.15.2026.12.23.00.42.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:42:27 -0800 (PST)
From: Wei Deng <wei.deng@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 14:11:58 +0530
Subject: [PATCH v2 3/3] Bluetooth: hci_qca: Add QCC2072 to the PCIe M.2
 auxiliary driver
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
Message-Id: <20261223-b4-qcc2072-aux-v2-3-477c63dbf9fc@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b8975 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=URzXOxsbkQoo8dNX-AYA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: nr4gvNFlac7nyzz1yhzIEv_FVLtl0sK5
X-Proofpoint-ORIG-GUID: nr4gvNFlac7nyzz1yhzIEv_FVLtl0sK5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX5qIMhj1nJ+eH
 LypEdyxYrjIt/B+pvdLvtucpV9kSJo2gPSGWI5q6Qz84Os0Po0iLTQENIiyrnw/tHRqi5TCZgmp
 hRLdvTxKNDfYdXRVk2OvesA/UYrdG1k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX7Nd4iaLOFKeV
 5A16ANuSc688ZVRuIOGxTXflPc4yrguJcszB4HdKiqXoqrHxCrUEeFeLxby3NHp/4VWrtSdjohb
 IV+Wxd+6xor6bTSmU36PyxJSiF2KAYtVU3dk8V6SL0tADohehN/9wznCw6jV6YqFMyWmRc4xWBG
 NDwxhftNzR2HvXQCAZeD3eyklpww2TMS/g6ll0qh1bKt6aDtodesW3wsnqJhm6URU/kGniYAn9j
 wgprVDJJWvfn5n6YSZ6jXCMfneiz2tgzJEyW8PCCUwF08S8zEtUVL8Q6tjR5edojbZ52q7BkN8v
 303fSC7o9Gx5Ej6CsUQ+brm7mfERZKou8yxPR+4KZE+pLvgFuWaeXHCgapkAN6C+0OkRnkqL0qx
 xCZS4un3LpQdmE44koYUOGzrqF42cZKMzLzF+75DbJyLDPqYS+WlCiksz4pH1cqL7l9dd15NN25
 VUIBmWSsCQ9fpoYb+eA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230032

Add the QCC2072 Bluetooth device exposed by the pwrseq-pcie-m2 driver as
"qcc2072-bt" to the auxiliary device ID table, so that the auxiliary
driver binds to it with the existing QCC2072 device data.

Signed-off-by: Wei Deng <wei.deng@oss.qualcomm.com>
---
 drivers/bluetooth/hci_qca.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
index c0361dc0d960..24d166a4579c 100644
--- a/drivers/bluetooth/hci_qca.c
+++ b/drivers/bluetooth/hci_qca.c
@@ -2986,6 +2986,10 @@ static const struct auxiliary_device_id qca_bt_aux_id_table[] = {
 		.name = "pwrseq_pcie_m2.qca2066-bt",
 		.driver_data = (kernel_ulong_t)&qca_soc_data_qca2066,
 	},
+	{
+		.name = "pwrseq_pcie_m2.qcc2072-bt",
+		.driver_data = (kernel_ulong_t)&qca_soc_data_qcc2072,
+	},
 	{
 		.name = "pwrseq_pcie_m2.wcn6855-bt",
 		.driver_data = (kernel_ulong_t)&qca_soc_data_wcn6855,

-- 
2.34.1

