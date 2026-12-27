Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798343642;
	b=aJ9RBsNVD1MlJhPkdf40S57QVNVoNHGe6CaXowh2WFUsDWNRAkYPjHywg9OCilgAFacY
	 8S0IEH7Nq/nHAazDROr1z9ayArEWAKPMisiAqvq1pEFEAaxMM/nNVInT7zI9Jn1/4PphB
	 RELBkmouP/+adkkSj4nb4NaikeVskqNmSVZG9B9Hf76V9K6ekmDVdQuKD7N7pIUiLDuMB
	 JNxRE6JX7Tr5aov2J5KZms5JQMQLYJf9qvu4D0TPsuT2AfZx1KuLgQXC7uKFueyoyalhE
	 iNlO8nuIdc1Affhmgx5xfcomZWdJLgGgcykbgPvBjYPXIrrZJ8HzJjYgN16ZjChAeWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343642;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MNhElFuTL/x614Xe4zIeSJ0wrDGN17An5hoLj4jMYck=;
	b=f6yoEe/nvlnWSa/dMvybmxhEHtyyg0i284mAfGIMbP9XZiQEfxfL5UdNDYbCmLTQ9FJe
	 A+6z04ZhsIGOkVTJNV6K0IemSlMQVn3t/qfKhwlXnGKDDxeUbmH8sboXE1CZX9hGFZ0bB
	 EChnxazADtjmjo0lp2/2LSejuJHG6njNBEmu6Zz883HIKRNA7ut6Rc4bzYwBD90WmCvK3
	 LXfC+Py4ZP1vdgXd8+5521FE4lBrmG0Qc9oXc7xbznoKUCFbdt+cHOpJgdpp6jwuGOiM8
	 jlcviAyMPfakopQWaC6/9Em5YuEj34X61GblSM/VHRllWmkLStC0lm9ydlgbFEyayoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W6774c8I;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VL5CkC1v;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2773606A31A
	for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 03:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2773606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W6774c8I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VL5CkC1v
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR0llLA4021629
	for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 03:54:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=MNhElFuTL/x614Xe4zIeSJ
	0wrDGN17An5hoLj4jMYck=; b=W6774c8IRMDZmer5hsbisv2F6PqIZnQDPtaT00
	teMNGIy8yvLTvUPWy2aPEYyJS+ayJNhqYaDW5tAWRYXeOnHbuJ5ckdOxsLH0aBkk
	OpbzE340vx6d6S9WIBTX6D4fovQtJbpFBWOAivyDXyDQCHmkacS2UI0G8gv7pxr8
	oL6Ah84iFA4uQn7eYN2xDzgfK96e338pYblTFjKXDiHKoJaYBI+cpO2sgQV7WYVw
	fJcXWW6l5iZLL5R3Wwr2uWCPZ6kdyWjyTEh4TYrFFgCCZAHu083GSzlhl28KYWvP
	y+tI6DjlFX7/VhjIqM/jT5udKC9AoyOxW1MmfdWjmEvavMtg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh1vpe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 03:54:00 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37beso1044996985a.1
        for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 19:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798343640; x=1798948440; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MNhElFuTL/x614Xe4zIeSJ0wrDGN17An5hoLj4jMYck=;
        b=VL5CkC1vuZ48ZE7mcHu5dJvC1t/kZGMxMLPfxcPmNYgM1zUxHbj7a8Gsy30y1i5k3v
         d1AJQZG6OsPMqJ57wTgAw1y5j8FGk/Vhp3PihwNAudEXO1aQf92iz/qQRa8D71G7bVe5
         Q2G06Ay50IPe4hkOXqhtF6jgVEGwLUw9U/hYBRSeDKjP07eueEtGDj/qojangcwm64dE
         e49YFOv9NBPv9uUQv2R2zNrSfMuJb6YJLGDPDS30YuY1tJqmGX7twZS6tRhUnN/8MfVb
         Ea8B159tqI+Mfw4PnA5GHsF9cQIgG5iWCPQJl4M+KiKxMLevHB1Hrs8+AC5VD0GTx1sQ
         bdAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798343640; x=1798948440;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MNhElFuTL/x614Xe4zIeSJ0wrDGN17An5hoLj4jMYck=;
        b=aybqdkKEazglIoTGBYB3xZe4ssPKQvymdZe/k9bpZvKm1Gbdo0N9S2/V1Azm7e4okD
         V4YIWOt5kn5INSTymVIYyIYHvkJyJ2XblL/w+4/c6BfzOUxz7KMf9m477GKei09zobzI
         PYM/cy7f5DvAdkOJRRRG4ScQuSMjMIC5QtrAfF9HddETsSOOgbdxqYjalscNMpFRlaqQ
         HdREyOeBzWgdytgS1j40JGt8lq202keXMAAcwEYQk6qnrafv7dAZlb6ZyuV9EVR9WHKC
         21NBohVMAyf8TJ9d8SkmKtD5PSAF6LUrFubFcL8YKFSA3siO5E4SIocIG7N7Vrf1Zo9d
         A77g==
