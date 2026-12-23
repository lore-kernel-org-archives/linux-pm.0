Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797985148;
	b=rKcaW3EN2zgrCro/Vfz8nTm+E4M76DV82eBNWIIJ1xavJLubkLSFZm4Afd2Lf4dvmsBB
	 XXXGLmMHZrJqzSZOvdFYXRXGO0N/chac4RjOhhcD8qY/yXTOKPFN+ie7cvmDZ/brLcYtl
	 lMO7jKewwvrnUbce+gEEhiC+z3gLBEVsx0X646G+OADWA7Rb0XCH51UVJrwRwjb5xp8Ju
	 bIS+ysK1CJTpGmKZuQ+BHqWLRVQWFGR8qL3ao4DnZX4XsAb2Gr4MGbI/k+eDQteg+5+ef
	 i/cuNrwLwOPLWbv37PNZtd/Vnz3q2d6bw5giNyX91A2dRNGoDlGG2IqORIltOPu5MIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985148;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+fMKcOJHWCPC/2cFNooYs7Jo1A3CxJFNYxXi6xjG5cg=;
	b=fQbb7U5HT3SmhOKajvCAoTYiKAGjz0WGxNnfKEfbLLJuHseLnFIHiRVV1b3mcL/qh2Vf
	 fMPax1zWx4VZffkC946oPPTrrxmc+dB8qfr+U3tQJ3hP4j6x+lneCtfAUFVKckDQOPGyS
	 KHNP7DPabxyiZfQy6BzmBTLCwycNZXhBeAOdPDkpgWIlyw0k1mWRjyESm1A8EFMOAwKBp
	 DdtS5WCJjl/lycLDYFO5c753NUT9Tf2UaeH8t1iJy8tYDAgRMbMbDeRdeaJdGiO/Ppqhm
	 e6GJuPOtQey3xKb8h/Fk+NKnKR7QdC6UCoEJtgAoN5w1rk+/SG8jhxIib6MRLLuYXUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQ443F7V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB2E606A333;
	Wed, 23 Dec 2026 00:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQ443F7V
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797985148;
	b=JG+k6XY2D7lNqF3DcxzEgpkH3huT/1gcmWIoUrCRKJipvyQ6w5Iid9RZha9UpE3UMQde
	 0EhRuON+jsi2QAkEXEETfMQNGNVA29s0u/cSg+3UPqxgw0IXpnaIC5kmj0+QOGcBH1pkT
	 VzD/JxIBipfm5RwdusMkHgS8VumUCbOHo0srPL2vS6kh4bxSrylFntcrhl2YTE+Vr61ps
	 54Xi+bigiZCgF3eXGNfsc6qBTpvtObknZbpeOEbC1mK3FIitBmNT0v30cLklNKeQ+bKzU
	 IeZcl9vwkbEwXHX9WcK7gy9SzdB9/gI5Gi1SQMOMKpN7awHwTdReJQ5gZi7Y6eC16/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797985148;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+fMKcOJHWCPC/2cFNooYs7Jo1A3CxJFNYxXi6xjG5cg=;
	b=L6fV20Odgeouyk5R6kBeE3bf+ki9pz9aJZomXVsAXn27XTHvPJN/7iQor0v6PO86UYf+
	 ru7n+/kxciZHE2EUkftWiXKy+NTU4dIf+BDfT8lwPREYWYh3SVMprtzVrGw4c9MIxYiSE
	 4l+Ud48ssJkCljSfPvofqu1U4aPcYX1v7muSy27Z1v+Nx4XaVM74OmlGj8PGEnoJk4uSY
	 gSd1D3VxbCfg4iocFw0sTwoHr6GUQvUzyjatQTvISM4GgXFI3uRPRjb5K0QfivbkzefsD
	 BW9NlRAUDz6z4pkwdVnq29KIhtqgg17E+TZj3vyuPA9gt8u2jiUmcmdBLKEylagXIlw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8BE0E1F000D9;
	Wed, 23 Dec 2026 00:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985148;
	bh=+fMKcOJHWCPC/2cFNooYs7Jo1A3CxJFNYxXi6xjG5cg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CQ443F7VA2uX8HFXOvQIjqX367V6cz7aCy9P50eBpNuOcVqrXoc73A3Vtmyp1qKXC
	 IA/QDqyn2Uy88sLlRjdWLbvuipdAEkp5MXOXgH+Up5O7gF5puJSOV+4ZDyHQF/gR80
	 YkSMSKi8A7fa/5u7qUcRW3vCC3wDZDxkW+DfB5F6BM8ToCAHmmRAJGmcq990zGjYny
	 uenA1nhgsK/Apvb7z52/BsqBcoOZoM4UaViKFVejSDohEMgkjXBS/GN6m3sCdh+mnl
	 xrmR2gZu+BMY+DlzJhuOsoKBN1q5scBWK51be4sKxFP3y9CX0WvExBW6UrTdguiYyk
	 JfaSI03ULy6gg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1620B56C48;
	Wed, 23 Dec 2026 00:19:07 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Wed, 23 Dec 2026 02:18:56 +0200
