Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566286;
	b=hUUJqAXoCXLBVoy6Met1ULQ4oU/ctAvUKCbx/EhT4h/c5wnqmjRx+dXmDUQUamoo6Z6Q
	 1qgX+11EOKOOse4mg3ow0Y/M+qv6G6ILNcJzMT7xHd+6PbiiUp8F0CO1U0ZkGdvEMXxni
	 AzNLzFk72olbhMMxvrH0zXDPyKMS96z+Pq/Kj6H9Ea1+6/7Ieh+k0rL5mLqbfnqrYD/Ot
	 6DaxvBO2PeEJu0J953587z8tg/qWzQZtVEqRVeKR/OVP0Z87Jv2+3UuTXlh4q25vLcWWz
	 mXCpGpsTZO0S5eR5ANyyMPR8MDNOshOHpZOXGC+gytRyB2sVTYy0hR+KBGTN3mGDnjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566286;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Hma/f47zoSlg5KkUubh3aZ8yrH4JIZRVO5nRkWwzxRE=;
	b=5rDh55kTM8CmJYbGRtAt6MuzJqm9E+VIAPPehkdpGIE1G+cvl8F03IX8q00OK/Ts2Hx4
	 FlOiZzccRZF7hUt3GC5HoCWE5n/Gvvv5VvwyFBcxNiHZVgthBkzm1nyyQ1KmcvgiL0e3Q
	 YhwSROg1LsL6n8gek1SDpPy4WxBkaeka/4Xb6qfAslQ2moChJ8SvyJxziLAQLpQZE25ym
	 Zy52wyQAY4Ygjkto7H88wWsNIVV5+nvRBgwfcg1gSta2wE3Tq68ODwyjVDFJ/OLs5Pml6
	 l2GZl3qaSTlCu3ISLzHt3g4+3OoSKhho1C1oWWKGT5v7EfIpNHGrddZVoBXEWB/bcZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UuEaq1T1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JUGS1rMH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 316B1606A69C
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 316B1606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UuEaq1T1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JUGS1rMH
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGC1hG3641742
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Hma/f47zoSlg5KkUubh3aZ8yrH4JIZRVO5nRkWwzxRE=; b=UuEaq1T1FSJIGmZd
	UgOVPDpcIJcKAPZHYUzyvqC5gZ8t0j2rtBLOoHuWy6hGkyNk7iIGMEDJV98w9JUb
	kqkCK/r6fVI2EWeDfiDY217oUB242YkOLMkjYZUzoJxt8TbXHx7w9WTOs1wLzO6y
	Ye/VczPuGvzx6ZmrUJdYJdXWSAh28tn4DqDiY048EhcMN6cS/7FZUFa2ahoBaHvy
	gjPlMK9pwWtUapAd85S1dvDC2o8rgDjJCseRHmf2B8ngQRapYI0mG4fojORYT3Xp
	4tFQTZ+rMliEfAXvCB5BfzBb6TT9JtCi9rcNtVL4ORyskHGiKoeuHUbF/iVZ5xSR
	65ob/Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juphn5110-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:44:44 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b075c37beso1445118485a.1
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 09:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798566283; x=1799171083; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hma/f47zoSlg5KkUubh3aZ8yrH4JIZRVO5nRkWwzxRE=;
        b=JUGS1rMHEsg4OMlOTc6WoidacXi4vo6Fd2EG3I9oabpB8sU9jnwg9QiKUnwb7YHuhZ
         qzHwndbr+Zqyl+fACbj20P0R1nXKLm/HC+7Ug8kAgS/a6sdBZ3XSBgTjgliWl7IRYbWr
         x5lOgZk6qNDAXPfhWCp0CpxCxr04rtCF9g9ZbLZaqq7mdzAM6ipC1cNj6e5JrOma8VA/
         H+TNIGkoJ7qLIGXIyq390fnZCYHKapMDwYLFpYSk9tBgR8PMmcjnEtPvlfxTVP8qN/Gk
         M0NFoPKXin3maoef7CkKVKqAGz0Bj0edXa1wafrws9kKoZ+QxvBuR8rpg/BFB07QPsBT
         6dOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566283; x=1799171083;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hma/f47zoSlg5KkUubh3aZ8yrH4JIZRVO5nRkWwzxRE=;
        b=nBxeRgt3wy4ixO91S14cDErE57zGCmwTT9/l1KQDu2QAZRmtG79XpVMD58gzV7VN7c
         VaOVA4RpMTBZrMwWZ9h3yZHih7qgNzpdn/8/8I2UBa9mn6wnnKMDObAkvcwr5x3BMNIw
         ZdGwjRkvsQKVjaw8j65l/bjjj3pQKmic95Dj9Gxb9V8XgiAESH6nzzB+gIBVv36ODtf2
         suzBHo5F0FJMgDaQV2eYx6HKYjrwfV3t6xRdQGmChYvpMavyLEFnigcbGr/dE4OLowEN
         L47W5IjBIRXve5pYeZe4aX6MhsrN9r5zfIBuO3OwP++8uMHldklcv/3lcpMJAxoqFdPC
         HQhA==
