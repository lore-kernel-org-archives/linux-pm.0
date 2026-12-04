Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370845;
	b=OlwsJqDfDq0GCelbIwwxvZpq7ZSnDRi50KR+br3npIthlGWKos2645YG7zY4TID+tvB1
	 ZRlBmoxezjbdx8UmGw09uKrz/EMHHRkim0rTbJhV47Zbf/KjFSe1hUNtfYqznBXjVjOAl
	 7ZqeN3HvBuUv+ArgxHvUj1y9/uBtFEhn3Yh/jxOLZaMUpywA6bxPbmaljilX4f0rRNYK6
	 lrnv6aNadbxW4XN7SXDOfRi+RPrL0/kaM8jBKFCkCd2FVu8PSQkQ2dNMd11xkjF+yYkPh
	 ByHep1NvsPR3Xbg0vLBcO8pP0cO7F3NtsmJuI5E9pEf93sPWieROmSVMNIxscdjeM4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370845;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J77vPqD8T0UyU4WFKsROyHObYSSdOslKbja5aba0tNo=;
	b=Aab3yLHk61CowEBYq9cPGefU53vlU8RNIfyIY1MffQL/AT1TxQMHU/6H1nV8070mMTmM
	 ntb5+jVNp92/9OCLS1OZvmsV8c9NDmnUkweAFnrWX6GLVz95by+KdV5LA4W2cPAVplMTk
	 Hd/5e3GSt8Ez/B9wmJi0iZA8SVKRZ8h8fatUSn65ChP2vRZSIFrOPEE0JF7xS5DFl0jWW
	 C4qM8V29Nx4Ybu8C8A0XOh2uK7N7kNoPCiyMlR/ASs98X1E/wINzb4CEMpjr8taeiJ2tz
	 BxvUMVgvtniQQyJV+6KMBUuoJZ9UGHWtK5ftiS9gK6KIwG+IWXcrZlrJKXBQnWFLGXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NFNEkftl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wv00wNfn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA3460A2613
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 07:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEA3460A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NFNEkftl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wv00wNfn
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GE4w1059623
	for <linux-pm@vger.kernel.org>; Fri, 4 Dec 2026 07:54:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=J77vPqD8T0U
	yU4WFKsROyHObYSSdOslKbja5aba0tNo=; b=NFNEkftlvZqHFWg2DsgynXay2B6
	vQEhFnJZkGK/VoM4T+Z8HsrIX4G36LtImENBO9KhkQtpaN+Xo4ZJyLXfvsUbZ6i9
	MhXeE+CbALb5OZzJ90VJbTkRBoFHFzOROgpaB2TgkYkcozx1wEkERd93TF2EEhjI
	2oEw+pJxgGrHOU46U3PHOYb2WyxKJ7PGT25BRWOtav2TYAj5czP7SnXKye7lTB+W
	VyWlxfqyaKozO7OU5r65fJx70S/UTo36ISBM3Sgu28V15L6VV0ONxmKGuiemdJVK
	9DWPBMbxVJDdq+9uVFV3VaCzEDhPrsFWpRWMO8s3S4i8L7tRXZ3w58effHA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q0eym-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 07:54:04 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e109028b4so449496241.3
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 23:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370843; x=1796975643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J77vPqD8T0UyU4WFKsROyHObYSSdOslKbja5aba0tNo=;
        b=Wv00wNfna70A9by84r+bVkhK02e6zNsHX2zt80oLZRkKNdVpujZsbz81iN/6EjMXk+
         J+D8wWkUbjyRsRBPEx4zEN7l+EwGaSGzi0hJ1qGuFy8JC43DKxezIblqtyg4IlD253jE
         Ds8U8mHaUxFp6UEoXXMi66dSewZR0tQvmj1LTrC+IRoIbrFztEmgddT0QqEc60k076YX
         yz12Npz7wnzbFPOOOZ4/fMZHz0boC82wMu9TKMolAn2FfAdX06XrMatr+CBzSwJY29tS
         mJVt/s/++g+THl/nXEyd/HKh38k83JrRP7wATT/+gOQ9L3JemT4VNbjEHjDrBk/t51FH
         gHfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370843; x=1796975643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J77vPqD8T0UyU4WFKsROyHObYSSdOslKbja5aba0tNo=;
        b=geEX62yiG0PTDsmhgSnoKuI07IYggG7Zd0VpHTGrui4/ln+YE2Fary3+XdsdOromZV
         bCBZcqxv3dGAmDTrSJjrotRC9nagjjJ9Ttf6q5UKmUDU8xPmFEv5ntlghZ3D+Bvn4NpG
         dZXk7o/+Ze+ku2rsLzLN2PAx4v/kvpN0fSAADd0KMvdYRPkdAKBB/m4riaLYjEGToKHX
         eqJk74nM1/uuDmi4PEHFC58Ne2gaVAC+bezaAK+xrqYEFTUFLolnBecFDZDhU91vVlR+
         0Pr5noZfLosg1xE+e82U9fIsqFJjTBMz3fR2m9hOzKCtwjnXyKGQCrMsVJ6G37q2kF5V
         4NAA==
