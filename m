Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709920;
	b=WsQlAqzTkyl6alVwdqkCsm/My3/LeHERu9Jt+3AiynsKld3AGJ4ylR35uWRO+GfK1kZ/
	 +SA0DJA97yVlxtUy2yZg4+FwcR/S1TwQsz7vl9p0lfZiaSQk8uwrpTSry2zfp7taKbD1B
	 YUXsBxMvXYpFTBd5ptZxb2PFg71XCLBTxsSBtQgX3lFe9g/VWyjzKhGtKSepISdk0zNAr
	 UK5/+xpiINN2DM7zWZSsdvyk17MGPIEnuYNigyRHtLhP7Sflp//cZSfa4zW/m5Mlhfd7b
	 FNqLBoEqZ1km+IavdqkfnpD3NMkl1a7Kio9Gg//cxFOKiAZ7yE+m/CgYpdiPADdsKXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709920;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QsD3Ois91DRK6qKt2zuTSAMbtmVw3t4WnNRPuhGjn4A=;
	b=ywqHBGMyT8JV2S5uVzPZwEjJJX7LmqYsn/kULDlXyN4yehi6jdEmoh0HhDqJh3+26ERi
	 3oFztyN0ZXvdPyQVwuGTAFvQGRmZVJ1Qce6bDTUcNZz3R54JlkchBfhHg4lr0XGG1WN+l
	 f1p5doM2rJV+G6NwxokPRux/4PCYugHnEvEqAiKmzKrTm/plKxPMeGN3zidQI4WUJwCdN
	 RGbFiz9NZysIvzhxpqVoHGF4W2fvExKqq2NMLZotanFoYxLtnlmX6PcgUG3Kv/wzKsXZZ
	 gKeNejGjhs7QrrP7qFXBF9pe+coJPsujUnT1p3+dlXJ/gHShmtbjSWAHvtiemwamPCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9qNAIwV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WtNXw3LS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E05606A686
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E05606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9qNAIwV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WtNXw3LS
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9WAlk2734046
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QsD3Ois91DRK6qKt2zuTSAMbtmVw3t4WnNRPuhGjn4A=; b=C9qNAIwV9YgRY9yK
	4jpFbZuplNl4HJSrNhYmi39Lb7u9++gMh3BJO2BkzPqQYhU1yexGx+E8YUkCYdZ9
	CvZ4v/8gv30KMBf2ISzKjjBnTg3TjRaMk3vR6yDFGTc81SRsONu0shsTIAGFpE+S
	Hi4r+gPIVglRJHUs+ep2Ykk46uK+jOzmawvEgaJVkj0aFGY5zCOixfz02C3Uomsa
	cNg8f5nI3UyhFgIpy7rnHbJtEPLgsZf5TVts/uEhmQl2qO6Aif5A+66ymLAUNn3W
	qvTik6nm9Q3cqTd/PRG6z0RMOmhNAY1u/jTQZpNK0wBdOcWZFdJFsZ1tg7eZFXtt
	yn1KjA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6tfm8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:38 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bcb14c6035so2227748a91.0
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 01:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709918; x=1799314718; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QsD3Ois91DRK6qKt2zuTSAMbtmVw3t4WnNRPuhGjn4A=;
        b=WtNXw3LSVTWXKmGE0P+UznyXFRmZ4zQc6JbWfAwCEGxOqRL+K/EVTabZ5tQ76QqJrM
         0vmemL4Br7PQjpWKDmkCh0+JH8FeJ97t6SMaaBPgDpJEC4HAW1AhcbavTy+6XGcpqA66
         3qiCQLFRuYAHGzEIB5G/Gj1WwxXk93J6Kl/Fj/xQnQytnAC7unIZ1HElhiUb/X29vcfs
         RpHE494xHvCohTyRqjnIw3LbILzKP9OqazbTtmsJ2IsxDTrXn7SiKg4Ga9G6lBGGSi6Q
         +uThfzRsOKlS604E6gAeiatlireIqAAJywWr4RpHund3Ti8QfR+1w476ey7V9b3rrXyZ
         /31Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709918; x=1799314718;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QsD3Ois91DRK6qKt2zuTSAMbtmVw3t4WnNRPuhGjn4A=;
        b=jyRRl2DLHeVKdN1Bqk3MnLHj+DMAnAdzgeWy69YQtOMzMYagVkK6+bFtQkvlt6NEmY
         PQFqY21irJfL+1uf/TaIXvvDdHz2Kp5A7jEqxYVOJEaOWRtqrQf+XGtMiTquoCP+YLqn
         +0LTfsuELp1x3syfaqqTALQC+Amqyqt/02pRpWi7NyscKt+uI4JpwcsDCTqPcd+4XytM
         2PzimTGrFYet77zqEk+RDd6Z0MGkciugiSazBttPB2PNnBjhh1+jwrrKT3oR2q6/Jehb
         fj/THbAs4E43zoD3dAo7WFsFvOG8+Ym3bQFgdk+LhnQ7uMvgylqj5HcZi9hmN3IIneMi
         F5Lw==