X-Forwarded-Encrypted: i=1; AL+hErEefusQRlE8AVideKLN89SLyaObhrjx55SGTg9/udswGdp2u+l/qQEPcHZ7b7wgbGM8zL46o1VxHw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHkjNjarc97RzlqRiDP9gDjo4n1MAtJvLiGa2apvevuJ0CY0UPj
	F2DX+yd+YFmD7K+fktlkLQ3MMSx11Ty3gl+EYW+0sS3qjA9yZ4i9MhvdDygSB11esmVQLwu88wg
	yxO1Z3+3oTL8uU5JWE8x8lxeFIMHjcNA7MW6ebNXIrBeFWsr7dHB3QDQIlI1yeg==
X-Gm-Gg: AZFdTZdO/JrlceXbP9S0GcGNFpEzaLFcj10jAeVoZRUTStIPVKQ7zSxNSHvAwYWj+as
	Z8ZEj6JTuouIWtbWqCOq6KBZBSQ3+NvtNoletac8WDYhVoLmGhomY8H7I3gu2Gh88a6N4TZOGab
	BwSzH8d2DN/+UVNv9k3M/XfLEga1ehouvmkrf7bI5ehEMcslSLSm/RmQ+spOdRoBz/NS6fqmp1A
	ZYrHj5xwdgdGRCjXTTHuj3dRUnKAIasKYPZwcQIKhRKCh0bhntkPeAnWWJbWjOpRL3Yi+gS71Gb
	1KNNRsSM97gISJRIKPyXUx+ZOq8vZ82/Jo/lbjf7mvuhI8cZy6/8a3BtQWAospV6o1vBNiEnizo
	Gtt+cW3XgKLm0B3BM6NvnvaYqE6jnkRAkb95y1qv/FLXaOoBV8W7W5yQatx4SYnyVbSPdbMSDf6
	/CLGw3v8APbnV4mu4VN39yugBLFNYWCy9By3aPrsDZ31+pH5SdkCed9r5Y843RK2GY5906qxgT
X-Received: by 2002:a05:620a:4552:b0:94d:c1ac:f31 with SMTP id af79cd13be357-9562c2ecbf7mr3332578785a.19.1798343639778;
        Sat, 26 Dec 2026 19:53:59 -0800 (PST)
X-Received: by 2002:a05:620a:4552:b0:94d:c1ac:f31 with SMTP id af79cd13be357-9562c2ecbf7mr3332576585a.19.1798343639355;
        Sat, 26 Dec 2026 19:53:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c59565b495sm3427744e87.42.2026.12.26.19.53.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:53:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 05:53:53 +0200
Subject: [PATCH] interconnect: qcom: sc8280xp: Keep the PCI0 BCM alive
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
Message-Id: <20261227-x13s-reset-v1-1-a27450b61f62@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIANCLMGsC/yXMSw5AMBRG4a3IHWuibTxiK2KA/rgGSC8iEXtXD
 L/BORcJPEOojC7yOFh4mQN0HFE3NvMAxS6YTGIybUyuTm1FeQg2ZV2rbVYkeQpHIVg9ej6/WVX
 /lr2d0G3vge77AQXE+TNuAAAA
