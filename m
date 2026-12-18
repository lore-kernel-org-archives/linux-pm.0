Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635214;
	b=ZrBdGkgsowS4rFfga5yzxO0jQP1eLalRQ0Y9xcomJnysjqSKChmR/uBLGAEduMtHeTes
	 RUEKExHixUi8IQApEkF5AQ1R+7HNuKeSVKC2E1MzW8Butiimdf/n1jzWVAZEL+r9JPSqI
	 lrHHdHzc+mrvT7H5GHs3Uxn+6MJXVOs+CG/h1UVTmcI4bgPalmZ05g6r7+ES+KPfVihc9
	 xJaif8wxqhcPb4DAzylJsF91Pq5VlxiXMabXmHkEHxzmzfcbgGRCGTxQLO+I7hdXTtYnO
	 3LXSlplCtI7iKMDmRXV4dcQUr3WkEzQOjsJnm8KpQ6o4/71UAtEXTq3TItWryJ4lYcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635214;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=;
	b=yDHUkQ7e56Mkd443g4GB+2Qba/Wk6D9dFQDeoyi3LT2UDTrR+wOXCtKIPcgq8l5cd7Ov
	 HVGuTzs8ACv8gGJ99ddDoH8jbiGeCUgXjbBNm4o8oshzI7gVBkCdCsMU3fYsz3OmwYF/z
	 NDQCpPaTbP9YF8yA/d6765HHrM8P4v0vQl6L4BPu8rCLR5nHPMY78KZ5fjcsC/QFiJtEN
	 vFMkrDF1lJFKiMN6RO1NlcVbj9evYcmmeHi6/Gw63Jvknw9FAEr22AFOsnDhtMtwvmu1e
	 v07tjFVHVb39IqJiNyafZgLrCM/T0NsOBmU0P6tAxY63lgdgdOXFLNl0ax5xcKAYlcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGsphQOs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=etHF5qPT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFFD606A333
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEFFD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZGsphQOs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=etHF5qPT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQesf665658
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=; b=ZGsphQOsMHc6qv0q
	oILnE+M7Vgxco5+oCx0gtEV1KoR/b5Hxf9L0xMssR+6Sy3gSYwIhc61mLPxMKC7i
	SD1I7WtJNMPDD9L5feGfVwfQfI2GdCbPa0tniqt9Q+8xcNunvQD97AQ7dL639tNJ
	sZmSN/pF8s22H3xcwjmBaNf7ANtYkEAm9L7Czgv+SiDU9UoGov4WMP6hTJg8rhcu
	24dkc1AyC7qLAswsji5cVV0kcotZpqR6klMYVQ0YQXnNGoIBBFr1YHCly9S2+DoI
	XoMktLNcaf/UTc6d5qgAPZWXqo+lndYc6dtZ2HXx+PpxazbHbOd2ISmV5yW+xShD
	gsx/9A==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5anj6s8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:52 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7dd82e1a896so137150137.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635212; x=1798240012; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=;
        b=etHF5qPTWpL0xIIjsDVxnxnPPBEXG6ip+N6PMCECrhoF7AnrSVauhvUMW7SPgH6xZv
         xsMypmpw26u984YfCmaqAzRLx0mFrCiMQmOJkBGZ7yKibPqJudBWJYTh4d9lQYWRQOz/
         M0/KNDM7CmBiksJysC8W7NBxf0xCP3eTFfuiP49Xk01RPA+ImQXbXVoR96h2mk6m0rxR
         TzNfhmoX5OntDhmJFcnF3D3W0HbJW6vC4Mp9K4umVW9FIaXhfvEHXG3hY1wWPYuqe3jo
         ZXVoLIdqfkJzbLV0jVTc/SbaFEpv5onNw9COtLQN1qzTC9psRETTGE9zIsTXNzXr6Ksf
         HE8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635212; x=1798240012;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0tr/t09iLhCETPK7XiE7Ta0iXJ2U+g7TRc6CMnCFl2s=;
        b=JHb047Vma/bm+jHLhscXSyamCHwDDnPL1LqdLc6lW2L3wxqm8lECR7EhsBA7kUpyEB
         326Rm7cfBYg/PuUrcxmGpwKBCwf/6HqzBfpD48wDDapL0jTwF/p00CJSLFcAvarSipEF
         tAIw8jKMJNR73kBa3y0ZGtQp6qz/1JEsayclPDwbukuNDRVVmWhMSnNPefkr5q7Q1mQx
         lBXtWm+ByzcsPrpfqq1vvvIKwbgDCHpAC0Wwkq2nZIkdAuoaXnEacacMTKSmcAManxGr
         BSupBPaVPyA5P5m2C1kbOVfpU8XW+yFAOyx1NOOgt9RH2BaY56n4IDP3MhSGaJnnW1kC
         AUjw==
