Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035816;
	b=JDI8R0Dwepzdeih///2lq7OHvJH/8RA+82yolr33lZt4TUDHeEe/a/B28pXDrQFYHSED
	 Hbz5dFFSpe4BHrS/LI/khQWalS5QqVUXKt9t+QsLDtNWPozDFkhFzo6zcd/oD8cbGaULT
	 9q8E6AC2HpHMNDKuOHZLDKizS7v8PrWuEsyF0y+Rse/1k0Gr7dC3tathIIEIe+4k43jI4
	 glfgtNFrEFx+gveM5YLuF0ADabqfI2bQoODin13LrclUL4kr9Ufpy8st5kB3x1onYFLgX
	 UUFwh5OhSyJiCichCz2tO4oxrv8Tu5eRLJKiqGGVfTaRsEcpNFAX9nvs9wtsQ83ECQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035816;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KMlUOJsvh1mjjFJqCEF2TBS3nXqkhx6Ef/puZFJTL90=;
	b=q3nfT6GwSsxZGSZIwxVZB08RFu6xpS6JYbA3VhBi9N3K8cyOjQIMkbIdzAvcnbJX0V7J
	 5W63lBgrZbItP5InxDYsumY6CBXajhIPj/zeaXzvB2m5Bp91PSaGeLSRthr/Q/bUvHtm+
	 IK/IomyDKBvhXosLgSZhufvK1y5sNn2hTetJBV9s7Xs7l1pge/tPYFo0a9m/JE2e9Iuas
	 caFQ/GaBPRIyJKFV3oYVgeRHmQYH8IYX8aggJKIVLaM/4GKbFWJgxStyTLuKi5QpGnlrk
	 9Z/VDQkIjtuLbTegJBj6RzBhA46J3Atw6MkUOj2lg3efDbMT8hT+eP4NvVajqSzy7Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1gbIkcJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UDzPCDyI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA2E606A697
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBA2E606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1gbIkcJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UDzPCDyI
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UxAU2283525
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KMlUOJsvh1m
	jjFJqCEF2TBS3nXqkhx6Ef/puZFJTL90=; b=Y1gbIkcJc3Wk44PhyGSo0ED1g0K
	YH4P+3nXJfyHiQ9Rz7g+kUJ0DKM21sLwZ5C05BOdM1ZeVT/j7VBt1rY9WMTXSrj1
	7bBtwriO97fCnnNPv2jbKRjXt8PuNBF9Y9XUqtZOvA0rp/eDCJcHIBmFXEIaXG/2
	ihL7+niPAPjQ2lVAP5GB7FJnZ+n9gtsWgn+880w+XxlrAaYUI1dHLTf/zkS/RyGp
	NeNeMIeyFIbLJ3yvG3hHTlLy2mz+A/Csm7iHC/81sdYQvk47VUlXmxFL5ZaLOkvM
	hxyQuH4HaBa1eD6B6U5E0NgsnvOc1FPfuNqLG/t+0CMa+onHkVTnagQSyDQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrk4j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:15 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93cb7f9bb86so1933224085a.2
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 02:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035814; x=1796640614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KMlUOJsvh1mjjFJqCEF2TBS3nXqkhx6Ef/puZFJTL90=;
        b=UDzPCDyI6PYGGsVZRzVvId0moxRgqX+MAzu+8V6d03QIZYES50LdqK3Rjx4HeM5S+t
         n3R2AijpZz102iOOYzSk13GQD6g1Kk77s6blwpbjMptZyWZrRWEMeyZ9tNywOCAUTGGS
         X/lXgdTmhcHZDDzkQK6lCafgTjYlA85yHQP7LuE0yiHWAna15b/8Y+/FMVL/Upq5PmNy
         6b+7DXj/4qUQVwErbrO61A6SissJpept16ClPf9QhGtyABXMzjjqSMVO2DVPWdhkFf9e
         WGuytIcUBBQKJ/tDZPmR84YxjjthNcmyhzEdAsJC1Mii7/naHwZDAQZuJwamdFTt/nf/
         E1rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035814; x=1796640614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KMlUOJsvh1mjjFJqCEF2TBS3nXqkhx6Ef/puZFJTL90=;
        b=EnSTd+EdV1arWS157S63O6VOb5dMF9nohQsm87RRyzAvfzdAuBPKQxo9TPbGHmhky+
         rd4SaSSLXKG6LWhbvGktFjsEre9tKek4chWu/DsvnlrMKYLtCw83u8hip4UhC1hxs7rg
         BZvc8bn8tBPcqfW6sLh378G4lhhG8c+xS1VdVByl60nT1gkSpWIfONqFUsJIqjyxSs61
         84o9e9nQiA7pCF70S7/peZ7P4nKoYQBdKnhpT0nXFawQbTf0IX0mqZHx9ktmvyUXBAyF
         yW2Qbus6AD9tgrxIkHNgTTRB75qThOIzGX9h/35DQnriY1X3TtNe22Ya5yWoWvg4fiyn
         gtuQ==
