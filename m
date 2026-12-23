Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797985150;
	b=ZQ4isXq7UWDkGfvc80utSNSQQ8yXFCryh0SYoa8jjY8gSHNeyFtQD0HIX2gOhhOfJ/mU
	 Q4rDrtGILn31kmWoCuGuqPP2iP5bOcnNncfXGILZsVG9woSD5LlLoy//g/UtSVLx9TfGx
	 iCRNr5SqL7CIVFA3ZAXaJMPI103atZSxQSkwcoK7fOtxvFqpYTVaf4kpw5cHjzS4su3Me
	 iQwEH6HNnFaEexOYb9Oy4NTmrzaCQOlrVmkGVJF3TcKnijvO4Uo4gAa6+EvCF7K5HkbBj
	 l37H+S9HnqQn7EKgetUF8Og/i0g22a/hKdPedXd3+0hmlzdIvWrzbIzy/9mMdHSeeJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985150;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=y3ybu5miQZuh9eKk0NDZE6dOSLwBfUrbgjo/cexjTdc=;
	b=sulQGR2kDJaQu5hpGWBqGm4gIxPKSAAl4g59u5wGFHnYZ7nWoXLc9/QQ5ITbnBphTHfr
	 Ltdtx4bXnmnCM7OTbFbZ18yq5uOGUG0ostjTsu2/gbUQiI+OnIlst3N9Tnu2BlH4ZCGKw
	 KDJll1eCBn+bvw6iT8Td/Vyk7XTocU7Ikltv3LdDOTb9wXwSE8QMV53aLQF5kPmKHWCPa
	 9gMHXk4a34DnUJY+J2/tL3yB1QWU7yj09XjVsAWpCtZspJmC5OZG5DzQAEi+8048EHvdA
	 9qB49ag3hSqWceB32kqCiCqUxjIRaiX9LLXKr+JdKgkXqWfoQVzAv+aVkSqbn5lharg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kY2xzrBP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D49606A6A0;
	Wed, 23 Dec 2026 00:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kY2xzrBP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797985150;
	b=twy2GAkqrE1DLgQCzS9R3IQwPqbR3NtToiaTzapSUNipm4LRIzFj7vVzQ5QEtB3VXHeW
	 shYFBfOypi2t3YubUW8ku6IklY1/zEYbc91zJowcLv2lfbb/tUUZ4/1/tKIE60BPLObwp
	 Us+wOAy5yVeDsXOorwBceDtm275asT3RiLdenBxlths+SXjaT+irvsQ/jfqiIgYUmXhKE
	 Jl/gGPEgJ+psiv8+St2jeOS7QJX/oabtLWUYfG/KC9/3BuCpkYlt+BPacnQGOfe+4gmAH
	 bu7w1LlIscZ6slHFTaMq+xBUsSerMEGgxpvirfl83imVn+01YWbzexlDu+Ourq7amag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797985150;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=y3ybu5miQZuh9eKk0NDZE6dOSLwBfUrbgjo/cexjTdc=;
	b=mwlQU75J8Rh3eTLWAq8pSfnrwimcw4D4CspiwSwXcAxLEca0pEnThLXiVIZoGE3xZ2FE
	 pgwFTA2KVi9RgAr0iQZTqnpPdp/L+UTBMhqvvBv7D27q9TFcorMM8e3iYZSrfGj0iZlRu
	 08OMM8v6t0riY3Zcksbj+imYPVYa1rlC7CeZlrFbrCS6tko0AGDgL43S8/HwCp+o/DBH7
	 A5THSOBgkkabZdnzIbR03ZYccv6BkXC67vaPSO17vmGJl9LdRM4UrUgpm26UR7xr9188+
	 +pXcL7bqnz539KzHPCUUPgJYoHjAjAoPXNmjZomaNpK3dlszndnlfJzJrbe6ir802Xw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CDFE11F000D9;
	Wed, 23 Dec 2026 00:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985150;
	bh=y3ybu5miQZuh9eKk0NDZE6dOSLwBfUrbgjo/cexjTdc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kY2xzrBPHnFZOC/IrHFwU1kGAAStzRhdxvsRlEfB2y7qkVrI0nzEeIi2HkFMBIxtQ
	 RuO9fVXZ6e91zcxW0RTm9WfEuAX1qMO1C9rgZHvC9sHu8ic1YNNQOtJVnRcmvIdaFT
	 Wi8y6HytwR6XC6ngCAVqE0fXx/YjdD8Z45ocAvfbNxlCdkXxoRc5lIrNSBhZz7T6Fe
	 T8toGEeD2cnSS2IVBaJ0dBt9oeEnnNTKsuBnJiaDH+xq1GkXjdhLvPpMXwTaa4lxke
	 Kl7x10kL6s4BVtHIUPA3V26fd0SjZpiMWHICkwL/y+FEocFlttblsa9azK4Q+a6fyt
	 Sd2fKsF/Zy1QA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 58CE856C5C;
	Wed, 23 Dec 2026 00:19:08 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Wed, 23 Dec 2026 02:19:01 +0200
