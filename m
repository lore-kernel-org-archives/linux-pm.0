Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477236;
	b=LvoUkXd8irL1ImnkOE2KitVzBau1S1TYvVpNaFYuAINhgQtGjhVgino8MZ2EaCsDL/I6
	 XvdkWZoyOwLB3LJEw/AKjESf+MH3Qbd/o47G5pw1NORjGt0l5Cpt4a+YrNb0zdxH0FaH7
	 iXMJWmtTU3+Mq4gmJQ3psr5A72ptbSJs7wtbRnjDwGyTZGdGIO8zlNpRHvnSWkAd6OoOL
	 DwYl5rjOTBT73aXzlPB7mBsuRpFJq8Ptl3SZxOEuI5KW4QMGFpKfo4k8EXVZLYBOCLFYu
	 9Fw9XVZON69Pr+Mq2Nsl9S1rG0MyQhC8G0vxTY72uBfXY4qzE4Z8IwPX9RparRjFGcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u/dZQivBkg5HfmxNz9yUJAANLgNLbxlXlPa+OQy4/Do=;
	b=cjY6eaTrXhs8OMHsd3Q2wUfIDoLgpSHSaeg+/xqzrkSD3TNwcd8FzJNdXs02p8ops2H5
	 7DQmpb4T8ct61wq6+6WcJZ2CjEKVzuygwJ4h/0aYNyNWLoDj+15RDFnUfi3Ho9C3wM8WU
	 FEHfu2/3AjRSE9ZdkHZPRerUKaFPPpjJFxKf9R+k4jMwnMJJ0oHSoFgBiIj67Kz5qLT5O
	 c6M7hIrXEAKBgvjmTEsxkUA0vkQJjR5jw/P1IFbQS+20vTj2x2VZtlBebZSwAHENwPzK/
	 NISE7/9tvbQ0bgcgP9zhhYvodRyohoLVzg6CVvwVTPz5OLtGe1NOWTt/mT9ks+uTvoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIgR7+of;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AMJ5p7rs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CD7606A31D
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60CD7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PIgR7+of;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AMJ5p7rs
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNuVwR2547101
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:13:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u/dZQivBkg5HfmxNz9yUJAANLgNLbxlXlPa+OQy4/Do=; b=PIgR7+ofAKIKeInW
	Q2pr4C0FgkKoxPWBg+Qnc0jYTfFtw4TjvYIqgZU62PoUXyI8hQkBY5ALbev1pwop
	hW81Zd4d8FRlLLr23Az7dxXal+vumsobIuFJJ4koh4Z4KK52w6Cxezmdh3mudvNM
	e4KuPgqm2OWi5g88O+6T08Euw1Uu4af0/Wfy1Kj0Dg1eNZ1+Z1N812eMNemGOswF
	A0LL2Cyg/a5wMPZsJFTRlmLgpf83pMwTBcpZcOHtlE09n8xsQbJBvJg6swx0hFPa
	R2FgbDVlM3VjzB56qMVhANgLOQVhhxBgDZemFNFCJou9bIuwdqNuHbS4RRJKL6lV
	uehFtQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c9sf0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:13:55 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b0b5cdadfso76414585a.1
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 19:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797477234; x=1798082034; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u/dZQivBkg5HfmxNz9yUJAANLgNLbxlXlPa+OQy4/Do=;
        b=AMJ5p7rsrCANYeFMKiU/dM0g3qzDFovSOBjRQIEbYsDTFpOzL1xxB4MbEOFBdhS/5c
         5hxfGD6UY7FJwbMDCoA8lZ88aToCnvC/RPaDsB/UeUVshPus56pj1XL2Uqc8miNRWvjv
         MI06Jlt3FgWF6kVLqYL/Y36C+zpWW8SomsAQS5NalDDMil11CnAoazha/bVSIyam8M7I
         uhFrDNFUNjfAdlPHHjW2Ob/xRUT64Q6wGYbJ0gSi+J79AtK+5CTfROi7NO3Zsm7uZ3En
         ojosXjSCu6lPNs4S783OowprLizYtcCiSwLx6P+MTGghtfAyrwYOy+Gauceoe3WEYp61
         R2mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477234; x=1798082034;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u/dZQivBkg5HfmxNz9yUJAANLgNLbxlXlPa+OQy4/Do=;
        b=UrNdeWb1heOiF8Rp89cDGXzIENqTKnvgzz0fL7apdYHzE1E+baEvY2lI0REzD8BBAi
         6dwgY6bJ2PdEt/znPYxVz+Z5aeF8qVR67vp4/rz/L8g1JUFKfCTjaGhsgobmKA+QCuq2
         AGbq1BoRuVMcWrsIxAsNdF8XoYiSFM0aCTyCIFGGlGMeJfkKcvjuKJOoWU/LRsTngCtU
         c30i71qmD32HD16gMvw8hJ32tT4Fh93GjtJgIlxH/XCSfurCehQ4zbDt/ZkFw7BesU9f
         c8c1nr19/5zzi5UzTBq8aVaGEzzfmCnzOOsO3CWcK77cbORIeVb/JxfRbmsfLvx9B4eJ
         CFRg==
