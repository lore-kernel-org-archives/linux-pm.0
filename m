Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035819;
	b=nhBO3kzowMGjNzsvdlxXh5WJHB7levvb/YxWYodD+Clw2r0UA7NelpJT2fJTWEjsxgss
	 IIWH60W/ILpN6kTrLHAA+KTgkYOmSU95ZbPgfTbczR6O/hHi2X8WOFDu5k9jfNrzvhPO5
	 LGIkctdCcXaSkk8ISFd/ZDCwK+hG0cU0bM3CeZ4wAVe8Lf/MPjqnQNRKlslha9DPolJq6
	 naFUFGUh/cMYWX+wharjFRWPke3eiN+8SQubCtDYiYa5MgSkpuhxIgYlkGX4Qn555Wcva
	 LV9499Vd3OJWEWKVYllVRyUlLPdHaSyBuUH9mcbK5J02bSbywaksftgGf23Hp9nmALQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035819;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bI6ykgyTSlbUtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=;
	b=kthJZWfn1ON6Y0Ze2kbGo/TuydZTvauc1IojVBRhOwLy9bxbmps93Ro2iP1IK1/N8HLD
	 nYxhXxUQ3xKW/bt2tN0cYVt/1Lti6KEV1gxKQkgtFIJHkzb9WgNEyp3oMTakBIXtG4HjS
	 k9AW19ktb9OxzuuL2ZrUkQygU0TR+JpNYEZ/UJuKCR6LooqDgPxFiRRnuXL+Znku/D73S
	 C4q1JaHSQK2KdtgfYOemRiVe2GmC9Oh2+T1jiRCXMvOSrSjPxhmgOzYrll6Pjj2i5Qa7Z
	 260jlPd4NFjUQLQyP87xkeqop7MYwKNuNeHMSWi6UOE76XPwk50zqSWpKooc9dQ64HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FKEPtWzg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0R0uHRE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C08B606A68B
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C08B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FKEPtWzg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0R0uHRE
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XlWS3935578
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bI6ykgyTSlb
	UtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=; b=FKEPtWzgRLC5NHTFtdHKFzjiA/y
	mLBx3KOVjHaDi7GbwsCatM+f6dB1I9sae3PWOtbqUZG2TxM5kCnGjwToV5KIGkGg
	mBaKp6Yfkr0I8SWoq/bZrQSN5vxn+HzgpPKuZBKX2wC/tSE7dvmxwtxzLwQyt7Y1
	Zug/TmKrLz6iiinE7MabFlXeDW3mXQUSFEgPM62mefNhAxujHXoqCjNMElih5RbJ
	K4Ar8XwfD0WKF5wXhbQdVMvXTDVjMf5rXtmpSlWe5p5FsvKZqGq/Kp8q1B2NA6h4
	0iB8WVsIYYy+u8qdlOVvh1yE2LEK7xdGU0d0IoKGDb8/kzmw0s0goWMvDDQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyjdhd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:17 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d53d0bd3dso166751341cf.1
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 02:50:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035816; x=1796640616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bI6ykgyTSlbUtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=;
        b=j0R0uHRE6XPziYLjtkHNUKKoz8SYOAQE8GtUmuOGBHWcJNFwmqoMDUx8TXyzgsgO3i
         tw3SMnrY6SUgPfqc8duAcP0wihV55QTcrFaEsy6nJGRdZPEupolU5c/ronI5z1H4S7+h
         UorLJjhJo4C4C1ggmWT4qvVrnp4riJ527OguUDGrPh0WXuvg2H9PVD3PaA1NQyYjP+zH
         n/b9uxNw6DMT7o+3B4rfjh6bmlm+O5LA5pukYF38BuxvN8HHiPC/e+iw+jevqVpvNhEc
         l10vAhfoO/TxVFgFMKJsvHSz811JKSFfY0eiHKqKdRAw1KCb10RtUtDus4Jr70J7FRee
         /4xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035816; x=1796640616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bI6ykgyTSlbUtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=;
        b=yCAHNp3rOyrxZDShaC8MNn6BhjeU3R80Y4ZDdI+SrqrNFhzo8fDfwEJTLiVbqKJYhh
         5/zv6itgu+tByhUyWLB4KwQKLM/4NtsNAZjlXwjbqzRcdwozHZLcl22fPFeuVmNGX7Ik
         D9Z2FadRytWW+yyJuSsZoRIwQeAlCKZ8CSfp3MTERQQx6LaLhCX4e58uNtAEaoE0vV79
         CHj0lkTvQ/ntB4NjJphBHLdR1MAYjck+b+EphNrQz99TWQktMfPtVle42fauCEXY7Xsu
         LxJk2bSYv3Y8ht1weOxXhU8gLa0B3FgzmlbzdEXRKSFA1gLNkTVGdKNonWcU4zFng7ut
         5KfQ==
