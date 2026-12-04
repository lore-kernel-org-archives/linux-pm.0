Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370843;
	b=C7Z7ORleNHgoO1JC9nbF/3svmMsvyXQNuYY0D6j4DrI1ZhBGMHdqHD+dzjTOa+riWlIl
	 v9YfCHQqvh5YTxpPRjEY/IttYsBAkPyvGbELB329IWVFX3gmaShk2uaV/aVuf1YAzurjN
	 Y0LjhbNpfTnhuyzKax25ipfNXehvHUK2aBExE6cA4Mk0ua8JyYBmwkwfvpG29m2Lnfbif
	 jA0H9m7+VdDHTt4Jmg/WPhxTfI8pNEASHNsMFDLV3fawXohCqIHDXYzDvGxizO/whVY/x
	 jXmhCo+C0VPZHnoUeqYhlxPADqilLV2Up5WrUEnn0qAH3pOY69myKNF/VQXTgmbu9ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Nqk1AK56p7WyvSp3guswzCwGFAIGdiseRsn0GuJ3gng=;
	b=yIdgfpJ0nX5VS9cq7tKd5xJXMw0S9x7gco64f83X/lm10T/Vj8lCv1v9i+0mRfc8q5bp
	 hmbflxKc5SnWD2htFb6559b7dojyJt8e8C67csKhyV74vcBSwENXtL4lClbvXMUFFZlZL
	 oEC7suSX2sWS1SmL3zrxXM7KLnnNir/Rsj7fjD9l4sXz3Qu5Gi5mrekXEA6VnFT9gG6z/
	 Oaa3ncU31NtRB9gZVarMbDUEMF1kbItyM7746/V0CAp3NR7ZFIurHf/2J80pxggnX+9/6
	 ph6GEPFynTyGlb6ByHkpDmgPNFDGlb/tAo0YeRfUtFtGwx6pdA0kEmYha93m6xzf/Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwxXB2df;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hy7tNo2M;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B147460A260E
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 07:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B147460A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PwxXB2df;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hy7tNo2M
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GUuM1975002
	for <linux-pm@vger.kernel.org>; Fri, 4 Dec 2026 07:54:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Nqk1AK56p7W
	yvSp3guswzCwGFAIGdiseRsn0GuJ3gng=; b=PwxXB2dfeYFPSLWHZ3pTBe+myD8
	E71khtht6BJh8cIOeHZE7Lah5DfrOrtkX9caetxS307zMB54cp/+Rd3AxcryLPEb
	Usqz2V/Ncx7/R0B98/4qHonebiifwyEjLF/NsXW62mirLyiUdnjW5Vz0TPxp+OMC
	0Ep7YCWDdDHAa0nZ2YkjeLM7bi7pKTA6CXKR/PdGziYLzn7DdS1jsWr/It2QJ+v9
	gr3s/+TiWjOm6agO72VgwAqzLqPOX8IBvhbM0fM/WHPxNNqhJ/ndpFp7NQJGHnQj
	bIqgDkiX5pnTbm7gWh56GvtW/g/EXcnBku7sNYuX/+62fLnWb8UJX8vkMIA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r0egv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 04 Dec 2026 07:54:01 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e0ee0db35so465344241.2
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 23:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370841; x=1796975641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nqk1AK56p7WyvSp3guswzCwGFAIGdiseRsn0GuJ3gng=;
        b=Hy7tNo2MWCike+2PIASvu/y+5jMMgxlj3tA2y3pUoA+SWNK5WbRFNtwN6CHEOSdfgl
         7y1A0kSE6ThjlmHVKk5UrjxIXVGeTwLcWjn0YHCnRpQPQ96R0ZyLXkVfsWEkEbZaNazy
         1j/mVDu3bnsJkFnMFbIhAg/UMSGCJwHN8j7lMQh590zn+FZRDpntTAomK45oPwxV4vBx
         XdJ/lt2IjQ9e6tBRGMNHJGnIs4JuJ6dqE1rXi7VP92mkj5gmvfvoMA6gbhSfIj470Xzc
         ErVD8uFNvwptLQqs/n/tHTLB5dJwn6/vdXR954L15gh2w4D7Nih7+jamhTZrbypJEHO1
         bsLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370841; x=1796975641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nqk1AK56p7WyvSp3guswzCwGFAIGdiseRsn0GuJ3gng=;
        b=KMaXRVAQzOBEROJjXvorygfgzhEr6iciVL+VqpuJNwbFUdPXa0y/azzqJj/fzMFd6W
         w3mzidoex1BVJFiMKMYTvslZ81qFeNdlf/HV+7WDLkZ8EgEpTwjBoTcZx6GqIwuNY02J
         rlyw9Y1bIJRODo2hL7UwQJXa1hWQ+c9nIM9UeoEwxklL2SblSKZ1avMvVZV+1mV0gVDQ
         9D+0sBuhiSjCcAjB1pCNnwzS68ugFLFu34TU2mWPQAaWh4KRMNurJ9K9nkNa6DNKMned
         yuWTGuSUf3ee1fb/G3DztavcUWc8NUgrTS69aXtfaA3s1J3qv3NEY3s+uhPSNl2Om311
         xRUA==