X-Forwarded-Encrypted: i=1; AL+hErFF+/I9LYXIqXhhyJGc7pd6m70q8YPOJ7eJATDOKIVkLIbMmyrjtpDQVPOodY7PCdop45p+t+KL0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uF9InYcwsH7JSg9vsXzDeAYJvIeFVR6D44yszITEWB4DTm2YBq2
	rR1sl3dcmnjSZoM6R2N2q96/iD1drpWXLZkb0JdDUWB9BR45QI36XZuFgfRsEHPpuAMQXOzsQe+
	2+Ik/7He/MD00/xgccqrE92EYPG8ghmR+T16gK5aSc49+IpB7VMzvByfR18dJag==
X-Gm-Gg: AZFdTZdn0kjjlBvvfmO8xQc5IX7UkL/io4QFA1UMMHFY55AmaiU0xJT0zXTQai7y1lx
	Aaz/oiKB2xvKuzgKbhnMl73qvTof7OqOnGNtJEuchyRqUKWlFu9gXCAJMEAU5AQGIyrs5y+iwdp
	0JG1kxcygNXScpKrpKq1I8UrBryMX0AKT5luRKiDomhhiDh3x78jr0gv9UmfWu51dYjd30994LE
	DZKL/wkSTm7RLFcfQPYSxnvP0NRmC850cBj6gVUwDW8n9/6nCQ7RZTMJ2hYZ2vr428fMNbxpS+l
	gD1Pd/Am8Ujtd5Q4Gg0VBUFN2GumwH4R2KpnfNASAYLKNj3qw5zqH72fjYp9YrhtMcKd3kp2tqq
	3f+fAp1xYBAtBLFfloeKSUGlFVhRoRwc0xViuhG6Bjr/04yANEdfcUT982d55Y/FLl+OvuY2CO1
	0ciBTLlzoZDKQrCfPvD261w48i8WOpz83fyvD3wLspkU0wvgx93ggi/nWeeIPUjoohS1EmD45E
X-Received: by 2002:a05:620a:4487:b0:94c:6592:238f with SMTP id af79cd13be357-94e6cb8239dmr415694485a.15.1797477234108;
        Wed, 16 Dec 2026 19:13:54 -0800 (PST)
X-Received: by 2002:a05:620a:4487:b0:94c:6592:238f with SMTP id af79cd13be357-94e6cb8239dmr415689485a.15.1797477233565;
        Wed, 16 Dec 2026 19:13:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddbddfasm9815621fa.10.2026.12.16.19.13.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:13:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 05:13:30 +0200
