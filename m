Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660252;
	b=MofWLjI79U/TOt90uKGzIHxVpZN3mhDeOhnvEO3X+BdguMJBHiwnnSLJkh8H/qsBpApJ
	 tn9Ruty3QjLes5r7OR7AeAHfdS9RycYKiPjyul0DmwNStj2On6T+ah1IO47b3rPFEEKnT
	 69DzISsiC5gTYPVLmDArw8I5NfSYz4JwN0p4o6qzqqHzg7rSUScDBmtCUcflDC9Th5vFj
	 TFovc+Kuvz0VGL9TA2vzx2NP93peRdMpO5LKxXFEzmviHvtVCsyg2ibH211zF57tWFpkU
	 YWFcS/arDZd499rR+/vdcwVgGRsn7r9a7zfuGsMn0RxUK7GdLCUzvoA5TcGcX/0qk8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660252;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aUvI4829nsjSjCXp5RCK0OlRl5JDlFP1Kc/K9A1zwdQ=;
	b=TPUfSh2wg1eDg97v0zqhwzN7S1qsqqzBshth4nSN0U1V7pxDp8UK4ekl3N2zGbE5n/vo
	 3Ag3pXcVJFoQ2uq59mu7ax0X0TaZKqw3Wa2ERHkEwN/NAwtdSn48k9OWAa4JSORGzUsMn
	 6gWsrS6HDwU1sDgIK8H7fyhVIzwNoFpu6XCcRF1bbyTrKIPBro8PErbdJnAmIHyh+feJD
	 gX4nKACRE0oV5MyirHNKkGuH81N+BJ/FMdUiDhmWDnMBF/9zVjwzcM6haDGElxZqdC33F
	 4/6ndV6QHr1X7ABMr6z5VFFr3HXD7gUlBacw1ti5WvRRvK5IRY0y/4hSydzSXps259g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hH3NNMNr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jp5ThwcR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4707A606A33B
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 16:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4707A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hH3NNMNr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jp5ThwcR
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FX9av1523341
	for <linux-pm@vger.kernel.org>; Mon, 7 Dec 2026 16:17:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aUvI4829nsjSjCXp5RCK0OlRl5JDlFP1Kc/K9A1zwdQ=; b=hH3NNMNrX0JW6aJc
	xLHKEMhECE1tEYZMb9ss74CUaffjOfT32whhyWsmmuQrQ7K6xyA2NEjTzS0TbOaS
	DHJi3LlOhWe2f3ES+XXm9gn0U7DUYLZHBy42L+6lInlT7gHc1uqeckZaUybM2dKV
	sKQKVULfX2OvuRx9gGW2FdbuOvESvlsDK7u1WsleuZ5yyheNPMKN9aVNgLRsNDY1
	243GbvJ+HbVSBS/fr6rT/NiKBBZhxe0zg8ZIP4KF1a8XKG/QYVjugX2vIafiDZxu
	MoU8BQkp3EwzElIp7nR8fxUEPzcnNJNI94L+bISeG1yMxr6el+YNDO2xELSIyX6m
	hyzMQw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9jg15-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 16:17:31 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b50256700cso45294967b3.3
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 08:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796660250; x=1797265050; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUvI4829nsjSjCXp5RCK0OlRl5JDlFP1Kc/K9A1zwdQ=;
        b=jp5ThwcRaY3D4I1bX1yebCWjE5zY9zl4qkwHVumyVIwouEsQxKtZu9TtiIsIvq3s05
         LeyAy5FnaF6blMDV1ZJXHRiixDA/b5s17Ql54souPb9xQWOYLbhOR3zfmbkavSq+/i/g
         3Q5vVTUDuvWZKA2+KjgDptmxq8XYRetJc425HT4f8Qi81rVlycoKsStx9cVPRr+ryyhL
         PfKJEaPQA0/Ih/sckGjPpvxF0SqVTH5poTW9mYcuM0Wsxb7UMSgEdQ79QIxORzTSnvU+
         Ra4OcPSahyg0Lu4/cnGHeuJdwv7/7ytKpXE3tYzqpKM2MgPRlAIKoyxKobfVTbvBoT3I
         88xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660250; x=1797265050;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aUvI4829nsjSjCXp5RCK0OlRl5JDlFP1Kc/K9A1zwdQ=;
        b=LzNEecNiFfvn9Ne+S0X7LM3fPlHDALVqBDl4adWhJQeayrunLuGtEKr05sZlVYXa1Y
         2NwJhENyxGn+J1WL6/BqmY/WILTjBzrp4dZH06fnQowSkP6NBInjCPDR6QQtXiRIR0KW
         B2+iXAr6gQyLEx+QrRHPKtS679CdyWnytLg36j9FYWSCQdziXJqiE+WkPWe1NJ5bs2iq
         5yyrnM47wpkHHjE0g0lLURY0X5HjCZ9+uUFS0f1xfg/IY+R/G8fxzjXJkrUMtdfyjLus
         WpJet+Oc5igP7LycuW5nvN4L/rQQPLRWWoDQJhap0+NPpARc9BtJu5Hwp0mda9bPJ59g
         Y4Lg==
