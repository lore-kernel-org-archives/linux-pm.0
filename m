Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035823;
	b=OgVe051bGCLeSC8ogcTDvdT/jI/eLWzFjbsMxuFbEMYW1B7UnD1P2N+30Rfz2W6u05ig
	 +yj7sBoP+fHiHp6XdofA9/8YUawnPgz/5TvEyG+LOqbic+MXrpsMXn+cMr9eOPo91V6Vs
	 H22h58gmotF4ycBOZXYpl1HPDRnSweLU6B/bZVaaoIJ9M5bWOEVd6mdPJGR3uG2KnbypD
	 1o5uVOG8Ub/MqqFldGI18e8Not+/yZyN5JNUuTn95OS59jdQBhKAI1WxtrKIrEJoM+KU+
	 DFnvv4PhCIS49yzgUKLeAtqi02ZgX4dOUid6kg2dwuYSfAX4HmGDqIYsT3+0Xg4G9UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WV1LIWnVkjbBLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=;
	b=OV3j/J7O9oQ1Yh4mdDgmkNY5FtAhYI2tOp2txqmy2Tw9avSJgnhlgHMazK1CfxJcw+0l
	 ELBj+aB9EB55fHZzEzs2BwBbJ0YRVrBp8ciijMOpma4+zDU9EgEoyhzL63ZDkXLj6T+JL
	 3zMxpSG1Dt3Sm9bQcmNRnwATss95ZObJZR5wxpugAcOsOwXF9VaESjbfZiZcCtgMKlBD/
	 fEa+BXk5vKZ/YWVZNSBpINpesaUhklZgU2kAUSdlVsGLS+mHL1wCm4gUOtAg27nf5tUlq
	 WtKdeV3yRbUAXww+kvfxjkVv90GKHWUeN//YmchDC780bQxLWOkebgTw4vp72HoSl+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV7yXnfX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YbwUQ73T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F7E606A68F
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F7E606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV7yXnfX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YbwUQ73T
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V4to3220114
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=WV1LIWnVkjb
	BLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=; b=IV7yXnfXjZOvbWc87REDN+zJs+2
	FyWPoUUpPQNftBcyla+HUE7HTDiFyS+BbUNuJgrDp3/pJ01lfbo7arM5n6SE6+zK
	kbxJoftaZ9jiHi1zND0bhWsrBDFXquFWi9FPjuRMjp/ZW948iAixdwQvfPCw1Y8r
	T5tixnP8UgftaDREbOI1Q4LxmmLg3eSsiX0G+yFzxf7fBH0ZQMSKJeEdDJxlbGG6
	jBNWfl9y7Vd6ivtRuUM1GCFOejC4+eKcMDsmwF+oowF69sw7pMMk3dxEFP/w+BZD
	s5vTPBDl2iDb8y666pE4xV39vbDwvQBOxQZYoZ6XNhCsuTzGwhMOKybzyVQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnep8xs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:21 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-946038e22f5so970753085a.0
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 02:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035821; x=1796640621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WV1LIWnVkjbBLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=;
        b=YbwUQ73TPvB3Wqm5Qjiuk1Bk+Ny9D6+4R/eeT7x/uUMtdI0D9y75X0Sj6QVXYd6xms
         f585+P50P0Se2EhJcnrAmf2RhLTs/sceEim6Nk5+rxIGUWAJJm71VhPQALwdGx42NwrZ
         ZdCszCLGTMtNNt7ChsE2qs6KJB0xTG+FTYMpQwnCg5I3tpvk9DMTCcPHFJo4bFmlwDZ/
         BO0hYhIZfVE5xavJJHgKLmXowzTqHrrf6a2zekDHqQ93YePrfmdtZ6mjzmmaAIBwSuEm
         X+AqRiuGuo2yJCjOW6dTwTbP+DB+nH7IqNLrev25V5nWiY4m5U2MwQtdpZceYuaWpx95
         UQyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035821; x=1796640621;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WV1LIWnVkjbBLLUEtBZX/lZjdaXlWqoHK5ypm6O96Co=;
        b=A11KT3Hegtei+kuwzeTMKyBSjNHxA22xt7o7L5QLgZgLEFHSU0VQLZ8nOW+V75OQvA
         FTcf376YMhQ8uuw7JqjLvwgins6ivwz01gOu80q3kkMDFo+1h29Dl6gHMSavTzUhollX
         fIvr/dDOvf1qin4/iIT1AdMufDWZdl+yIDKo+Nh8RyWj5R4rzG7vmiWuypYNWfNH/2bU
         aXKsgtzY36j20Eq1w2PN3NVXbqlv6QixclBjSQ4KMPr0xPF0275zVmDXEVwNLywttBJu
         UpJGNEFkIIMrKNcrxNmUD44oTQJ9ljMwS09QCTJJiyzKl4ag2QpNdTDWMfAin93HDLgx
         xNBQ==
X-Forwarded-Encrypted: i=1; AL+hErFxYuZKHd6BwI5oz5nqBOwjK2PV4TBj+/0d8oeTuAzXntsjW/Y1RSaBIbl1gYo+hng/gxuhR51AVQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8HlXpfTIagecYMRsrJzSGBM2kFvmrwXSJGeZBOf4ADugjDo4ql
	rCatnaFx2RK6H3LOk4zm6+xwrGxW8Qn/FBvF/zUS65nJovZXIQvczpn4lBWmJCJokFcoxxZBVvx
	1UACc6jSNX4BUq9ypkvxVNzC80bXNK2ci8fxU4SRQCqEgjWPTjmMMJZxk60O6Pg==
