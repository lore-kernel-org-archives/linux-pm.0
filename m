Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603448;
	b=dBda7eVHAdhZnug5Y7j/mA6ZUr5XXvtjHka71SP69uH3wVgVrZZEr7B1GJth6kOXRwn+
	 jmG+v/SiqrsHAxGguFGWq6KzPvQN0HhvKIMd2kzDn0zVcrLY2douQUOhr60BEhsCJvhKg
	 Z29/mU4jhDankAtEFF+AJQN9LCk1/UMBbpJWNQRyuI5Po8CSVo2jFyasszjMM3FEU2INn
	 Oz7R9iP9hu53imidzhbrkxCSr2gfBaM70LIVXb1mAB4MP88bY9Xn61dY+pzhl/QZxpz9P
	 fP1pWNJ8j7gUKFOTPWegJrMnizzNYPTDKwxdUVDisPrN5Ik44glOtQGsyUFp/c3RkPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603448;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YFqb2yHmJht92o0d6nvykLLGUiR24GpBOglq9EWIeQA=;
	b=VufzfC9jBr2TrudZ2RW/RPmZxNemetkZJl3Jqt4z3RpWMTEh2/AZNZRzDqJcqF0gk5A8
	 PeMwxCUdlaqhLvJLH2s7TbK8GKJznLmqOBdOK920apx3IHW3P7d0VNqzx/1TOOwQ0B1US
	 Mb1JA73E01M44Lk+KCO2ShCZauD6RNTmAC0jrnmCzBiOJzZoanYNoqtXP7noAGKXv4sR2
	 K0EgOiyBxAegMMzuhOJR7ah0dDag/N3drfNz6eB9b0WcXo/zQRt2r0Sr/1qcUkKzj3tUF
	 18Q+tpO+YC300x37vR6OYDHQG6uHcyZk4TSNAoVgSdE8c5GiLeYZEy7P4nGh9uetzYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CLuRwHpX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdpk+HP8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9035D60A2601
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9035D60A2601
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CLuRwHpX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdpk+HP8
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfr5q2075057
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=YFqb2yHmJht
	92o0d6nvykLLGUiR24GpBOglq9EWIeQA=; b=CLuRwHpXR8OJVr75tXATCjcHRWU
	8gORPChnHtX4CxWns1NbnIIJ8+5vv/NsytlJ/tYG+XMi2p5F9G6Dg3gXVbMQgZfL
	rFYevvZ5tz1sN9GzdvTGKid11XAz+3mphZtmF+Vb4Md3tWnXnePVVym1CGPfYQwG
	RhcagFxjJPHWjfrPDmguJzlM9rl1ppLkbTIl9kB12op97L2Qfi7teYAt/8laSHpP
	KYCw6p/2aresHS1oCqtRcF8uBQCRy2iOI/u4+wWxD/15a2uD63j6Yot4arroiCSP
	ylLWbO70vXUWVRt4GcX1BaSch60s1OlKFvPlCQeHI4x4b1k2Rprwtw/mWHA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5aqds-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 14:17:26 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9905fc56b60so569203241.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 06:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797603446; x=1798208246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YFqb2yHmJht92o0d6nvykLLGUiR24GpBOglq9EWIeQA=;
        b=hdpk+HP8YSwkiSvioIcFHop7+U9aqX3W3ksXg9NWCjMYVEryEqQ1vaD5m7svc6uT78
         8uj3vGKHYYi6cpH5zRjw8EaKvw8VtZVPolrc8HBaNH1flKazrqjGXNI1dmR/UGATCSzn
         IOXU9BsZyKynqgwSj3r6lviYEZJlk8/ZYFLOmdB6p5cr/PPweBnNWM7G/vbUW7M8KWlv
         fpBCEjog4gf/8tafyw051bRU7uI+YKYvZfaRGCHiPblYdBs9DDawZmW0XpiAL8WhflMk
         Y7+NFGfAaOhMdAxiDGl5jt3v4+I014Pz98XbMmXrT/kplOP8/tE4yyimjv9uwBTQ3XFV
         z5xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603446; x=1798208246;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YFqb2yHmJht92o0d6nvykLLGUiR24GpBOglq9EWIeQA=;
        b=cgUNS/VzqqivA8Gqn1Mltqu7ifyY0i+ZwKN7dJl5+j6mFE3x9ojWvqEgiAK9t26875
         l4f0sjvwNshJ4sG8tiUPGuhMGcW/uTjVUeCJUFLxqjqojGbnLS+U84gBTx37wP0eHiBZ
         j/AVCevZADSwTRIDgXkStpfP7Xn4dzZmp16VFO31TPO1JCnuDJWxEVkxM0KwoBRNSJY7
         wTheXWuYc6IZmuJQlOrpcRf9CDl7y8BkxXdh65USDlPrp53MGHR3BWsa2Wa+MK0QnKhz
         fqV3UN+bsZCund3GylPLu7uP5t/eQNLv1Io/v1PI6X0rlaT0Gg43331TyDWv0sXLj6+K
         U6kw==
