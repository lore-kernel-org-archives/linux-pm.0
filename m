Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370848;
	b=LTp5C+yq9cWlh4O4Sw1xSYlVzdm8eVr9vEGuZy1B8SB5fEOgu+zzLeyjSlMTqOqnjp7C
	 FJu3ukqj3reVHaPcqTrPvvbpO5KA3hqPV1BISMom3YFCTo/V8NPYVmyrOJZYgqRlWs6xf
	 3H4n7+igGKLEUmGDMz648TGUImtxuti/SQMIJE3Gjia6Iu/Xx0/VDx9VsyQQ6FJ6r+7vj
	 UHJJ9BVtmJEsCL0X7C7BzOYVZKx4R4khLCdglezjVJJfl7IytsVRous4dTr3UuhvrqM88
	 QZ1qFy1LArgzm/IQ5NU6GuCtDYO36Lj72u2MxTpCoJhX3o42d8uMKcBCWEn5epahHXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370848;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jvOmRzBc2E2DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=;
	b=yND2PUE3HCi6fBKQGkV8X7mfWHMt5cprJK4i0v/H41E5Wo4MMlojXNH6joQgdNx+cuLi
	 d73GD41c52xTfl0g3sDxtYUmXLoYhvRNeGvYgHd82MxoEqHWpANJijzTznxRKYkRVDjb3
	 4oFrnNItU1gyiIor8U/0Qt+8U6+EZVBj3dJJHHBMExgJGbXXiL5VKUQ1zHfQpvdTfpnJM
	 loKT10iyczdnCm8BxkLH5iGwPBPm27OXTCftuXpOxG7gxSJ183yic0JsydsJzskbf74j7
	 Ini7l2vt6byioKx6XB8Yub9ybzyj7sq2mpGOGKGE2c3rANo8QJRjC7TXgZfn0YauV0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hemn1Vuh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KK38p8q1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D51E606A691
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 07:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D51E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hemn1Vuh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KK38p8q1
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GFsD1059642
	for <linux-pm@vger.kernel.org>; Fri, 4 Dec 2026 07:54:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jvOmRzBc2E2
	DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=; b=Hemn1VuhGWT/CKjO2FbUHJxPSxn
	gLnSMKmwwfTf7H3IX7F25h8A7v8dyLQhMjqwg+u/bkp9xD6oCW2ObUVlwsglm8Rr
	KIvroy9PtHGKTJ08T8wyZTEANBuHVneMmb3Zg7Cptj5xaejI1CG7gRBl1Y4bbV7w
	xaIojRiMKoX5Q818WF/M4thSjD8940LHj+62PG8Bs+ty+aH9h5Zqm8l3MseJ0sEB
	mKUL/5D5ZtoX2tF9Pc8bjufJ/KvLmC2Ril9QaZu2HyvjE3Tv96ARtAEZ6HIHDeFw
	/5revHjrl17ByEDUMkFyUsMwXjT+Eyxfyic5k9Z9r6eDt0CSRkeCJwsTcgA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7q0f02-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 07:54:06 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99064f8c7efso357940241.2
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 23:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370846; x=1796975646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvOmRzBc2E2DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=;
        b=KK38p8q1yQpK4nWDYTY4KjTST3CLM30Qrm8ZkmLH2CZFF4fye82yha1VnhVcXniHyN
         Xk1T7wFivaA2KqUxmSByLOo3Dfei5oBrffhVqY7NkOw7/N5KfLUh1tPo5aKV//gfXkMG
         IZ/pqOlaRxbjowy7UHg3o/8QuAhRFdv4YRlDJgpnkcTEUobiwGCKt5H5f45nDJZhB5q0
         qAesbAEM+89AmTdLl2YBSi/jXI2Npgxc8z2dHONekPUHdJnKB76fwWiLnQQf9at1Mtx/
         w+w9i9xT96/WYxhbnRZGbPCTWUYfewR6JEdWPHGwGy16BPIX9MF8Lq6A5Ri13rqRqiv7
         HtFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370846; x=1796975646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jvOmRzBc2E2DL7LurF4orQJ93jhH5WtzLIai0AH5lSk=;
        b=prQfV+kOl/G0Ncloc+J+FtxPX23Tn62xiNIeHiS91JHxAWKR9yNTmZLnJvX4btW93w
         3PLS6QWmtXOxkaTn0ZpAP68CpKqHIaa+q5hbROjcr6lG3in+6psnCeHKGtzace46qTIM
         kUQIL9j+LTFhJqJDcOkobwhDBxkihKE6MMLZIUCPMx569nFahcRMKc80RQc9Q9NFitBv
         1E1R6SRQBzuCVvQQ8rsMTyJ0zcGCH08y02lyhRYtnETwHzGM55kuldpcni5yzn8v2cg7
         osYl5/HZfg5qNMQFXRxjY3xRG8+vp4HHDJBG9MJO3zqbXqCnNCLj9gPfPxFlHRu1azTB
         k5bQ==
X-Forwarded-Encrypted: i=1; AL+hErHtriTrhDnsatWBjiK+FUOaEosuJWXOirRtCv8k1e/UmJp1en0T2B9sNPMGy8n6SRH1RYSsSDWJQQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9gMfeKT8FAlvRznaWIj9cZ1JY4i305PTWSYAQexwfNBJZv9XSD
	WfJKKx8Aq/TO03uGasAmm+DtE4IUTPu5yYSRqqerTmNgJDN/JbHhzFBhObLcxOZVIjQQ78tq+Vj
	WYMgi31oGei4waxAgY0n8DXs0/WR3N2+LqF/Z53uMLewxuorODVQgoXXnB9L/XQ==
