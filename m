Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797985149;
	b=hq5NoXIc3rCuh+zIeqA187pZImnCEv+9hR5NIct2jrmlLZSaRwFaDpSXy9ZguhaMhXlH
	 h2OZLOadhmOPAoboSGac/nU5hbQ09eUx4Uy9O5NLw0qw2gk47LyFcbCrqqxGhIDSC2/GJ
	 ueOzEPAadJMS1lfbCdCEfkdJH6dIgRlxoO/HAuhzqYYnPZdTAlSpY32kGvFUrJa4w65go
	 ybrfz0D1+0IzbSAlbATRdnqkDazn1JraQpTdUWq0bXCTX8RAN85AErSBZxMhbhTo55SCz
	 KiYlTsNODYrqGE4Tzz6QsRMC13CiOOu7my1rEc70mZ6HtcehEU4V+Q4SIZKyFcSU5kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985149;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=n/h+LFtaxQ4suD+/1JacV1/LuHxMy7rLSHcx9FltCNs=;
	b=oP+dX+Ei6tkFiXlQSs2mCoyp/LJPt7LQ4bAMXUegJthtp2PEUhCiv1ZUZelppEmxdqEr
	 LZnXemxdh3dl/aTDt045LY/BTK7W3HTlukpw2e66K35TJ7vm3vbWv2DCPmx15FbvKbys6
	 5As311KatFHWFa1eDQXc+o20vz+wa4r5OgPtvmPk7Ql/Mv9zCrk4+ereonXslcUUqIWG3
	 e6+Qu64J+lCih90IeLSBoe+6cNuYmelMG62IWBLHLvWUBUjaCGY8PtfdQvVAc/LOsc/m4
	 qAOJi+T/CTQ2Sly3z1BzE9fARvo3yE7JBXqmUKHUpLdaO6rLjoXHnCFVgzR86ICfhjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAg2Hr05;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9350B606A691;
	Wed, 23 Dec 2026 00:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAg2Hr05
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797985149;
	b=tbWB0V5HvWFR03zGP0OCCUWeiSEEHJINvP1p4MqsRT++LUQEDZGjZh9DwXPbDV52gUsn
	 5yvND1v50tNv8MkypL9giG2RXFT27peiKMEdo0ZjvWdQ5YY35tBvKibuJ66MQL+3CEpNf
	 PvZwTRh4OuWRFYjO85CCXG+10zV5+2FpOyT6O4LjqLXfJqMxz9x4WWHlMjxBc5Vz/aesQ
	 AHvCFqYU2fNq+WsSraBrlqO/uvJx/aietjbzEm0mJaxAXgPuYIupPpMfkaBZoQCOAVdDR
	 D4WfUingONDXLVawsFfeHLxGYzEOUIGc0J89ov5YnycOkPnFzOL7BXO01zmciq06eUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797985149;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=n/h+LFtaxQ4suD+/1JacV1/LuHxMy7rLSHcx9FltCNs=;
	b=JBcbdMjejlN0ng4NJHv9EMTfCG29E4xtfuN9oysupPxJoJCekfGMEigw4BnJFK8bezjG
	 8keQ+QWrOKgijxkOoqEXxDKyxN7wuqLG61dLYEaBkgfX2wuIsfL+djpbiKP9+TgQNOgbR
	 /4Qx0amjgA4O6R9RfdGo20DobKTkPUJyMO5tB/mcCzlt54o5oTI9M14FwDkpleuo5pfPQ
	 hJKZUHSS/2EiE9bPr3fUSmg2aYKeFk2425ZL2mixAJeSlcMPlNErNWu/bbVn3F4UEAsgr
	 F3WpEM+ZhHcoL9K8R/qLNoH70jP4/BYApsXPDxRb1tmiMxDoQyrIm4y0fqpL8dabHGw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8C9011F000E4;
	Wed, 23 Dec 2026 00:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985149;
	bh=n/h+LFtaxQ4suD+/1JacV1/LuHxMy7rLSHcx9FltCNs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PAg2Hr05HvAt0biYLiuGr9Kv8otF0xeMKuZjdGwSzMeVfVZxfmkZpZLN1Y0etXzug
	 7ZgizUiKYSk90A8IRwUa+olQT2Bnk/g3tGy8n+S11ffIHvzKL6aAsdu9Q6xCtw51ta
	 hgsorDQ4QfXP+AloB3KiawwxTOJam5BbQAlBy6V1KhDxl/4HfbyHj/sbv6cqtqXSbg
	 6p9hVTinjnLqlv8g4g1WelkXB8nXCbWXtAGK9+7U/G3D4+V1ov85RPmm141/LGc+je
	 6Df/gMYm0twCAVJfHS4gjoN25DqSNsrX1/Pn7Zq1zwU5VkUnl+TeB1oJ/azPB6ITfB
	 wXxvsG0cPzcBg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CF16056C54;
	Wed, 23 Dec 2026 00:19:07 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Wed, 23 Dec 2026 02:18:59 +0200