Subject: [PATCH v2 5/6] arm64: dts: qcom: msm8998: add interconnect
 provider nodes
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
Message-Id: <20261217-msm8998-icc-v2-5-b1179274bd6c@oss.qualcomm.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Kanishchev <grenudi@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4452;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lkOLkLJPM15uY0eFM4pKWrY9CVHlfPTlK6CSgF70EyA=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZycKS2ncNBjb8njy4N3efwvHDusfwTl9o0N7MkpjctO
 ZZ13Nq/k9GYhYGRi0FWTJHFp6Blasym5LAPO6bWwwxiZQKZwsDFKQATeRPF/s/karjmt4KSMxLh
 Wg4Ra/dXunelLN3poXg/TNxZ6LnnfwHudm5Ob/Nbq67YTb9aZpOVGJuZ5h23p1By89q5KWwlL3u
 eiZ+WrFpz/3OfzNaYZcm3X3uJTmapO1z7jknAnFnQo9KSe/aLq0mm/WZLw3NzF5jaXQ53vnm6vS
 h2LtNNdhabrJDICgeGoF0ib6fxLPn11ido4c3u7GrhNQ6Xpp/pXPPmQejzE1966mTlVn7dbNG5x
 bb25KV2Ft4pDtNW3wrVnrpAb4p6u7h17J0wt/1JPT7HxW3mX936Y/WVKXarOmQOMH++JF1SMptd
 xVPM1DqNw/nvP3NGx8wte5ledFt3BPPG8agerwtxmdwHAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 3hcbnEptzd0bnB2QBR-Kv3z5EUKH8F2A
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b235373 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=RD5ud31fRjQD-vIedKwA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX9dXdCi20VXMj
 J3OZMglBPNNKvs/f7dEmXNO0g28gtCBKlHg3Z9HjUujquxGTTypcI0usZckJa8QDkCmvqTpM/7Q
 q09YkUYsp4dhEawBTAwuDTnL69PA+ww=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX7s/UOLaW17YI
 d8jvgcXd5VtUExIotjz83IqoYNxVBv3N68uBhMFc0TGo/fo539UHSdMitqgUaXMZWgsrFY4htV9
 PAKamqwQhJm8FbXC9dtzfsr+QHNV+xvqbhzrR/JpmnFr7TuwFvqlYb6cpPfvpPOmEKQNZZUKHqT
 n/NeVjaF2fo1MXFA7nVEGp04qt5I2iS1Fyr7l589/lNwmpr3AMMYartoNqGRDxEqyJqzfKzFvZd
 FFely0nSWa42+ZXgmHJ0PVkn7ODi5OWo8OwnSbK2LrPGOprKl9bZNCxSPed1tEGtAH82X8l2tpl
 v5mN2D6O8fc0/vTIXOe+LGm/sdeEzDo0V7LJ+ddtDSHx/3PWS/Z1OOZz02CiwHeqlVyia1q1Iw4
 XKxAxxlql5/KasaoAtRDQaosbJU1MAjH6Q1SAnJi5Wzb3ADtXPH1ARDpNzlNPt5nvAwscNgmRhN
 cIEQfEvom+oTAvtLkuQ==
X-Proofpoint-ORIG-GUID: 3hcbnEptzd0bnB2QBR-Kv3z5EUKH8F2A
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170012

MSM8998 has an interconnect provider driver, but the SoC device tree
describes none of the NoC devices it binds to, so no bus bandwidth or
NoC clock scaling is possible and every consumer that wants to vote is
left without a provider.

Add the eight NoC nodes.  The AHB MMSS NoC shares its register space
with the MMSS NoC and is described as its child.  The A1NoC and A2NoC
register ranges are shrunk compared to the downstream ones, which
overlap the SMMU and the MMSS NoC respectively.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8998.dtsi | 89 +++++++++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8998.dtsi b/arch/arm64/boot/dts/qcom/msm8998.dtsi
index bd8b69e323e1..3824ebcc5fbf 100644
--- a/arch/arm64/boot/dts/qcom/msm8998.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8998.dtsi
@@ -8,6 +8,7 @@
 #include <dt-bindings/clock/qcom,mmcc-msm8998.h>
 #include <dt-bindings/clock/qcom,rpmcc.h>
 #include <dt-bindings/firmware/qcom,scm.h>
+#include <dt-bindings/interconnect/qcom,msm8998.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
 #include <dt-bindings/gpio/gpio.h>
 
@@ -859,6 +860,13 @@ qusb2_hstx_trim: hstx-trim@23a {
 			};
 		};
 