X-Forwarded-Encrypted: i=1; AL+hErHfSUgIIxtoLawQK8lRB88BaxKqYm2cswc7GM6rF5rwFKssQ0zFX52U0UySCFFqlq3R/W5MIAnciA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Uf7jLLv4d61wuyekbofxfaiXDkOl09HoGVE1TZVIkogChq9nT
	1vO3XAfHW/a5DfWxTccVtNK1MjVAqjTcNUxB/M7CANLxv+Hu4JZ/U0niHtIYUwizRDb3w8KpomF
	6sSQXjxFvJuoQPnQ5Ka6tei9K2wPJ1hyHFTotiLpDpXK7QROhblnWzBpFAqdNHQ==
X-Gm-Gg: AZFdTZdyNpsZe7ynVf9X8n2qz3J9Mu+5yn45TczGpe8XvAu7r00XLOKheY65yYQinDB
	tCrly6XpZ5ET8bsnoPf/Kak19OzKWFZmpltZUdc7FjJH5jPPs8oGWBepsC3ZNi5lyr/T2Vs/pZg
	fauzRUL8nA8WwfuCeMh7SIccws+1LxXxWnj8k9mwJtw7yDBTn2hO61TV2WlTkgOqsWx4oJykq9t
	YTyNEYvpqSRkf5VSprJrXqNU/EbREVeqiHQ0eKd1mwLq44HZxHw1kfk2FBBFMv5Cvy51PMGf4pH
	DWFsBu1H4X7x3hpLadC3Qf4OLHKIVL8XPXq5zDiYITBuAfw2WasizwEq8+0C5pgKg5Ir3IIJo2/
	8McNLFTqAn36E55r0RIN+T6/MecvQ9z6hheSk/ZEyZcL0EEuJ2Tix7eAdgb5UjQc94UJpslbQ+w
	==
X-Received: by 2002:a05:620a:4146:b0:949:6841:60d4 with SMTP id af79cd13be357-949ba95e5eamr5876315785a.24.1796035814139;
        Mon, 30 Nov 2026 02:50:14 -0800 (PST)