X-Forwarded-Encrypted: i=1; AL+hErEi2ZS9GGQZPYmnuao5SYghkjM8hZevrZnjwZAlm4QdtVIsLXZe5lKoowuTvREO41f/omC3p48kyQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8tPlYZDtnOpD8oO6659ju0BQrJXsMCIX7YUCNXWt7uaVDPqbOB
	S3dB+NkVBFtkIHYvFQa1j9d7yccfeauedbeO6Mq1vac1rJYiUiYZj6MHXKxOCtfmxuTa7Otpr+P
	mypv4Wljhs5THEAidq/JJtcQVqHYSmmiQKtt9QH+PF4znsMex2DGuOUifHS/9Mw==
X-Gm-Gg: AZFdTZfaJXt8CnM1xT3IoxaPKOzbRctn3lQPHhMvQ2fjtX1qRfyUhIxBZpm8kOj4kR3
	n8wUXv+N19aJWm7ZHtBPIQkKlvVKE/p+tVwEzzHilwW1e4DlDeVO6UXZ752/0f1HQYUMV9385OH
	F5u/q3d2IeYGmXZu2kNIFXLUfDs3hSbCgQ8MFtKhOpidldPeVXoLAIrPa6r1rNjJf1itTm5wRYS
	fEpT8+xCj2N2h0xZJQXEYXUzzuDsTWJk8jSZYbeS/VKuhastpr/L56sYsWMKMbW7NOf/N+vp1c+
	rElcmn/kIyqIJLCWewoFF5UonqalSMs232YLyAwPlfqnrLpiwFB1rEfn04PdxSvSoQe2p3btdHA
	D1dJn1U51ybyTGODrAzXN4xlL6CboLBxwFBDExKkoG+Ml2uITfvecSSNgtlliJy+ZXAkC3kka
X-Received: by 2002:a05:6102:1481:b0:7d6:3d9a:4da2 with SMTP id ada2fe7eead31-7daec8184cfmr838502137.26.1796370840956;
        Thu, 03 Dec 2026 23:54:00 -0800 (PST)
X-Received: by 2002:a05:6102:1481:b0:7d6:3d9a:4da2 with SMTP id ada2fe7eead31-7daec8184cfmr838494137.26.1796370840556;
        Thu, 03 Dec 2026 23:54:00 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:59 -0800 (PST)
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
Subject: [PATCH v2 08/10] arm64: dts: qcom: sm8250: add the Titan camera NoC node
Date: Fri,  4 Dec 2026 09:53:37 +0200
Message-Id: <20261204075339.4077387-9-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX9dbRQ0BWn5jP
 BZixDU4HWkU6PBrzCTNu015XJ+Jfnux8843cn3wQFrNnu6sC06dgslH3gip9VqE1uWvmT5Ksoc2
 ZfoK0fERfPhj1diEqXJh57lbQBgKjH9L28kmK+Yzi4nGXglwlbuHbJfh2dyFJ91gJPH+WG6ZBtW
 dg98IlECgdOYuMxKKSTIjXdkUQN/TtDfOVsJvryI9q77M6hQo0FKc9RWE+7UpzquiJXdK8/+/tK
 JKrfepjLWUOLyfzPDc0Ha2cZqfdAC5vqd4DS3WzO/urzMt0vmrur9wyxqBwtgaoakwg68cTta3J
 yQwxNv38uOaggDvjNCMU2la6munQ0cWFGoebok13ceOCmphg7REXFzJnAeCwGlG1bkLXlOPVrJ+
 /SJi5x0MN5Ftyt5zwx1nzwf+LVZWwCLdrUAcXbFMjfe3tIAQb3l4NJ2LWcGFpC22nFCAmf1ozVB
 XHKy7Tn8BhO428UF92g==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b127199 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Hf3ziJuzjxKbxx8xgMMA:9 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: R4JNqK0eAaDdWL1c-THGc0wqa9pKBe99
X-Proofpoint-GUID: R4JNqK0eAaDdWL1c-THGc0wqa9pKBe99
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX/b87Evpuaxqu
 c+1sVbXCa3Hsbam47tTZo2SqGPU+60o8ptgfGl5l3lcm/ER+Sv2hKhCQATtJpZZb3YnAaQylLED
 +p2sQLbYh8Wt5K0JaW4w3Cc9O8YRdeY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040031

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..a8ed6d9847b1 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4407,6 +4407,56 @@ videocc: clock-controller@abf0000 {
 			#power-domain-cells = <1>;
 		};
 
+		cam_icc: interconnect@ac42000 {
+			compatible = "qcom,sm8250-cam-icc";
+			reg = <0 0x0ac42000 0 0x8000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "iface",
+				      "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "cpas_ahb",
+				      "core_ahb",
+				      "camnoc_axi";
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

