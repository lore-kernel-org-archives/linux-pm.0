Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603452;
	b=WpDV4aOpjH1DJZXpAkIj/kjX8dFFpD78E9cAjpzfxGbGPHFQIvppELNaxchA/1/wstj9
	 Y+sdk57M/XLDrVvrB3oke/IjrihDIbq6MWZi0efD02rcO3R/6hyfLp+yX9W3mm6+T0Oh4
	 0MqNxze6CQgZJBLz/MexbmYbS1v3wLgWTWZw/zNXquB73C/7MthjjKUKLgGbDd3NzgGcU
	 wbQt3WcDNKk6nS4sMqT6ApDjLgosnYkRLm/U45Af/s3Ihsmy2Bkf/G83jQNyqGguInb1b
	 FTcIt4lqcgbDvXoMDjzUtnAUtD/Xv3mhI10Uo2aCJm/uYLUNwP/JZ15tcZ2bjTEZZGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zJ20h22hvR0Tly+fWopVoxsfZlnFCr3drDSEI0jpipg=;
	b=znr4gJsv2v6sC2YdJetqwA3bqQyv+3xmNgnNHyRWtkS/uDkrUS2iYLgCwy66gvBQ6u+v
	 usF32bqbkQsGDNNLaVj8YUNL8bggYr4zi5LG5DuQmCHF1zZq250TgSXLZuIHSNRBckHrO
	 ZvZYU6iGr4qTVVepH7yrg5obwzjKKtCojXjt+jCczllB9EM0jVBON1RhdepV07DdM9Agh
	 JMC5hP22//Gan9Pn+uvQvc4DPfJovzVcikMKowk8Wby/S0JG0Qdh5qkyFz0z2PRG81b+3
	 W4ufiZdgyd8IkSQjZuxUSKPG0sU+9JxxbwFaEzDI6PM+I9M4ZJjOSJduAoSTYiaX18A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W4Ngl9AO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gagbTQw7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC9E60A260F
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CC9E60A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W4Ngl9AO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gagbTQw7
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbLPA303812
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=zJ20h22hvR0
	Tly+fWopVoxsfZlnFCr3drDSEI0jpipg=; b=W4Ngl9AOsi+eMbo5SXu49ty9Rqk
	xtDLr4Vgljzv+bmH2hpYEc/PzFAAc0Jsk9GLE6G02g2sAdA3hDj9wS0pS+fkV0m+
	ytCpFYzoZGv5pvEIFK/0lYu0WmYDCfL+1Wvwu1Fyou1ANRQMkfLVYQk7hxCEnio7
	maurLJe8SK+9mPdROyf95cp4O6TIDETkenfcE6SHjXr0m6L17rkvUq6x8rTU9o9d
	mmsBJDHboWcK0odDsl/NchhH/SoMAJWHvB/727r8H1yaygHNezdyKHvuS82Zm4vV
	9dkolLUSETq1gUZi/wsR/n/wmJHAAaVmk8a0JWUg1i3+JLNcFNqxNlr7eVw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e0bjv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:31 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9a193c88deaso267100241.2
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 06:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603450; x=1798208250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJ20h22hvR0Tly+fWopVoxsfZlnFCr3drDSEI0jpipg=;
        b=gagbTQw7CisMnapJH1srjZiHVWlqaOBPEtyFxtM5+m2HTZBrw5XIlFjuo5jAaP1qmk
         zkpG+7Gk+pBCeGq+tce96Bt4TTG21tuuMkUAYbQxbHkhpADU9bxY3cra52to+n24kao2
         gzRgHflSfdfeIBRLI6WZgvluvMreS0J260Yx36sXmZ2/hWB1TmNVa9Kc7ZHVl8BQN2Kx
         UrMOrIGo7KENjzK2D3SmI7Emh7rpuOvUCCJZgHT0spqiZZVP4RvaJ4NC+rmrp/UA4LlJ
         Kn4DaqZFqvfjeu2x6l1HWLarCBkcZ/1sLZUiPZx29axOp0k7PHqn9zcD6NdPdJ1Ht6ou
         /ecg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603450; x=1798208250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zJ20h22hvR0Tly+fWopVoxsfZlnFCr3drDSEI0jpipg=;
        b=wP+ibifGghgd/jhirwHU1zT1nVztdRjNQxRA/kc+8WCCb4cASH6fY7VD8LTMcSDIKe
         rPcGrc1LBFueTkPf9L8fT4l1cpz/NONJfshJbKQF14ZSkf8rRmKgAqmRKDuAyo89wLWc
         PepOWsPttpObwlPkrPmIpwKKMLbPeAJdEXmKKu1DnfXUiG6FjeXbeXN8zFP4rM2wD79n
         InlZruy6ewsU9BTBEkMrNaQ/Pwhyu/cERqHSfg/OWnBa0a+iDHEg+tmaWpm7qqoo1dvG
         NGwKpFEj7p/lEts92gUHiUd7jQ8TVIGkteYcN1cF9jM4ZI8vnaV8U9bO6x2Bj1RcUlV0
         JHVg==
