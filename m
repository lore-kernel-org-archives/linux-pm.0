Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713835;
	b=lceScxf83FK8Y/z+swOgT7Ns4THbBKoikVXore2tGifz+Pkvo3p2KhU2Vji1cKxctNAB
	 r2yQshurshJ9cY2pKLz4y66By4PtD71XPDQJb+wBxY3I8eSIq4ZT1C6PdSatCck7KWc3r
	 tyXUZPexNYDS8LzwK6wYvRm3vdSD/jiKDEtxkyUrbNBNbxdc2HWU+3PUGHRU8uUpBWL50
	 ElHN0UoTgeUXRs0kVs+dVDlHU6ddvjT3nRHDw9uRIqwg7aLabTS8JmQdpKgxfAVhDvxyN
	 DHHm/uSelXkbVfAztQW4ayfLWbI2Gtyo7ZgEffJODssw1dyrTGxCILsX3oq2RWY079Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713835;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yLKnLgy7u+0bn7Vid4zrHRwKf/rWT9MVyhM/1N8BMCU=;
	b=vxIvhVdfVuiCu3vPCH8/LEf2XifFX6MZwxIaCe53x8y77fxg3sVpr36suriVuevaCy7C
	 D4imxTXssd+Ii2vGBqoChVHMLxSMFvA9yz1Xld7S7XnZtQRHIB49nkoNcSKnqeUC+nT8b
	 y2JN9nnMw/sMCFvwUZQNArIqNtljvvpzufyGZfUZOl3CJNAbq7wrz2ei31Yns+BQ4IMYz
	 rPRJzmIDTcHch1/itKtZwzwrYybOg5dJ5iZW1AwBZU2Skm6NhfBvG7zMzeYwbuxWee2h1
	 Fsw0W8h4J8favYCVv+C6yny8xVHct6Zta5P+4nqLsIozx1rrY8xKSn2zev6ImJV9gzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZE4VoxNx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T0rsSGaF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45429606A68D
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45429606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZE4VoxNx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T0rsSGaF
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAZ54b638069
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yLKnLgy7u+0bn7Vid4zrHRwKf/rWT9MVyhM/1N8BMCU=; b=ZE4VoxNxGEKaHmSY
	zXHTIQckiF1scu95zsLyCVO8RCNrQWHw96SSk4gYy9dyxOm3vFPFsKyhsy7W8H+e
	ioDdZvWJ3LgTlxQ1/pYD8Wf5r1dKX98HCC88ZRXVnpW17STY6Oj37wA3GjUpwxpd
	ujf9V1PC9I1wbGRdOr/z/xF0Mp6eOgAx+yywWRCJjHXkQjzj5RL/xFEtPHxKBloq
	tEm9mXmnH715xT0Io6ZgQzGs7Cd3OitNtvRukwGL/+bbTKfmxGm2ZMbK9CXPa6MH
	S4VwtB0Wn7B2a5oaWgYuSO/+rOcdyCMxB6aUlQyySLDLBw1qehXay3OK0JTrGd6h
	RTvWxw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwe7gs22p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:54 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc6bf3c93bso3405463a91.2
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 02:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798713834; x=1799318634; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yLKnLgy7u+0bn7Vid4zrHRwKf/rWT9MVyhM/1N8BMCU=;
        b=T0rsSGaFXdV4OSHrYyk3BFGoE6cv9sO6TF0bHZx/FzRE/MA8uJaUt//448ByZmFHaj
         rZHg+JVFM2Be0MPxz6IbqFIE7a06/jwAJXFFqZOeMJg/4xTcLLiO79T4TjFXe0tgTfik
         p47jdaW66nIEgnpDwmoizrV0pI2s62qjNip8wDPU6IfK7R3zH9ExfQNmejWUvpMtHsI5
         8TubJsr0b6WfCzL7Tvcwkx0xiejmpz4mxRGp2hQSfY1RBGFX6SScO3iJ8z6fVczR9IXf
         PE2l7Oe1Rfzeqenn9zTEkQTgEpddrRbkiM11zVOa7UR7UgiFTkCxj2PXv7yzpKfaLu7b
         Y29w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713834; x=1799318634;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yLKnLgy7u+0bn7Vid4zrHRwKf/rWT9MVyhM/1N8BMCU=;
        b=fWXt8Mv89OgZuYuA9pdMftFmbo8Ft3nqjvTFxDy54fCJKOcdLRNrAar5XUkCrN6OFw
         X92pICH914inbruMy8oJgXSdaGQxr0uIuUvg7pEQQPkDv3VMZDq/ToZGb1zCgGpsAfup
         Gp9HlMHLX1Sapbsp1he4agkYQNNS1nW6zvgkg/SG9t/96paLq2XV2B2oF64emeFsndI2
         kT1GQsgdXlI28D0ftC/uw9R+BQehRGkFkINBNau7VSCEaeGJLZL2ikJnrOdeOFbjslwF
         KnLpzNVUDk4QCpIYEEcbPlvoIzfFcu6W8R9fD/9NsHyGU/Ono75vt/tYdCTDrKUQGQcC
         0OxQ==