X-Forwarded-Encrypted: i=1; AL+hErEI3H2dCiIDfW6arSagpuOXH+wjVhpqvuT7U4+xMvwiClF+Qo42ZzG9gwm5hAyGES0TXwVFmUysDA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5SJ/BX3A7khRtXbUzkH3wz5SiMjbt50LWzCncjoBytaPmmz+P
	c/BaPZO6fpVv1Co/PsgKvU6IqF7reBeRu6Sz7EbapqZ7t3KUj8485xq+Mu+qmszzOeK6YWsF2J7
	sxtly8+l4N9nAz59GYC1G4C6Xs2PukQDblj9iT2jDl3Pju8d6IRGmJMqpvmGQwg==
X-Gm-Gg: AZFdTZep2nao5Q4GJkmKkVi28i/nfdNz4YGdQKBgnqTrs9AKtWfQJlaNbMBMdYWpK11
	FhZdmDMYJfygSLVssmKy1GJ0B64HS3Af1toTuT7lrUPhtgLu5nzPLG/Ub6NFLZ3ZJhwwhZy2nBV
	8cdkhSsDEeqqN2QCx/hYf0YduMpJJ+uUBcFQa7IBVU0CzmdaAvJZ3jy8BTt+sdXBZVv6zOe5Aqv
	jE0EQg/0zPdwnpW5oxynci7SWob6S4keGjyGW8FqpU6WJvbhGHeSPVaCyZrFibCD+31iIHy3i4q
	MDEd/pjl4nO2YJljFookR651LGkAmTpS3ZlItXSjHvfElt2wCFb62We7K23x/p8jlrUJsTRPBGB
	8sYASmacJSQwuZA3O5dHM7wMLXNGcmPBBjlGswh8HAUAok2AyWBmUrBzKWebvISIefzhzcMZYBa
	K6km/A3awvCv0SBIY79V9odPEKfGydKKXjp+gVX4I8CbBjUlmNoFIsAyIeHQrEINwJbkZLo3Wj
X-Received: by 2002:a05:620a:3725:b0:93c:5f3c:f485 with SMTP id af79cd13be357-9562cca5903mr4732484685a.53.1798566283360;
        Tue, 29 Dec 2026 09:44:43 -0800 (PST)
X-Received: by 2002:a05:620a:3725:b0:93c:5f3c:f485 with SMTP id af79cd13be357-9562cca5903mr4732478885a.53.1798566282766;
        Tue, 29 Dec 2026 09:44:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c755fac11dsm177544e87.34.2026.12.29.09.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:44:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 19:44:19 +0200