X-Change-ID: 20261227-x13s-reset-3db1368075ed
To: Georgi Djakov <djakov@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1547;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=1ezGAj2wURf6hjc06vHEHOlUOoqpgZj4R1cjv7r68MM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIvSSxWRLFRRGy8Vn2Nw+eDybtqS9IfCFAFkk
 kRS30077PGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCL0gAKCRCLPIo+Aiko
 1WbiB/9b1ihHbrd7gO+78bXHOzDO6esdrRw6pASKyZXEzCANXF0j6CY5HZaTp2StCEG9WzeZZnX
 EkoejYqfLR5SpTQSFyWGHnd9Ly4IZoApDLTTH57jn4MyjGfmpHT5bLglBgXpK/bbq9QtLGJ/rDg
 d14hYozfEAWe727vFnDpUaRWMUE0muTc9ScJCyoFqFsCTTJMkiIM+74mJJqf0Kl26r5ZQaYgYY+
 DrJFbsnwyfLJngbdaLAPwZaBQZuHoA6D0KVsllobDVr4ZxkaRbCRdSds6ZaAnNdFHjYYPdae6cb
 DWgu4VdNj8N8sUO2EY9hG5j61g+Ts43DSJwn7772sGw+FDgY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAxNSBTYWx0ZWRfX/ZwA8+Dvj8+r
 RvJXXZD/poPhL2H4FdtStnyMqIHYQHk6iHhwuzxrKa6YUbbgzQymQU2POiCoRWd0aKDLU4Iqiih
 97P30cauuyVBargu6Kw5ikW7dzEGYdgmrug/KmMQWfYHSRCPSJBkNdfIHooIuW7Wm4xfoneoL6x
 tSBA4u3Ujz2qiF9fWMrGu8E0jk3XTrFtHbH5Qt14shSSbRMncww4F+ljAzvyZJtg8QjtM14BX5h
 9RJeseAq0WxObWgA+QDj81D6IKUWa26oij78xT0eV3MqEXsIcg/vL3qdxisK7RzKQlm2pOVsH7Y
 psFs0AoVOwsz3vc3BVYx5V8/yP92+/jnolHND+zdQbX1GihNRyzUEtdWUEMxKunLG9IaI973VFE
 0EnWTYUB5DtxWmgiigQzB50MSmKSu6GVyIu4EMf8mkSCKKJy1v0vaCkzxIVWU1CiNnrzsJXcryY
 C0ys3NdEJXbjkaGXUvw==
X-Proofpoint-ORIG-GUID: 7RwcZ3-j4fSr8798nuZcoEqnKcAgRDfj
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b308bd8 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=joBz3NhMdxHwNu9Kj6kA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAxNSBTYWx0ZWRfX7BPnlzkRAaXY
 KTdUZ/YUZipMQ+vsNyOTYDgDsdZ968fV38PvkjI7dNagLSi7t0W7QKWNO0+w/D8fBaz4A2biq9J
 FB3rozracUXT9dSpsRx2OxBYb05SsRE=
X-Proofpoint-GUID: 7RwcZ3-j4fSr8798nuZcoEqnKcAgRDfj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270015

The Lenovo ThinkPad X13s resets when resuming from s2idle once the
interconnect sync_state callbacks have run. Since commit 2cc0e7454c78
("PCI: qcom: Add D3cold support") the PCIe controllers drop their votes
when the links enter D3cold. That leaves the PCI0 BCM without any vote,
and the platform does not survive waking up with it off.

The problem stays hidden for as long as any interconnect consumer
remains unbound, because the interconnect core then keeps its boot-time
votes on all nodes. On the X13s it shows up as soon as a driver binds to
the video codec.

Mark the BCM as keepalive, which provides necessary votes and still
allows PCI0 to be turned off while the SoC sleeps.

Fixes: f29dabda7917 ("interconnect: qcom: Add SC8280XP interconnect provider")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/sc8280xp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/interconnect/qcom/sc8280xp.c b/drivers/interconnect/qcom/sc8280xp.c
index 15e284fcd89a..8f143bb2e813 100644
--- a/drivers/interconnect/qcom/sc8280xp.c
+++ b/drivers/interconnect/qcom/sc8280xp.c
@@ -2141,6 +2141,7 @@ static struct qcom_icc_bcm bcm_nsb1 = {
 
 static struct qcom_icc_bcm bcm_pci0 = {
 	.name = "PCI0",
+	.keepalive = true,
 	.num_nodes = 1,
 	.nodes = { &qns_pcie_gem_noc },
 };

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-x13s-reset-3db1368075ed

Best regards,
--  
With best wishes
Dmitry

