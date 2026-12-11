Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011120;
	b=kBLgiNkqp3F1JNQLotxgp08LlxHCWNE9r1BGO3yDm9+T0um5l7TQrYsEN/dVG9jts+w/
	 mXsv3aYvnR9SWyG1PfRxY0JHZODoLksgrxBp+r0Z+7pIyi3IjzLFwcje7DUvaSzFOgTfc
	 tb7T29tHBcbYY+LA6JJ+7+G5vaYtCOyeFoqk7hZ7jamqC5BxRGOS1UrWQKMF05dCpttBb
	 pS7jbyIN4TYmTxq18BNGZ7CX6iLDW1TiSjMFHBryV27g4v1ZV9Svl4IrOG81qesFxdHWz
	 xrSXrxc19jqciS3jPcDSqwl/H/Bj6lJ5PKaCROgm1AI7zKy49hmRMf8b0qB0BpyvWZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011120;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w8JMvYCU2ukJ7gtBYngZJXFi/3zA7vYOWxBEjUcLI4A=;
	b=kWq9uX8T0kpGeP9WvD5uzYPiHfe96Nrzixs8WwlKLFW9Mt6FlI+fHRrBRioAouBVFcz2
	 dNyJxPJtaAXVvwrkv55CzZNgbGqcIltbrnUL8exIYZtEHyVEAxgeOAFOonezaoGvUIBjB
	 PNrnTfB9siSf2nzE9QJ3sIF2Yw2CSJHR2Uk+Cb4snNi2DsyAE0HqeDWbapNjg8M3LYoBZ
	 co6kruZN/eeQjEF1a2RQkK7iPJvZMEco1qX4vpFgbtnPOkM1j8MLQEuZdLcchJvD190Ij
	 d5vzmy8CnvuX6VkAQ7KEkSLQRyRe36SodPsDjAfjOBtnP+3SieomPXZXs1VCPqRg+UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T8xwpIpS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brHBGdP1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB77606A31A
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T8xwpIpS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brHBGdP1
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuM6Q3463774
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w8JMvYCU2ukJ7gtBYngZJXFi/3zA7vYOWxBEjUcLI4A=; b=T8xwpIpSgoe1Y029
	gZv24YurarmLhk+SVvpi/4pgmVAA4D2rwTyNRey7RwfvsRnoey9OjPGUB8RZF5Kj
	Aa/ZG52BScHHNA7rYNJzEu2FSLn+39mAJ/bI4i1JbWKPL7dXN3MdGv2+Ap8A05C6
	oBFB70Vcui9yqzNW7OnxM7JzE6uRzSkAPR9An8PhlZRi7eZ27RqMu+gDC+r91CyG
	Hybv1FtZgelKZDiyuUVPwvqvSu9XaaTmQyhxkEwC4KSt2iq7gStBMJY1wJcphDaG
	6mysSDc1+QlgJyp0gQxV4fCN/eY5/tJpg21T+6N5IjYXQoDE7svnSlO6M5Bjq8oR
	2zintQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbbnxy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:18 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8dfc23cde93so1083233b3a.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 09:45:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011118; x=1797615918; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w8JMvYCU2ukJ7gtBYngZJXFi/3zA7vYOWxBEjUcLI4A=;
        b=brHBGdP1Cs8IqYc7NBSxG3o8G5PB6Kr6vQWceKhroBR/YivnIYxFHhosab3DvYy5XB
         ledr8oSjrJV7L/VAdDKvt3qRluoh6VoSMuFpiN2PX/c4aG07fuZJCKnldyf+/5xQS0hK
         F36WmDsKvrt2YVfkCws2G4nAsWBofUV7vmaCtGDjwA5nTn8bdg1HQvhvRqffq6rTv3p3
         2C/BuEMcDfukQVOVc6hPXW5G7/QVJAUXv5L/Ag7GDrMk/bgKSGYzpLv1uqUHrFsPexs0
         uT6T+zYN4AYVmL9ie+4nyb7GHNJJjmFQow+AYO3jxoA0pIPuj+PN9o0jNe8InL7YXY1Q
         wcqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011118; x=1797615918;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w8JMvYCU2ukJ7gtBYngZJXFi/3zA7vYOWxBEjUcLI4A=;
        b=0brlr76J87gFlPz9C+ZJGcPAS46AneSlM0AWMfnXaM2w7oO60SYASnReCsSQPD53DK
         1yOH3Tg5gGCxY1i6MSenFjmXOL5oIGf6O8B/M2Dj+UMr0od8JFH953ODJ/50+vH6XtJ7
         g2Pqf+a1SROCHEPD3MQ7oLfYKxkmhgVmzN7YUZOsPm7JI0ebN9qqclflxcHS99WTOkGM
         2ypDJtX6xqxrVgF+jZfCIQGuiGuJIsb21nSx/CDwxuCTaVXtpsKHUf3wKtC1U30x7e+M
         u9Cx1FNesy1RnXJrxCTRBVYhI8jWzrgAPBTwzhgKlYUJJuxJynp3pW+TqQgg++EuxQJF
         GyFg==