Subject: [PATCH v3 3/6] interconnect: qcom: icc-rpm: Allow negative QoS
 offset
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
Message-Id: <20261229-msm8998-icc-v3-3-2a9e88f2cf4c@oss.qualcomm.com>
References: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
In-Reply-To: <20261229-msm8998-icc-v3-0-2a9e88f2cf4c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vladimir Kanishchev <grenudi@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1569;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RxYIAk8I5KcplH/OGbe77asZ0ABDuSRg+VfMXk4SEX0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM/F9dJsA7vtpUQierU8zD0ZPyVPsO88LmQtj/
 qhqcMVGKzOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPxfQAKCRCLPIo+Aiko
 1QPoCACWc3m/kwLFHR0cdg7EXG+dZIXvyqsAI4esHHsHTPfkMkPP9IRGYqI5CvJkHZmpLfKY4Pj
 /dz82gyNIyxzzEfrgvGU2rFD7YOC2v/S3PzdFp/ufcAkwAbZwJLR0ElldF1GCPWWvlfSslLXnBC
 mWEpcWA6+YjJWv1oNk+DnNhvmB9PquPyaBZrXvuyuPajh7mmdRrbn+d6zZ5lh08sfct/5ZEWnmx
 tO1HPfUA82d5WY4v/ELYad+FeuqlCcj9A6w4Ik/taGWaR8ZrMK6vPzakrr7Y+hbJu0Jx9j4cvCs
 VIwNmJ8+gSVjZ/oWN3eWYYAFvqc841JR3NlkvDiU9WxdiKQn
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: Z7jhmWIG4AjGrVGmUuy4JlXMHNI1Ol99
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX1/fIDZ7Ute3u
 C+LnHzFSJTEwTd+ARFeYqh19Sgor1i9ESmGAA+YWr8Xcxl8qbHEXPSg9reHlpYMboEZDPQHCKCH
 qB3GpqcYou/XRXK9ep6jEKoA8E/x4ws=
X-Authority-Analysis: v=2.4 cv=OYMNnRTY c=1 sm=1 tr=0 ts=6b33f18c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=elLCU9-XzFY9okJIdEAA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: Z7jhmWIG4AjGrVGmUuy4JlXMHNI1Ol99
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3MCBTYWx0ZWRfX3s/EyrS1KiDH
 Pq4BsQcUIP+BRPpOOmQpl7KpO4/oxDMzudnUzplHCtB1q6huM32SQLnWywF/UGH/pYp7tilaM2v
 3SvbGE1Ma8HZnvUIyaI5P+NowD8SStED5n7W/6foHXqdHbTU9MP4vgdJyNvWoQIyxKYwrjkYH5G
 kKKOQo6D1UFBfyTfceLVoU4UFSyBeqa95IsUS4qhkSGaYV38FbV0Nx/NkuxS/w+JTUAdSlPWQFt
 lmsySrAVaLHHV98ct7RIz/iX8MxYbQ4niAUVaPmqrNN0ZzsvB5qZdzqQeS2YI4DvEqRYO0uPzC6
 g6LB3sflwywr2ADX3l3el776gI/HId7Ow6u+1IFcOFuy8HMVDldiaLpOs/CLXLVJMMgBKrwdvP2
 W34C61W7IteqwffedpDvtE9HL4LSDBgywAf4nApwYMW2RANDYNUCRv/5IffDHGk6ocHqOSSrSlk
 FKMIoBl9tI/M5xcdVag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290070

From: Konrad Dybcio <konrad.dybcio@linaro.org>

In some very unfortunate cases, the correct offset of the QoS
registers will be.. negative. One such case is MSM8998, where the DDR
BWMON occupies what-would-be-the-BIMC-base which we usually
take into account with the register calculation, making the actual
BIMC node start at what-would-be-the-BIMC-base+0x300.

In order to keep the calculation code sane, the simplest - however
ugly it may be - solution is to allow the offset to be negative.

Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
[db: make the descriptor field signed too]
Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/icc-rpm.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/interconnect/qcom/icc-rpm.h b/drivers/interconnect/qcom/icc-rpm.h
index d2c5f45eeedf..1c6b77923dd3 100644
--- a/drivers/interconnect/qcom/icc-rpm.h
+++ b/drivers/interconnect/qcom/icc-rpm.h
@@ -57,7 +57,7 @@ struct qcom_icc_provider {
 	struct icc_provider provider;
 	enum qcom_icc_type type;
 	struct regmap *regmap;
-	unsigned int qos_offset;
+	int qos_offset;
 	u16 ab_coeff;
 	u16 ib_coeff;
 	u32 bus_clk_rate[QCOM_SMD_RPM_STATE_NUM];
@@ -136,7 +136,7 @@ struct qcom_icc_desc {
 	bool keep_alive;
 	enum qcom_icc_type type;
 	const struct regmap_config *regmap_cfg;
-	unsigned int qos_offset;
+	int qos_offset;
 	u16 ab_coeff;
 	u16 ib_coeff;
 	int (*get_bw)(struct icc_node *node, u32 *avg, u32 *peak);

-- 
2.47.3

