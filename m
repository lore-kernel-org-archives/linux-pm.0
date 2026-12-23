Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797985150;
	b=UbHUMDqbeLnK+dbyoNfgBdMKvvE6mPx4PXN3cZXvLwr8gOxZPzPBkNEZGfXMeEN923/H
	 WTSDotX6x8go0pwLGvFIg4rgVMvBeMjg7v4WRU7yuocXahoZS5DmH66DEjgar8R4K8jzt
	 1sJW8X7IBLg8e8KCCna/ymVnkmidEKErGlX3rIW7Gv6VIDvkJp+cDoLaO3drTq1k9CUDz
	 BG+/MV1lfnrRcg/rfGHl4cXzNdpKOw76jGep24p9BuJaN1rym1fgqxX/jxaqg0ZkhQMmk
	 SVx/YCDJPmqc6z/g8yDRbHMpfxj0U7QMHH78T4AgMnOgPLUg6i21fymRcMDEqPj0lDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985150;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=9sxilQBwHwtU8yXk3c//PZivwrtSEpwnvAn+++/yU8I=;
	b=ztIuma39kVLgZIVtsQj/v+Vl71cAiNzVPneJ7RyxKKvpeDxaOWEscQ1ZNslLdu/cBXHi
	 BFaVAAkLqJaua20GHYj1hK0mXYOKv/olNgJzmHFYxlUcyIRoCMu3+NOuvFHyi84+7eVzh
	 v3b7HsoMG5/F4ZtzrP3ObLJJSYjovDLA97glfWLt7zINjyDhxCefBOJvvhJha09Krfz/Q
	 FOYT3WW3Ck4kDKtspO+hwMwXEzrDjvM2n+/eRl3Ee0WLjFOXQUQj2hKjVWra95pb/OgSP
	 L1J9E20eGqzLkdFRNUsLXmesLgGQR9igepxHk1KcOSeWrvzyZa5N0LdKctsem7SMUkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIQaupfU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F312606A698;
	Wed, 23 Dec 2026 00:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIQaupfU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797985150;
	b=XTy9qhprCKSLuNsDRTOkRe6LIaOSxfXczfU1N3Hd3FYnQn6dppZUlFJn4XkGl6cXCtFz
	 cnUjy8x+NBCmppCRMR2/sLYnbG7qAp+TJqwaQzSo1DEF2/TpmqhZUCWQnT2ZY1YDeMXjM
	 pegKRPWf2HXSJ8X/X6aDN/Hsqnqdd22XD4FsZCxRx2B5B0hC/DjFyEMACri8x0K6wefK8
	 CNwtAazJrcPwKRrLNOROh1h0VxO+rE4bqEQbTLwxvHt7Bn6EStFnbc6SV42xfmn2woimV
	 DUDhhzThaUyPtvAx4h9+MgmMsSGjD3etK9Z4mO+Bzj0nxA1QYhyzEDkyul9Nc47nDcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797985150;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9sxilQBwHwtU8yXk3c//PZivwrtSEpwnvAn+++/yU8I=;
	b=QVOrEtJOzU11r1IfE/dQK8qGNplV8YcCdgxJPebGYowWl3Liz6XMPp8NLZZm/5IXg4Ao
	 b9CIkz+ZdFRtRxqHCThVWHTkDo9cn6cG7BuzOR5kVZLeNiPeX+yunCy5ihHk/eq6PxRLc
	 IaWsZI2Yq41titT5OmXi+ljaq0CN/ODXOBp3N2493iviLOizrAfGDBHQlf3fbyBe4dL71
	 yhn7Pq8PXQA1CdreEVuyNwraX/R9aokDlMUUHTRP/LCG7uZC9w5/+/CteCQfdXvLtPQOU
	 r0OU7URsLroUUCz+HzneucybAqU7A5IwwoNAnqA8ZhUVU6hc4Ch6IfCySeIxoWuGpaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 196021F008B5;
	Wed, 23 Dec 2026 00:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985150;
	bh=9sxilQBwHwtU8yXk3c//PZivwrtSEpwnvAn+++/yU8I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TIQaupfUnPHEKtvc4756/HNrsaxJxgkWj/hQz2mPV4n2e3uNFC3bEP59Cj2y2J38D
	 dAHNdJj6CSFaK0nTgp9Lr/remUbIYSdVAwRe86uZLrThHgbPR6K5zDqMwscMzxpAZ4
	 qHF4D8MXvJ/6tDBRfpo7kl+YF4W5/MgMQYaJCKzRfiKJsLfV4rrPih63vc3jiZ95t6
	 MquixdwCTjTYbDn5Ts0XKsEfRafbFJ29LuQbSYIUG6O7Amq6D1cExjek5Yw/wtKqHt
	 b5KLgLePxiHfodwPwHAygPRLNacmtQ+nSoVdHleboDNpSFokuhpA1rO3eyhTq0z1um
	 aPL+ZXYrz/gog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 95A8156C50;
	Wed, 23 Dec 2026 00:19:07 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Wed, 23 Dec 2026 02:18:58 +0200