Subject: [PATCH 05/14] cpufreq: qcom-cpufreq-hw: enable boost by default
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
Message-Id: <20261223-qcom-cpufreq-hw-fixes-v1-5-5ac11efbcc23@oss.qualcomm.com>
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
 Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1430;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5UQD4fjewiykahjGsvGhtxaraiIVZjNOwxCB6QZnJ8s=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7a2cHFOfd2f6k5DhvNemxy6z4Wf+zjHzOfhpOAIKeEI/
 ea0eVadjMYsDIxcDLJiiiw+BS1TYzYlh33YMbUeZhArE8gUBi5OAZjIjWns/2s3zU+8VKiyrFP0
 wLJPDJqReZdV25mn+ky5kZVnkrezX3v9Jq6TPV+f2AbG7ZpkpRvt9duS+fkkhg9BEzOyP9XfVZH
 4o8whm+Fl/yqIP0zuismWh1J956WuX8yYl8EVxu8wrUb1TvspPvWzLlYMMTsTO3+JiWmf7e+brq
 Rgd3TmbY26tOU5HB/2zuQ/E/CVa05grM4md3np266/jk7wnv5MoXWdnemGTebqd9q2VGvfktHKc
 H+RIS+283eK+5adIk8WRQUfyK5fva+fN25HyI1difEylh0y1TcnWjE9WLxtn/JFi9XcEvMm60bN
 7T6ddFq7YLKcdl7cf/dTr2JSfs5aFsR4b/updf7fC+TEAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com

From: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>

The boost frequencies listed in the LUT stay unused unless userspace
enables boost. On Qualcomm SDM845 this limits CPUs 4-7 to 2649.6 MHz
instead of 2803.2 MHz, and on SM8450 and SM8550 it limits CPU7 to 2841.6
and 2956.8 MHz instead of 2995.2 and 3187.2 MHz. The hardware itself
enforces the conditions of these frequencies and falls back to a normal
frequency when they don't hold.

Other cpufreq drivers for hardware that manages its boost frequencies
this way already start with boost enabled: cppc_cpufreq enables it
unconditionally, while acpi-cpufreq, amd-pstate and intel_pstate enable
it whenever the firmware leaves turbo enabled.

Enable boost by default.

Signed-off-by: Vivek Aknurwar <vivek.aknurwar@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/cpufreq/qcom-cpufreq-hw.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
index 03079d213cd0..9a4781afbbc7 100644
--- a/drivers/cpufreq/qcom-cpufreq-hw.c
+++ b/drivers/cpufreq/qcom-cpufreq-hw.c
@@ -658,6 +658,7 @@ static struct cpufreq_driver cpufreq_qcom_hw_driver = {
 	.name		= "qcom-cpufreq-hw",
 	.ready		= qcom_cpufreq_ready,
 	.set_boost	= cpufreq_boost_set_sw,
+	.boost_enabled	= true,
 };
 
 static unsigned long qcom_cpufreq_hw_recalc_rate(struct clk_hw *hw, unsigned long parent_rate)

-- 
2.47.3


