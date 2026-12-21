Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835550;
	b=0Fa2Xi2KUzPBV3FVxfZZJFgGQ0FLPqTCIDxo1/femKhRJuiRQI4n0zBU2HPGaNaHpE8P
	 5s+rCCuBRe+htidMdWXived5Uarv/E9qfqIV9JJ+6jrgVsqq0wyKSJgkFDJCJkTr08mWX
	 57VQVmH81d3lXelAS2LIs1nnjizwsE8ugMQVKVwyYvosinRuIIuWiT1OYzisPLkr0ZyKN
	 9NaCtEWTU+U6SirrHPafSC/+4+CNLScR1Trm/jz5+lZEly84fL9ZGly7flUSzwAca4oKm
	 n6qrmGuJBFzPbwFnlJvxTVIwK3xS7/DkQ6/TVfJaP2Ml83qDzfsZxsuP7uwAHX+wlWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=;
	b=k/fj7lPO9iDFlrhA9MnmIy7VE+5s68rEAfNYPjnDP0yg+uh+bMDnpacZ1855rw2NG+zg
	 Jr/TC6vpT3bxa366lUD6K/JYpVJosPRTKUt6JtU9YjiYuMJEw4nK9WC5P9rBCFs3F9mKh
	 4JDDP9RHCwkoizRA/V//uQ8mnss0l+I73ecu2OLyqAbZxb+TN6TvedttYLfEcZdYfE6+s
	 KaQeZeakQeExrFKl/wjXDADPh4vY+q2FonUH+K3XqWKW9RE7NdjWYAMHtcJD3w2+iurS3
	 heEWfx8lGXrgsXw1NPFBTztIE8RaqiLdex/0yzT5m4wBp8GpmZ+DTSjwHj12AGx/UMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZQBvmWR8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0KuxJbx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC01606A333
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 06:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC01606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZQBvmWR8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i0KuxJbx
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6elhp3625204
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 06:45:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=; b=ZQBvmWR8wosB/axV
	Y8AvwmZsdcIJADtZzT7B4bwL4gjrCtz52mSHgM8YKzUXc5fzYkG60feEghugcDRB
	tOOsFebmmzbqjMsGEPfJmv26OxxRmNxU06uuBuTGqACaZvVOm2s17Un6dPhdhZ2k
	aPsPBm4CtAGP0e/99N/D/RqI0vayxKdMJg/r6BA7EDsbcamBs/5aGA7QU6WiGl5K
	iIrLuc25r6+ZxrSqR5SuSAA4SY428jOst9cQsp2sZlC4+bYC9p1hdJiqi/qnUm3i
	DSnZeavD0NyCTOfKFa8M4j1X/EZdyHl7OS0Dn+ZGroomJ7nMgPnIMZ3jez/JZ3+4
	xZ4RMw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ag0gq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 06:45:48 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a9d455ee4so5111878eec.0
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 22:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835548; x=1798440348; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=;
        b=i0KuxJbxFMv1obAJsfPpp++yrWwboHHyoWTRmHQP6rcKtNoonVEY+80SgOedcgyY/g
         Xz6D+uxfAjAxYTpFQ+T0Dmfw/lFyq6PdNV5IUMmKYe9en1+Zr29b/Cs4oKv1+CCLPURz
         r+VhsN3l4kKHUX6wlCfHb37cDqOuguonq4spwjSpifDgtT6u0mWlNylQbE62PQBqtGB0
         8OUaGGtnyKymhi1MBXcyi5Q0wHt/zYcz7B97Fb/1tlF7qxAzIpSHI81sstZqcIH/11Wp
         rDmkyxuefpmp/T+IFiZJ6tRwNU8IeCfmhSjmWqmVteMyAvXFC9V1+OxcI1Nb8quiBxpu
         wduQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835548; x=1798440348;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AlevnnfELV5gtnhT/bUvZsO8NGiIZMa13JHWWNcAut4=;
        b=CivMHSTMIl0HQ8cSlMS8jhNN+6zaVES9aZbEk1/PLZMGfaxLinkwip+Nd3wXiop2cf
         kU9vm2Irol4RuBt2zZVoTIdb3bbeobQKCnOlmUl0hml1d++hFsA2p7DsecZd5eDYgSMR
         1/ucLRvmDFrXttoNTbn7H2pxVFFJjtYnpTDBG8TqtKrDQHUAp5Z4YDDYuEIaK1nWAUN2
         wmklgBTLKnWbz2iGoXTrA3Iwwck0bCAX42iFV96M0L+t9YCpvH5lHUQbOAtGY94CMr8p
         SjhDtz1S911O6fS4DuDbBBnqMAGqUIlYunjphcPGbH2nTwyD+OraBh/RSjOhTYPJz7N8
         Sueg==
X-Forwarded-Encrypted: i=1; AL+hErHQ+7Xa4Lr3cw4CkISaWpiqbq/NgYvG2jjouNVbOtr5hT4/qpj1GNWaI83TcOvHCqlxCDMY2pWopQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGEtd3sxeJ1sFcjC5t0ZEcskWdGmKLgnBgFVJ3OZlj15Kcrv0tn
	mS87oYY/6S0gMEx5MpDgF04VlcxXsr+i49msukmmAlYp5Emyvt7sE9H3wYg7mYxRdkQhXmG0EhP
	66MAlJf1eXhkt05nvXiuyk+JvW6D1QdjDCqyDpu6zP5xODugBfNn4CYmaqaVm3w==