Subject: [PATCH 04/14] cpufreq: qcom-cpufreq-hw: don't report boost
 fallbacks as HW pressure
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
Message-Id: <20261223-qcom-cpufreq-hw-fixes-v1-4-5ac11efbcc23@oss.qualcomm.com>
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
 Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>, 
 Mike Tipton <mike.tipton@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2382;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=7mvQ+bxMhuDBoVa6QEps7URTraaTGR0v+3uYffjOx2w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxNySnixQCHmfwVxNaGJzju5knhtXybyaTY8n
 L2/My5t4t6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTcgAKCRCLPIo+Aiko
 1aY9CACpf2ZbxOifNbBtBUKLHfiGPLMrppRrcFLHM0R7xSxHf03qUzyBJRh6k1CfYc7ZIUF2CFB
 APfuNntjPgUR9TkLYFn+tMCWmIFEAS2yp8EL/I706ebOSYQ+9lsj3/fZ2f6Wt8sFr7wSaBab/ec
 LEX0OlZYArR2xc+9bFHxKwmIrv0JEjyEdQ9+LWHiQA3VeRJ4S/0u+RxXu5Bx/cK5T4JzGA6qi+2
 wvj4oSv+9lmHAx+/QpmjZ7pHn5AmkEN/4YFP/5ymYYJDkb1xDR7Lv7wBPcJSQsUfjkDlKtBAdYH
 H/O6AWeeDYCtUvyVk3zeWxcue23iAdE/l1DGXBdykk1UbF5U
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com

From: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>

The hardware grants boost frequencies only while their core-count
conditions hold: on Qualcomm SM8550, CPU7 runs its 3187.2 MHz row only
while CPUs 3-6 are idle and falls back to 2956.8 MHz otherwise. With
boost enabled, the LMh polling loop treats such a fallback as
throttling: it keeps polling and reports HW pressure, reducing the
scheduler's view of the CPU capacity although nothing is thermally
constrained.

Apply HW pressure only when the frequency drops below the highest
non-boost frequency.

Signed-off-by: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
Signed-off-by: Mike Tipton <mike.tipton@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/cpufreq/qcom-cpufreq-hw.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
index 8c060c5e8f88..03079d213cd0 100644
--- a/drivers/cpufreq/qcom-cpufreq-hw.c
+++ b/drivers/cpufreq/qcom-cpufreq-hw.c
@@ -60,6 +60,7 @@ struct qcom_cpufreq_data {
 	struct delayed_work throttle_work;
 	struct cpufreq_policy *policy;
 	struct clk_hw cpu_clk;
+	unsigned int last_non_boost_freq;
 
 	bool per_core_dcvs;
 	u8 alt_lval;
@@ -222,7 +223,7 @@ static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
 {
 	u32 data, src, lval, i, core_count, prev_freq = 0, freq;
 	u32 volt;
-	struct cpufreq_frequency_table	*table;
+	struct cpufreq_frequency_table	*table, *pos;
 	struct dev_pm_opp *opp;
 	unsigned long rate;
 	int ret;
@@ -315,6 +316,12 @@ static int qcom_cpufreq_hw_read_lut(struct device *cpu_dev,
 
 	table[i].frequency = CPUFREQ_TABLE_END;
 	policy->freq_table = table;
+
+	cpufreq_for_each_valid_entry(pos, table)
+		if (!(pos->flags & CPUFREQ_BOOST_FREQ))
+			drv_data->last_non_boost_freq = max(drv_data->last_non_boost_freq,
+							    pos->frequency);
+
 	dev_pm_opp_set_sharing_cpus(cpu_dev, policy->cpus);
 
 	return 0;
@@ -387,6 +394,9 @@ static void qcom_lmh_dcvs_notify(struct qcom_cpufreq_data *data)
 		throttled_freq = policy->cpuinfo.max_freq;
 		enable_irq(data->throttle_irq);
 	} else {
+		if (throttled_freq >= data->last_non_boost_freq)
+			throttled_freq = policy->cpuinfo.max_freq;
+
 		mod_delayed_work(system_highpri_wq, &data->throttle_work,
 				 msecs_to_jiffies(10));
 	}

-- 
2.47.3


