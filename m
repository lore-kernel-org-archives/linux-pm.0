Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709912;
	b=z5BHBY9WEm/kj+hodxvZF8eXbaW1QyMmUDD81isNT9x7uIHx/+fZpTzWDqt1i1zyZu4w
	 kdVwRuCI6nJ6M+1YkbKF9FHw2YKbNrO+irFk4CiBQlQO5y2ua3l4pagWuFIudPC+8hdCh
	 YDElWXPYr2tE5rm2pgkPC5zez7NXIgKkJLyt6sRa5aSuAExFG1VJpF3k/MrwmONEqURS/
	 gj824rY3oC7pHVrmNLcN9hdpNVBsVHQg3uBrgJ3n8tEVEq+xQH9GCvSwvQnonTcBt7CVS
	 QPbZMZgS2NKCTuwRi1WbLv7zOG4aIz1lAQ2IwaV4dZtSRiwO+XD3rfwvpNcMgevuo+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709912;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=73ngA5DmJMq/ua5JXzDQBQIV3JcRx4tOzrRxMp31vXY=;
	b=jA1NsKg/349wczPV++tFL0qjeh7R6yBAuJWd9rrWxLP4T6uTADekAar50L8Arj0/Ozip
	 KaNpcxGPTU9nk/LkQ1JevPJeuSGoEqTBHixqBc5gOq3Gh/IhPurmv4s+1P7cvloUaj60V
	 7v6zWUtbNMykatK62lRXEsYhWEHYeoRqkoevi87onwpTM9C6KxJMwZ+SRiqz3AUuw5meP
	 wm5BzF9N7MMP05VOiuhAUW24/eIaM9JT9BY2EPOfWX2jBVH5boThcpVv7yTZo+YHXOfjg
	 kMxC5XYgBBJs9vzEyuoRxee1v+IuimyhYXeFWsFiW+WzVvBvE7G/k67Nj7tN88ib+lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ewNl2ZIw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WZvq0PUj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22FC6606A683
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22FC6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ewNl2ZIw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WZvq0PUj
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VV8o276914
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	73ngA5DmJMq/ua5JXzDQBQIV3JcRx4tOzrRxMp31vXY=; b=ewNl2ZIwUbnoGguD
	C7CLwj7L4rxXGRSyeJmphGSwFfDZtQpsKIKnPsgGwcmosTgzUZyVZaGYNIZ9YVla
	K9IQIETvswsw4b+QyVgRVfYfIJa10z9DsVqYHDHKsZa/r0OGsz8+hMS0Uv1fToCc
	4Gf8A34QfMW9N/C2SIR1JxgZlAJ9oAFS4pRImYpSLbSXVbWGdTyLCnO0q71kqH/O
	BBfGvlO5PmO1il4fqLJCQnE4jUWdnpU0x5wJNKk1gei2kaVU9LItDqcOg5xLC8SE
	n7VhX0bmdmSnhLEB1hWu8RSH7XGQzJU/UInZ95h/wpX81rfq+cq3ZnZ4VaMS4VQz
	yxWjzQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayv1v4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:31 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc38e4292aso3749139a91.3
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 01:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709911; x=1799314711; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=73ngA5DmJMq/ua5JXzDQBQIV3JcRx4tOzrRxMp31vXY=;
        b=WZvq0PUj58DO8KzlIHsnn1curQE7ncpvThCl+f6iYwtbK71i0WYk6fm4V+wlPNQjeg
         N9efzVQYZAn8MLXuesehBp9Ckym47KJc9vVs94f41Q/0xjGCtq0Kyqoug7McY6Bd5mDm
         1TUgiTNJDrsM/agYGo1Gev55hJRjVZ3ASkjVmOYJnoQfgKN5FUgCBrhylIhj2FdKVEbs
         Sq6Zrc8cdPi0XG5CFFc+xJmrYxXeXKW7NpOKVroiQXp8/1i41gj8HeYGlr1+xEdyk36O
         KxTLXsazDPdsI9N3OZ621EvD1EuZSeceQFiJrDfJKkbG0D2R3Mwsm4ZZenpU9jHqJdsw
         /SsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709911; x=1799314711;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=73ngA5DmJMq/ua5JXzDQBQIV3JcRx4tOzrRxMp31vXY=;
        b=gHwMVgVTX2hTBE+bb3acTtIIVc43h1nY0NOE4cjCODQFwxsit56uDBbtYdWipAP5UR
         IgCL26aECPm5/E0gmeVNQvW9Gp1efFtpy9QagHasoF9dlZRdyoj0xo0/cp74pkLy5jYF
         EEDPKQjvApir1ox1CoxhvQ99+jpX1EUeKPDo0aqWqSxYpPWDK+v85CTze/TzEYGar8mV
         wP0Tz007n/UQaEG2hiEq9Cp0YPHnDYnfkO1Pvr9oI/GhdTtKC7H15uvMQkjwa/t4+QzC
         1rq+ft/Y6DEvpeL8jhfce5otIk0riiDwx5zz+m0SfpisyMaKfIJwjyi8SWqLxcS+/Osr
         woNw==