X-Received: by 2002:a05:620a:4146:b0:949:6841:60d4 with SMTP id af79cd13be357-949ba95e5eamr5876310885a.24.1796035813612;
        Mon, 30 Nov 2026 02:50:13 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:12 -0800 (PST)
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
Subject: [PATCH 07/10] media: qcom: cam-icc: add the SA8775P data
Date: Mon, 30 Nov 2026 12:49:52 +0200
Message-Id: <20261130104955.1288089-8-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d54e7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=V0DPFgaW3eBd6IBNWVMA:9 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: 2OiPGDlSTvLCYFtc6MsdJCDOglIElACp
X-Proofpoint-ORIG-GUID: 2OiPGDlSTvLCYFtc6MsdJCDOglIElACp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXxn5tKWxC+65n
 o7Ttv3I14vhyqD0ynTtUbAO3m+an2MgCHOYfwF0M4RLQpHpi64/ywylRarzQFsJIZj4cEdNGuYY
 knkvYYmrJE+qvovYj5qOGDhr0jExGp4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXzjV1YXdkhbkC
 7ynYkpN5WXwNnXrtAWpWcxfH7+/drSj2Sgfy8e8xJ91vwoDNLntIXbMNYQzjOEKTMK11mjFM7du
 7e9iEE9MlUa7BgANq88dbvM9YL76VCDnYdrVrOxiDbzCQjkPfHqtZZWo6HNgdboO6tpn+139IIK
 Z+A7SamVZi9THogPS/jDaS53Rla/Qhn5ocwsRA3v0MQLRG/zHB5jnEshueI/BCStByClqZkO9gn
 fydU7EXSXej4Ibjdf7qfhBWHVcCuBPujMHkWD2YMNEqyqziPmGwdWn6d70GfqNguuKeaj+PIHFu
 AHfD/8ebqUOY5Sf3lOAzNLtOxrZ5FdJQVqpzaQ/F21FfACK6mRy+s83TzC2w5CfBK2S6LaINc9G
 ja4m6lHkU5iG4IgjkurgQ3ixLXxSDdqcE3dDqbonk6sZ8xUickPZcjSo2a82OHdT8E0dRrd858z
 Fm+UjOFx3xlfaUTWK7Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300042

Add the SA8775P camera NoC nodes, AHB levels, MMCX and MXC rails,
static QoS settings and error interrupt sources. The port list, the AHB
levels, the rail levels and the QoS values are taken from the
downstream camera driver of this SoC. The camera NoC rate is set on the
fast AHB clock source.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/cam-icc/Makefile  |   3 +-
 .../platform/qcom/cam-icc/qcom-cam-icc-core.c |  15 +--
 .../platform/qcom/cam-icc/qcom-cam-icc-core.h |   3 +-
 .../qcom/cam-icc/qcom-cam-icc-sa8775p.c       | 116 ++++++++++++++++++
 .../qcom/cam-icc/qcom-cam-icc-sc7280.c        |   4 +-
 .../qcom/cam-icc/qcom-cam-icc-sm8250.c        |   4 +-
 6 files changed, 132 insertions(+), 13 deletions(-)
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sa8775p.c

diff --git a/drivers/media/platform/qcom/cam-icc/Makefile b/drivers/media/platform/qcom/cam-icc/Makefile
index 346abef8c51c..60d714bfce57 100644
--- a/drivers/media/platform/qcom/cam-icc/Makefile
+++ b/drivers/media/platform/qcom/cam-icc/Makefile
@@ -1,4 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0-only
-qcom-cam-icc-y := qcom-cam-icc-core.o qcom-cam-icc-sc7280.o qcom-cam-icc-sm8250.o
+qcom-cam-icc-y := qcom-cam-icc-core.o qcom-cam-icc-sa8775p.o qcom-cam-icc-sc7280.o \
+		  qcom-cam-icc-sm8250.o
 
 obj-$(CONFIG_QCOM_CAM_ICC) += qcom-cam-icc.o
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
index c57ad7c4427e..ad065c6038b7 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
@@ -321,10 +321,10 @@ static void qcom_cam_icc_irq_init(struct qcom_cam_icc *camnoc)
 		writel(err->enable_val, camnoc->base + err->base + err->enable_off);
 	}
 
-	if (data->erl) {
-		writel(1, camnoc->base + data->erl->base + QCOM_CAM_ICC_ERL_ERRCLR);
+	if (data->err_logger) {
+		writel(1, camnoc->base + data->err_logger->base + QCOM_CAM_ICC_ERL_ERRCLR);
 		writel(QCOM_CAM_ICC_ERL_MAINCTL_STALL_EN | QCOM_CAM_ICC_ERL_MAINCTL_FAULT_EN,
-		       camnoc->base + data->erl->base + QCOM_CAM_ICC_ERL_MAINCTL);
+		       camnoc->base + data->err_logger->base + QCOM_CAM_ICC_ERL_MAINCTL);
 	}
 
 	writel(camnoc->irq_mask, camnoc->base + data->sbm->enable_reg);
