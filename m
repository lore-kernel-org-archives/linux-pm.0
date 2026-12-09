Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808594;
	b=enJiXlclX6B4bBp0EIgCaGH7dtEvT+/kzfeGflST80ZlOlwHgxz14OK54t5R99LvI9hp
	 oacdYc5ey+wrhK0SQ3iGoE27FN+7TLZF0trEPpttPFE4M8T753Cxwfy44fttTj7vOHKB0
	 N4nOaqp6WFib0IrEWZsbcctOxYd5F22EixTo/DuN4GtAn/7iWZpdx+knjFUVj0ezTcF72
	 BPmOK+I8hPnydgWiL2mtTNbSyxKJpujY2J8HMjEroCFsNE7Bk+OvGKnHnYYIAWv87zCVD
	 7mzsBL5airNX1/SthqsvicpthqSOpJeDqlXZMbfKomd2qLrj3TGaRnFZJBdLZ9Wr+hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808594;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Txy7owAwNfjad/yh/j//YYI6GCr7KNH/9+PCb6lkaaw=;
	b=l4sdAT5EsC2XKM17jreU/zn62x0kW+Ut39GCSow1KA/6r/nGCl1MNea88nHqeLufxKzK
	 7idjdiMaeazrN/2Za/PQv6yr6UZ4KlM7Qr+HrcPKaXp3/6PUrKy0sCBzLixsXKUjBbQAg
	 VFLRwkcXYPUZpPFDaz3ki/2PzzHmiQKn+LnY/PdRsgG8YAwpLLYtde17ac/Uza1Ki9L5k
	 ko3/wOShbgtyvv53gKhj8ATK8jU+assDEyx4z7ix9ewfOhvwQrHtXUoSq+u1ZwpiNaPiD
	 k+1e9Lr5h02r6DV6Tj4Tw/AiX6sHsrkepEeDvCOqFdoeXelJ9CDpoigrrDu0L1+n3uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="V7XG/mmO";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jRM7JLCM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A0D606A338
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 09:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A0D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V7XG/mmO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jRM7JLCM
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a9lC1842196
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 09:29:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Txy7owAwNfjad/yh/j//YYI6GCr7KNH/9+PCb6lkaaw=; b=V7XG/mmOnG3+RIw+
	pMuaJV6tH575BEHNrerPu7GD27uwSzPJY41lIKOCC9XU2iFETHBKKTKGyO61ubpv
	vcMfPKAe3qW03P7LizEYfKO7NjVrHwE4uli2K2rFOcGUXZ3IfukeuoewRRQp3wDB
	OVoNeyiQnSAlqLPaZG0fwDD6WSEaNJfZnC6mQ9FkxpVlT78W6XgokAP/EASBsMaQ
	PsMiBXna53yrVH1kVqYAqJ+O3Im81M5djhOhvGOo6VTL97MkPhqyQ7fDv//3QARS
	Q0hkAD4kXF9zlW+ZY3q1I0t3ZVWq6q5DnlK/mojjf2umPT6xm+E0iaUKjTcWXQTp
	TtXAkQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtchge1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 09:29:53 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f02c63901aso8023645ad.3
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 01:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808592; x=1797413392; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Txy7owAwNfjad/yh/j//YYI6GCr7KNH/9+PCb6lkaaw=;
        b=jRM7JLCMrqP7bg+wfwKZx3wAjqWIUrDCIHghjB+kSzWy+ekaxG3A/7xL6sqWteGFQ4
         A6SeWsdBXh0EXItvvVOOa7NiGuNRVHF2Q71REV30FnbPT7cwdtnltPObms8WWp+iROYc
         0Blmc7D9+j+AscDndPQUJNzl9WEXzGXoVUKw92riAVM8ROD5erRvPDxnYUkiLxJkM6HQ
         kNcUp3SBCHknWL0mjYpl0Uq/0JJtNST+Fp/RY1N6XwP/ICHg3Pvz7Ad9fExy2Hfz5025
         7zVXxd4DTyMRC2wLWbqQHswOez0LefBcIn7Ms8T1fjUKDOJe8uUnUafXnhXltMlbaDrM
         WIIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808592; x=1797413392;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Txy7owAwNfjad/yh/j//YYI6GCr7KNH/9+PCb6lkaaw=;
        b=W9JWnBqm1Bzoi2eu4P3ik2jrpt3d8MiWv5IkouFrz+udjs2qTvdL6Esj8kZNoAzBGM
         g3WElHHwsc/6Y7Arl9p+RyMqXO4Op2xtX4z0ZzPKZtGXvOT3UHoTa97/syMpC+6NdtvQ
         Z7aC4jSkEbKRPAJBFqU6NvptwDyHwdN0icsN6pttllOZ9JleXmTrHWP7MtFldYPs2h8N
         aVQwu5UoUOi18SSV6EiXVnah+m0lf1HPYq3CasPiVJGbFpaBVAarau/MUtvGonQ0Eks4
         IzC8k4CLMNF54OuOZ1xzsmeP64RRuqy2d5d+ywaEB4qDviEJnTHIjNUlA/ZSlemU1eXK
         VRvg==