Subject: [PATCH 07/14] cpufreq: qcom-cpufreq-hw: offer all reduced
 core-count rows as boost frequencies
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
Message-Id: <20261223-qcom-cpufreq-hw-fixes-v1-7-5ac11efbcc23@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
 devicetree@vger.kernel.org, 
 Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3999;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=J/lH43DipTyB+ZjRPaQjLjAPs+uZuaPNaYhAQ+RXI8s=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxN0NXQFtsstaKg8tV6sjSFxnVZTVbHOsZ4Ay
 1VGQ58wlMGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTdAAKCRCLPIo+Aiko
 1chlB/9YTgRzwNhHN7P+NMYELp3i8fI1NqbUq1X5lLTVjPiRtCnmWrQTqWUn6kKbVt0d2sbNkFF
 3gL7NYRuQGx2HRqtKNyPP+WYIdiyoubYvy1OFEGwCDOEHv4zZ+z8s/7F5E+X/Ha4xARgR2OYY9u
 mrGzC5wDYQqAPIndpCvQNhkPQ8ywdK/sax9xBKdTW6XZ9s1GRjNYPglp7ezFmNfd6MCuLO16LRF
 JKAtr+8o6ns1prAK7fhbt38WiQ516Mp2KpdmRIStHgPaImwQwkqkFUWkLKAHwSx9JhYAJepKz8V
 bQba+R5u57giu2mvZrNNvBjakM0iXmNYtWA1+lURC66MyY8w
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com

From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

The LUT marks conditionally granted rows with a core count lower than
that of the first row, but the driver only recognizes the turbo
indicator (core count 1) and offers only the last such row, as the
single boost frequency. The other rows are either offered as normal
frequencies, which the hardware doesn't always deliver, or dropped:

- on Qualcomm SM8550 the 2803.2 MHz row of CPUs 3-6 has core count 4
  against 5 for the other rows; the hardware runs it only while CPU7 is
  idle and falls back to 2707.2 MHz otherwise;
- on SM8450 the 2496.0 MHz row of CPUs 4-6 has core count 0 against 4;
- on SDM845 CPUs 4-7 have four turbo rows (2707.2, 2764.8, 2784.0 and
  2803.2 MHz), granted while a single core of the cluster is active,
  and only the last one is offered.

Mark every row with a core count lower than that of the first row as a
boost frequency, on OSM and EPSS platforms alike. With boost enabled by
default these rows stay in use, but they are disabled together with the
other boost frequencies, and a fallback from them is no longer reported
as HW pressure.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Co-developed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/cpufreq/qcom-cpufreq-hw.c | 32 ++++++++------------------------
 1 file changed, 8 insertions(+), 24 deletions(-)

diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
index ca13d9dce6c0..196e0fac364b 100644
--- a/drivers/cpufreq/qcom-cpufreq-hw.c
+++ b/drivers/cpufreq/qcom-cpufreq-hw.c
@@ -26,7 +26,6 @@
 #define LUT_CORE_COUNT			GENMASK(18, 16)
 #define LUT_VOLT			GENMASK(11, 0)
 #define CLK_HW_DIV			2
-#define LUT_TURBO_IND			1
 
 #define GT_IRQ_STATUS			BIT(2)
 
@@ -224,7 +223,7 @@ static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
 				    struct cpufreq_policy *policy)
 {
 	u32 data, src, lval, i, core_count, prev_freq = 0, freq;
-	u32 volt;
+	u32 volt, max_cc = 0;
 	struct cpufreq_frequency_table	*table, *pos;
 	struct dev_pm_opp *opp;
 	unsigned long rate;
@@ -264,6 +263,9 @@ static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
 		lval = FIELD_GET(LUT_L_VAL, data);
 		core_count = FIELD_GET(LUT_CORE_COUNT, data);
 
+		if (i == 0)
+			max_cc = core_count;
+
 		data = readl_relaxed(drv_data->base + soc_data->reg_volt_lut +
 				      i * soc_data->lut_row_size);
 		volt = FIELD_GET(LUT_VOLT, data) * 1000;
@@ -275,10 +277,12 @@ static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
 			drv_data->alt_lval = lval;
 		}
 
-		if (freq != prev_freq && core_count != LUT_TURBO_IND) {
+		if (freq != prev_freq) {
 			ret = qcom_cpufreq_update_opp(cpu_dev, freq, volt);
 			if (!ret) {
 				table[i].frequency = freq;
+				if (core_count < max_cc)
+					table[i].flags = CPUFREQ_BOOST_FREQ;
 				dev_dbg(cpu_dev, "index=%d freq=%d, core_count %d\n", i,
 				freq, core_count);
 			} else {
@@ -289,34 +293,14 @@ static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
 						 freq);
 				table[i].frequency = CPUFREQ_ENTRY_INVALID;
 			}
-
-		} else if (core_count == LUT_TURBO_IND) {
-			table[i].frequency = CPUFREQ_ENTRY_INVALID;
 		}
 
 		/*
 		 * Two of the same frequencies with the same core counts means
 		 * end of table
 		 */
-		if (i > 0 && prev_freq == freq) {
-			struct cpufreq_frequency_table *prev = &table[i - 1];
-
-			/*
-			 * Only treat the last frequency that might be a boost
-			 * as the boost frequency
-			 */
-			if (prev->frequency == CPUFREQ_ENTRY_INVALID) {
-				if (!qcom_cpufreq_update_opp(cpu_dev, prev_freq, volt)) {
-					prev->frequency = prev_freq;
-					prev->flags = CPUFREQ_BOOST_FREQ;
-				} else {
-					dev_warn(cpu_dev, "failed to update OPP for freq=%d\n",
-						 freq);
-				}
-			}
-
+		if (i > 0 && prev_freq == freq)
 			break;
-		}
 
 		prev_freq = freq;
 	}

-- 
2.47.3