X-Forwarded-Encrypted: i=1; AL+hErFRqjE7OitkkCLZnAdejU6uM7mTvgc2/rcmAi7IWYJfzmGVfSagUrxRsB9O1ppFb2OAPB4Wb55sdA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9c2ykWKHTz0Hs5+UpKtabKiXVyxSdNtmK2bhGOSfBIVW+4h/ck
	Suz4PYsWunSeRAZ2sucwhZH3CR1aGoqMY3LtRun8RdiJGWfsLDwUaQYPhPzM4exW0aVsJnZY9CR
	FJU8cCVARj0aj7Y96jZy8A0frZYSlG877YO2+p9hIZCWVrMH+Rwkl+u5eIkidvw==
X-Gm-Gg: AZFdTZfKG1pOxR3vYwkpGmhd8IPQ1MfHyqdyIHWD7g85LiuOGq9ScLiQ/ckL38e5JHl
	gvlhV4C7YWqUoP2VRTVdx+SpnDOrmWGh9fKiznyylLJwbQ3hgqCt9Kz56lBSJK3J1A2r33FwaVS
	2IC3hEZB6aQgKsLvbvhjVTH+p9GPoSA/k5Emj+hKtJ5xTnl+NP2Sc9trRD/bY4240B8jlKFQ7Iw
	3HoClI7SAUL2ldxXbGVPpcqlsOaT/8MqgOZB/E40cvMLXDqLN5C2fRL0voC0LcoDa0Os8ZXE1ml
	SdDRlvtThAkcc84AVsu+D4hVZMyExMabWIs4thMCnHx4/6p64Lyx6h9OTYQ6AJfJafTL9K/8XVE
	S3Pdd5pLFXNiMqnjzr/a46MRLkWKf/l2O2fyV3owGgOKE47j4+mHA8Si+VjWwZKiPZb8y7anY
X-Received: by 2002:a05:6102:548a:b0:7cc:3eb0:6ece with SMTP id ada2fe7eead31-7daec8df698mr872554137.33.1796370843174;
        Thu, 03 Dec 2026 23:54:03 -0800 (PST)
X-Received: by 2002:a05:6102:548a:b0:7cc:3eb0:6ece with SMTP id ada2fe7eead31-7daec8df698mr872549137.33.1796370842799;
        Thu, 03 Dec 2026 23:54:02 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.54.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:54:01 -0800 (PST)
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
Subject: [PATCH v2 09/10] arm64: dts: qcom: sc7280: add the Titan camera NoC node
Date: Fri,  4 Dec 2026 09:53:38 +0200
Message-Id: <20261204075339.4077387-10-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX0wf/+0TeOmCU
 vnv0/BDJpTQFSARIjqsXxQBhv/J02nFTSK1lPWvxhYKCBK6hNuXd9QLqurpg9BTNPII0ezkeyiE
 2hu3viWyFKNz8VrBBmQumndOppnxI60KVPFfy7BBeWS7xn8TOEXgzddgdifAMIFJHPduz2+koSW
 61tF+KxF6SlEhWYl743PH1TzpfA+Th1udF5pU3A31P05fJ7BTXH69XbUoqItKOltxve1RdiLuKP
 v9E7GQ/LquegUOw/3MSkaftalRbjJdRAbmQ5hDblk8xHpYK8cDfg2iBeQQIfAI7qNJv9L5Ovkvw
 2lOUjXx/yOn5x2xfb7P8rMTlIAWSSpUPQSpxZpnNdfH5IuYPa1fw54IqjZBo45Ts8VTXnJNlNvT
 J8wV3NrQ3AC9c55N39n59x1g1gjQAyeRiwT3VuDpSGPGo4Tk7VoMFif+cG1gx3mSnGEqrtsHsyp
 z/ANHve176c1ZMer+Vw==
X-Proofpoint-ORIG-GUID: us2VYxGqEXwFIAH_B4iiy6OrkRIlazPX
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b12719c cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=Psu7JJmxz8zWmvWn8HYA:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX2MNBpqXuiBnJ
 5TcT1/2y0/sEM1ZgJDfqqLOhWZDHF2rFwB3ST/0fGEc6+G39pksHXmF2QzuLRTS2VaZoF70H/zy
 0k7FHL8KkiSdRuZdSGTJNGimMbKnb6w=
X-Proofpoint-GUID: us2VYxGqEXwFIAH_B4iiy6OrkRIlazPX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 phishscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040031

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 61 ++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 10e9a5279ed6..b331a4461719 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -5179,6 +5179,67 @@ cci1_i2c1: i2c-bus@1 {
 			};
 		};
 
+		cam_icc: interconnect@ac9f000 {
+			compatible = "qcom,sc7280-cam-icc";
+			reg = <0 0x0ac9f000 0 0x10000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "cpas_ahb",
+				      "camnoc_axi";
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