X-Forwarded-Encrypted: i=1; AL+hErFGT3GlzW4SUzZMKNMeN/pbTmdFTRd3/lROqV5HNgjr3g4kZbVbceiVV+yAZbaxe+t4tFren+O+6A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHD9MpgYwxCJZS2XyzikIp0g6kcecP/Kg7CADcahhq8g8dCyAXq
	TtyJl6ddZSDnAfTsMAmxBnFqb098avaHLbQ8H4v5ThTF2oN/lDX/BXLf80qdfF1onHTaAW7//Z0
	/YPEKp2ZToK/p800i93RvKjxPFq7TAkyoAzvQdv0UWaJYDKlNVMqAlAYQaMlSew==
X-Gm-Gg: AZFdTZeDnfHInYiTgv2lVFR0mZ3rF25S0QB3N2mQdh9ypgs8XWBOodQqLlLglzcjFK+
	g7gmOt0BYmlX6Gx6jFIWJbnhqJAm22VGE19y/6hpJ60sJNiodM0gT7A50EW/caDWlKL63maMllk
	Gz6zgbNqrODal9BJEaOCMYJstaPGdjNjLDCx9GqcmbuZyQYDv9TrvkGrToFf5foJ1NGYoDeATaz
	RjofA6a+pVynW5shd6+Rv8PZVV441us7/9gNpQWPpvd07eK47FMucvLYaaiR8Mc2LnfXE8phHp5
	6HudWqPjgUhwO6Qi16ggIwUBuaF8b+DovQQUtu74elJHKs2zfgWP6hF56hYxO29VAWfAHQNXIOG
	XX3QbzNrV8ZmhPYJDD+bmz/vu+kPokrrY46OaWGjmJ7cGpdEnfR9aVIlQZMkGdco8dIPvlGYVH4
	dJXgs=
X-Received: by 2002:a17:90b:5606:b0:3bc:1581:1bb5 with SMTP id 98e67ed59e1d1-3bc15811df6mr17410889a91.65.1798709917826;
        Thu, 31 Dec 2026 01:38:37 -0800 (PST)
X-Received: by 2002:a17:90b:5606:b0:3bc:1581:1bb5 with SMTP id 98e67ed59e1d1-3bc15811df6mr17410863a91.65.1798709917262;
        Thu, 31 Dec 2026 01:38:37 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:36 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:35 +0530
Subject: [PATCH v3 05/10] iio: adc: qcom-spmi-adc5-gen3: Move
 adc5_gen3_data_pmic definition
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
Message-Id: <20261231-pmic5_gen4_adc-v3-5-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=2332;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=2rRxE+Ix3TMmsTF+pMOfyaOHWNI6gMkhqdM0pVz2aj0=;
 b=30yb+AtPY1nIIiFncYN4iiSox9EUw74CuTkKDVFoomkSeooYjfz99lgUnyVexKTNgHYVOKDaH
 WM17a5lfRtxArhtZPISp4Oi/i2mXt+HRQYh181KxlvtVKZKDUwS/qJV
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-ORIG-GUID: Epz--0Aphfl2yqgbtxOhetA8adXGT8VS
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b36229e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=SXFfcjPJijEtQyQq2woA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX+xxMV6opcFqP
 zplx/CtTwB2w4fF2sAjKUQ+OMMW2GIXOkPmG5gty26cfIlFycfnCTVX7f6Zwj0LLN+vpSjvizci
 cxXGA3AXfKGQ0C5IuC3OTXJiD8w5P6w=