X-Gm-Message-State: AB4q+uGqu/LVMr+7zRMU7VbG/0XsomNljYxknImShOJLV4EKd/Lun5fp
	vmsrurW1NGsttvoSE5ItY/Rhqdlxm+JplSWIYyRAx72Xgz5RF1ofw3Vev7+Aql2DwEh53kiLjcy
	96cFeeK4gJtOVttiU5kTXvGcMp4iBOuTR3P3UNfPk+FJnZ1V4rXzcjGFVwxVDNg==
X-Gm-Gg: AZFdTZf2kl1q+ElihdmSPEHEhlzmPU3tQ8edRHt9FraK/hpiahePwRt8aGtUn3yTdYc
	y9/CRWQxICFMnCvmZsmKzQvFf2MvuySZB1VZwTs7zASE+6AtaVLchpX58SDhsjcWgoo1TfsZIXk
	qs423lJnuMql2LMpmHu67IpgChaZo5b/3CX51Sf1OTuiOwVYhXhvanS7wGWWamrNKgfrR/SFQcB
	6qG3rMIZuodqOQRxWHqcJQbSGMwKQS3YwSd4MFquF4FH4lzyNkpvtVqMPEVAAazT8MqHELyApRf
	yjEkJ5lLrSUKdPcTMJcoKEPomQvnnl1JsQkI/C7y8SCi/B0SNdtd5gxPpCRqAz7UkTZb0uc5YKC
	+qw+l7E43de5JU5UPISkmq2gsmVwm8y9JrAalDKuBNYKfEqXKLwc8m8Ay+VEfjYT3xZa00K5pxW
	o9L48=
X-Received: by 2002:a17:902:d2cc:b0:2ef:d157:e128 with SMTP id d9443c01a7336-2f42c55daaamr24102935ad.52.1796808591975;
        Wed, 09 Dec 2026 01:29:51 -0800 (PST)
X-Received: by 2002:a17:902:d2cc:b0:2ef:d157:e128 with SMTP id d9443c01a7336-2f42c55daaamr24102645ad.52.1796808591464;
        Wed, 09 Dec 2026 01:29:51 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f6d84sm12161715ad.58.2026.12.09.01.29.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:29:51 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:57:34 +0530
Subject: [PATCH v4 5/6] arm64: dts: qcom: kodiak: use thermal hw-bin trips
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
Message-Id: <20261209-thermal_bin-v4-5-5edbbcddbca1@oss.qualcomm.com>
References: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
In-Reply-To: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>,
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796808553; l=6291;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=1dSnEtdRofzNFXIqGlli2ENr0P9RFwyz3tptqwEk5rQ=;
 b=pGHzkWgUrTkw2BT8uV1PrpOzljqqYDO+4/SxU650IyH9BIanve5qaN99MHJPn7XZi5UPiLbp7
 t+XHuSd+dGWACQyEN9IU8cfSu1t3yKLS+kq5Wtsxqzp1Xg/F8CbJwXv
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-ORIG-GUID: VD4oDcJpuDJ7Br8M740l9VvZm1Eh6xvT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfXyRSAzOHelNXH
 BUVMMIEokzjAbCRHQE88IdjxVOGxJHcDx7AHIuq73tSKzcQjqc/FYlXLOERofTLgv2mzvm3OdPX
 AZDUgq04AcvaZC6Lg481lp4F48/wqBI=
X-Proofpoint-GUID: VD4oDcJpuDJ7Br8M740l9VvZm1Eh6xvT
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b191f91 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=qTZB-rSUoNwGSBBruFQA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX6sOmlWZA71f5
 tgsvdNazNdG/f+/YDtbkyYXxvbUmpIwfyosywOEA7GoeAV4hBXVh09D67aST+qH6WsaJi7SpZsh
 2E3DMSufZ5FhYNLO7ikGpvxR/GPsujEYRN1Y+elFWDw5NSV48e6J7cX2YDnM/4Zidae2wexajQs
 Tf4a4JnxFHEq3V0KPcOSB9iEdDQEDRfv1y/+49FOSiynOb7wj1HBY/niblg0Ab7dkVP5Ao39hRd
 HVlyRAl8whiuJGYew2led1lkFNCMHA7Ji/ivQzpZUHA6fAQsCXm9azhMHPP5yt3rRt6Ab1q4o5v
 l0n2cD6y3N4emAEjd135Z3bw5AgNJh5mp20qKQYsNQ3IapoE+CFB1WGTw8naMvnxCWQy/HdLadB
 e3+Eav/aevjVDwJcuTzQdSObBMivVTJL/rvMWFHmAxJMdfWjk3iHgpZl9ZU+XHez6SMdyuRbf7f
 YKopvU/waDAlE+6ApJQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090034

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

