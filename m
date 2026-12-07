Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.242
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634488;
	b=SN4kujiMDEaIFNCi7PiLLjd1Ej7iGwJENSEzCQQtNp5uQPXCix+oPpsHKsS1H0oqxMO4
	 FSCgbnOPuzNm1p6yMvysYN/jL2E8EB/El3SmTawkGSKf0skS2XOTRARj7ICTYoNR0lTwc
	 +FRwS0D4Xgdk4gnxu8Jj0wmYswGx+G4tKHx1kCk2tVB6Y4jK81xOOTBaFm45QVmMbgdnx
	 FMT0HPlPCgY0P777jpr4oSdVq2+o3jCRFJ/0ZtXkD80nNS3ncWUf2/Hfmmruosfibnc1D
	 XJOIfVo0hYdyrpNk6znoURnixEzyLZFncUhGKj6FI8K9UKIwltKEzTgBdDV7hNOfpOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634488;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g5gtXJLnBcxx1cgJviB9WDbNLgwQRhw+eemdFZRzQuE=;
	b=zLRSlLaD85M4nRz9Q4oYh1NTfFwiOMSgGhlxFPCZDeQteZ2sU/V8/M7uppdQKS893gXi
	 cjhmZ8O38gyR4r9Od+u4MKVXLTqm9Fw8lIHTg8hr62T5+FIHRUwwsMB3mL905A3xs0tRJ
	 1cnmczNttiFIrPEHTTDtzpHpK/bXihD6FCdfUnj7lFdEWdh48zPoR4n6yjKo9zE4wGMWN
	 4u/thRA0EXDy6hMB6iIiQer9lw6zQXIJnR3wf9aG4AKYFxZmHAn5Qsj0JeaCvpW5w+HT8
	 c7lIgtnbAHQ9ja570Lu5EHkEz4DWDRtWDA1TRPF+XY3CzvNX1e49cKegk4AGMVekrrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=MpTYuOO6;
	arc=none smtp.remote-ip=91.218.175.242
Received: from mta0.migadu.com (out-242.mta0.migadu.com [91.218.175.242])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA55606A322
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 09:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADA55606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=MpTYuOO6
X-Envelope-To: linux-pm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=clMTZDuePVu2ZS6+EZXEhGBw/q8tmLy/urIp5xxnEWs=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796634485; v=1; x=1797239285;
 b=MpTYuOO6X3ln75jLJ+QCYtmIFlAP+Bm5lCyuaRgtq4XDnvMzLFByVhUau43NmTisCdRZvjeM
 BfaIU2TeKrzkNSOhuYltEbjd+ktk63pm3CCYS4QkIkCktlFNoKqjJddcksjO+cUsx46cXpg7Gao
 ycwGCI+IXCoTO22+HztZcd7RktbNwdDi7eTJ5kOtPrua+sUYNKhhG9vaf2rnIUBltkGKIsucTMi
 adSlAkUM2zS7AyYbkg6DkvEijmx5FhXWkKdLe4O2OeM83TgBeMUx0N9pQgckaKz69I+m/NEHTEa
 vwV0d2UmeuhRhX2Jfcccjprth9sBSvNkHFng+4q31JMIg==
X-Envelope-To: linux-pm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d19db87fde2504e9;
	Mon, 07 Dec 2026 09:08:05 +0000
X-Mizu-Trace-ID: d19db87fde2504e9
X-Migadu-Flow: FLOW_OUT
From: Val Packett <val@packett.cool>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Val Packett <val@packett.cool>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 3/3] arm64: dts: qcom: sc8180x: Add BWMON nodes
Date: Mon,  7 Dec 2026 06:06:52 -0300
Message-ID: <20261207090656.158494-4-val@packett.cool>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207090656.158494-1-val@packett.cool>
References: <20261207090656.158494-1-val@packett.cool>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the CPU and LLC BWMONs (skip the NPU ones for now) on sc8180x.