+		bimc: interconnect@1008300 {
+			compatible = "qcom,msm8998-bimc";
+			reg = <0x01008300 0x77d00>;
+
+			#interconnect-cells = <2>;
+		};
+
 		tsens0: thermal@10ab000 {
 			compatible = "qcom,msm8998-tsens", "qcom,tsens-v2";
 			reg = <0x010ab000 0x1000>, /* TM */
@@ -881,6 +889,42 @@ tsens1: thermal@10ae000 {
 			#thermal-sensor-cells = <1>;
 		};
 
+		cnoc: interconnect@1500000 {
+			compatible = "qcom,msm8998-cnoc";
+			reg = <0x01500000 0x10000>;
+
+			clocks = <&gcc GCC_CFG_NOC_USB3_AXI_CLK>;
+			clock-names = "iface";
+
+			#interconnect-cells = <2>;
+		};
+
+		snoc: interconnect@1620000 {
+			compatible = "qcom,msm8998-snoc";
+			reg = <0x01620000 0x40000>;
+
+			clocks = <&gcc GCC_MMSS_SYS_NOC_AXI_CLK>;
+			clock-names = "iface";
+
+			#interconnect-cells = <2>;
+		};
+
+		a1noc: interconnect@1660000 {
+			compatible = "qcom,msm8998-a1noc";
+			reg = <0x01660000 0x20000>;
+
+			clocks = <&gcc GCC_AGGRE1_UFS_AXI_CLK>,
+				 <&gcc GCC_UFS_AXI_CLK>,
+				 <&gcc GCC_AGGRE1_USB3_AXI_CLK>,
+				 <&gcc GCC_BLSP2_AHB_CLK>;
+			clock-names = "aggre1_ufs_axi",
+				      "ufs_axi",
+				      "usb_axi",
+				      "blsp2_ahb";
+
+			#interconnect-cells = <2>;
+		};
+
 		anoc1_smmu: iommu@1680000 {
 			compatible = "qcom,msm8998-smmu-v2", "qcom,smmu-v2";
 			reg = <0x01680000 0x10000>;
@@ -915,6 +959,43 @@ anoc2_smmu: iommu@16c0000 {
 				<GIC_SPI 465 IRQ_TYPE_EDGE_RISING>;
 		};
 
+		a2noc: interconnect@1700000 {
+			compatible = "qcom,msm8998-a2noc";
+			reg = <0x01700000 0x40000>;
+
+			clocks = <&gcc GCC_SDCC2_AHB_CLK>,
+				 <&gcc GCC_SDCC4_AHB_CLK>,
+				 <&gcc GCC_BLSP1_AHB_CLK>,
+				 <&rpmcc RPM_SMD_IPA_CLK>;
+			clock-names = "sdcc2_ahb",
+				      "sdcc4_ahb",
+				      "blsp1_ahb",
+				      "ipa";
+
+			#interconnect-cells = <2>;
+		};
+
+		mnoc: interconnect@1740000 {
+			compatible = "qcom,msm8998-mnoc";
+			reg = <0x01740000 0x10000>;
+
+			clocks = <&mmcc MNOC_AHB_CLK>,
+				 <&mmcc MNOC_MAXI_CLK>;
+			clock-names = "iface",
+				      "mnoc_bus";
+
+			#interconnect-cells = <2>;
+
+			mnoc_ahb: interconnect {
+				compatible = "qcom,msm8998-mnoc-ahb";
+
+				clocks = <&mmcc AHB_CLK_SRC>;
+				clock-names = "bus";
+
+				#interconnect-cells = <2>;
+			};
+		};
+
 		pcie0: pcie@1c00000 {
 			compatible = "qcom,pcie-msm8998", "qcom,pcie-msm8996";
 			reg = <0x01c00000 0x2000>,
@@ -3181,6 +3262,7 @@ venus: video-codec@cc00000 {
 				 <&mmcc VIDEO_AXI_CLK>,
 				 <&mmcc VIDEO_MAXI_CLK>;
 			clock-names = "core", "iface", "bus", "mbus";
+
 			iommus = <&mmss_smmu 0x400>,
 				 <&mmss_smmu 0x401>,
 				 <&mmss_smmu 0x40a>,
@@ -3290,6 +3372,13 @@ glink-edge {
 			};
 		};
 
+		gnoc: interconnect@17900000 {
+			compatible = "qcom,msm8998-gnoc";
+			reg = <0x17900000 0x10000>;
+
+			#interconnect-cells = <2>;
+		};
+
 		apcs_glb: mailbox@17911000 {
 			compatible = "qcom,msm8998-apcs-hmss-global",
 				     "qcom,msm8994-apcs-kpss-global";

-- 
2.47.3