X-Forwarded-Encrypted: i=1; AL+hErEFI1TbGb7oE7eo2XOFyQA0pDxdR+bnzKAn2BeBO+32tzOtWH2/qnJo7x/0waWPUD/ZCkjxm2Blqw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGhOQuOag9Yt/UElyTynqdMtmyRiw2zugtVxkcl41b2UrB1pT6G
	OiJfoa2phXYsA++jk3NLU76pw2KaGnyWIK6LpM8CK8qJoS5fgPWENfjIlm2jgtaiPfajqdGP4AC
	zEnZRLxXcVH2SZnFfLoFKpS5ccXh6Jx2rsqdB8ssnsjVdrTIlnkoLjJxRimn6vg==
X-Gm-Gg: AZFdTZfRV7h0gtOqjWB2kSsrQyne205OnnHlz9f8SXgKFbkGRGCl1pw9JhiP6TVaTd9
	NcsJG6VvDyABgcXEpbMNL8T1l/3+PE4U17GR2hbUUPdIZGlcxeABbILgeNmKqNsicTNpHm6bknC
	RGmDCJyf6L4LMzWen/vQxpeO9d+xnxnwnEqLAes6+WRoek797VjrNAH1iEj0wkiI3Mv72pm0aGH
	XZEF6j+FXm8TC+w9pUDJkmEao02wXYZ0Y+iLSxtqdiUcQMiQWsvnwNbl0WW3sO4tzCuOtqdAqPD
	ahdKE3ql99HipGFpLBHne31/RmUhKu9FbmG4FpVocjcPw+D3p+A+lCdkwG+ORIeoikv+SNO3mku
	veg4mcb99dxmyld6aNcnlEm1whv4GqDo8saNg2VJ3C3BA7M1joxAfnqrRzLCTKcSBEfZr4XHzgt
	Wm5KlnaQJYBhO+M1Ve09lYNNZFSRL1QG44eQBj110Guge8jr2adnD/yksOqwcrCuBUufrF6GMa
X-Received: by 2002:a05:6102:918:b0:7cc:23e7:e74a with SMTP id ada2fe7eead31-7dd90891466mr66832137.14.1797635212075;
        Fri, 18 Dec 2026 15:06:52 -0800 (PST)
X-Received: by 2002:a05:6102:918:b0:7cc:23e7:e74a with SMTP id ada2fe7eead31-7dd90891466mr66783137.14.1797635211574;
        Fri, 18 Dec 2026 15:06:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:02 +0200