X-Gm-Message-State: AB4q+uGjSQ9hV2mzn5M3hqNhuX2mItymU2rEh6skVkzUI2DxOJ9tiY3S
	ORcDfASrTAyFTXKiJ1mXjvoEM+GSaf2wfWpCuH5J8x4WVzo8gTXkHKTo7SiPKjBQxEYhmwrScPJ
	i+VzQXm+p6vVexdRbY6eEkPbLklbm/Yh373u7HlGCcQOo5VDxG/unGiU4dkx4VQ==
X-Gm-Gg: AZFdTZcysbR7uKDsJrdzEg9DD9teS8YixVMVvSM4iYNPRLmf7l9wK+sCpnsJLtToJPG
	28Jw/SQivln/MPIWvuk4Arljh+2j5W58CKGeMxOUFW9OBIsjecCgueow82JDaF7QDP/MwERr4SX
	W+Ta+SW4yhXSUw4o0j4/CxOWUWZ/Bv6U36ZRKsDPXsERh5TDsKlmjjaXpQ3S5ZkABe49Ia5UIRP
	LrdX4sIiCNHXasTBb9hTugWFfq4/83p6jjIcqiD/iW1jUYuZJ2sjyzjCK+/BavoRAhYNrAmNt9Q
	wA163K6ahATdpKoF9oEEQpXLXtyvJ8A033iM2xvAPvi9LmcweYXxqmIlH/pLvxU0t24rYDSbjzY
	0t5nYgFj6rll4RSa/FTQLnp+1mh7m+SyJfc6opKumjy6ea1ewbR3HylIdxTjVKuSeLjEELNlFnG
	kCmAlloECdx26sdg==
X-Received: by 2002:a17:90b:28ce:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3bbbb8d9248mr21356457a91.46.1798713833521;
        Thu, 31 Dec 2026 02:43:53 -0800 (PST)
X-Received: by 2002:a17:90b:28ce:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3bbbb8d9248mr21356425a91.46.1798713832845;
        Thu, 31 Dec 2026 02:43:52 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm59935444a91.8.2026.12.31.02.43.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:43:52 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:12:57 +0530
Subject: [PATCH v5 5/6] arm64: dts: qcom: kodiak: use thermal hw-bin trips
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
Message-Id: <20261231-thermal_bin-v5-5-215c58f5d3ec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798713789; l=6428;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=oBT8BUqjIRKUb+LaSL6+FrQUP3rulWBkmaqEljL+ox8=;
 b=doZH9o9C4um63at8tpB4uhVWMuCpSpZMXkuBMa6IdsPnnK8MCaF1T3TulwdNF8zWzOrobGxsB
 qdXtjbVrkw6DgcLZefv418MwLb6H/kdT+kQCmyuzsvupg7bkWyLtqWP
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX5PtAk1BPTD2k
 fLp+LWv+B36o5fTA+v5fF39/FNqkfZO0JofYvgL/Il9Bab0dSD0NjbHoYysH+rVDc4zFqdouNUd
 rGH+EjkwH+TvrJZ/fIIwRtC9Yg7g6qI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX8QFmqlGwtIcI
 ++ujDIgzhlAHqH0sKP42hZ0VUvHofuJXEhCXMTYYBgQ/6rBDe6FmjcbJgvE/ssLNWd64oqXOumH
 l5A2W1HOTx+z0Dx06uysdM140RqHdRx0Eah5rMrc2P194LznD60b8n/o/wI/TK1tl9XKXLyMZyq
 MVgXEYXwXRC6H0Ni3aoiggGw8sZ7iEaQXkzG+XTBpAONrXpFG/Gr/FX46utgsKqocPWhn/2K5f5
 8ITwBO8qpTApGX/nus4B1mjiDaNXwLleqVkgVlUnoXZjxuokWw+GLxVfoQQJvS3lb/wlbRpGndC
 kZrKgojXCg3AVjzquIUrDxKrpZkwNPhu5ot34nTyFuPKPLLP/mQ6iZF70nom/tsWuRnmaEvOVCy
 uZ4xT3ZsxpaA0i8vlE/icxukIf8j9wdbvLVPpOSgyQ3G8Qw3ypljdnXfoItq5W+KpX/6rCerT5D
 gYDDE0berLvlGt80iMQ==