X-Gm-Gg: AZFdTZdN8haaV/UaBkUVi+DWJSB6fG0ixvEVcI1noeiLP1GcA66uo3zjH0qM1Gslg5O
	wtNECPPu9P9b4jogAUJsN4JII3lhf5ALN59AP92+hVYpFvEBSQz1IlXTXVc5XxAXsmwtQNzXULj
	jMmkvgpQyZ1HUH8VmYvd857LKvRrC9MefRaGuWtYr+uN4tF9Drgs7SJaQAGehZbXVzwNflpphkR
	ZICp+Qg4nV46q2VKZcdMOS7iGcs/kqC2GaH69YD44Ytx8omNfeD0eBjWLeGzY/RUki3EcjddsZL
	dUDgInf/tV3GZb6uGPnWLGF0erdMH1C3//m1u12CQaPWIhdVfojall/mlAcQv9YMgKnDnd/Hc7D
	ldO1J+OJgdDIJhdlXex7CxGy0qm4WYw6b1b11CAYn/vghG8scN6OYc/Tu3Pb/Ya+HrzptCejsQ8
	KRs1E46/aQu0flhG+/P2JnLp+2rWjmjCR/B8Jg2VIELn2TkhT27ruasjbakvagCCUuhEZBoxYu+
	4wXU1solpdsim7Eug==
X-Received: by 2002:a05:693c:2387:20b0:38a:a6c8:e5d with SMTP id 5a478bee46e88-38aa6c81094mr4800651eec.3.1797835547838;
        Sun, 20 Dec 2026 22:45:47 -0800 (PST)
X-Received: by 2002:a05:693c:2387:20b0:38a:a6c8:e5d with SMTP id 5a478bee46e88-38aa6c81094mr4800636eec.3.1797835547383;
        Sun, 20 Dec 2026 22:45:47 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:47 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:15:29 +0530
Subject: [PATCH v4 1/3] dt-bindings: interconnect: Add Qualcomm ipq5210
 support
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
Message-Id: <20261221-icc-v4-1-51f95f1f668a@oss.qualcomm.com>
References: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
In-Reply-To: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX84zcUBl7SGpT
 e+PtdPw29x6BrTKZL31pRVcYHUHiVPx2SY70rETPpedDBzZKK9HdeVSY4NvV1n3OySvfUle/xft
 3U4uQlNzl5XZ3SE2WaO+GM4s2fMM4kg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX2tYLz9GG6Def
 JYOcCsmNrQ8qYzI3XiK4FNx2DaJ4Cl3/zMfi6gWMyC8XRvKT8iHSz8TJ6P4vAsAA/yIKiKfwary
 939kx3hync7MYtD+whsHCubSITIoGl8Hd03c4kK/2DTrXp7yd+F3K2rOv8TF7pszcEaWVhaNP3A
 8ibU2wnWX5jzQ9K9jY0dlMZq8iXmcmIwnchsnC/F4xEh6aJXskIcXsNr+GZ7M6XKxyJoO28zhGv
 DQSWKrg9m2lVEHFCxbWpjnyVpBIkhbVrHWgGb0u6yhu0WMYxrFaweR6Yu2PNaWeSUIgomtUEzjg
 q3o1l/yDWVs+5elXQDA7uK/VBn9eW9SgGa6QhmM5/FM2e+VeWUqJXXSiNDNHNpPa8xeaJHZn1vP
 YnRnMIBYCZnjekBD51vj0jaexTc9yr274otfdhvIikNohx2/VW2+JOcTdpDJMgcbbIblhqDAjQ0
 bcKP40Jq5TP6hdo7T6A==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b28cb1c cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LXs94aH5GLyjx-_FEpEA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: 8mmga8SJThVrr8LnzucZWoS2UDGyLRbQ
X-Proofpoint-ORIG-GUID: 8mmga8SJThVrr8LnzucZWoS2UDGyLRbQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

Add master/slave ids for Qualcomm ipq5210 Network-On-Chip
interfaces. This will be used by the gcc-ipq5210 driver
for providing interconnect services using the icc-clk framework.

Acked-by: Georgi Djakov <djakov@kernel.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/include/dt-bindings/interconnect/qcom,ipq5210.h b/include/dt-bindings/interconnect/qcom,ipq5210.h
index 44f8d35a372a..370d7dc7ceb3 100644
--- a/include/dt-bindings/interconnect/qcom,ipq5210.h
+++ b/include/dt-bindings/interconnect/qcom,ipq5210.h
@@ -15,4 +15,15 @@
 #define MASTER_NSSNOC_EIP		6
 #define SLAVE_NSSNOC_EIP		7
 
+#define MASTER_CNOC_PCIE0	0
+#define SLAVE_CNOC_PCIE0	1
+#define MASTER_CNOC_PCIE1	2
+#define SLAVE_CNOC_PCIE1	3
+#define MASTER_SNOC_PCIE0	4
+#define SLAVE_SNOC_PCIE0	5
+#define MASTER_SNOC_PCIE1	6
+#define SLAVE_SNOC_PCIE1	7
+#define MASTER_USB		8
+#define SLAVE_USB		9
+
 #endif /* INTERCONNECT_QCOM_IPQ5210_H */

-- 
2.34.1