X-Forwarded-Encrypted: i=1; AL+hErHdyop59Ta7YDEWGNT1Q56Dgyr3T/4oHuFHc7XwQpQKmczXhomX8JdkxoQ/eLWGRz33U9LNxhbrQQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHpYPlr9m0xfHm9fYhGJJfkucBwL6cqGpwoyyJEyjP+uBzmhU8D
	cVgHikxKDIfV7yjc7qmZQ1sUBk8L/VLzZQJkirV7ZVoxqc07H893rupNDf/kuEPuRzv8j4BtZ7Q
	ABd1KCL0J9V/4w1JwpJsBMdvc/Wf1ID/hUdiT9/cVXLHLTkymqAL/n5hu47BPJoFOFdKrhQ==
X-Gm-Gg: AZFdTZdsuS9LwKkZWl/2c6MGWeY8gibSoIzOLpwnbQRKFRmsidGOZjxDEfew3V0NxWy
	3ZrwNL+TdJM3H/Z/n+xXDEfMAXP65FjWZDpcG/B6vAtfcPOAd5EZnhRznuBHSUU0DyrG1Bc2a1Z
	1prCGbQBQ9pPzySpETL86izIg/NcdJ0GwOQIV5lLUGfv7CcNHY1EutuVidGdLde1WM8GaOsUjFo
	n7DOfFLMf/AFbgIkOhdQymhd8L+P3TSE8WY2i2S3ZSEqGV83AaGZ4a7kcfUesbKUtR7UxvM2mxx
	EF8vE5+63NCL+Hyj2Pq2kwrVrP2bH3bDHoD20aHtvpCJaA4mOuhh3NT1vbcHzrGElbi/G0aowuH
	fbjg28LoaH5kgoURxpHvzO30+WyyxlxboUglyWw59Ej1xv2SGTBaiea0=
X-Received: by 2002:a05:690e:400b:b0:679:2c7b:de5f with SMTP id 956f58d0204a3-67f7d3a5ec5mr4501475d50.159.1796660250357;
        Mon, 07 Dec 2026 08:17:30 -0800 (PST)
X-Received: by 2002:a05:690e:400b:b0:679:2c7b:de5f with SMTP id 956f58d0204a3-67f7d3a5ec5mr4501460d50.159.1796660249765;
        Mon, 07 Dec 2026 08:17:29 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm319068605e9.8.2026.12.07.08.17.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:17:29 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:17:14 +0200
