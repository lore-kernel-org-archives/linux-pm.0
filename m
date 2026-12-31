Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713843;
	b=FdIT1BAKGxyQ4bF7B8moBCjYvnFOyZKK6F5R3bqD7WRRd+svVqZJejEO7/KSFu+/ixUn
	 VUIvFjYdKY91mgYD2yNAbzcuhKbUhO1LE+wLigtP1IszLzhqbFIlTLNHmkO22NCHEMI0k
	 PL2zicR4AOCmgx46nDM7piCS6HdywxrrKDP9A2hWvmOpzRCwgc9EOoMbK2/vD3d5Ny0Fi
	 ng3Cpd9yvB96TScFfigMTGAMD8Fu+ay2GI6G5Yp++5CyVclzkwqJNtNjn8Oi+6T5wkG+4
	 aGBr/UUlznXKt30+QxHEj7yaC/ITrIxltnvMlUg4ZYTw8VV/SNQsG5Us1Ygn8b7/A8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xVOBSoHeq6ilpKf/8Fu4yRMvzm3L+Z4WGoHqcpXUmqU=;
	b=PvXK+hpkEOR+ZnV2Km46vuTdvQ65H+8uxDfB88PwFQ0iwJeIUIQI0Oe5VYBR39swUgNu
	 0qqAQC+RgEVEuz4mf+fFl+4SnksSj1mCMNioN5QhT8Y3Ls8+Ry7NRL43uFxAdY88TjYBE
	 UCzYc7aQ9J37I+NbeLFueWCnpLwigsCWFohA/vr+1QZ5mKPvFgJUnpuwPfTkn1kIZE/DM
	 Wr3p8VnXYSPK9U4pgNmlXPDR2Js9XugFeRlKS6QFxuhxkMIdgiutGxy3Y7+WYJILKxxu/
	 ZGcalnrv/PUqsVYpdztbymtdVSFGs3b9TUC5bKFLBY+UciCCF10NZ8v7RnLWqeta4vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekBVpAvf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PCtIJvv1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B94AF606A68E
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 10:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B94AF606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekBVpAvf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PCtIJvv1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAZSfb1972967
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 10:44:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xVOBSoHeq6ilpKf/8Fu4yRMvzm3L+Z4WGoHqcpXUmqU=; b=ekBVpAvfeZWt92s/
	ubWj4L96XWbm1PLHFBYXe4nLPVkmQH7Xeh5Ks/pBuWV5paUMib61JVoM4hUu/A9T
	1NHTAYTJOjTKMolCTrkqmSc1HFyed+hEljCeOpqKAcq2bXvKq1KjBRFUCW4JUE4M
	RBch8Mb1LNFz9393BL87flNz/lPn6hTq5DiLN+2nAONkRPrS5ibpOoiyUxoirnn1
	JGAOWikkgUAdA2qDn8MM/VD9xm9Vtt4I+g7o7VdPfe6P2Dd3OfqS5VSk65L9LeME
	Jg6m9p2y73nOcOFq1ZI6pYLDnlrqdtf3M3qp1bY80bJHTl3xNa/dHvjCRrsoiD7J
	vtPc4Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1tn04-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 10:44:01 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so8194604a91.2
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 02:44:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798713840; x=1799318640; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xVOBSoHeq6ilpKf/8Fu4yRMvzm3L+Z4WGoHqcpXUmqU=;
        b=PCtIJvv1quRXBp0JJk2nBq0ODHqPlH8AlWyXB3Mid7TdHirFd0ybPcndnypUmYhofq
         uFvcsHmX9utvMriOwoCCDvyfnhOmgHZKbcwaXqtQytcEFoU/W/ylzClcWAbgixXvebtX
         DGbyG3u/WAuFGTWYtt2cc0VtOgnA0M2uqo+KjrEqnBFjjruIIT/nhRnYjBZf5puzO/fW
         RM+t+qS8VpCgT4FUOyojDxu8fHnM/Iu1WNJWKgKC5SDgBMXRDmSoO8Unn8cVi69+suHP
         OBgDuDlqTc47c99UzOjM3abRSbpbd07Y/T5zXwnc5b2ZD0PfmfABmg7rMUAlRFn7Ki6c
         vfiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713840; x=1799318640;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xVOBSoHeq6ilpKf/8Fu4yRMvzm3L+Z4WGoHqcpXUmqU=;
        b=ZoKoNBLm09yZUHqndb7gXzF3AHk6t2svN1cIicRFlJZO7b7rwxnS+NuN6Jjpyq6AZw
         oR6urObofw4EtD7i057aQY9RvLXpoQDGKju4jXpmxT4GVFnzqWYx/nu9tYZwDwyBDBGa
         M8FFcNGWAxsKbUcDvLA9fSaptZ+6m+e7w3oJlACQT+KE57+iM+AjNjTXPMJla3dMZyOm
         csjk/lO8DAeZBTjpeIJPlNOPMuRHy2orhJvzz+tkWGEYdqZq42qx/7sKxf+pH39xsDdV
         mQ5jCVX7FG6fEJNL6p+/qMrutpBHWfmAl82YL6oXGAQ3wbIWDiZR/sI8VTIYiUaOLvj4
         vPUw==