X-Forwarded-Encrypted: i=1; AL+hErEQQb0bx5D73ZF8L8viHQG1qqEgU9ZC4TK/E7ise4zkCVQVR8p+4eH1+HHNSilZ6AHn7f2BbTbsOg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9F0uQIatX+TvGugpvjiKogm4wxfZB0ccUYMjvyqBQX23gy5MhU
	KUps36lmicN3TFKHs/qcxExB6a0RfgZUetEAWTf5TSriDDs6PU3fYsO9w4kYi4tbhTiMtMVgt2Z
	OExe0J/xgc8SPcu6OgQYAVNK2/pZFFNkzfh0jZptrjNNTIWPucxFOQ9DFX6W6mg==
X-Gm-Gg: AZFdTZcpxwhdkQScXEF9bmp3+t/ZbWdIG6jQCcA7GKyCT9bS0lIHzY/aaL6L+w0EP1u
	blRifuQYrgQQBCs5/1hCx0EbqPgVWpz9Vt95CksGNp6s03EXDFLq85GJxFaa18Ei59Eqn4WTGPf
	jqVqzW9icVP+2PSFP7qG4Nv2mlhDVAXTqsBcZFvav6N3QDf/qeIODPmnKCb13Yk2aA7IhsDlZ6V
	D8rfjpeK1F76t5g0PSb2kJBWCOgUmfZ0ESJKw+F7v4jLNOfEjfl+oEMA+tchiBroE8WGNCidEQE
	Pp3IvmWJG/qB8jfRz8LauATgG8sZHEBbPlLxx90qMGtLJ6+hbuQJCrV895vE2/ZfSanCeVzICJs
	2iMSKTjK7xIAbmxKprqh9+ogxt3Qy+5AyDMq9/W7dl7pNDs4f61eNyYe69SJvMFsTS94GmcDZEQ
	==
X-Received: by 2002:a05:622a:420b:b0:536:6c22:e340 with SMTP id d75a77b69052e-55d6fcfd016mr618860131cf.23.1796035816235;
        Mon, 30 Nov 2026 02:50:16 -0800 (PST)
X-Received: by 2002:a05:622a:420b:b0:536:6c22:e340 with SMTP id d75a77b69052e-55d6fcfd016mr618859801cf.23.1796035815821;
        Mon, 30 Nov 2026 02:50:15 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:15 -0800 (PST)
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
Subject: [PATCH 08/10] arm64: dts: qcom: sm8250: add the Titan camera NoC node
Date: Mon, 30 Nov 2026 12:49:53 +0200
Message-Id: <20261130104955.1288089-9-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX9xSVC86CXJGq
 TGG1LEldaw1o3lhyF25EwHZyKg0QiRJX4y9DMTDSYayFwaudIKRKajMKwO/E8lbzH93cyjD4E9B
 RCbi5T1wWt6Y6//JsfzPP1MG4tL79h/BzKpsxfqrMtKuvB6Oz/bnZ7JlgStv3TKLeae7W5lTsFp
 i1FHEXcLXi93MrY8tXp4JsiHDO+ey8nCeTpm2azSJSOQa1msu7vrd/sf/YqCY/GnzixR9l8YdHh
 vKe+jO5Lo9UCuu0MRwVxcROwzBgL9G+GVNSINWQdoghE54m8d6XddLKghTZMtus+G/b2vw8IosO
 fGgpfFJF1oC2EfszHonQhfEkCJSwtJ8dnlKWV3gE3okMNAhERweFIdPO8eOum5vNHDtOdca/RBQ
 wNP6mEOSHEy5qx8M0Mpcd+rVbiOG/6jgO1v9Rgu2I4eoytqufhgO4peoSdF1dJ7/3p7hpHQGKEQ
 6MCiTS8OJTcFaJjaV/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX2ei86cIh5MDz
 /NsuySCiuOJsCdd3xQ1M/AI8MtJrx664E32AhcRAR4cbqH4G5to5OXGq6mTAAIvaN6f5PdD6ZKg
 0Ku8ry02AZXcAqwv8M3XPe0C9aJ5G7A=
X-Proofpoint-ORIG-GUID: jWnRAdGnAOgm_n6DlcIPC_MCcpb8Mdko
X-Proofpoint-GUID: jWnRAdGnAOgm_n6DlcIPC_MCcpb8Mdko
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d54e9 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=ZJnJxNgLRSob-3d0ZNgA:9 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..798aaa39eb33 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4407,6 +4407,55 @@ videocc: clock-controller@abf0000 {
 			#power-domain-cells = <1>;
 		};
 
+		camnoc: interconnect@ac42000 {
+			compatible = "qcom,sm8250-cam-icc";
+			reg = <0 0x0ac42000 0 0x8000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "iface",
+				      "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "slow_ahb_src",
+				      "cpas_ahb",
+				      "core_ahb",
+				      "camnoc_axi";
+
+			power-domains = <&camcc TITAN_TOP_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>;
+			power-domain-names = "top", "mmcx";
+
+			operating-points-v2 = <&camnoc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_AMPSS_M0 0 &config_noc SLAVE_CAMERA_CFG 0>,
+					<&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI_CH0 0>,
+					<&mmss_noc MASTER_CAMNOC_SF 0 &mc_virt SLAVE_EBI_CH0 0>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			camnoc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+			};
+		};
+
 		cci0: cci@ac4f000 {
 			compatible = "qcom,sm8250-cci", "qcom,msm8996-cci";
 			#address-cells = <1>;
-- 
2.25.1