kodiak-based SoCs are binned at manufacturing time, with the bin
computed from the jtag-id and feat-id qfprom fuses.  The tsens driver
now reads these and feeds the resulting bin to the thermal core, which
selects per-bin trip temperatures.

Add the jtag-id and feat-id nvmem cells to the tsens nodes and convert
the passive mitigation trip points from a fixed 95C to per-bin values
(95C for bin 0x1, 105C for bin 0x2) using the new
temperature-bin-millicelsius/thermal-hw-bin properties.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Co-developed-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 58 +++++++++++++++++++++++++++---------
 1 file changed, 44 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 7a2ca5698140..678906df2b84 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -1024,6 +1024,18 @@ qfprom: efuse@784000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			jtag_id: jtag-id@180 {
+				reg = <0x180 0x3>;
+				/* bits = <offset width>: 20 bits at offset 0 */
+				bits = <0 20>;
+			};
+
+			feat_id: feat-id@182 {
+				reg = <0x182 0x2>;
+				/* bits = <offset width>: 8 bits at offset 4 */
+				bits = <4 8>;
+			};
+
 			gpu_speed_bin: gpu-speed-bin@1e9 {
 				reg = <0x1e9 0x2>;
 				bits = <5 8>;
@@ -5810,6 +5822,8 @@ tsens0: thermal-sensor@c263000 {
 			compatible = "qcom,sc7280-tsens","qcom,tsens-v2";
 			reg = <0 0x0c263000 0 0x1ff>, /* TM */
 				<0 0x0c222000 0 0x1ff>; /* SROT */
+			nvmem-cells = <&jtag_id>, <&feat_id>;
+			nvmem-cell-names = "jtag-id", "feat-id";
 			#qcom,sensors = <15>;
 			interrupts = <GIC_SPI 506 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 508 IRQ_TYPE_LEVEL_HIGH>;
@@ -5821,6 +5835,8 @@ tsens1: thermal-sensor@c265000 {
 			compatible = "qcom,sc7280-tsens","qcom,tsens-v2";
 			reg = <0 0x0c265000 0 0x1ff>, /* TM */
 				<0 0x0c223000 0 0x1ff>; /* SROT */
+			nvmem-cells = <&jtag_id>, <&feat_id>;
+			nvmem-cell-names = "jtag-id", "feat-id";
 			#qcom,sensors = <12>;
 			interrupts = <GIC_SPI 507 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 509 IRQ_TYPE_LEVEL_HIGH>;
@@ -7169,7 +7185,8 @@ cpu0_alert0: trip-point0 {
 				};
 
 				cpu0_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7212,7 +7229,8 @@ cpu1_alert0: trip-point0 {
 				};
 
 				cpu1_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7255,7 +7273,8 @@ cpu2_alert0: trip-point0 {
 				};
 
 				cpu2_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7298,7 +7317,8 @@ cpu3_alert0: trip-point0 {
 				};
 
 				cpu3_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7341,7 +7361,8 @@ cpu4_alert0: trip-point0 {
 				};
 
 				cpu4_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7384,7 +7405,8 @@ cpu5_alert0: trip-point0 {
 				};
 
 				cpu5_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7427,7 +7449,8 @@ cpu6_alert0: trip-point0 {
 				};
 
 				cpu6_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7470,7 +7493,8 @@ cpu7_alert0: trip-point0 {
 				};
 
 				cpu7_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7513,7 +7537,8 @@ cpu8_alert0: trip-point0 {
 				};
 
 				cpu8_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7556,7 +7581,8 @@ cpu9_alert0: trip-point0 {
 				};
 
 				cpu9_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7599,7 +7625,8 @@ cpu10_alert0: trip-point0 {
 				};
 
 				cpu10_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7642,7 +7669,8 @@ cpu11_alert0: trip-point0 {
 				};
 
 				cpu11_alert1: trip-point1 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7757,7 +7785,8 @@ gpuss0-thermal {
 
 			trips {
 				gpuss0_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7784,7 +7813,8 @@ gpuss1-thermal {
 
 			trips {
 				gpuss1_alert0: trip-point0 {
-					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};

-- 
2.34.1