X-Authority-Analysis: v=2.4 cv=d4hgWhjE c=1 sm=1 tr=0 ts=6b3631ea cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=qTZB-rSUoNwGSBBruFQA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: lwG6pRIBJdlCeYwcs08nXoT6ss-Kq0lB
X-Proofpoint-ORIG-GUID: lwG6pRIBJdlCeYwcs08nXoT6ss-Kq0lB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0
 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310041

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

kodiak-based SoCs are binned at manufacturing time, with the bin
computed from the jtag-id and feat-id qfprom fuses.  The tsens driver
now reads these and feeds the resulting bin to the thermal core, which
selects per-bin trip temperatures.

Add the jtag-id and feat-id nvmem cells to the tsens nodes and convert
the passive mitigation trip points from a fixed 95C to per-bin values
(95C for bin 0x1, 105C for bin 0x2) using the new
temperature-bin-millicelsius/thermal-hw-bin properties.

Keep the fixed 95C temperature property alongside the per-bin values.
Kernels without hardware-bin support only read temperature, so they keep
registering these thermal zones and throttle at 95C, while kernels with
hardware-bin support prefer the per-bin value.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Co-developed-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 44 ++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 3c68b84ee29e..9e0b9cb2bddc 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -1028,6 +1028,18 @@ qfprom: efuse@784000 {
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
@@ -5816,6 +5828,8 @@ tsens0: thermal-sensor@c263000 {
 			compatible = "qcom,sc7280-tsens","qcom,tsens-v2";
 			reg = <0 0x0c263000 0 0x1ff>, /* TM */
 				<0 0x0c222000 0 0x1ff>; /* SROT */
+			nvmem-cells = <&jtag_id>, <&feat_id>;
+			nvmem-cell-names = "jtag-id", "feat-id";
 			#qcom,sensors = <15>;
 			interrupts = <GIC_SPI 506 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 508 IRQ_TYPE_LEVEL_HIGH>;
@@ -5827,6 +5841,8 @@ tsens1: thermal-sensor@c265000 {
 			compatible = "qcom,sc7280-tsens","qcom,tsens-v2";
 			reg = <0 0x0c265000 0 0x1ff>, /* TM */
 				<0 0x0c223000 0 0x1ff>; /* SROT */
+			nvmem-cells = <&jtag_id>, <&feat_id>;
+			nvmem-cell-names = "jtag-id", "feat-id";
 			#qcom,sensors = <12>;
 			interrupts = <GIC_SPI 507 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 509 IRQ_TYPE_LEVEL_HIGH>;
@@ -7176,6 +7192,8 @@ cpu0_alert0: trip-point0 {
 
 				cpu0_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7219,6 +7237,8 @@ cpu1_alert0: trip-point0 {
 
 				cpu1_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7262,6 +7282,8 @@ cpu2_alert0: trip-point0 {
 
 				cpu2_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7305,6 +7327,8 @@ cpu3_alert0: trip-point0 {
 
 				cpu3_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7348,6 +7372,8 @@ cpu4_alert0: trip-point0 {
 
 				cpu4_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7391,6 +7417,8 @@ cpu5_alert0: trip-point0 {
 
 				cpu5_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7434,6 +7462,8 @@ cpu6_alert0: trip-point0 {
 
 				cpu6_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7477,6 +7507,8 @@ cpu7_alert0: trip-point0 {
 
 				cpu7_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7520,6 +7552,8 @@ cpu8_alert0: trip-point0 {
 
 				cpu8_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7563,6 +7597,8 @@ cpu9_alert0: trip-point0 {
 
 				cpu9_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7606,6 +7642,8 @@ cpu10_alert0: trip-point0 {
 
 				cpu10_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7649,6 +7687,8 @@ cpu11_alert0: trip-point0 {
 
 				cpu11_alert1: trip-point1 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7764,6 +7804,8 @@ gpuss0-thermal {
 			trips {
 				gpuss0_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};
@@ -7791,6 +7833,8 @@ gpuss1-thermal {
 			trips {
 				gpuss1_alert0: trip-point0 {
 					temperature = <95000>;
+					temperature-bin-millicelsius = <95000>, <105000>;
+					thermal-hw-bin = <0x1>, <0x2>;
 					hysteresis = <2000>;
 					type = "passive";
 				};

-- 
2.34.1