X-Gm-Message-State: AB4q+uHbLoKvn9GuuYQqOHkDsmeYd2th13ZM7+aLVBHulfOyZ/dvJJD5
	KLz5HoAHCkQVaMc0X3ia4Th/rV8BeoWUDmIvYr/H602R9ZsLuCz8e9PvX5u4VGWAfqmrZrYOM60
	zqhuyb0vlcuZFUbAwu5BrS0Im8u6E8+tO+pR8V26dDdsmMh2R7UbWf00+icNdlQ==
X-Gm-Gg: AZFdTZck6nq08PPq5Rj83FOImZTiP6OXMXjWMpo/NBiD5kZtVkYjL3v1QeTe+INCSYb
	lPVqrrls4n72W81SDdJ5gcp9f+3KniOtRfWriONUkT1BvWH4oSUa8etxkjm/5FKXmB+W87niDx/
	tIsSk4FeIXmkZg8FM9QR7QrvJR48t5cw4JLecENpOuSMf7yZuyjWUHJEN3vssz/X09CB5xH3xtO
	FXImJs/YyIl4iFTbMmanrEj8fgKjs9y33wctYZEJY4sqrcyEfXmTRQv8oEL4kKDO4adsEpCMBje
	M/3Pjaoo7d3rY1t1iLJ/mILQWhFcOSITGZzbaCelyYCpoN0lbQ3CYMOfeGDzOT4xMa76EmDRHea
	j3+sWgiKTMqlEQUvt9vJyluaLCQUCCr4vaYmljNCL31npbIjRyS3wYsltrSNQA9tTCsqGpoaF74
	ObjRlm2/3AMrjLZg==
X-Received: by 2002:a17:90b:3c02:b0:3b9:bd13:aeab with SMTP id 98e67ed59e1d1-3bbbaeb5c3cmr23589939a91.4.1798713840498;
        Thu, 31 Dec 2026 02:44:00 -0800 (PST)
X-Received: by 2002:a17:90b:3c02:b0:3b9:bd13:aeab with SMTP id 98e67ed59e1d1-3bbbaeb5c3cmr23589904a91.4.1798713839927;
        Thu, 31 Dec 2026 02:43:59 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm59935444a91.8.2026.12.31.02.43.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:43:59 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:12:58 +0530
Subject: [PATCH v5 6/6] arm64: dts: qcom: hamoa: add thermal hw-bin support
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
Message-Id: <20261231-thermal_bin-v5-6-215c58f5d3ec@oss.qualcomm.com>
References: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
In-Reply-To: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798713789; l=4527;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=IKxu37K64ko6iEGR4g3ddT8HzjmBIXnDmpbb0ahWCiM=;
 b=xf13XYmoe0Ai0VR+57pvRY1ftl433C3kLKvv0KEKoyZzJwCnqIC8LoPwichE/9QKNoD9xEXcq
 1Zm9/yXaGX7DRLEaVTcRrVzzQoa2+l0GhESoRjhzAx09CRhQyls/YEs
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-GUID: pZmJwBCYjDEGQKbM2LwWQ0cUdhPpSahx
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b3631f1 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=k3gFth-Hq2SZAQQvQNkA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX2kZVAvvyLHsK
 G1MXr4iVfjzxTXPEJ/OOzuV5bAQIoxNS6P7OaF81Fw2UYUNJRibzS8sUs1YnwbEvrj1UXqckFvr
 onCcfU4D8fVhsPpfxJWVHBNKg9w9Rs6iuhnsL8JsSwR5KIDfIkdqReR5yzswLXyOSumnDlU4l9U
 VDdJHZjkKRh7urJb3qUrqWTAQgU+KTaTXlHVebTYgLwW02/qPyyWTNo3DgwF53KwO7hYidcEfbn
 mUhtpLEcthk/A6oQXQWZjs1AUM4w4YJWdFdoBEeLiXu/zpVoKJSTup10ec8GsAV6dfHWFDfney0
 qpbM5kQmDP6roJ6WHULdcIK9WOLo2QA3Ae/TGMw35R7apwteyaG1kym5FSscotxoC3U0mw7TQfv
 mSGdxli8NGwdeZYM0WiaVBs1JEKd3ba/JtRAw+uTyRGoDnWvKp6eZPP73iqOEv/hzPZCdTDBF6R
 kEho0JZFEXGZbYfJORQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX2D9x+BHmW5Qn
 b2XUi8jAGImtrRvTegF5zZ+I/vQmaye079tejvLVa9sXF9bim2PBAyPHF9whBTGbhRlPpUx5l75
 yNsAEsWcdUPNh+FPdV/1Pa4OVaL7iMU=