X-Forwarded-Encrypted: i=1; AL+hErEzGvAqnBpcIL1doQbRskAJvdjSnUZTklUc9w+x9v0ne2pKlGvUbVg0sF51MCey0SprofJmeDtSeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNfJno/Hsd7I8ctkabZ6hULC+VPKdO+p4KQyYqDqRPk/b1hUqz
	rDnu2vYlfnTghYnLAmVXWAPNFY+ukwnpDeIRjTLX+k/IiCQp161FV5eiHD9Snwa04NY7nmjxQo7
	D5guwmTQmdBpmNdLv4ETsdM7pyBocpkix/fkvFsWhBhkDi/eOC8P54V+/oS/rMQ==
X-Gm-Gg: AZFdTZdGn0zRDOy1LktpPE6nSRhFDTQ6rmUAyZIA2lPgteGByw1QqP/0oS8ZJr9oGfu
	xwohv9/mi0NV1unYhjK0b2TW9eNmaFzpgDY1zyD51xWq2tvL9cS7y6UzB/6SM32pzCLhvyTMV0T
	s10HBgvykHvTdMs5nxFqLbixAQwVDuPSpdFf+Aktk1Fu0uvIjAyCxG4yKs/5L7GFpEJ/XgHXVaK
	XLGGr4MO0qaOW4ijC4hQqNn3yzAcz3jTF/zRclTEr91PRqs//6elrOWoQAoYkG7AzsgtR7FMNwX
	21/ZNZSpfKjY4J93w552GHXnJV2PdbNMuUmD3djy43vpeNzMFelRQuCwa3ZkltarskGqxIcq4Rt
	C0gPNug/CP8KLlKhSZLPJH5li2UluqZfls38js4LoY+/UC3M6tavRrtfTNmZiUnLiIJuLQT/HaC
	rPrh0ga0g=
X-Received: by 2002:a05:6a00:1d92:b0:8e1:2adb:6357 with SMTP id d2e1a72fcca58-8e7c8a5609emr3349415b3a.46.1797011118342;
        Fri, 11 Dec 2026 09:45:18 -0800 (PST)
X-Received: by 2002:a05:6a00:1d92:b0:8e1:2adb:6357 with SMTP id d2e1a72fcca58-8e7c8a5609emr3349374b3a.46.1797011117708;
        Fri, 11 Dec 2026 09:45:17 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.45.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:45:17 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:34 +0530
Subject: [PATCH v4 6/8] i2c: qcom-geni: Vote for SE clock rate using OPP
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-6-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Mark Brown <broonie@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com,
        arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-spi@vger.kernel.org, linux-i2c@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=3052;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=12O4bJJdw0yPtXKMd4F/BrDpuN7GyWFI3kOdbRjW0o8=;
 b=hE4wqIlJWB9dQGlOpRRZf0HlZuBXBuU/stmr97nYjya9YwZLR8sdw7xfLYGKeeBKDqI5mkZts
 uXifqLB/64sAGlS+tGes2mLyzPfkrbno8K3a/l/WallGUPuwsS7Khir
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX6bMLbn3qs54l
 fIVTRR73nRNtfR6qkqIvkOETQdEDmrd9tXz4ut1xmyOJMm8u0AZCB/tCD6/Et8i2lxaoVj7Bhnl
 tNERCFe7hwwpHam1Ri5qzIwVK+R3r+E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX38V7Rbx0IUoe
 I39dEnhlHVwNpRJQp7BPJGhvah78vEnqmAOGe8PU1ONhP5aNHea4F8+qmvWhYChoSp/mzKNiRjC
 3okAc9V06vsi82iubuaeyipHbieVQU4i84myjMIxlga+WBuZk2j1byzmtUEDuY0JkzaA/G/EDF+
 sn9nKQMliZ+Pae45Vs4WcdgZGj1Xp1UixLbau6K2Lv59j80Kp8aKg1hrEktGaO6USZPrQXmQqjh
 XH5wAfIgKom06vFIHivhnDbBwXvTSZAjXbIAiiOs/tcp9R8FR+UmVdr/2iiHXYsib5iOs+mVSxz
 ECOhqeKA6XgKBaSiEPTSd4q+/FQsz0w7/bSsZNXUezNX2yX9jIYqu+wV46R7OSXZ7AkA9FvwDlL
 V2nId0USt8Huj/1uK2xw4e9IIIbjIiAapvKwUHgiPdindApoaGmpAlgQEgLhfCJIu7CVACMR6fS
 W2UzkttzwHwG7R/nNwQ==
