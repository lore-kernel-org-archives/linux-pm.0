Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709905;
	b=ppuaMlXxgwbInrIqWZrI287B9AlggeFj9c/qv+S6SSNCqDy89O+OxwwSCniC3ZA6F5qa
	 SZCIhTCN5AkU3HW50g+4bUcJ41fGs1S8QP6zkk7BLo3CRqDgMZI5ReY6upBwr3zSbI174
	 4FhcWznfRRZYnpcHKSAWFpXOzg0Rq1BWABEmvGj74Mzcp7Obu7/mv7iEkRqFgjCkR1IkH
	 KnF/IgcFmbQL3j+lW+V1uq36ylRzl+6Ubw1j/ohmqm8iehKpCrE7Ggkirb7bQbniUQqy7
	 b+bNtmlKMMvkyrhpG9Kw2ouzDjZuVz3bxj3pbxO1FBBzF/xuuFqpXhx3DWce26U5CyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=;
	b=JitIMJ0wmyFBQDXadnE83f+Mpj6QisIz1d56NsmcBc2+MzlZxoMoOS5FIj6vBRxWvcBO
	 zOJq36uzLq2XTZn9SK5hsdCfkjcxi7E0/bidzvW3gvcu6ke/95ratq4g5JlNXgHu6FqIE
	 LIcUvE4qnYt13p+XnnLE5qmMpvZXjCKeCCvCd8h2vL59wiVWaquU5UNzu13Jb4+xf1VL8
	 4E8J3P++jLPF/BPL8goCUXB3Tw23tBFhFIVlFmVbaYer3Xqt5ej864N/rIYrguN/muvX9
	 983zMCq+yAKROVxY+oihtPcPxczfx5OKj0vSjK8CUeUuIeyriwsB3l3oOBPGdVCAGwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKmqEt4d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=An97iuFQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072A6606A31F
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 072A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKmqEt4d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=An97iuFQ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VhNF2732651
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=; b=WKmqEt4dHol4X8GK
	8fwtQKEIwLe5M+m510BEX9MaC2+Lwn4iee2xQocbyE0PFYbRS7MguHPCmko2IgZ5
	rjJo9KBOpoF3XJkqfV52Jlpq1JVlcvOb3+mrKlmHB4L/CTl+liLFwkw6r3Vwv0Uq
	MLfDMBACG2LhEtP7WZp/RhpFJGF4NwKIxcLC7XHnXvpFBRVPqGOenucCSGYNmuuY
	yXiFhMEgBtCTT5iigvyAeIkJL/+osFU5CGlwfUNYqduJm43IygqohJM2WiGem7NR
	f+sk1ynifL1lNOZX38257TEmjmQuPL9BjY5gmTtlYcJAw+9JNWv8hP+oBJH254NU
	tzYy8A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6tfjx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:24 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbb2d6174aso10450709a91.0
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 01:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709903; x=1799314703; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=;
        b=An97iuFQmFiLkbkdylD79Y6aBmZ/fXJHvN4MHM0fSJEHJmimJl7Ky5sN7aoEUVXYEB
         thsB9o139hHGAtDaT7hLmZ7F5HX9hDMAPK1vLLIT++04t1yzFYa9oXoDlUJKY+UEMvBz
         qeL6sAZig9VVm3mPIDltsn2669TP93HW1KDYNE8aP3g3FC4KVsMqOqTHETDX1wR6HKja
         DtEK8a6lTElyIlycChO9jnRa/sohhFdiEkUNWlx2X5g3IEiy3lTqWRBNqO6cEEDb9BNa
         3OMBdHM/ic9+tjYKGA9+kwflbVXvkm4Fu+oGGiqm1Y5V1ajx3YEHPvsxi0kqg8PXZAea
         lJOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709903; x=1799314703;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=;
        b=0yBNExAnPEJS936Z0Gy4xep9d/9IZ5VUOsp5C6rE60EBeN3K2aF1tYs8PzwFpOoY2A
         TgSoeOgWbDBv7z7tBst00bPDincwnwsCF7iJGA8quDVvrOl3S05/j0oMgGIiTYuOsR9Z
         V/WP2xw6dK8a1nzCkx+xz2a0iqTtKAAEYpFDaX6zxB/pr+Tgfc8qFFIfrYfda4bT4axK
         gYww9xXOEjP4Vyszdd2oPSMMwnABnLyDeqSF3YmAjK0DkOEBjEMMsriI3rr9VtqqyNuK
         ZTdfXhfh8h7GV1oQxD1vWb8LvUIJhAXAhWnmM13Lg05MpaISJNo2n6SqG1vZOVfsobNH
         pIyQ==
