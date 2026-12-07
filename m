Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668906;
	b=mvEuXvavwARWBVdger6Pkpkrf/DkOnvnox73x1ZXdvY665kjrHcssDh26fcABmWcVvpy
	 o/ryIDTqdHFZPJkGnJ2BkM8d3aah6yS063A0z+nleq2/X+Nl+kOA96+CeO+4vLtqqW9W3
	 JHQersmJkdQUc2B8/wyRIdWl8gdB7C9SVVir4ggVueYW62J7RZyCY4tdORsuT1ihDg2Y5
	 GER0rXOfzwGT0p2kOJqGL79V+HmtjGMfmTnulUmL7wk/BxsV2lLjY72IweopekGGc7CB5
	 +mnSXU/vat2LBy6+oqJeqiSJrevQvIOoA58WPHCys9546u0i/Zp90LqActvXnXpvCTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668906;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NioVsVeNq/UyIDpe7wU3LEt68NJpxDGhndWn0nyCHYk=;
	b=zKkzepsjH4dOtsV9mjKK7E3jN2bROOa0dkyl5bbe6W8fQSMt2yXxKGctGQBw2M1cikOj
	 894KLws3RMrDqQYuDYhj8iKq+TUDhlMJCYGHJQcEBDpz7dQC/DkXEL5n5XHFvyFena8K6
	 2EbK5hDSSefKRXXKwyBeBt1CHW1iylYU+D2XGvEKgWIBya4svQ9DUqePNshrKClyW6jNt
	 cwIoatxHgeDeGljsdm59dNNnp2kuWrDutmlJ6hU7YpdyifGsy97jAKsb8qCQ/xyaenrA4
	 rThDF8rdP5eL7IILwHXZTzNnk7ZIChT+KAZXa+/uYL1wI0QDnq+e0+YJmSmuOMmRvDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=H47UwUYu;
	arc=none smtp.remote-ip=95.215.58.124
Received: from mta1.migadu.com (out-124.mta1.migadu.com [95.215.58.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7497606A68A
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 18:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7497606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=H47UwUYu
X-Envelope-To: linux-pm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tGZafiAKfaZ8xK25j84kY6lpdEYBrLf+lkJWstRbby4=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796668903; v=1; x=1797273703;
 b=H47UwUYuQTVFeJihplkmDJp8WMFhahVeMTT6G+Vb9WwfNBF3PHm3NC9E08KkKilI+IkM+aQM
 4/pomJjRumyLkOiOr088snes19r3jXGyzHVwBbgooRo21TI1NimuTCz9DuXEYOUPdo3yx+iepZr
 y0N4bzk8BSpjUH1Ph4+qnID7Gq7XLo+y724igydN5LSTH14EPqsNrPadmjGNGCA/w20MblNQPtf
 54ttnEh1mPgBRPh7MU+yIIByYU3frMGW1S3jPChvUztSgi5YfpuriHOAzupglSIvdX/Rsbqjrnx
 K3Dv3RQTVrtypU0I/7zAeT7ImLwMGMObTYizGntZp0GDw==
X-Envelope-To: linux-pm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 97801d4d853fd7bf;
	Mon, 07 Dec 2026 18:41:43 +0000
X-Mizu-Trace-ID: 97801d4d853fd7bf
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
	devicetree@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v2 3/3] arm64: dts: qcom: sc8180x: Add BWMON nodes
Date: Mon,  7 Dec 2026 15:39:14 -0300
Message-ID: <20261207183918.284220-4-val@packett.cool>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207183918.284220-1-val@packett.cool>
References: <20261207183918.284220-1-val@packett.cool>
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

Add the CPU and LLCC BWMONs (skip the NPU ones for now) on sc8180x.

The OPP table is derived from downstream sm8150.dtsi/sdmshrike.dtsi
(which should be identical to sc8180x). Tested on a Surface Pro X.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Val Packett <val@packett.cool>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 100 ++++++++++++++++++++++++++
 1 file changed, 100 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index 3f713ccdd8f5..e4a6fc4465f0 100644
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