X-Forwarded-Encrypted: i=1; AL+hErEcPxUJ+8EQknskWs7lmc+FGH3YGkOjZDDilUz+lg1IhwP8sWrPzZpMMtK3RR/ZVS99QVZ2Q2tWGw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHmONWcVKcsdKnwV2OYMrWQVbHL/2SD0F/Y7iRzClNsmYPekOW5
	zXz0B3d7s/jz+1Vj4G2AQGrUOsOJqrj/liePLqEGi7+i+9ey3UDlss+7gEPbfPAqyn9M1jOdgAM
	yy12Qrb2RE26Zq+K+J6nK7cpSoLfRCLpghwlYW5RJekiwVKAGWwYgDzJtNAqCRbkz+Y460Q==
X-Gm-Gg: AZFdTZdlUX+1K3JTTBQ3NXsz3AyEEy3P7Cx2PqDn/Cf9cYz1AcAJx+MRffCAaInGrND
	uECZQq/MrnEzAIM1NPufF1dCi0eKuECEjt6rWOPUPgIN7WhDtuciLsupmjMDl6eVUE2uSpF8i02
	HSrWHSFCZHk86KBJIJEm9FnwkJmwsHw8BJTKDkVx2Mt1V6wdaTqEddGYJvLYhLLD7BJUkM1oUha
	2gQ0lOuYBtIqrv3gDFPDIx8WGoFqcD8VR6bPzBtFhdviOEWHSquwPc94JEruIcbHKAyorENlov1
	OoAUVr3pdLr5ke0wWzKcnmLjOT+rRtRnYWRSaDU+Fu+XOgM3z7xoiTjVKzEpWoAW27GqdJ/Thgu
	8h24Diu9SVOcYxcM+QuSOArQlbeWTa345VmEHMPc+8MtDeV9r4XavbvG3Wlw5IlQ1vQUHVfAgrD
	mrLj4=
X-Received: by 2002:a17:90b:57c8:b0:3bc:d696:48bd with SMTP id 98e67ed59e1d1-3bcd6964adamr4803428a91.55.1798709910517;
        Thu, 31 Dec 2026 01:38:30 -0800 (PST)
X-Received: by 2002:a17:90b:57c8:b0:3bc:d696:48bd with SMTP id 98e67ed59e1d1-3bcd6964adamr4803415a91.55.1798709909987;
        Thu, 31 Dec 2026 01:38:29 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:29 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:34 +0530