Subject: [PATCH 02/14] cpufreq: qcom-cpufreq-hw: report the applied
 frequency on OSM platforms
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
Message-Id: <20261223-qcom-cpufreq-hw-fixes-v1-2-5ac11efbcc23@oss.qualcomm.com>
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
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3915;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=im/H0zhUhd17mHRyB1c2JJFiWrtmmgFe4+PSueHtzXo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxNxnM2arZN2HXUY5wrR5h+Ex5DzjTKC9ZA1T
 UX2KVRoaNqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTcQAKCRCLPIo+Aiko
 1U4CB/0TaFBhWsXuEQj+vv7y/zqYiYpGCLhE5nvMY4cNmE62MJO5X7Gmaxd2WoVFsAZ+Pui/UKk
 P6BJYqqCt1LUycm7rzb+mGfrD2PIjb6Wh+JZWxEvg83UzAVPqsEAgKAj2GIG5SbblKzYAch+BJ8
 C7hzByATCmlKyZwlzlYbLdBYSPTlYykvSF8rx91Ag4/dXw7hZtw5THgZHlRPUQhmPwtQ+06e5f6
 1exJlEpuu9YDnS8NnBV/TFiocVxWafIzKnf1ZBj1AJkMmRmygMJ7bGDlzHvuZQhXBtf8pnKNR2W
 6w4X7jY3pjOcX61kqytMbVEBOzycUkHeOTzYI9ASOoTZbvX9
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

On OSM platforms with an LMh interrupt, such as Qualcomm SDM845 and
QCM2290, cpufreq_driver->get() returns the frequency from register
0x704. That register holds the LMh frequency limit rather than the
frequency the cluster runs at: it reads 2995.2 MHz whenever the cluster
is not throttled, whatever cpufreq has requested, so cpuinfo_cur_freq
reports a frequency the CPU never runs at.

Bits 23:16 of register 0x700 hold the L value OSM applies: the request,
capped by the active limits. On SDM845, QCM2290 and SM8150 it follows
the requested frequency and the LMh throttling. Report it instead. Keep
using the limit for the HW pressure, as it describes the capacity
available regardless of the current request.

Fixes: c72cf0cb1d77 ("cpufreq: qcom-hw: Fix the frequency returned by cpufreq_driver->get()")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/cpufreq/qcom-cpufreq-hw.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
index 8c9e5017278d..a93277b89836 100644
--- a/drivers/cpufreq/qcom-cpufreq-hw.c
+++ b/drivers/cpufreq/qcom-cpufreq-hw.c
@@ -43,6 +43,7 @@ struct qcom_cpufreq_soc_data {
 	u32 reg_perf_state;
 	u32 lut_max_entries;
 	u8 lut_row_size;
+	u8 domain_state_lval_shift;
 };
 
 struct qcom_cpufreq_data {
@@ -132,16 +133,27 @@ static int qcom_cpufreq_hw_target_index(struct cpufreq_policy *policy,
 	return 0;
 }
 
+static unsigned long qcom_cpufreq_get_domain_state_freq(struct qcom_cpufreq_data *data)
+{
+	const struct qcom_cpufreq_soc_data *soc_data = qcom_cpufreq.soc_data;
+	unsigned int lval;
+
+	lval = readl_relaxed(data->base + soc_data->reg_domain_state);
+	lval = (lval >> soc_data->domain_state_lval_shift) & LUT_L_VAL;
+
+	return lval * xo_rate;
+}
+
 static unsigned long qcom_lmh_get_throttle_freq(struct qcom_cpufreq_data *data)
 {
 	unsigned int lval;
 
-	if (qcom_cpufreq.soc_data->reg_current_vote)
+	if (qcom_cpufreq.soc_data->reg_current_vote) {
 		lval = readl_relaxed(data->base + qcom_cpufreq.soc_data->reg_current_vote) & 0x3ff;
-	else
-		lval = readl_relaxed(data->base + qcom_cpufreq.soc_data->reg_domain_state) & 0xff;
+		return lval * xo_rate;
+	}
 
-	return lval * xo_rate;
+	return qcom_cpufreq_get_domain_state_freq(data);
 }
 
 /* Get the frequency requested by the cpufreq core for the CPU */
@@ -173,7 +185,7 @@ static unsigned int __qcom_cpufreq_hw_get(struct cpufreq_policy *policy)
 	data = policy->driver_data;
 
 	if (data->throttle_irq >= 0)
-		return qcom_lmh_get_throttle_freq(data) / HZ_PER_KHZ;
+		return qcom_cpufreq_get_domain_state_freq(data) / HZ_PER_KHZ;
 
 	return qcom_cpufreq_get_freq(policy);
 }
@@ -405,6 +417,7 @@ static irqreturn_t qcom_lmh_dcvs_handle_irq(int irq, void *data)
 
 static const struct qcom_cpufreq_soc_data qcom_soc_data = {
 	.reg_enable = 0x0,
+	.reg_domain_state = 0x700,
 	.reg_dcvs_ctrl = 0xbc,
 	.reg_freq_lut = 0x110,
 	.reg_volt_lut = 0x114,
@@ -412,6 +425,7 @@ static const struct qcom_cpufreq_soc_data qcom_soc_data = {
 	.reg_perf_state = 0x920,
 	.lut_row_size = 32,
 	.lut_max_entries = LUT_MAX_ENTRIES,
+	.domain_state_lval_shift = 16,
 };
 
 static const struct qcom_cpufreq_soc_data epss_soc_data = {
@@ -424,6 +438,7 @@ static const struct qcom_cpufreq_soc_data epss_soc_data = {
 	.reg_perf_state = 0x320,
 	.lut_row_size = 4,
 	.lut_max_entries = LUT_MAX_ENTRIES,
+	.domain_state_lval_shift = 0,
 };
 
 static const struct qcom_cpufreq_soc_data shikra_epss_soc_data = {
@@ -436,6 +451,7 @@ static const struct qcom_cpufreq_soc_data shikra_epss_soc_data = {
 	.reg_perf_state = 0x320,
 	.lut_row_size = 4,
 	.lut_max_entries = 12,
+	.domain_state_lval_shift = 0,
 };
 
 static const struct of_device_id qcom_cpufreq_hw_match[] = {

-- 
2.47.3


