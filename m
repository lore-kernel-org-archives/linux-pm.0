Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797985150;
	b=jNiwcmqxV21mUjW2bivLq4VtZ6ii/As9LJZan770IzW9AG6u/17GwxW5DKLDGqeJuV08
	 mkahTVSoGGjLNDTPHOHEQdj6R5NZRDc3uQlx1MfUAUrIjnm1wPVEhfh5zLgCT/JqKpQ+m
	 /ExE1iUZe06mcDXNynz3Hex/2IZ4QKgo35v1AETohiY41zG35S7QiXzpkA3vnZ3+tOO5h
	 qg30WEi5sZp4dxqKgqBfxof+Ybg0oTEMTPz1ikCrYVgzy7MPnku+eqd0aZB7GDml7pCYg
	 9JJ27SG8Zc44V7+RziiU83gKNGjamlRNYzPSIvJtrkxO8ZfnOBnoMTy9A+z+/e/bEcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985150;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4TdVQ10uA/6VPfuzbiqeQIhHK/FntbrJVR9RgzfzKgE=;
	b=PW0er6hJ4rsR468xIIu5HeRthNopR9bn5YZ+nu5nH/YwBOZWSe2YfgrznL1UkLCTzzhg
	 xjzvth+MLPyiTprRoDXM2TaNkjNXwn0B+XBVs9obmRu92xws9tqX65ybwkS7OX+V3wZ9Z
	 HAmv+9E8635oxukQEkYQOa4cbbNKs4LP/KvH+AH+vwZEMkqFVYqS2RTTJJa0n0B7Q+L5m
	 zaPmj+Kh/zqw8/F34a3zgbQaVAMZMYOl1RS2/sIAyx/NyCLkgQGnF4F5YBnxIsy2Y8TIa
	 Xs/1zx/3HtvdDjEmt5r3FPFysVWt6zr7eTIRMl10oGu28RdQnEHYTpKj+fgVSwT50SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6U4G9Ri;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F285606A697;
	Wed, 23 Dec 2026 00:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6U4G9Ri
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797985150;
	b=s7pEmo07gIOeSOC50x4yk7sKtbc4xF1Lr1JroUNlKNrkgFcu6nKd9ECBjqiuntwpj4Ol
	 fihelBzvKhmO6FXRHJyUcfm4bF3soFBrKRe0xgcmb6sLNu9n2PeGFMZMIxPb3tMjSesnU
	 xmxabIPQo0HfIhC55TyA7MDf1nUTVwB6bIB8J/ZAU77FBf/VqbPc+sktfT4PxpjfBpu4o
	 i4xvmPV/WjMX3ber/AWTeZhvzGvMlfFmOK1N5Loujy5+Bbl0y9F94jZDdszKbyjnEkh0W
	 yYo8XD7fidG4yJVgLN0B+MFs27UsO0Ra3SIJyJwu+zx1FWgTWGScy6FL3VSIzqx/nAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797985150;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4TdVQ10uA/6VPfuzbiqeQIhHK/FntbrJVR9RgzfzKgE=;
	b=2tvvxFlLktvfqZYv16wbybJzQ4hvTstV1x/YQP8y+TA7QcDHYacnRfm+9yg4JTSKLnvd
	 1a+1KcuP/m5nPmiK7yXpY7ZfZcw2W5XCLfEqIubHRbQ/0eiE0hq7NFqK8vs5M6r558hOb
	 GbwnmK86gS4Qse2bNG5M0g7o/o0yPmI07NWKJGQpnd1sfWOMiO064nrRxgiN8HvKKpoLg
	 94VFuJRIHyc8VwdYnSY8i/J5TrX9s+wOEDEDhLx20P7SnRJsAIv78a3kJWqVJDNoYXNFB
	 KwunjWs3LZv3suAbVcMrwrIaROhADpvO/iIWIEG4un9PtFXjXsV7FWR1ZzWgNaR20BA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 19DFE1F000DE;
	Wed, 23 Dec 2026 00:19:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985150;
	bh=4TdVQ10uA/6VPfuzbiqeQIhHK/FntbrJVR9RgzfzKgE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a6U4G9Ri2GYvrHY0R4yTATkWD+UOXc2lxnTOfkl94IT3oWF6eRuFEKx6d7FIRnwJo
	 SyVR9YW1ZjjKDZxlF5cRQMoLfNbaUaG775nlt3wmeWXlBr5LrlbaV7XiaADH1lu/0q
	 gwxlteAphOAWIsOtssCneQ/z6k2gusnh+qLAViwn7aVeARrTFHQLrV+pjkC+vZDbSE
	 d3s2Dhf9Jyd2xqf/z3Pc1tPt5N00uYSrXqY/anmYXN43TIvPnOmf2oXmL11YwVeOq2
	 8uxyMa2kFTVDIP8X65FnNI6FMw0e5frP9k0VPf1A1vF3UZhFTutCLqMirV0ETwb0PM
	 7XSGr+UvGj8eQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 95B6756C5F;
	Wed, 23 Dec 2026 00:19:08 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Wed, 23 Dec 2026 02:19:02 +0200
Subject: [PATCH 08/14] arm64: dts: qcom: sm8150: wire LMh interrupts to
 cpufreq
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
Message-Id: <20261223-qcom-cpufreq-hw-fixes-v1-8-5ac11efbcc23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1232;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=nLgJgiN/6F4RLo4x+QifRbY/X22hemU91oQuv4XPF5w=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7a2cCm75XOGMM6InNN751cfPMFow8W0/n85d47o3seT5
 Mq++b/sZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBF7Nn/6ZsJPLF0/tH93Fp4
 14lGsSBGm8OheouKK3LueOx3+pif+S3qoIjIQ/aQ/Ut9EzVCz5W0PL5ll1omqxhYn9Y/M0sy74t
 6W8nbuVU3RXQbKrymSO6T7BVjCH+XdczOKbin44n+udinog/cft7umvrKfHPCNbkmrYvfks94nI
 wLXXwvrte3ju3ydnG322cZjunuD/ETXScufTfJ5sRWXs5grZrDtSvFfzi8F6/iMyv85yRdKPf1I
 JfPvA1XUwvXpvbL7gj+lLHygJpQrsMWudJ48QuXuSqMLv1aItIQ+Jh/nvH7LwfjRZccWcuUq2LK
 /7bD3X/+hAVhgRLei25lWAqKqgbq/rmWOl1Lm3GXPgA=
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

On Qualcomm SM8150 the LMh nodes are present, but the cpufreq node
doesn't reference their interrupts. Hardware throttling still happens,
but the driver never learns about it: cpuinfo_cur_freq keeps reporting
the requested frequency while the gold cluster is throttled by several
hundred MHz, and no HW pressure reaches the scheduler.

Wire the LMh interrupts as on SDM845. The prime core shares the gold
cluster's LMh, so its domain has no interrupt of its own.

Fixes: 2ffcfe791d05 ("arm64: dts: qcom: sm8150: Add support for LMh node")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
index 5bf385abb1e6..0b7d3faf2734 100644
--- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
@@ -4589,6 +4589,8 @@ cpufreq_hw: cpufreq@18323000 {
 			reg-names = "freq-domain0", "freq-domain1",
 				    "freq-domain2";
 
+			interrupts-extended = <&lmh_cluster0 0>, <&lmh_cluster1 0>;
+
 			clocks = <&rpmhcc RPMH_CXO_CLK>, <&gcc GPLL0>;
 			clock-names = "xo", "alternate";
 

-- 
2.47.3