Subject: [PATCH v3 04/10] iio: adc: qcom-vadc-common: add a parameter to
 qcom_adc_tm5_gen2_temp_res_scale()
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
Message-Id: <20261231-pmic5_gen4_adc-v3-4-e0a9dd66e52a@oss.qualcomm.com>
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
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=4549;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=5ogxrUQDkerSeyJTHcaHH6cNaWF1h9aYpxyW/5o/rQ4=;
 b=MNoNZY9WPW/l8eA4oADInhd2hvJWXu0Is+YHFmBAxR2TdMfjDvAmDTgLLjFm5pPUnvpSmMDUZ
 k16MbXna3ujABHAXt0AC4qaTBWyqA53BQs5V8xaGab+lVngOMmbGyJs
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfXwO8ye7vj2ow4
 lpYXY6nzyr46q5zi6QvEQhLU5RABDsK/3j546Dyoer9zWGDeG0ETeUjHHM/7cePbRhzpTiZeYLa
 KN4/OgzCUp98BAeGzDNnzngyRAkDcWU=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b362297 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=WAwrMEAp4dYpLBYozL8A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: iWuOh2g44NnUMrhR14u2crwxhMqeGwwp
X-Proofpoint-ORIG-GUID: iWuOh2g44NnUMrhR14u2crwxhMqeGwwp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX931X6MDMQLXH
 sRi3+ItrA0js8Z4J9GBPYDBRxKrRDZeC80tx3zssmjlJo+PuRabffePO52BeUTcu/dWJXO5W0Ll
 zMqO8UZ28yQLGOMOPPg9W96oHTND69xr8D/l3nQx1mt3XZd7yRpexMO07bIAhBCRQEk+Wj24e8O
 uLcXKuDsM9yL/isj8CRkoie35WKz0GL7Q40Ww8qKiOtg4d+uIEJX779dBLHCwivtGVAcq8KBEFs
 189fNg0MiSdDYuYp5OHep6h2fXDbw730Ey1s9He20oBSzWohPv0MA2jDhfwcDposMLJ+PSA8/Ox
 ycx01sizWqrJ3znwgxozIfp0sLxDPr+YsVdXa5ts6FhFt4AgFZJ4F52mcfI/VRlwxcT4C96Ssy2
 GAd5twn1yz6UyDGKhnb0o7OxVdv6NMUoxSRxKnOVToEvZjzczPPjrpm+NodB8SiDiNtcY0bccMf
 1rKXYrmMHQj4DxtyiCg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310038

qcom_adc_tm5_gen2_temp_res_scale() hardcodes RATIO_MAX_ADC7 as the
full-scale code used to convert a temperature threshold into an ADC
raw code. This value is specific to ADC5 Gen2 and Gen3 and does not
apply for later ADC generations.

Add a scal_code parameter so that the caller can supply the right
full-scale code for its ADC generation. Update the only existing
call of this function in qcom-spmi-adc-tm5.c to pass RATIO_MAX_ADC7
explicitly. With this patch, there is no behavior change.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 drivers/iio/adc/qcom-vadc-common.c            | 4 ++--
 drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c | 4 ++--
 drivers/thermal/qcom/qcom-spmi-adc-tm5.c      | 4 ++--
 include/linux/iio/adc/qcom-vadc-common.h      | 2 +-
 4 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/adc/qcom-vadc-common.c b/drivers/iio/adc/qcom-vadc-common.c
index 14843b41d64c..65f5343ebca1 100644
--- a/drivers/iio/adc/qcom-vadc-common.c
+++ b/drivers/iio/adc/qcom-vadc-common.c
@@ -686,14 +686,14 @@ u16 qcom_adc_tm5_temp_volt_scale(unsigned int prescale_ratio,
 }
 EXPORT_SYMBOL(qcom_adc_tm5_temp_volt_scale);
 
-u16 qcom_adc_tm5_gen2_temp_res_scale(int temp)
+u16 qcom_adc_tm5_gen2_temp_res_scale(int temp, const u32 scal_code)
 {
 	int64_t resistance;
 
 	resistance = qcom_vadc_map_temp_voltage(adcmap7_100k,
 		ARRAY_SIZE(adcmap7_100k), temp);
 
-	return div64_s64(resistance * RATIO_MAX_ADC7, resistance + R_PU_100K);
+	return div64_s64(resistance * scal_code, resistance + R_PU_100K);
 }
 EXPORT_SYMBOL(qcom_adc_tm5_gen2_temp_res_scale);
 
