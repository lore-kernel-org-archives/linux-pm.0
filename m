Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634482;
	b=ae7t7rS0vDr+PFTCDnhULIdbmW/4Bc1boRQUdqYb0ParjYW5gGOZC5TNDloG0X2sTB1V
	 TfLFoWf7FZCjAI+wCVxtrQLBdeIvA1rLs2QlaELHUIQGpYLaCIJi1uLiH2YCl+FUHAxUV
	 SIsiKSD7Gppp3DNl5SbRkjB1EW5w7eskRADP0VaLk0KGvkdmg1/qge8BgZ/kyFg2SFrEp
	 bSrUDF0uyJKR1r4F70iaOHpS+BB3phnu7MeYhjT5eiHvTtbeKGgUXYR/HfUYPDlTiG2sq
	 AI6NmeFshZXqlBficEO3xyI/o0DCTnUwUgcy2mNL7KKfiuw5RnhM0xirwJO7xDhvlmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634482;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dYPPAFJ/3ETCh61LHCN6WZUrUdhpGFs+OGlDS1ptMGQ=;
	b=C2FKzypo7yJ/uDFy3dG+s9f+IZ3FnKnKpkE5buVyjV9WNC2ApSPGOKGchMrqKox/LAz2
	 PKfNCinMD3Eiu79s+iEITdv1mzDJx9Zbcn588nqzimNkDL9gm/bkBFggh7rH7Wht8TFCA
	 jNfhr3djqFi13iTP8csySNT57DzBic+Lsw9Wiy118aMJw7WWRNg04eclGxoSn4wpem7uD
	 tn1ajpRxa9jV1/Wm7ctmy/wdUodLIZZ3Hm49R+4g0R08We5heH/8H5vg7ujPLHziDu7ja
	 QFFWPUliQtNi9jNarFuRi2NKHZ4q+c0j7IYy/xDKUmXwPJ2kh8AZnrBIhONfmabf+vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=Oe963Fvc;
	arc=none smtp.remote-ip=95.215.58.145
Received: from mta1.migadu.com (out-145.mta1.migadu.com [95.215.58.145])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCB3606A334
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 09:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CCB3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=Oe963Fvc
X-Envelope-To: linux-pm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+4OeQt+OIAE6VlvWP9sNlD9QLmUb72jfhh6arsseYUQ=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796634479; v=1; x=1797239279;
 b=Oe963FvcHDYFBC/2GPYqAa1OuaZeHO72kBl08jxygWN5rDJRvmwCix18SkHIHLm3IwmmJgl2
 vRo8YnyNxeYeTi5Z6hUQetZrKTBUKqe+EZLmQRblOSn+ZsBSIMkQwvTyTAoWZZSVQek63TfbQHw
 i0Wwjid4i77VV4AtETim86oWVpONkwKwG1R6bP+BSQr7vbbd7FH+t8UwMvofN+o4zZnkLP/kZ6w
 VUgjHEOpmibcvXA5YgvV6WBJxacFkwAL8ItTH4w1iWE5XYOhwsDVcv4N+2w8q68ZunF7ck1l4yo
 TjOXFu/DyFkxA6oNVJHkGeq577DhKlNqLtAjqR78MvrKA==
X-Envelope-To: linux-pm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 76b44e896c089ed8;
	Mon, 07 Dec 2026 09:07:59 +0000
X-Mizu-Trace-ID: 76b44e896c089ed8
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
Subject: [PATCH 2/3] arm64: dts: qcom: sm8150: Add BWMON nodes
Date: Mon,  7 Dec 2026 06:06:51 -0300
Message-ID: <20261207090656.158494-3-val@packett.cool>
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

Add the CPU and LLC BWMONs (skip the NPU ones for now) on sm8150.

The OPP table is derived from downstream sm8150.dtsi/sdmshrike.dtsi.

Signed-off-by: Val Packett <val@packett.cool>
---

Compile-tested only, Tested-by's appreciated.

Though since this exact thing (sm8150's table) works on sc8180x, I
wouldn't expect it to fail on the actual sm8150 :)

---
 arch/arm64/boot/dts/qcom/sm8150.dtsi | 100 +++++++++++++++++++++++++++
 1 file changed, 100 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
index cef84fc3da3e..78f428ce74ff 100644
--- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
@@ -1831,6 +1831,106 @@ mmss_noc: interconnect@1740000 {
 			qcom,bcm-voters = <&apps_bcm_voter>;
 		};
 
+		pmu@90b6400 {
+			compatible = "qcom,sm8150-cpu-bwmon", "qcom,sdm845-bwmon";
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
+			compatible = "qcom,sm8150-llcc-bwmon", "qcom,sc7280-llcc-bwmon";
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
 			compatible = "qcom,sm8150-llcc";
 			reg = <0 0x09200000 0 0x50000>, <0 0x09280000 0 0x50000>,
-- 
2.56.1