Subject: [PATCH RFC 1/2] remoteproc: qcom: pas: Add a detach callback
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
Message-Id: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-1-86f0c1345aeb@oss.qualcomm.com>
References: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
In-Reply-To: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, Birk Skyum <birk.skyum@pm.me>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1996;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=pjXK0fxAkwxD6/ohGrW60+1dcPxRc/cOZsm96zxhC0c=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrFtwU++jj2jBUAEzD8jFoFtMhQwNC89wD/zdul
 Zfd66StzmeJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxbcFAAKCRAbX0TJAJUV
 Vh2NEACzKRWIMgxDUpJtJ6k12kxyZUKUwxBBpJgeC55IIgyO4o4JKtMRnp9hihoTFzZ05Dyl19v
 R8foi8PYGoe+iJniOuZXcTSGMz2oS1KEUeS7Ktww0a7MhuDeh9TqF5MQNkWBRV6rPdO+6LI2HBa
 kaK9w/l+8SXdEjE1OtjOfgbHkVguRaZ8PtiGduAS1dCXotDsbduZIF+EvNDdAIM8IuNzeVbQSoz
 yw7vwBtRQjxTBNgZu0HJ+H4xoFZ9hMWrEZrmLwrLBJ4yd8GMSjfJrppOFStwolMpATb46k75qIz
 Eh8adwHpYgfs5iSqMnYM6trikwcrCUkooICqgTI2u6xLqT/FXERGkVEhYWfPM/rPIZLP7wUCQQw
 FpVmxAveKwUZSG9Genc1kyKfWE77geEx0Z6bdfbpryLit3sFRPG3sOTT98Dpvqia/7vX8ilNJTc
 pE3a1gob1kqjR0Qt1HCaq7UCoFXkLmv9dqCQ1ewTRaFLwfhsYDQgqNTzVWjD3MOkxUgt+5IQXvd
 4f13s83j5MENbqJPtKtppxY6tB683E+Iq45kQCWrf/L5SKpOgVRJzrqYCcA7yqOZoDba4GDRwzG
 c1neOBQUd6n758wca3pD7xZ5CFdlHNqFDO3dzHR3J4lqKSDpDJRku2baOPLRq4RYJEO2VxlkumU
 m+jtX6PCQ3/smmg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfXyGwTWsmOD9Ct
 6aonMCEYbUeWRMkQuxHMNGbbFfUtP4fRrumuI0zONUJMgLjHINgai2t9Sr3+qYaOblXJ6mBGdnN
 prBVPCvMi4wr4nDxqewR1eKZ0kFJDYAWXUN99GlFEVdOe3/1obRgeE5SC5KbD01WdC/qea9Q56q
 vn14WnjxVfIQgXKFByPCCbtxoelXrQMCCmovcQUmvq38xfeo4RfyGaxUdKM3a0ievpJokDDN/ax
 /TLOdiW7Zm/xouvVw3lyQXuoADYzkHgJ+IDCIJAt+ROZT3a3+bcI/HBT5EU3umtdrritL7/HmdY
 XfL8bYuJXXnifTwb2pytfapzGm41opW9dKnN9YDZ2KhCsfDKdVMKTdj22n/ne8tIramJT4J/snu
 SXqu5tHf6wZVDcES24PE3MV7/2RpyQonENfWLmicibxDZ6thDi4fCAZW6g7aDT/VqrHr/fFrMIE
 Hj35Ti+GCF5FH2nBsCw==
X-Proofpoint-ORIG-GUID: tNSEp2iyBvSLBPo0Noa-ccm6lkFguf6d
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX7jX8Jm4EgXlO
 BFeCCfaIBKahfqSMZlLqPwMsJoAdY1J2eLz3z2WVDfdcTFkcGc+FTLbJEYmOL7wbX/oarD9BNmg
 pySuWc98GC+/u4+8mjYLoCbzxGtLL9I=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16dc1b cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=7z6prjMRDAWq1reYcX4A:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: tNSEp2iyBvSLBPo0Noa-ccm6lkFguf6d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070054

The remote processors the bootloader has started, like the SoCCP on
Glymur, are attached to at probe, but there is no way to let go of them
again without stopping them, which needs firmware the kernel may not
have.

Add a detach callback. The remote processor keeps running, only the
watchdog and fatal interrupts must no longer be treated as a crash of a
processor we are attached to.

Note that a remote processor does not reset its end of the GLINK
transport on a detach, so attaching to it again only works after it has
been restarted, for example after a power cycle.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index ff2483529d73..b29ba49bc93e 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -606,6 +606,20 @@ static int qcom_pas_attach(struct rproc *rproc)
 	return ret;
 }
 
+static int qcom_pas_detach(struct rproc *rproc)
+{
+	struct qcom_pas *pas = rproc->priv;
+
+	/*
+	 * Nothing to tell the remote processor, it keeps running. Just make
+	 * sure its watchdog and fatal interrupts are no longer treated as a
+	 * crash of a processor we are attached to.
+	 */
+	pas->q6v5.running = false;
+
+	return 0;
+}
+
 static void qcom_pas_coredump(struct rproc *rproc)
 {
 	struct qcom_pas *pas = rproc->priv;
@@ -628,6 +642,7 @@ static const struct rproc_ops qcom_pas_ops = {
 	.load = qcom_pas_load,
 	.panic = qcom_pas_panic,
 	.attach = qcom_pas_attach,
+	.detach = qcom_pas_detach,
 	.coredump = qcom_pas_coredump,
 };
 
@@ -641,6 +656,7 @@ static const struct rproc_ops qcom_pas_minidump_ops = {
 	.panic = qcom_pas_panic,
 	.coredump = qcom_pas_minidump,
 	.attach = qcom_pas_attach,
+	.detach = qcom_pas_detach,
 };
 
 static int qcom_pas_init_clock(struct qcom_pas *pas)

-- 
2.54.0