X-Forwarded-Encrypted: i=1; AL+hErFClPy10/QzL0mgBRZmOzSarG6+kZSJX5JmQxWQfvwBgrpr7Q5q+MU/VEnKOVCcBhuHmhaDQwc5dQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEB4m4wRwg0fWIxdQ1TdwE113vo9bfnWnh8k44a1DnmTa2ODq8m
	erOqnyQEjeHJ/O7CesjD8xoHaHiVF/NsBucjHApTQYgLxi6fZqPy3KQ8BsYHMdRO2PJnwHFZeUc
	rfjkNcHVrGcaZH1MGtvEzFQL7nNbgHDbOUTHe5+e5VSiniIM9M2/hSvSQzhcKgw==
X-Gm-Gg: AZFdTZcV9PSsrNaWRIq6COncVO+3BSrwSpc/sUtiKiovicbu3NCfeMc9b7grfll2PGu
	JuE0Q3zrETp2vqp2wBNCxdtu8S7YqxaCDkYdDZHLYGX2tOvSKCphcpSYdlpizFZW1MMxXySFpEP
	b+ITQ0iz4/CD3GcJ+bA5nj+1tw8+hKxPHRpZ2+83bRw+Qd9YWGDN5lWXVhTR21J1miqNvdzo1iR
	YzKDvRLo2fo5gItGijRBylCTKtA3sG6PAZ23elVKSzKxO5jiY3ne4Qyf6Ah1QiSK1AeViSU8oVu
	UNG5svqaHTVkrr5sQOvaVPrlzpzkBng+BgnHCLIefsEDR//GQZayitloUUhd75kNx4LD6rFpkyv
	4DwCAaHOLArMIqNRJQINt80fPCX2Jywgi03RtnxwCNQx92OA6hNQh/j1AslWPvpMzM3cdbf6zhZ
	TpsqGXytFl
X-Received: by 2002:a05:6102:5347:b0:7db:320c:8f1d with SMTP id ada2fe7eead31-7dd6c1c1bcfmr2477129137.20.1797603450476;
        Fri, 18 Dec 2026 06:17:30 -0800 (PST)
X-Received: by 2002:a05:6102:5347:b0:7db:320c:8f1d with SMTP id ada2fe7eead31-7dd6c1c1bcfmr2477097137.20.1797603450025;
        Fri, 18 Dec 2026 06:17:30 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:29 -0800 (PST)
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
Subject: [PATCH v3 10/10] arm64: dts: qcom: sa8775p: add the Titan camera NoC node
Date: Fri, 18 Dec 2026 16:17:04 +0200
Message-Id: <20261218141704.3506896-11-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b25407b cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=_uaRI-vO2fFeZr6nDEYA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: Z5kfEJGIOIVAlDP5bvy14Mt4wJs8IRWn
X-Proofpoint-ORIG-GUID: Z5kfEJGIOIVAlDP5bvy14Mt4wJs8IRWn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX1goEGXdPyA0T
 9dKyg973IZTerwc5Ya3WIKkDotDR1C11qbdgyOsbHWn6tU2q3gVdfCsDXovVUTjBsd9LuLT3aS5
 u2Ka3kLgDHK6I3xJ2oqJrNUOZt9WOuym4pUTMZh/IzGtWoAo/b5WePRAvlwWWKoTJW47DdI4e+7
 M0zamVlsbUJq9IFfb0NJrO05TQ3GcnMnAcuoJLeQHr69kSDRpxp4LVYHNL4PoERDnJEyocRsDTw
 pYjXsu7+/TWSoIoW/TzBvTB4hleqOAWgWLxiGuVjvQAzkjEwGO4dKgGFm9TEndNYwOM51yqe1hW
 uRZo7Worq7iTppcFXg0YDtL4dzz0cT44xSlZndIaib4fawx4dTWuGrGjcjT4Pt+UfsrhRc7gUAv
 YzRpJ3s5Ezx0/OUDXTOf5XgF/mVM43D6hIGjXWxi0D5EAN9+IVUlW+sLJK1f2yopZw27pCGrq/I
 +0IlctFqccrctXe87JA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX8TKXwQCL1dYb
 u6eaPxMa3M9V1Jv4sEg+0T/TD65nBKiiuUIxdtkIWliZmmPrTulPzfFag6xbQOF/coTRT93Ocly
 LyK/XQYVbLZFCD3BM2YiPoN9sxHPOpI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180056

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

The node is disabled by default.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..83f0e9c84fa0 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -2001,6 +2001,45 @@ videocc: clock-controller@abf0000 {
 		#power-domain-cells = <1>;
 	};
 
+	cam_icc: interconnect@ac1a000 {
+		compatible = "qcom,sa8775p-camicc";
+		reg = <0x0 0x0ac1a000 0x0 0x9400>;
+
+		interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+		clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+			 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+		clock-names = "ahb",
+			      "axi";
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
+		status = "disabled";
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