X-Proofpoint-ORIG-GUID: pZmJwBCYjDEGQKbM2LwWQ0cUdhPpSahx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310041

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

hamoa-based SoCs expose their manufacturing bin in a single i-temp bit
of a qfprom fuse. Add the i-temp nvmem cell to the qfprom node
and wire the tsens controllers to it so the tsens driver can feed
the bin to the thermal core.

Use that bin for the GPU passive trip points so industrial-temp
parts get the higher 105C threshold.

Keep the fixed 95C temperature property alongside the per-bin values.
Kernels without hardware-bin support only read temperature, so they keep
registering the GPU thermal zones and throttle at 95C, while kernels with
hardware-bin support prefer the per-bin value.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Co-developed-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 7d540e839452..461ab3dd0ba5 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -2762,6 +2762,9 @@ tsens0: thermal-sensor@c271000 {
 			interrupt-names = "uplow",
 					  "critical";
 
+			nvmem-cells = <&i_temp>;
+			nvmem-cell-names = "i-temp";
+
 			#qcom,sensors = <16>;
 
 			#thermal-sensor-cells = <1>;
@@ -2777,6 +2780,9 @@ tsens1: thermal-sensor@c272000 {
 			interrupt-names = "uplow",
 					  "critical";
 
+			nvmem-cells = <&i_temp>;
+			nvmem-cell-names = "i-temp";
+
 			#qcom,sensors = <16>;
 
 			#thermal-sensor-cells = <1>;
@@ -2792,6 +2798,9 @@ tsens2: thermal-sensor@c273000 {
 			interrupt-names = "uplow",
 					  "critical";
 
+			nvmem-cells = <&i_temp>;
+			nvmem-cell-names = "i-temp";
+
 			#qcom,sensors = <16>;
 
 			#thermal-sensor-cells = <1>;
@@ -2807,6 +2816,9 @@ tsens3: thermal-sensor@c274000 {
 			interrupt-names = "uplow",
 					  "critical";
 
+			nvmem-cells = <&i_temp>;
+			nvmem-cell-names = "i-temp";
+
 			#qcom,sensors = <16>;
 
 			#thermal-sensor-cells = <1>;
@@ -9026,6 +9038,12 @@ gpu_speed_bin: gpu-speed-bin@119 {
 				reg = <0x119 0x2>;
 				bits = <7 8>;
 			};
+
+			i_temp: i-temp@180 {
+				reg = <0x180 0x4>;
+				/* bits = <offset width>: 1 bit at offset 0 */
+				bits = <0 1>;
+			};
 		};
 
 		pmu@24091000 {
@@ -9949,6 +9967,8 @@ map0 {
 			trips {
 				gpuss0_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -9976,6 +9996,8 @@ map0 {
 			trips {
 				gpuss1_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10003,6 +10025,8 @@ map0 {
 			trips {
 				gpuss2_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10030,6 +10054,8 @@ map0 {
 			trips {
 				gpuss3_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10057,6 +10083,8 @@ map0 {
 			trips {
 				gpuss4_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10084,6 +10112,8 @@ map0 {
 			trips {
 				gpuss5_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10111,6 +10141,8 @@ map0 {
 			trips {
 				gpuss6_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};
@@ -10138,6 +10170,8 @@ map0 {
 			trips {
 				gpuss7_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <1000>;
 					type = "passive";
 				};

-- 
2.34.1