X-Proofpoint-ORIG-GUID: 0dvS2qoFLZWOkj3IwEuSipVs6iAaQeON
X-Proofpoint-GUID: 0dvS2qoFLZWOkj3IwEuSipVs6iAaQeON
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c36af cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=naqKnnrhZPCzqLgBruQA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

The GENI I2C driver selects a source clock based on the requested bus
frequency and programs the corresponding clock selector. However, it
does not request the selected source clock rate when OPP-based clock
scaling is used.

Store the matched source clock frequency and vote for it through
dev_pm_opp_set_rate() before programming the clock selector. Also remove
and restore the vote during runtime suspend and resume.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-geni.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-geni.c b/drivers/i2c/busses/i2c-qcom-geni.c
index 6779719bbefa..e678507438ef 100644
--- a/drivers/i2c/busses/i2c-qcom-geni.c
+++ b/drivers/i2c/busses/i2c-qcom-geni.c
@@ -16,6 +16,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/pm_opp.h>
 #include <linux/pm_runtime.h>
 #include <linux/soc/qcom/geni-se.h>
 #include <linux/spinlock.h>
@@ -136,6 +137,7 @@ struct geni_i2c_dev {
 	u32 clk_freq_out;
 	const struct geni_i2c_clk_fld *clk_fld;
 	u32 clk_idx;
+	unsigned long src_freq;
 	void *dma_buf;
 	size_t xfer_len;
 	dma_addr_t dma_addr;
@@ -206,7 +208,7 @@ static const struct geni_i2c_clk_fld geni_i2c_clk_map_32mhz[] = {
 static int geni_i2c_clk_map_idx(struct geni_i2c_dev *gi2c)
 {
 	const struct geni_i2c_clk_fld *itr;
-	unsigned long req_freq, res_freq;
+	unsigned long req_freq;
 	int ret;
 
 	/*
@@ -223,14 +225,14 @@ static int geni_i2c_clk_map_idx(struct geni_i2c_dev *gi2c)
 	}
 
 	ret = geni_se_clk_freq_match(&gi2c->se, req_freq, &gi2c->clk_idx,
-				     &res_freq, true);
+				     &gi2c->src_freq, true);
 	if (ret)
 		return dev_err_probe(gi2c->se.dev, ret,
 				     "Failed to find SE source clock %lu Hz\n",
 				     req_freq);
-	if (res_freq != req_freq) {
+	if (gi2c->src_freq != req_freq) {
 		dev_err(gi2c->se.dev, "Unsupported SE source clock %lu Hz\n",
-			res_freq);
+			gi2c->src_freq);
 		return -EINVAL;
 	}
 
@@ -255,6 +257,11 @@ static int qcom_geni_i2c_conf(struct geni_se *se, unsigned long freq)
 	struct geni_i2c_dev *gi2c = dev_get_drvdata(se->dev);
 	const struct geni_i2c_clk_fld *itr = gi2c->clk_fld;
 	u32 val;
+	int ret;
+
+	ret = dev_pm_opp_set_rate(se->dev, gi2c->src_freq);
+	if (ret)
+		return ret;
 
 	writel_relaxed(gi2c->clk_idx, gi2c->se.base + SE_GENI_CLK_SEL);
 
@@ -1290,7 +1297,7 @@ static int geni_i2c_runtime_suspend(struct device *dev)
 		}
 	}
 
-	return 0;
+	return dev_pm_opp_set_rate(dev, 0);
 }
 
 static int geni_i2c_runtime_resume(struct device *dev)
@@ -1304,6 +1311,12 @@ static int geni_i2c_runtime_resume(struct device *dev)
 			return ret;
 	}
 
+	if (gi2c->src_freq) {
+		ret = dev_pm_opp_set_rate(dev, gi2c->src_freq);
+		if (ret)
+			return ret;
+	}
+
 	enable_irq(gi2c->irq);
 
 	return 0;

-- 
2.34.1