diff --git a/drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c b/drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c
index 910b241fa94d..6ff116541ff3 100644
--- a/drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c
+++ b/drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c
@@ -252,7 +252,7 @@ static int adc_tm5_gen3_configure(struct adc_tm5_gen3_channel_props *prop,
 	/* High temperature corresponds to low voltage threshold */
 	prop->low_thr_en = (high_temp != INT_MAX);
 	if (prop->low_thr_en) {
-		adc_code = qcom_adc_tm5_gen2_temp_res_scale(high_temp);
+		adc_code = qcom_adc_tm5_gen2_temp_res_scale(high_temp, RATIO_MAX_ADC7);
 		put_unaligned_le16(adc_code, &buf[8]);
 		buf[7] |= ADC5_GEN3_LOW_THR_INT_EN;
 	}
@@ -260,7 +260,7 @@ static int adc_tm5_gen3_configure(struct adc_tm5_gen3_channel_props *prop,
 	/* Low temperature corresponds to high voltage threshold */
 	prop->high_thr_en = (low_temp != -INT_MAX);
 	if (prop->high_thr_en) {
-		adc_code = qcom_adc_tm5_gen2_temp_res_scale(low_temp);
+		adc_code = qcom_adc_tm5_gen2_temp_res_scale(low_temp, RATIO_MAX_ADC7);
 		put_unaligned_le16(adc_code, &buf[10]);
 		buf[7] |= ADC5_GEN3_HIGH_THR_INT_EN;
 	}
diff --git a/drivers/thermal/qcom/qcom-spmi-adc-tm5.c b/drivers/thermal/qcom/qcom-spmi-adc-tm5.c
index 12d30affcc5d..d26b8a8aa408 100644
--- a/drivers/thermal/qcom/qcom-spmi-adc-tm5.c
+++ b/drivers/thermal/qcom/qcom-spmi-adc-tm5.c
@@ -600,7 +600,7 @@ static int adc_tm5_gen2_configure(struct adc_tm5_channel *channel, int low, int
 	/* High temperature corresponds to low voltage threshold */
 	if (high != INT_MAX) {
 		channel->low_thr_en = true;
-		adc_code = qcom_adc_tm5_gen2_temp_res_scale(high);
+		adc_code = qcom_adc_tm5_gen2_temp_res_scale(high, RATIO_MAX_ADC7);
 		put_unaligned_le16(adc_code, &buf[9]);
 	} else {
 		channel->low_thr_en = false;
@@ -609,7 +609,7 @@ static int adc_tm5_gen2_configure(struct adc_tm5_channel *channel, int low, int
 	/* Low temperature corresponds to high voltage threshold */
 	if (low != -INT_MAX) {
 		channel->high_thr_en = true;
-		adc_code = qcom_adc_tm5_gen2_temp_res_scale(low);
+		adc_code = qcom_adc_tm5_gen2_temp_res_scale(low, RATIO_MAX_ADC7);
 		put_unaligned_le16(adc_code, &buf[11]);
 	} else {
 		channel->high_thr_en = false;
diff --git a/include/linux/iio/adc/qcom-vadc-common.h b/include/linux/iio/adc/qcom-vadc-common.h
index 81e2f77ad6d8..908a18db437f 100644
--- a/include/linux/iio/adc/qcom-vadc-common.h
+++ b/include/linux/iio/adc/qcom-vadc-common.h
@@ -155,7 +155,7 @@ int qcom_adc5_hw_scale(enum vadc_scale_fn_type scaletype,
 u16 qcom_adc_tm5_temp_volt_scale(unsigned int prescale_ratio,
 				 u32 full_scale_code_volt, int temp);
 
-u16 qcom_adc_tm5_gen2_temp_res_scale(int temp);
+u16 qcom_adc_tm5_gen2_temp_res_scale(int temp, const u32 scal_code);
 
 int qcom_adc5_prescaling_from_dt(u32 num, u32 den);
 

-- 
2.43.0