X-Gm-Gg: AZFdTZceo143WWYlrye019bnK6AG1TGSH2wQ8zDeVJ8I5j0eSgRl5a2JJ1bfDG+ea8G
	m6t6a/mJ8ioE2ZRNOUqP5kAPd47WaAvZLsqfJJeAxZ2rBGE8GYvj/EL8IqAOmYp7HIzI4m3/HUt
	Wvasnb4cyQrQy+0Tuv7ezRSNfJZh0HAn01QhD9Ooxmk+nUeojH/uW/P/+RrrOIvvddvyWLq1uR4
	LZ/GuO1UUpmoM2T+LxEqYjW+rHmmHu1ycgdyMvNO1d3iMS4urF+4dSqOoEIjPb3OOF59pMrDt8T
	p7VivePE2PHFp2N8IjXCyk4gSFjfrr52dp8hlMqGfHWinDtXj7aJwJms4cix8ap7EjaTZgP/ePp
	lIHfOmPjNmdmnbi26+YJCmx1V0bGLAuORFBUHHDSOE+9nf4AOg2XhHmaedDfhk7yAkDCMmMte
X-Received: by 2002:a67:e7c2:0:b0:7c1:9286:296f with SMTP id ada2fe7eead31-7daec8068dbmr801252137.25.1796370845706;
        Thu, 03 Dec 2026 23:54:05 -0800 (PST)
X-Received: by 2002:a67:e7c2:0:b0:7c1:9286:296f with SMTP id ada2fe7eead31-7daec8068dbmr801232137.25.1796370845236;
        Thu, 03 Dec 2026 23:54:05 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.54.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:54:04 -0800 (PST)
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
Subject: [PATCH v2 10/10] arm64: dts: qcom: sa8775p: add the Titan camera NoC node
Date: Fri,  4 Dec 2026 09:53:39 +0200
Message-Id: <20261204075339.4077387-11-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX/HsLfJylyGcQ
 /MzapsrBX+HpFhB2G2rPAVjdHOAyWr6/NlxSvQXwXa23uukcp2qbOQXKwxFECwLvJ9AnN3PcFqE
 4GeVOuJzGc0PnvEg+iQWvJtVOPHCnJsJy65V4IPFsBtLKogL2imMHfkWn5Ho7YS01ul0XRPqoB4
 tqyErzKfngdKbHIURizVizqme175JQ4aeNtOn1wsBVFUVeakE3KoGhJt0IVljsJWXKBdTEo3Laf
 2sqUaeOsZHjwAN0x7rLAz+FJAAKh4h5gZhNQoSuIm6/uYxsQBAYXTdnmsDWvbjutWyXPDV0SUqx
 QGODZI0bjOCIXttm5B9ld9tc+Odhx7LdVAM13nTy8sJie/M3R2mSI/JkCQyBmOrGbSiGgsND1PT
 GUC/xM+GBNw77f8zr5ZXXcVlIusBJ+y6V6D+WhjyFKFyRrHOfPWF2o7h10nQOwYuRlRGDOYad8S
 HZAyMOKKhdIv1Ppj03A==
X-Proofpoint-ORIG-GUID: gsfC4uiG6btK6Ed9WVtiS1QCNPMrjkcd
X-Authority-Analysis: v=2.4 cv=HOtWhYtv c=1 sm=1 tr=0 ts=6b12719e cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=nNIQ5QJUbnKX6EULQ9oA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX/pTLl9Oo3b12
 i80PPslJGjDK7CDrjFGFD842hDtGrptNcYG0J01945nOtRxNhwMLXCM66vaeFN/llpaxXr97cBZ
 m3mwhhKKezjpN15H1E7bHnoTwTSeV+k=
X-Proofpoint-GUID: gsfC4uiG6btK6Ed9WVtiS1QCNPMrjkcd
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
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..308c05cd6d1a 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -2001,6 +2001,53 @@ videocc: clock-controller@abf0000 {
 		#power-domain-cells = <1>;
 	};
 
+	cam_icc: interconnect@ac1a000 {
+		compatible = "qcom,sa8775p-cam-icc";
+		reg = <0x0 0x0ac1a000 0x0 0x9400>;
+
+		interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+		clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+			 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+			 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+			 <&camcc CAM_CC_CPAS_AHB_CLK>,
+			 <&camcc CAM_CC_CORE_AHB_CLK>,
+			 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
+			 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+		clock-names = "iface",
+			      "gcc_axi_hf",
+			      "gcc_axi_sf",
+			      "cpas_ahb",
+			      "core_ahb",
+			      "cpas_fast_ahb",
+			      "camnoc_axi";
+
+		power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+				<&rpmhpd SA8775P_MMCX>,
+				<&rpmhpd SA8775P_MXC>;
+		power-domain-names = "top", "mmcx", "mxc";
+
+		operating-points-v2 = <&cam_icc_opp_table>;
+
+		interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+				 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+				<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+				 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+		interconnect-names = "cfg", "hf";
+
+		#interconnect-cells = <2>;
+
+		cam_icc_opp_table: opp-table {
+			compatible = "operating-points-v2";
+
+			opp-400000000 {
+				opp-hz = /bits/ 64 <400000000>;
+				required-opps = <&rpmhpd_opp_svs_l1>,
+						<&rpmhpd_opp_svs_l1>;
+			};
+		};
+	};
+
 	camcc: clock-controller@ade0000 {
 		compatible = "qcom,sa8775p-camcc";
 		reg = <0x0 0x0ade0000 0x0 0x20000>;
-- 
2.34.1