X-Forwarded-Encrypted: i=1; AL+hErHIeCvMwbKwmAkdssd7qAqBp/BQkTBNsA+FYVd254rYUeSc4/z3PnWDUT+m9vZqoxsCiHLce0PjeA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFNR9JyRIqVB+ugdp3jmi3Fs+c5WTkUqZcrqq7uiQPjWwysxFNp
	7x2cidItXvIp7ZMb/BVAyv2ZJXqIUUQdXPbxvVKpEajE4qZe5e0TtqA7tuShmQO+ynGzhd/Y6z2
	fvHwEt2Bbk6/zKXnVbF79PmA64LrBuMsxw4eMnRx9y4eM9BjMO6T1CqF2BcQU7g==
X-Gm-Gg: AZFdTZcAwVNaoZiMMiXNEE6O27bvmXbIeCotqN6KSC1s+HBEbMvPNlrgKzGCoAZ+LIV
	r/3Ul/1jvH8Eos2H7C8QbpVOdiY4osqocVZL/LT4J4sssYR3s5dytizXRBseHlJvT0mIBGu6GBS
	FjrZEOnShuptAxMNVvd8SBk2jowWHT32xknvguzb6RmUXnyk7dfnjIV6+1ZCjgMOVmLY1Nl0iv5
	Z1jjNbSGMH5OKq/gKiTh+1EpgQYJgFQsahcg8t2p2DKSG/SZsiFZGf5aNj4e4PxXvWGX6Nsd8gW
	MwGbnyGPJyUVTu1r5guOfwIWdQLVTTEvR8lCDr+2/wn0Vvks0YiXs9aegAwiyEowELfTMorm4qU
	NiAWb/lu31t6Yprf+ZUbHl4tce/oYgWWptEhDuDV3689mT9Gvouu5OhqZSz69XozIxLMoA5OF5V
	An5vM=
X-Received: by 2002:a17:90b:224d:b0:3bb:af04:3f57 with SMTP id 98e67ed59e1d1-3bbbb49b6f2mr22997844a91.31.1798709903491;
        Thu, 31 Dec 2026 01:38:23 -0800 (PST)
X-Received: by 2002:a17:90b:224d:b0:3bb:af04:3f57 with SMTP id 98e67ed59e1d1-3bbbb49b6f2mr22997829a91.31.1798709902961;
        Thu, 31 Dec 2026 01:38:22 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:22 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:33 +0530
Subject: [PATCH v3 03/10] iio: adc: qcom-vadc-common: refactor code to
 limit code duplication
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
Message-Id: <20261231-pmic5_gen4_adc-v3-3-e0a9dd66e52a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=4878;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=RO3dQLmXzBNzs03Zb40f4dvmPVM24RLMoYQHVw5Upng=;
 b=jmkpvmXRw+U9/ohvuxNRfrAxIqU/J5Dg1XFe1zgFin0lG9Dy1AVd5vW/hXKbUoE37PQlnanxN
 NIwsKaS0lf2BJ/k6YoucmI6ahFDME5poz99De4CIyCUvrRbQ9brI4l0
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-ORIG-GUID: l7IveP-Og7yCvTlxZEM8HTMXqwONFk-g
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b362290 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=rNv69jze3mXwmMNHrWcA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX0EEFcw7L482F
 TL8fd/NSNTwJbCu795KOakLAQ47l2bEGGR5WZqtbaxff7uhNycCzBf9IygzeKcfgMJmxq2kLAsN
 XCGRzN0B2g1sKU8l5nAEjASB/BG6Tig=
X-Proofpoint-GUID: l7IveP-Og7yCvTlxZEM8HTMXqwONFk-g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX4+wbCcSTnyCT
 iB0Bi9ian8bTYwK8OiDmcg1lJz97cCF4ax41QQpMvUJm8fb+DR0f3iDXOG3+Is+1ndN1PaqBbOu
 7RDaTITGXZGMQqeboHZCjwc7Lw1J6iD2K6SbjCdtddEltmt+Zn1qect2FOyBSPZAMhpQlc5IthC
 DxUzmAjX4h8F6jKrCQiSIOFwkaON/L2jjU0TvZyXPsQcusdi7YegJTdiltWaqXFXBxkeS4n1vXe
 xAOktiOic430CcfwmkKsSgiXav9IasCKF2825/w7FSv6RNBukzDRvRlvKCvM6vlajPUxgEidBzs
 I2rjj10JIZGeROrfGJ3zd1Gn/pGIv2DpykGTUfgou5ZNIuUd2R+7x667+/G0pbgxDZrNlYa5DNi
 IRJpZdpfTdgt5OsnXedJvbqh+oXr80rYsIaK9ROxPk7JnhTPX9UwiJVg/d3lzmII9P97lpZ8o/r
 SnAJnuAZvuGUMtXz4ug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310038

Add new helper function adc_code_to_resistance() as well as new
full_scale_code_raw parameter to adc5_data struct to limit code
duplication when converting adc_code values to resistance/temperature.

Also add a default_decimation parameter to adc5_data, so that each
adc5_data instance carries its own default decimation ratio index.
This avoids having to pick between generation-specific default
decimation values in the caller.