X-Forwarded-Encrypted: i=1; AL+hErFcAUWvvMp9q0mbnt9P+VPKOqP/b620mQ7xrAPGzEc5pj48e5z5YCBA+PyxTNJCQKSmiu14DoYoBQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFucOXbedmgHmGuOFuOqVMKCq19y4htQQZJn3yrXl23RnYrQCMD
	anPMcHTtjfvBJbTogFx3tyQoKoCa5SELTiXcuWDbkVZmLX+fPvx9IPN64HtYNtshA0W42uDaRX+
	Uva2h97WmzTQdpTlm+J7gtMYrceuPp5ac/SgXnRbyn5ode5MHHNr0/hIwH/5Vvw==
X-Gm-Gg: AZFdTZe3yI//2yXpNY31IXQA/0n8X/C/B/kBYT1lm/i6u/zCNTjQl80fuDHOydLOe5x
	AYCDaI1v66FxC6ib1ZpVLGUHZemkJFMHiPh5yWpidf9gCYi1wNb8uYEzp/j8vN7MHZoY5/mqRj0
	90g09toVj34eLmsVmRe7v0GceYs9vuqyubi601K/GbobTtlu4CTTtSd2hr5NmEycSnjzhmIut/x
	zHM0Av3Nosy/Z0li2eeB3+tw81OxeMF8VlJp3GFykjz+AnR5r+BJ5D2HJIdgHO/YsRXeaYj2nZP
	DrbEYrMKNWK2mpxyg2bnyS2TU0rOp4oY02NgcZPtZBW2PzKJCPuUH+AUpohhzbHBRozTYi2D3Ss
	u0IzdNLXjx7zDKS1f/y9jHDMYN/UbH9Vlqkd80FeSAA9EEelsJuFzY5Y9MOSQeyVtOd50yOwyWP
	kYAlJ5G6tM
X-Received: by 2002:a05:6102:a4f:b0:7d2:7707:e6ce with SMTP id ada2fe7eead31-7dd8afb381emr10841137.9.1797603445887;
        Fri, 18 Dec 2026 06:17:25 -0800 (PST)
X-Received: by 2002:a05:6102:a4f:b0:7d2:7707:e6ce with SMTP id ada2fe7eead31-7dd8afb381emr10826137.9.1797603445480;
        Fri, 18 Dec 2026 06:17:25 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm11700015f8f.55.2026.12.18.06.17.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:17:24 -0800 (PST)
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
Subject: [PATCH v3 08/10] arm64: dts: qcom: sm8250: add the Titan camera NoC node
Date: Fri, 18 Dec 2026 16:17:02 +0200
Message-Id: <20261218141704.3506896-9-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfXyDI6iuM63CQN
 jYZkCh602gM5p08dH4N76jGdJjosoOZb0TWKduZc5oZqKZ4s4dyy4o3wJVBc76bzTx48YB/PmJG
 qOPmPrgSmtC3jY4C3MwOb9PcLxNMqIIz8zuOToG1Y6UPApo0m473qOiHqsPMZV0zFUkGD4wADbi
 RlR1yUhd1rjyAdSDsb5XYeK7oFknSzVzJRAYI212AVDv+BeAeJjNwjn5C6CcAXtZuAl9KnNCof1
 H+df8YieqnVFGtqxV76+ZUTi18ZMga/QJKgB2FTk5fWtEo8zEJHjUmgAyZOmP0nUXswmWfKlMWr
 GWS9VdyX1+B8D6+vdL8nTaG3AMt0hoFMexCHyro11EmZuPlH8sCUsA099hZHH5nt1LjBZuawIjs
 EGDTv94S0Ka7WAIRe7Zf3ClUbdxcw1ivMe8juZXQqDWPmxoHbghdtJRD39fPLopDNn9MBfAq41O
 umYIl1Yx6l/vm/zF8Kg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NiBTYWx0ZWRfX06MIjmGXrm6S
 3lhDdFgB/aiMQ5xlklEpfgHDA8WCAKdIdeiUlMDUogv3E1GxHm2fNVJY4tQ+DVqClIzHTmqebVz
 laKG9ivNkL7bBqm2NB6LPGJjnUZhXFs=
X-Proofpoint-ORIG-GUID: VC_uWV5p6S3otSl-HOJAr9mlKkT7eYCy
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b254076 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Hf3ziJuzjxKbxx8xgMMA:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: VC_uWV5p6S3otSl-HOJAr9mlKkT7eYCy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180056

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

The node is disabled by default.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 44 ++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..85f7ac2de269 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4407,6 +4407,50 @@ videocc: clock-controller@abf0000 {
 			#power-domain-cells = <1>;
 		};
 
+		cam_icc: interconnect@ac42000 {
+			compatible = "qcom,sm8250-camicc";
+			reg = <0 0x0ac42000 0 0x8000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "ahb",
+				      "axi";
+
+			power-domains = <&camcc TITAN_TOP_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>;
+			power-domain-names = "top", "mmcx";
+
+			operating-points-v2 = <&cam_icc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ALWAYS
+					 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			status = "disabled";
+
+			cam_icc_opp_table: opp-table {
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
2.34.1