X-Proofpoint-GUID: Epz--0Aphfl2yqgbtxOhetA8adXGT8VS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX084LV1QoqMBN
 E99PKlMj9f30EU7VBbOzCuWn/JUDx7Iv5eNubZq9Oyu+IylbTpaFp5RR2+1mEgWkesg2xHsYpvT
 rCBNXp9vHXK3JSvJS5Xy8a2a3YdiyRQSZeiSdLRNOAgh1HdZtjRsxt5+OVOxEyTPzVdWX8HE4/G
 NN3TyeULYS1ZhyhQZyELfQlsL/h67z0AvIv6H1KDJyw05rl1QVl9MH2xAiXd8ir9iUV/KOTyk9m
 KwFYAIVwKEnlI7eeQVzN6Gr9YOhuQqjnRklKCMaNXX1QXCoPMrow9UUdju9h1ySaFmEP+3W/FWh
 QHN2y1E5y13ZK19pDREVYS9cjxL8kcLXMXsCmLtujtCKjB0LNRchUeqvo7wwG8hc6E+26ggrUNu
 KWi1FQRrRLl7s/+GrDQeS9so1d/e0tIAnB6V9XKsr4yywUUpaodV+UOwqlVHnt9w8ekzdwmVTmO
 e18nqQzLGBwHFG+SOUg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310038

Move adc5_gen3_data_pmic earlier in the file, to just before
adc5_gen3_get_fw_channel_data(). This is a prerequisite for the upcoming
Gen4 ADC support, which needs to pick between a Gen3 and a Gen4 adc5_data
instance inside adc5_gen3_get_fw_channel_data().

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 drivers/iio/adc/qcom-spmi-adc5-gen3.c | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/drivers/iio/adc/qcom-spmi-adc5-gen3.c b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
index 7c3ec914f0d1..ce21d8215b26 100644
--- a/drivers/iio/adc/qcom-spmi-adc5-gen3.c
+++ b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
@@ -433,6 +433,21 @@ static const struct adc5_channels adc5_gen3_chans_pmic[ADC5_MAX_CHANNEL] = {
 					SCALE_HW_CALIB_THERM_100K_PU_PM7)
 };
 
+static const struct adc5_data adc5_gen3_data_pmic = {
+	.full_scale_code_volt = 0x70e4,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
+	.adc_chans = adc5_gen3_chans_pmic,
+	.info = &adc5_gen3_info,
+	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
+			   { 85, 340, 1360 },
+	.hw_settle_1 = (unsigned int [VADC_HW_SETTLE_SAMPLES_MAX])
+			   { 15, 100, 200, 300,
+			     400, 500, 600, 700,
+			     1000, 2000, 4000, 8000,
+			     16000, 32000, 64000, 128000 },
+};
+
 static int adc5_gen3_get_fw_channel_data(struct adc5_chip *adc,
 					 struct adc5_channel_prop *prop,
 					 struct fwnode_handle *fwnode)
@@ -526,21 +541,6 @@ static int adc5_gen3_get_fw_channel_data(struct adc5_chip *adc,
 	return 0;
 }
 
-static const struct adc5_data adc5_gen3_data_pmic = {
-	.full_scale_code_volt = 0x70e4,
-	.full_scale_code_raw = 0x4000,
-	.default_decimation = ADC5_DECIMATION_DEFAULT,
-	.adc_chans = adc5_gen3_chans_pmic,
-	.info = &adc5_gen3_info,
-	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
-			   { 85, 340, 1360 },
-	.hw_settle_1 = (unsigned int [VADC_HW_SETTLE_SAMPLES_MAX])
-			   { 15, 100, 200, 300,
-			     400, 500, 600, 700,
-			     1000, 2000, 4000, 8000,
-			     16000, 32000, 64000, 128000 },
-};
-
 static const struct of_device_id adc5_match_table[] = {
 	{
 		.compatible = "qcom,spmi-adc5-gen3",

-- 
2.43.0