X-Gm-Gg: AZFdTZe2TSCnTMfHfLsLE9HT5GV5FFHLcvm+OTeJ6tTdVuaig6cJoPnIohk1FrluiAs
	AUnOaW532I4POfqQLG1ixrwLswk9wOBKPmLLLDRFCo8m8ZqzytugiiGWOg/UFdUg4pKQ+rejI4z
	VvLaxuukMKHTjAvr1ThQQoZrgyPEb2RnwlPtdRq7eaP1D5edfDvxUaVpRGSwYxRxPTz+G3WkKN+
	otbCr3874bj+GjZO/ItwgXBUZ+LnZjHljXxO8JX0towcvYWaBlG537SM/3Gja7LJCNCyOq95+Ed
	LLzwVln2izbcpaN+rHbSjO5VZ+xOK1+Nahxguc0SWT0lNHZiGAHyerUEqg5cFDPo0C+/XJk8SgW
	YDGC0zSSCp/sN+HGGJ5fxRJ0fTBFhQJELTXKi76IebPyaKbbY5sA883CYgQcinGa+hZbGeLWrzw
	==
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id af79cd13be357-949ba9b7e59mr5623978885a.24.1796035820971;
        Mon, 30 Nov 2026 02:50:20 -0800 (PST)
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id af79cd13be357-949ba9b7e59mr5623976785a.24.1796035820570;
        Mon, 30 Nov 2026 02:50:20 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:19 -0800 (PST)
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
Subject: [PATCH 10/10] arm64: dts: qcom: sa8775p: add the Titan camera NoC node
Date: Mon, 30 Nov 2026 12:49:55 +0200
Message-Id: <20261130104955.1288089-11-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: jCFfg6WRgkaY48p72GuuZzct-CLVM9ud
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d54ee cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=GqJqK0DqGAcY9q4-nOMA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX/rwUXbkQ7Xf/
 G36aZRL2QtsMEZYczShkaFpW8WcVC46+rjT4Fh7fw8VTxKncAcZ1mPAzKVPZGbp1HRLmkwPVrZE
 hNdyD4WKF74zSwRY/gFQNbTpB9i0g55TdYcYzIbAXFwYj90n5OnLZx3ikmU52BvOgK/t7eGZjQr
 9qQUX1rHlKX9d4wBPh+GuYRsV5JGzwOliLkv5k4cUVt+8YhXLyGx2n4UwVTfQb5z29KPycHrt55
 2Tt/zHHFbcX2512r3OxDcRnOOE8GdNlucyelwq5eFcIM7ZVu1r0RscweAqTCBT/xZ2RrzBYs/2a
 +vY0MNXyfPihiIPmP4bUu4vBUOhH5aEP8nHTBOpa5qzXcx1F8PzLcsecOp3IhsMvkVPTqYfWA0/
 VI1jQsE34gBr7I2graWemWt8dn8dzwRPcxfCYqoLV3lmZIY/CSNL6BuD1kEmWO9ZTY47FsBtI/J
 Zqo1C5EVtQwHSAJN0kQ==
X-Proofpoint-GUID: jCFfg6WRgkaY48p72GuuZzct-CLVM9ud
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXz+Ak3o/Kw0J9
 ipxh6hzyD0u62vs7KXoxV2eaKs2W0lGeNgp6hWriRrS4imzOYAqz6WyptfM09pYQuZRFH5lOEQE
 vJa+KMECSUtoMWTOCWfVugpEW2bCWmQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi |  6 +++
 arch/arm64/boot/dts/qcom/lemans.dtsi        | 58 +++++++++++++++++++++
 2 files changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi b/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
index 91c97a55f278..ad7463a701ba 100644
--- a/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
@@ -3,6 +3,11 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
+#include <dt-bindings/clock/qcom,sa8775p-camcc.h>
+#include <dt-bindings/clock/qcom,sa8775p-gcc.h>
+#include <dt-bindings/interconnect/qcom,sa8775p-rpmh.h>
+#include <dt-bindings/power/qcom-rpmpd.h>
+
 #include "lemans.dtsi"
 
 /delete-node/ &xbl_boot_mem;
@@ -21,6 +26,7 @@
 /delete-node/ &pil_video_mem;
 /delete-node/ &scmi_mem;
 /delete-node/ &firmware_reserved_mem;
+/delete-node/ &camnoc;
 
 / {
 	clocks {
diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index e298747c06bc..18148e1582e3 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -3348,6 +3348,64 @@ cci3_i2c1: i2c-bus@1 {
 			};
 		};
 
+		camnoc: interconnect@ac1a000 {
+			compatible = "qcom,sa8775p-cam-icc";
+			reg = <0x0 0x0ac1a000 0x0 0x9400>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>,
+				 <&camcc CAM_CC_FAST_AHB_CLK_SRC>,
+				 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK_SRC>;
+			clock-names = "iface",
+				      "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "slow_ahb_src",
+				      "cpas_ahb",
+				      "core_ahb",
+				      "fast_ahb_src",
+				      "cpas_fast_ahb",
+				      "camnoc_axi",
+				      "camnoc_axi_src";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd SA8775P_MMCX>,
+					<&rpmhpd SA8775P_MXC>;
+			power-domain-names = "top", "mmcx", "mxc";
+
+			operating-points-v2 = <&camnoc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_APPSS_PROC 0
+					 &config_noc SLAVE_CAMERA_CFG 0>,
+					<&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI1 0>;
+			interconnect-names = "cfg", "hf";
+
+			#interconnect-cells = <2>;
+
+			camnoc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>,
+							<&rpmhpd_opp_svs_l1>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_nom>,
+							<&rpmhpd_opp_nom>;
+				};
+			};
+		};
+
 		camss: isp@ac78000 {
 			compatible = "qcom,sa8775p-camss";
 
-- 
2.25.1