The OPP table is derived from downstream sm8150.dtsi/sdmshrike.dtsi
(which should be identical to sc8180x). Tested on a Surface Pro X.

Signed-off-by: Val Packett <val@packett.cool>
---

I couldn't find a proper Windows reference for these things but
the sm8150 table seems to work fine. I have checked that it's active
using the tracepoint.

---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 100 ++++++++++++++++++++++++++
 1 file changed, 100 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index be79608b7161..6ff1b436a8b7 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -2702,6 +2702,106 @@ port@2 {
 			};
 		};
 
+		pmu@90b6400 {
+			compatible = "qcom,sc8180x-cpu-bwmon", "qcom,sdm845-bwmon";
+			reg = <0 0x090b6400 0 0x600>;
+
+			interrupts = <GIC_SPI 581 IRQ_TYPE_LEVEL_HIGH>;
+
+			interconnects = <&gem_noc MASTER_AMPSS_M0 QCOM_ICC_TAG_ACTIVE_ONLY
+					 &gem_noc SLAVE_LLCC QCOM_ICC_TAG_ACTIVE_ONLY>;
+
+			operating-points-v2 = <&cpu_bwmon_opp_table>;
+
+			cpu_bwmon_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-2400000 {
+					opp-peak-kBps = <(150 * 16 * 1000)>;
+				};
+
+				opp-3200000 {
+					opp-peak-kBps = <(200 * 16 * 1000)>;
+				};
+
+				opp-6448000 {
+					opp-peak-kBps = <(403 * 16 * 1000)>;
+				};
+
+				opp-8528000 {
+					opp-peak-kBps = <(533 * 16 * 1000)>;
+				};
+
+				opp-10656000 {
+					opp-peak-kBps = <(666 * 16 * 1000)>;
+				};
+
+				opp-12432000 {
+					opp-peak-kBps = <(777 * 16 * 1000)>;
+				};
+			};
+		};
+
+		pmu@90cd000 {
+			compatible = "qcom,sc8180x-llcc-bwmon", "qcom,sc7280-llcc-bwmon";
+			reg = <0 0x090cd000 0 0x1000>;
+
+			interrupts = <GIC_SPI 81 IRQ_TYPE_LEVEL_HIGH>;
+
+			interconnects = <&mc_virt MASTER_LLCC QCOM_ICC_TAG_ACTIVE_ONLY
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ACTIVE_ONLY>;
+
+			operating-points-v2 = <&llcc_bwmon_opp_table>;
+
+			llcc_bwmon_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-800000 {
+					opp-peak-kBps = <(200 * 4 * 1000)>;
+				};
+
+				opp-1200000 {
+					opp-peak-kBps = <(300 * 4 * 1000)>;
+				};
+
+				opp-1804000 {
+					opp-peak-kBps = <(451 * 4 * 1000)>;
+				};
+
+				opp-2188000 {
+					opp-peak-kBps = <(547 * 4 * 1000)>;
+				};
+
+				opp-2724000 {
+					opp-peak-kBps = <(681 * 4 * 1000)>;
+				};
+
+				opp-3072000 {
+					opp-peak-kBps = <(768 * 4 * 1000)>;
+				};
+
+				opp-4068000 {
+					opp-peak-kBps = <(1017 * 4 * 1000)>;
+				};
+
+				opp-5184000 {
+					opp-peak-kBps = <(1296 * 4 * 1000)>;
+				};
+
+				opp-6220000 {
+					opp-peak-kBps = <(1555 * 4 * 1000)>;
+				};
+
+				opp-7216000 {
+					opp-peak-kBps = <(1804 * 4 * 1000)>;
+				};
+
+				opp-8368000 {
+					opp-peak-kBps = <(2092 * 4 * 1000)>;
+				};
+			};
+		};
+
 		system-cache-controller@9200000 {
 			compatible = "qcom,sc8180x-llcc";
 			reg = <0 0x09200000 0 0x58000>, <0 0x09280000 0 0x58000>,
-- 
2.56.1

