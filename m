Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705352;
	b=BHwl9jaDPxhhk7PmJgrPMWYzbRDOjdsKMA93RA36BxErZDbRi2RNr/12smW/B4o9dfvz
	 fkaiFkWsJnzQaKslHWFKZhD6mvIy9iVRx/UhqLBLUAnZpTBnYA5BOVmb9hm2DwJWegOQo
	 Xb5XYHiqyo/B9WhJf3SrZjKFWHW5zCkVL69KZAAJbMv5NOtpxR9WQDp2GSRMUk3BLsjCM
	 pl7rlD8uWFn2IpMpnmdO7py8VV5ThT9epAfvyhxCNaZIw+GBpk7NUlETQxDHje9Lo/WRV
	 j4GkdTLtha9sfA+DHDhKGejkgiTcR6GaEuGRaTi99xMTrC/J2upZ4lmuH1sQhEHtKNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705352;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=;
	b=5fc3EvxeBxrT8H1QUdFLsv/ItzL8Fr28cfsIAHffdL1qjfq6xm2H3WwN+d9J+vGUYmhZ
	 T3mYtse2LFJnsi2tZLrlygGIJyWxA+gyr+JrGR6ypTwKZZctt9DO5xOaT+huJkKUMrRLj
	 /w1+ab6DGWTvryKyrmzdm7z8COEfBcm0zmuzPl2OR+a91rOoARCG2ao+I0X5QevVMFFax
	 lS9+iJHKEmce604gjMXelZ+zx6jhuetSvPP3/CUrlGV/VNVCLKMNYdayxmseVy2OJdczA
	 1UeeV4pfLm5BWMd3NBc8fXWJXTIlZTtSId2L/1xN8809v0iMKVkeOPugPE7wvXU6FZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nz7BVjjK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwT2nvnq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9B1606A335
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 04:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E9B1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nz7BVjjK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LwT2nvnq
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDU6P3223349
	for <linux-pm@vger.kernel.org>; Tue, 8 Dec 2026 04:49:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=; b=nz7BVjjKSuGmc6tQ
	QJpI45BVa+1heKrNN+TaqeZFqTMXv30T9Z+HH/N9UGw6oCoLY2QGJSX3e3hMOZVr
	XNvFXFceflHCxb3mKFZV3e0S+RYax8DY85RY2fvJl4yliFDlsvQakJaaiwlRFxJT
	3CBpYbBbUXwjbsG+oBcWwuIKYlw24rZUS5HcRrmWRq8Z8xWMvTO3j32Rp2iXcAiO
	R+xA2Tvt0de3Dl6/NmFf8ePi970xLZRXptzzxPF7o8xSCyAK9IeWNiJVrz1qj6lm
	GocEwlFq3RKCiqyw8kBs5BNoRI48hsD1sW3sn1tamo4hR6EHIeXJ8eN5fcwHQyiF
	apIpbw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsm772-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 04:49:11 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so8057016eec.1
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 20:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796705351; x=1797310151; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=;
        b=LwT2nvnqh/eN5+910zfGmACRhsPLXBpFMZ3W8sW6Khb/uop/mJg6NL6L0EfslvGIio
         fq5JSnDEGEvB3pO4NFg1neaic9yRPGk+usZhbwMC5xPV0Hcgp4amtt+IjuOub+Dhxnm8
         aZg//TcBHWowvIE04g3+SAHcFEyCZS7FUGM2et5TXmo277L3+8HudInh8WNDYrW3tbfr
         mjNe6LvKb5VNnsfmc/9/2uQT5OnDo1R+LBVo5QWk46SLnmYFFLe74745xLg51Q0fOSbq
         hxm8DS6eImIJ3POvmuoNYkQk4peF7I0X7OXQsG9bDl0sT5YV+LvicKS2R6S9LVLf/rtA
         y3CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705351; x=1797310151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=szfvk/Rb5IRTiUjCVcYNxMSMjS51cEv+arId+4wHrJg=;
        b=vCrmtJWyjhY2tXSVEANeMjtupgNjQBsPa0p2Gfo6UTMVkerr/VBtXtQHPxqA7CIkHo
         3MundPfYqK1Hu/8ej74eiv8td31l15ftRV3XFUgQSbjyDRKZ/pURLdHPCDIyhdWxpLzI
         eck5K1oVBslzoW9GZOkN3t1rtifrxrR1g6bFJl5ssTZ2KZGxvWsgZVT4EfBx+B6OiR4m
         jrF5Y9k6xgkifEIlvSneIHKsk/3uFZGMSOd0THOJeUd/qU4LsXoqU/Irv53u506mgueP
         tXXio+1SycALkjTBCEq6+Wnn6z8fCQvNiB+8zkcD5eSiNB2g8i0WsP6kC+Z7YwFaeFVD
         FsuQ==
X-Forwarded-Encrypted: i=1; AL+hErEdLw67hl2dbQZr57+Lgw4GaA4kb4gNa9VKl1zd0/qWIWdQXsVaix36GKcQlw5bWOgp2B1MsYN/Pg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF5hKgR1xng1tzoOlHOpJv0/vFdkDshp2oi/8L9/evIYBJCxNhG
	n4GZ3AYBq1UMfjqWzRRcCPVrkiO2VgieK4TrHZPtkFLfntwySPq5cNTsNpbfFae2/hHbsXaT496
	lmlwiT/Xp60/3rVixNlh/khU3aoKSXY2Rd4Mds4g4eIyKNY1SZlLDGV6PStx8cw==