@@ -332,7 +332,7 @@ static void qcom_cam_icc_irq_init(struct qcom_cam_icc *camnoc)
 
 static void qcom_cam_icc_erl_handle(struct qcom_cam_icc *camnoc)
 {
-	void __iomem *erl = camnoc->base + camnoc->data->erl->base;
+	void __iomem *erl = camnoc->base + camnoc->data->err_logger->base;
 	u32 log0 = readl(erl + QCOM_CAM_ICC_ERL_ERRLOG0);
 
 	dev_err_ratelimited(camnoc->dev, "slave error, code %lu, errlog0 %#x, errlog1 %#x\n",
@@ -362,7 +362,7 @@ static irqreturn_t qcom_cam_icc_irq(int irq, void *dev_id)
 	writel(enable & ~pending, camnoc->base + data->sbm->enable_reg);
 	writel(data->sbm->clear_val, camnoc->base + data->sbm->clear_reg);
 
-	if (data->erl && (pending & data->erl->sbm_mask))
+	if (data->err_logger && (pending & data->err_logger->sbm_mask))
 		qcom_cam_icc_erl_handle(camnoc);
 
 	for (i = 0; i < data->num_irq_errs; i++) {
@@ -390,8 +390,8 @@ static int qcom_cam_icc_irq_request(struct platform_device *pdev, struct qcom_ca
 	for (i = 0; i < data->num_irq_errs; i++)
 		camnoc->irq_mask |= data->irq_errs[i].sbm_mask;
 
-	if (data->erl)
-		camnoc->irq_mask |= data->erl->sbm_mask;
+	if (data->err_logger)
+		camnoc->irq_mask |= data->err_logger->sbm_mask;
 
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
@@ -493,6 +493,7 @@ static int qcom_cam_icc_opp_init(struct qcom_cam_icc *camnoc)
 }
 
 static const struct of_device_id qcom_cam_icc_of_match[] = {
+	{ .compatible = "qcom,sa8775p-cam-icc", .data = &qcom_cam_icc_sa8775p_data },
 	{ .compatible = "qcom,sc7280-cam-icc", .data = &qcom_cam_icc_sc7280_data },
 	{ .compatible = "qcom,sm8250-cam-icc", .data = &qcom_cam_icc_sm8250_data },
 	{ }
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
index 9cb665d31d95..c79749fe8daa 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
@@ -90,7 +90,7 @@ struct qcom_cam_icc_data {
 	const struct qcom_cam_icc_sbm *sbm;
 	const struct qcom_cam_icc_irq_err *irq_errs;
 	size_t num_irq_errs;
-	const struct qcom_cam_icc_erl *erl;
+	const struct qcom_cam_icc_erl *err_logger;
 };
 
 #define CAMNOC_PORT(_id, _name, _link)			\
@@ -139,6 +139,7 @@ struct qcom_cam_icc_data {
 		.clear_off = QCOM_CAM_ICC_##_type##ERRCLR_LOW,		\
 	}
 
+extern const struct qcom_cam_icc_data qcom_cam_icc_sa8775p_data;
 extern const struct qcom_cam_icc_data qcom_cam_icc_sc7280_data;
 extern const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data;
 
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sa8775p.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sa8775p.c
new file mode 100644
index 000000000000..ae646298c5d9
--- /dev/null
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sa8775p.c
@@ -0,0 +1,116 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/pm_domain.h>
+
+#include <dt-bindings/interconnect/qcom,sa8775p-cam-icc.h>
+
+#include "qcom-cam-icc-core.h"
+
+#define SA8775P_RT0		0x6200
+#define SA8775P_RT1		0x6400
+#define SA8775P_RT2		0x6600
+#define SA8775P_NRT0		0x5c00
+#define SA8775P_NRT1		0x5e00
+#define SA8775P_NRT2		0x6000
+
+enum {
+	SA8775P_CAMNOC_RT_WR0 = SLAVE_CAMNOC_AHB + 1,
+	SA8775P_CAMNOC_RT_WR1,
+	SA8775P_CAMNOC_NUM_NODES,
+};
+
+static const struct qcom_cam_icc_node sa8775p_nodes[] = {
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RT_WR0, "camnoc_ife_rt_wr0", SA8775P_CAMNOC_RT_WR0),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RT_WR1, "camnoc_ife_rt_wr1", SA8775P_CAMNOC_RT_WR1),
+	{
+		.name	= "camnoc_ahb",
+		.id = MASTER_CAMNOC_AHB,
+		.num_links = 1,
+		.links = { SLAVE_CAMNOC_AHB },
+	},
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_HF, "camnoc_hf", "hf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_AHB, "camnoc_ahb_slv", "cfg"),
+	CAMNOC_INTERNAL(SA8775P_CAMNOC_RT_WR0, "camnoc_rt_wr0", SLAVE_CAMNOC_HF,
+			QCOM_CAM_ICC_MERGE_SUM),
+	CAMNOC_INTERNAL(SA8775P_CAMNOC_RT_WR1, "camnoc_rt_wr1", SLAVE_CAMNOC_HF,
+			QCOM_CAM_ICC_MERGE_SUM),
+};
+
+static const struct qcom_cam_icc_ahb_level sa8775p_ahb_levels[] = {
+	{ .cfg_kbps = 76800,	.slow_ahb_rate = 80000000 },
+	{ .cfg_kbps = 150000,	.slow_ahb_rate = 80000000 },
+	{ .cfg_kbps = 300000,	.slow_ahb_rate = 80000000 },
+};
+
+static const char * const sa8775p_rail_pd_names[] = { "mmcx", "mxc" };
+
+static const struct dev_pm_domain_attach_data sa8775p_rail_pd_data = {
+	.pd_names = sa8775p_rail_pd_names,
+	.num_pd_names = ARRAY_SIZE(sa8775p_rail_pd_names),
+	.pd_flags = PD_FLAG_REQUIRED_OPP,
+};
+
+static const struct qcom_cam_icc_qos sa8775p_qos[] = {
+	CAMNOC_QOS(SA8775P_RT0, PRIORITYLUT_LOW, 0x0),
+	CAMNOC_QOS(SA8775P_RT0, PRIORITYLUT_HIGH, 0x0),
+	CAMNOC_QOS(SA8775P_RT0, URGENCY_LOW, 0x1003),
+	CAMNOC_QOS(SA8775P_RT0, DANGERLUT_LOW, 0x0),
+	CAMNOC_QOS(SA8775P_RT0, SAFELUT_LOW, 0xffff),
+	CAMNOC_QOS(SA8775P_RT1, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(SA8775P_RT1, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SA8775P_RT1, URGENCY_LOW, 0x1b30),
+	CAMNOC_QOS(SA8775P_RT1, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SA8775P_RT1, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SA8775P_RT2, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(SA8775P_RT2, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SA8775P_RT2, URGENCY_LOW, 0x1b30),
+	CAMNOC_QOS(SA8775P_RT2, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SA8775P_RT2, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SA8775P_NRT0, PRIORITYLUT_LOW, 0x0),
+	CAMNOC_QOS(SA8775P_NRT0, PRIORITYLUT_HIGH, 0x0),
+	CAMNOC_QOS(SA8775P_NRT0, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SA8775P_NRT1, PRIORITYLUT_LOW, 0x0),
+	CAMNOC_QOS(SA8775P_NRT1, PRIORITYLUT_HIGH, 0x0),
+	CAMNOC_QOS(SA8775P_NRT1, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SA8775P_NRT2, PRIORITYLUT_LOW, 0x33333333),
+	CAMNOC_QOS(SA8775P_NRT2, PRIORITYLUT_HIGH, 0x33333333),
+	CAMNOC_QOS(SA8775P_NRT2, URGENCY_LOW, 0x30),
+};
+
+static const struct qcom_cam_icc_sbm sa8775p_sbm = {
+	.enable_reg = 0x240,
+	.status_reg = 0x248,
+	.clear_reg = 0x280,
+	.clear_val = 0x1,
+};
+
+static const struct qcom_cam_icc_irq_err sa8775p_irq_errs[] = {
+	CAMNOC_IRQ_ERR("nrt1 decode", BIT(2), SA8775P_NRT1, DEC, 0xff),
+};
+
+static const struct qcom_cam_icc_erl sa8775p_err_log = {
+	.base = 0x0000,
+	.sbm_mask = BIT(0),
+};
+
+const struct qcom_cam_icc_data qcom_cam_icc_sa8775p_data = {
+	.rate_clk	= "fast_ahb_src",
+	.nodes		= sa8775p_nodes,
+	.num_nodes	= ARRAY_SIZE(sa8775p_nodes),
+	.num_ids	= SA8775P_CAMNOC_NUM_NODES,
+	.ahb_levels	= sa8775p_ahb_levels,
+	.num_ahb_levels	= ARRAY_SIZE(sa8775p_ahb_levels),
+	.ahb_id		= SLAVE_CAMNOC_AHB,
+	.rail_pd_data	= &sa8775p_rail_pd_data,
+	.qos		= sa8775p_qos,
+	.num_qos	= ARRAY_SIZE(sa8775p_qos),
+	.sbm		= &sa8775p_sbm,
+	.irq_errs	= sa8775p_irq_errs,
+	.num_irq_errs	= ARRAY_SIZE(sa8775p_irq_errs),
+	.err_logger	= &sa8775p_err_log,
+};
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
index 4bee299bd15c..a23349d64722 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
@@ -120,7 +120,7 @@ static const struct qcom_cam_icc_irq_err sc7280_irq_errs[] = {
 	CAMNOC_IRQ_ERR("nrt_niu_1 encode", BIT(4), SC7280_NRT_NIU_1, ENC, 1),
 };
 
-static const struct qcom_cam_icc_erl sc7280_erl = {
+static const struct qcom_cam_icc_erl sc7280_err_log = {
 	.base = SC7280_ERL,
 	.sbm_mask = BIT(0),
 };
@@ -139,5 +139,5 @@ const struct qcom_cam_icc_data qcom_cam_icc_sc7280_data = {
 	.sbm		= &sc7280_sbm,
 	.irq_errs	= sc7280_irq_errs,
 	.num_irq_errs	= ARRAY_SIZE(sc7280_irq_errs),
-	.erl		= &sc7280_erl,
+	.err_logger	= &sc7280_err_log,
 };
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
index 4a74fc71de67..c69bb387aa93 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
@@ -113,7 +113,7 @@ static const struct qcom_cam_icc_irq_err sm8250_irq_errs[] = {
 	CAMNOC_IRQ_ERR("ipe_bps_wr encode", BIT(4), SM8250_IPE_BPS_WR, ENC, 1),
 };
 
-static const struct qcom_cam_icc_erl sm8250_erl = {
+static const struct qcom_cam_icc_erl sm8250_err_log = {
 	.base = 0x7000,
 	.sbm_mask = BIT(0),
 };
@@ -132,5 +132,5 @@ const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data = {
 	.sbm		= &sm8250_sbm,
 	.irq_errs	= sm8250_irq_errs,
 	.num_irq_errs	= ARRAY_SIZE(sm8250_irq_errs),
-	.erl		= &sm8250_erl,
+	.err_logger	= &sm8250_err_log,
 };
-- 
2.25.1

