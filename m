Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603450;
	b=qJQYYfV9HMRoerPiuySr2IGmPyZjMfl41hrYUpxFlMdmPVRDPVLwHa3jS9v2wcdOSMzE
	 Qew3xG9E2NZZBzHTJavgMjxVmx9T39kEvKx1pDR3BfHUpVvjS6ZjntTbU15t5m0qR+Bje
	 IJ1M9sT82ECAMEmNBBizmFesNm5pOya5PaVHC74mvp7ZIuXxE0/3SzqtC5iUrPks2KSq6
	 TG6o90sVBi9XpInfbjqmNIjbT1Mnh7Uiv/AtfJ0IgiC0y0pvkoSV168UVfcPjA4l3YOdh
	 L/59WxX532yb4cg4GatAOD591inrZ1boWCGvLcBr3liFy/XCyKYOFaCCD0K7pYCKS0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qu8KcTVqZ+yhZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=;
	b=Q/hqIuuSj72mPcVMW21tt8FLhBzk97OwqEJe5/BN+KPtUv2YhoV3K3Ijm3S8YCkHmx79
	 dtxPHs7L6dN199cVwzkTIxRUXaRgrnfxDGqP612IFEg+IB2m5JAqh4OuAP6NiW3lhgFa1
	 GrE9LT7qV0zjGVtv1vArrhBApDrMnhGQzIF4aoO6UVC/boR3cwGXIYWa/XZMLnMzkodvY
	 PYRKVA8ti30bK9k2fKQgiPsauzW6u83g1pRzcNO71/Z2syOhmcktKSHFPVFS+C5zxyER6
	 MVQszwARCm9PR1ptJoNIqiA0Y+2jJ/tyROxmKo6T7act0DlvCXrNej4yluMiiMjLpxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UDPsj74E;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnInnSmd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A4F606A696
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3A4F606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UDPsj74E;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnInnSmd
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg5FB2620388
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Qu8KcTVqZ+y
	hZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=; b=UDPsj74EyhhXAdU2sL6NEAqlA9Q
	CS+C7yr2VjdVqPQrLsh5+Ucr7bHso/VmeNLuT8Tncg0aG3oaTqpRQ6B0dPR3BrJE
	CqONAvhXhHe2ZbBV4wcYoWNYt/25/bYuq/ADtJ2r7+N9UUs9VzuWomUdvybjIcwk
	nYcb8w692cOqSTR/Q/yyiB5C5mQlij2spq+NggsAzAU9Cr2MqZVNyGcqo56Ubj9Y
	jbyRWFqs8zaWgimJraI9WMy3rRB6JNW41JbM8rEhWDj/LPgAwsiTcptbIZIsR+Er
	FE+Vo2YxdBz4w9x7FJG6iZwigmw2BbGvCxdmTwtVaktVxAcroEyGJNwQRaA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ac36n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:28 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd81fdcbc9so388401137.3
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 06:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603448; x=1798208248; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qu8KcTVqZ+yhZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=;
        b=XnInnSmdDv1rIs18Eg01tk++S7+/dv0zoSpcTWgBW+ngNjz0uRjvUt3v+5hPngAcMs
         FhNqZZMEYSztxLVg/jjVqlfdzEKutxv37jOw4zLxR8Zgw87e5FWWsIo5xMNJi/RPtalb
         gaFDDYDlHNpLzr5dyElF1VXMj6WUXrIivTE2/mzG3uqcJnVbBP6NYPD2Vy3d7R3xYcYS
         TgbHYD9u5qiTBty+ohyGg1KkcvXy31JiBS8jsxNrB0CiT2/FH7JTpbPrbXZAwm4vhQSZ
         pNcVna6BE2YqTssyENw9kxovJQImr2VbTC3Q4DexKMTcdFlHSd5mXowpQvD650tZYeSC
         RIdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603448; x=1798208248;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qu8KcTVqZ+yhZ+7BKOp27SzHtdPlpoFzCJGRmDzXJE8=;
        b=hizfYSU2Bs8hdJpj4KLhg8Lur8yzLSUN7bILAC25Q5Y8IcvzTIP3bzhRZ4WOBdMqih
         CLjKhSiB0d4kmvqeLaZ5Y5EZOrTaYiGWspmPVTVyeRRXft8P2KNFCFHHoybjnxOOwYMr
         aCUWDBPYkLKc/vYH1/Wm+wRq6LwMHKoeUJU/lISdFdorpw9m475C5xaKuI/bAqHMQ4T1
         +ZrZveyIKxiKbdU0w6eoxwNRYENV6+qM6qYlj5wT18UiBbLP+3ziAfZPl+SdQ48IBoYO
         BMPiTuRKykjFx7l6NQXXtQQ6ILCM1wJLGDlLQlvTGWunrn+wRZ3yCZvOnSWeBdShQWYN
         U5NA==
X-Forwarded-Encrypted: i=1; AL+hErE47lExB2oPH4I/fuoI7ri4TQMznAYiNaR9YIDS2fDZPuTLHBGoCH8RBVQWZMqYsmiv4RS5YYePww==@vger.kernel.org
X-Gm-Message-State: AB4q+uGDO3Ux4Q05eDr/ObNlVGAXsWXuP3kYXMidMU7sheNAxV8AQCBo
	UoK2G96ufs3q6RynxQgWVevC4qWrf4A+dOs//Ob+K0eOOhZ6AgZuhJB8xrqLRslQngSY4Hph+ql
	g5x9V+CLR09JhTDkEPRj3cRsQzpLGpMBVQFQ493KnLwS6j+Dzw0CNWwn/uKRWvQ==