X-Gm-Gg: AZFdTZdhnmVTZTVry8pe8PzQHUshSmkEZSt4iF3dTk9hEuxuFQtti1ELpcUuNBoRUB6
	9wwt0NEzlDhP9uERhze7LutfFAr9NG6BxNi+lW+03ONQ3mG5QzAQcMH3b74x8HRkLQfUzua4NWK
	z3V5sFWpY33M6X3Zf6hYGRIWbPPdOmQ89+KY3VVrVjMxKnXauYnJstlgpKg7s3uSZqHlR8Bf/e9
	L/qMThijoxaEoYvbxMAoxHs4aSTL8M5jQbEQM8e1r1fADX4/tKt+t/ojajDVY1QmiJgqMnJZM1t
	AIlFGpNhggq+g/+dNOusqDx4vjPtjXcU7t+m0YSp9y4y9mDK7QX6xmqIBC5PhKi/45HVMin69/R
	ErY96ACcqhFyAHW7Y9kV43dzUkcMuq38TgXxQxGr5pTpLDjgG3yPehEGdVyfJESJ7kD+wO13UQo
	e7UuWd++UcOkRfoNJ+GH6rVrLAxLCJ81tjnuz1ZLjf75fdqZL30nNRGb2nmqiynp/FBH9q0+r+X
	djhSKOjYZJQ
X-Received: by 2002:a05:693c:42d9:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-387521cb325mr12648020eec.29.1796705350478;
        Mon, 07 Dec 2026 20:49:10 -0800 (PST)
X-Received: by 2002:a05:693c:42d9:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-387521cb325mr12647977eec.29.1796705349948;
        Mon, 07 Dec 2026 20:49:09 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm49525446eec.8.2026.12.07.20.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:49:09 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 10:18:43 +0530
Subject: [PATCH v2 2/2] clk: qcom: apss-ipq5424: fix 'ipa' typos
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
Message-Id: <20261208-ipq_clk_changes-v2-2-0af7caf96086@oss.qualcomm.com>
References: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
In-Reply-To: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Varadarajan Narayanan <quic_varada@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Kathiravan T <quic_kathirav@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX+WTEPImutbt8
 TT1J4iFbWXa/xBfAn/RSxb7mPZf6fRNOJsz3/BqwHVv/97sV15rysfm96wd53M1+bkZ8XC7SUQh
 itfJooqYFeT1xCIto0F5u7KuPOBfJIU=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b178c47 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=G9kK3WARaQJXF0m7GhYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: d_8V0XvmWcWvcmoT_Vc1w25oFNYbxszv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxOCBTYWx0ZWRfX7tbM6LzqX/qr
 L+53jxdn3Z+tbKxRPHMPptv8Ri5jGCEbCraS9ID8YkCzRpIY3s75NgeBD+yt1vILwRPpDsBuKFn
 TnQSjCofgAZJi4dbgoDGJrVpox6QuWavt6ahvi1+nTz76MUj42+wkashsGw+T8wEYzmD8XRTNyT
 tY5r3wxVGjMEunqYrXKn7IgZdFrXyQBw8vAtJO/35uzInU2p25MTE4ar+Q/61fT97limOXQqJr5
 rfCamdpkPZFwwSJZ9MVIhWS/SyGNsTVODZeLn7VvugKo6EPFuxiIwB+wxm0J5LEuBrAhCWtl+83
 MOYiSRC0opBW3TR4Q+3s841QAEnU1jvfSPD0qUZ+SmNoT3Y245feWgmKX92Ib1aa0aoLMTxNZ8W
 evv2OgIKVR+d900oF3iNVKL5+5+BKK8XpXTUiRsLoafD2Pv4t0FYTAlXCUCtyLTYqzemOgbvFex
 k5rSpn1YR0tfDATdErw==
X-Proofpoint-GUID: d_8V0XvmWcWvcmoT_Vc1w25oFNYbxszv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080018

Replace incorrect occurrences of "ipa" with "ipq".

Compile-tested only.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 drivers/clk/qcom/apss-ipq5424.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/qcom/apss-ipq5424.c b/drivers/clk/qcom/apss-ipq5424.c
index efc9e08614b3..403ecd91981f 100644
--- a/drivers/clk/qcom/apss-ipq5424.c
+++ b/drivers/clk/qcom/apss-ipq5424.c
@@ -205,14 +205,14 @@ static struct clk_regmap *apss_ipq5424_clks[] = {
 	[L3_CORE_CLK] = &l3_core_clk.clkr,
 };
 
-static struct clk_alpha_pll *ipa5424_apss_plls[] = {
+static struct clk_alpha_pll *ipq5424_apss_plls[] = {
 	&ipq5424_l3_pll,
 	&ipq5424_apss_pll,
 };
 
-static const struct qcom_cc_driver_data ipa5424_apss_driver_data = {
-	.alpha_plls = ipa5424_apss_plls,
-	.num_alpha_plls = ARRAY_SIZE(ipa5424_apss_plls),
+static const struct qcom_cc_driver_data ipq5424_apss_driver_data = {
+	.alpha_plls = ipq5424_apss_plls,
+	.num_alpha_plls = ARRAY_SIZE(ipq5424_apss_plls),
 };
 
 #define IPQ_APPS_PLL_ID			(5424 * 3)	/* some unique value */
@@ -228,7 +228,7 @@ static const struct qcom_cc_desc apss_ipq5424_desc = {
 	.icc_hws = icc_ipq5424_cpu_l3,
 	.num_icc_hws = ARRAY_SIZE(icc_ipq5424_cpu_l3),
 	.icc_first_node_id = IPQ_APPS_PLL_ID,
-	.driver_data = &ipa5424_apss_driver_data,
+	.driver_data = &ipq5424_apss_driver_data,
 };
 
 static int apss_ipq5424_probe(struct platform_device *pdev)

-- 
2.34.1