These are needed for the upcoming Gen4 ADC support.

Co-developed-by: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>
Signed-off-by: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 drivers/iio/adc/qcom-spmi-adc5-gen3.c    |  2 ++
 drivers/iio/adc/qcom-spmi-adc5.c         |  6 ++++++
 drivers/iio/adc/qcom-vadc-common.c       | 19 ++++++++++++++-----
 include/linux/iio/adc/qcom-vadc-common.h |  2 ++
 4 files changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/qcom-spmi-adc5-gen3.c b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
index 308d431e6217..7c3ec914f0d1 100644
--- a/drivers/iio/adc/qcom-spmi-adc5-gen3.c
+++ b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
@@ -528,6 +528,8 @@ static int adc5_gen3_get_fw_channel_data(struct adc5_chip *adc,
 
 static const struct adc5_data adc5_gen3_data_pmic = {
 	.full_scale_code_volt = 0x70e4,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc5_gen3_chans_pmic,
 	.info = &adc5_gen3_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
diff --git a/drivers/iio/adc/qcom-spmi-adc5.c b/drivers/iio/adc/qcom-spmi-adc5.c
index d57ba8526e0c..6608e09028b2 100644
--- a/drivers/iio/adc/qcom-spmi-adc5.c
+++ b/drivers/iio/adc/qcom-spmi-adc5.c
@@ -763,6 +763,8 @@ static int adc5_get_fw_channel_data(struct adc5_chip *adc,
 static const struct adc5_data adc5_data_pmic = {
 	.full_scale_code_volt = 0x70e4,
 	.full_scale_code_cur = 0x2710,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc5_chans_pmic,
 	.info = &adc5_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
@@ -777,6 +779,8 @@ static const struct adc5_data adc5_data_pmic = {
 
 static const struct adc5_data adc7_data_pmic = {
 	.full_scale_code_volt = 0x70e4,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc7_chans_pmic,
 	.info = &adc7_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
@@ -790,6 +794,8 @@ static const struct adc5_data adc7_data_pmic = {
 static const struct adc5_data adc5_data_pmic_rev2 = {
 	.full_scale_code_volt = 0x4000,
 	.full_scale_code_cur = 0x1800,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc5_chans_rev2,
 	.info = &adc5_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
diff --git a/drivers/iio/adc/qcom-vadc-common.c b/drivers/iio/adc/qcom-vadc-common.c
index b03cf584b165..14843b41d64c 100644
--- a/drivers/iio/adc/qcom-vadc-common.c
+++ b/drivers/iio/adc/qcom-vadc-common.c
@@ -530,20 +530,29 @@ static int qcom_vadc_scale_code_voltage_factor(u16 adc_code,
 	return (int) voltage;
 }
 
+static s64 adc_code_to_resistance(u16 adc_code, int pull_up, u16 full_scale_code)
+{
+	/* Resistance = (ADC code * R_PULLUP) / (full_scale_code - ADC code) */
+	s64 resistance = div64_s64((s64)adc_code * pull_up, full_scale_code - adc_code);
+
+	if (resistance > INT_MAX)
+		resistance = INT_MAX;
+
+	return resistance;
+}
+
 static int qcom_vadc7_scale_hw_calib_therm(
 				const struct u32_fract *prescale,
 				const struct adc5_data *data,
 				u16 adc_code, int *result_mdec)
 {
-	s64 resistance = adc_code;
+	s64 resistance;
 	int ret, result;
 
-	if (adc_code >= RATIO_MAX_ADC7)
+	if (adc_code >= data->full_scale_code_raw)
 		return -EINVAL;
 
-	/* (ADC code * R_PULLUP (100Kohm)) / (full_scale_code - ADC code)*/
-	resistance *= R_PU_100K;
-	resistance = div64_s64(resistance, RATIO_MAX_ADC7 - adc_code);
+	resistance = adc_code_to_resistance(adc_code, R_PU_100K, data->full_scale_code_raw);
 
 	ret = qcom_vadc_map_voltage_temp(adcmap7_100k,
 				 ARRAY_SIZE(adcmap7_100k),
diff --git a/include/linux/iio/adc/qcom-vadc-common.h b/include/linux/iio/adc/qcom-vadc-common.h
index 3bf4c49726a7..81e2f77ad6d8 100644
--- a/include/linux/iio/adc/qcom-vadc-common.h
+++ b/include/linux/iio/adc/qcom-vadc-common.h
@@ -127,6 +127,8 @@ enum vadc_scale_fn_type {
 struct adc5_data {
 	const u32	full_scale_code_volt;
 	const u32	full_scale_code_cur;
+	const u32	full_scale_code_raw;
+	const unsigned int default_decimation;
 	const struct adc5_channels *adc_chans;
 	const struct iio_info *info;
 	unsigned int	*decimation;

-- 
2.43.0