X-Gm-Gg: AZFdTZeiq3jy63MIqx0jDxJ9IL6RHnHUJpzfYM700rVwdGXFoqRYK3MPjcpQ6FPL7Rt
	x05vuw1vgAtYlXgX9Gw38gO7JVk5twf6l1gF4VjJQR+XLrVY/WBBNAFx/q03upClTe8a5OdS0Ds
	3/PxzgAG5eFs2Do9nkz0l7fUStfC4s9KDVuO2IetDGsnZZ8//M1hCUGM0G+6ewEbK+Hi+qIc8KN
	Q8LP+6U9KHXH9hwZHoaPTlHoaDnWBdWNdJT2K0SBbfpo4Cy5j9s1b2nnHbli0u1Oqpr12IGd3dN
	yJgRSruMf+UqJN1L7C24JcMGgmMPspv0S42FfGN60iEvdsqc2/PXjanIBtZRX+wnDHXQeLuPu4R
	yXGbDLhRVhO0Ekgk2yNrsgMn7h+Q287yBhjoFilAC2J+BuVEIO2b4GkB3U0WDcQCjLgoNij8Mm3
	AZNF15aLxp
X-Received: by 2002:a05:6102:5806:b0:7db:7f61:7b7 with SMTP id ada2fe7eead31-7dd7d252fa9mr947296137.37.1797603448240;
        Fri, 18 Dec 2026 06:17:28 -0800 (PST)
X-Received: by 2002:a05:6102:5806:b0:7db:7f61:7b7 with SMTP id ada2fe7eead31-7dd7d252fa9mr947257137.37.1797603447758;
        Fri, 18 Dec 2026 06:17:27 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:26 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v3 09/10] arm64: dts: qcom: sc7280: add the Titan camera NoC node
Date: Fri, 18 Dec 2026 16:17:03 +0200
Message-Id: <20261218141704.3506896-10-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b254078 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=fx3xC-Cc4u6Mp8KCQTEA:9 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX5ojISnl9elm+
 JoWdSeL2azNL4Cbc1AVCGDBAw5/mhwSET2AwomqypUf60lZCPZoUkXC2jOokweS/tYwK95A6Z6U
 ddonx/S8ZQN54OGbJ92mEOY7mPnLils=
X-Proofpoint-GUID: D1mLZ-D-PYpChDlqAV3eBQYa9SF0aS1P
X-Proofpoint-ORIG-GUID: D1mLZ-D-PYpChDlqAV3eBQYa9SF0aS1P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX+O7Q80orQ7jY
 +l0gCwTrAjcBW9b2Vp7tH+aYvE9TbupXOEwFqctRJuEnNkxskHaoKcyoB1AV85sYWg6FHlJ9/zf
 ypbqjoNUjtZrp0Z80M+f5oiOCc61ckRtKHCOeSxiI8C9CWSQhxW4gbVq+ZRG2oUTjVLzFI/4GRV
 vQecGLqFba+fjSWbVdrvkG8Fr8YgiC3+TZag0EZ75ySGW76xnW5jYHAzxFVylFwk7GfzNwRPeTn
 bf2ZeN+K+5lh6Gd3uQo0h9CpQ1qwedzCXCOXcRbHzOmFJoIw6ZnzjgPzi18DG+hj6/qSaEM0piT
 aWH5MLQydFJx1Kb1wZoSk98Hc9mmEabDO1EmymNtYQoDlgWLJ4y9NQgOJ8PbzP4m7jqFHTfxzZB
 1P8qFfx0iMgPc1L9lFkKZ+2ksgY6i/4eYRVnH1QqTf1d/U2NnCkRB5tU0uzGk/GuFlN6k59OeE8
 GNly/0gd3i39D8Vjhlg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

The node is disabled by default.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 59 ++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 3c68b84ee29e..a15f6d5c4e0c 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -5184,6 +5184,65 @@ cci1_i2c1: i2c-bus@1 {
 			};
 		};
 
+		cam_icc: interconnect@ac9f000 {
+			compatible = "qcom,sc7280-camicc";
+			reg = <0 0x0ac9f000 0 0x10000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "ahb",
+				      "axi";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd SC7280_CX>;
+			power-domain-names = "top", "cx";
+
+			operating-points-v2 = <&cam_icc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+					 &cnoc2 SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			status = "disabled";
+
+			cam_icc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-150000000 {
+					opp-hz = /bits/ 64 <150000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-240000000 {
+					opp-hz = /bits/ 64 <240000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+
+				opp-320000000 {
+					opp-hz = /bits/ 64 <320000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+				};
+
+				opp-480000000 {
+					opp-hz = /bits/ 64 <480000000>;
+					required-opps = <&rpmhpd_opp_turbo>;
+				};
+			};
+		};
+
 		camss: isp@acb3000 {
 			compatible = "qcom,sc7280-camss";
 
-- 
2.34.1