Subject: [PATCH v16 18/70] pmdomain: qcom: cpr: Constify the ACC register
 sequences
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
Message-Id: <20261219-cpr3-gfx-v16-18-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1304;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AUt2UEoNEQix6oYFzZtdhejVmuV5kTRhY8/GSO8ziPQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwnVlZ7gUGQzcOzF14NVy33apc56bPgSkLEt
 HOUbJ1eaAqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JwAKCRCLPIo+Aiko
 1aOEB/0SLyr0M+mVObJJ5H8B3k1jwCVXLmLBIkydgyldoRf+iIrx8gkSa0TpDcWphB17jA5zNfh
 BiMz0c2KQH6Ob51jd5wsFX7R/JqyFLN+/9sIgvVBZiBsSV4nQaMxzA3UhMBKFRDC7v4tohCR3CS
 pek3MfcvZWl5THxl0xwz+h0wzANOmfozv4ZTwg3cOwHZc8ycCMHTyIEfQxUfUs8v0D7lnp3Fcbo
 NyQGkfSPqK3QMGwGA/rqlRJ7qzV0ZywtTxgOeyE+Y184kUjgMlF2hJ1OXWeMHLUZPQh3c2yjokp
 FSK/X0B/lWb9xnBMyHZ+pQ3K/wSagclkLp/tlFbdnTmJtyMc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25bc8c cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=JQlAjZcjFW7O2yE0KxwA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX7a7g/I0jDUv/
 lQECnz1csXwdy/DVCweLM/z1lNJJdpTwlrAljKJ2Zj995crEqSsS0M32ohk0d6edUCZ4Jq2KxVN
 WUhDLgtk8K9+iUQGuEJtOlWlnKH1C2gOSjeQNuVHQXJ0mA2LJGw7Z4WdPA+fLo7noNJZkmVXmWm
 TsEKLwSX1dJmmU5ur1vkiG5/uXSs5aK/v6Maxqyzga5kEtDld8pZNxTZtJqar9Llo6lQmReJkyE
 V30VsN3h0DxuWpViJBtb2U0QJjOCMrAPPKyqhhW3aDk0Dc8lt/DSqf/nyk6lycrE9NkgvovjiFH
 b1NRoVPYpGbhXw1+/aPyBJ+KM0C417KpHBuvlZxlCDbFp5nYBMDuNKv0hkO1tHVCnR6NKQAl2dQ
 YmC1rMq9MUPjHL7uT7YvwlzVgxcPxaagDT44Z4VsZ5Scp1LgwjbgtdDrSx7B2ir6IfHbo0wGt9d
 U8PbhOoh3lN/JqpMZvw==
X-Proofpoint-ORIG-GUID: ycm2v7qQDEinMAOITZ99N17vGVHS4XFF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX4AYp8BoZDvSo
 lEGLBPeFOh/2gkF3eTQdZuOKuoUKnkURm7Qp20TwJsvSrPgfszuvjPtAYeD+9CMytoya8sxCg8E
 Rohy00cMxalVhToYMFHnByIrrtCQuos=
X-Proofpoint-GUID: ycm2v7qQDEinMAOITZ99N17vGVHS4XFF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The ACC settings are static configuration tables that are only ever
passed to regmap_multi_reg_write(); make them const.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr.c b/drivers/pmdomain/qcom/cpr.c
index 7a2559db2c7b..d49bb286d7c2 100644
--- a/drivers/pmdomain/qcom/cpr.c
+++ b/drivers/pmdomain/qcom/cpr.c
@@ -188,8 +188,8 @@ struct acc_desc {
 	unsigned int	enable_reg;
 	u32		enable_mask;
 
-	struct reg_sequence	*config;
-	struct reg_sequence	*settings;
+	const struct reg_sequence	*config;
+	const struct reg_sequence	*settings;
 	int			num_regs_per_fuse;
 };
 
@@ -1393,7 +1393,7 @@ static const struct cpr_desc qcs404_cpr_desc = {
 };
 
 static const struct acc_desc qcs404_acc_desc = {
-	.settings = (struct reg_sequence[]){
+	.settings = (const struct reg_sequence[]){
 		{ 0xb120, 0x1041040 },
 		{ 0xb124, 0x41 },
 		{ 0xb120, 0x0 },
@@ -1401,7 +1401,7 @@ static const struct acc_desc qcs404_acc_desc = {
 		{ 0xb120, 0x0 },
 		{ 0xb124, 0x0 },
 	},
-	.config = (struct reg_sequence[]){
+	.config = (const struct reg_sequence[]){
 		{ 0xb138, 0xff },
 		{ 0xb130, 0x5555 },
 	},

-- 
2.47.3

