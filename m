Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796953885;
	b=RR1zXSYx0L0J2wmqt/8H3XKTbnI3IaS3ldHy0Osk98XxBMszFu8AVPNwgUgxDuZdajba
	 9Js7HerTaTfTQKA52hacTY3TqmRkP6Azu3xJyBHt9EPMHAAAuRykNnH/AYn2QnSAoXLfT
	 mAWnHyJAkFEoyM4Xo8Dj4CYP+8WDGJgTQdcRFEXSOU2AY2UtiZObvY6aZTmLu9DmreZMv
	 2QmNW5cUqo2yyzLZpLRWoHj0Bq8e0spy1ltfpJk8bwQcwheyB0dBkDDD2iuqVA4n5JQcm
	 D/PfG0foKDSjjE96ahm0EMs2jkh1+/nBfPCX8sUuQUM19vKrbScJfbhXBegJlFeiKpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953885;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vuDH+GgnJRpaouw/8iQMLmAOOb8sZh3Y6m7A1uFuMRI=;
	b=Bkirj4lFhgYpf01G09efYtB/ZYTv4cFnwXodkW6F9FVCbf0Y5s3YaCgLV63lg/R/xwUl
	 kE0uZ3inck00vNF7RsaBZvlGxw511/KfvfpOiQH29beypsoRNUv1CxoXSXP3dfQU6KWWs
	 8F5gM1kZQhEvP1oQr5dvUJa47tuvhmPCoynMx9fwL1bh7RZI66pZO/Ewm2rgwAFwQiMj1
	 zFhkYfPlWpewzLsZoYIlAUTU5mvT5RXBmgqpLxVBOsiJaTHFC2SI2a/2VkujBlbPZOE5g
	 DlC9aKPDKkTD/a29QrfrimtVWTWcgmRk3QTokCDpuqIg96mZ5KuIs56VyE5A99Ny1Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y15oDC+c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5131360A2633;
	Fri, 11 Dec 2026 01:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y15oDC+c
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796953884;
	b=qphV5kb/JBOh1MTy5xLVix4gyK3rI6VKbC6usCt2YPrACgxyURfe79Zh+ku1K2S1IXz5
	 4BAYw7t2nIHAfxrfvkwLWQrUhoONNIUiTvGG/8R6PH5AZc/zRIw1b5pLe2LF9x/qvr0Td
	 n84P9hV/mb9LJVpl+72dXsc5cn9STZdzKN4AOtggKQrsxMk/TOR3NxUSVH7ecpPaC/Nyz
	 6zrLQA13vAzaw7WdMu42qZqtwSIdZIGHTPOcrMJRbj3b0k70Ct6pc3v7+IkHTs3MpA1z0
	 QRlfKOBWw3d5GHMsmdPrnyvGzCCqxjW+Byoum94P809aZB5VLMbutUXuIGZpJBJ51AQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796953884;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vuDH+GgnJRpaouw/8iQMLmAOOb8sZh3Y6m7A1uFuMRI=;
	b=KSupyNR3RnJg76/Bm0BRyNVuIKce+mErxI0hCoRlKA/5kunPrJf9KGeZsRP74r2iENzy
	 SZIIcqXS53wXEWwca0jT+LjTcyMP7Wrdv/GRry+83+QfK0lwF4qxtf2cAyCXdR8thTzuC
	 4GMtCSSBm0Bpx0k7w1mGgag+aPqNovN8lVGZhAKFp4KEciiXVG3350g2PM1RWu9vLtPXi
	 lNiLt5vRX6jueskg7SWco4Ez0SFZaHC56UN0uHoq6q7fzhuwlrPBKeQrgLzqDPfOHSY6y
	 oa2G1MwEOmORUDwXeQ/kW0D++2gC1ewJNooMo2t17WQYL18oO25/xNTRqpmdaR95k+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D0DE91F00A18;
	Fri, 11 Dec 2026 01:51:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953884;
	bh=vuDH+GgnJRpaouw/8iQMLmAOOb8sZh3Y6m7A1uFuMRI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y15oDC+cNG0qYp7w7fio9PKbw5lNDYMMA7BtA/3tiI2Tg2h+xPaFHXuZMcgfKCVoa
	 6HUx3sMb1ogmXppePziqR5sp+0y4v68IYbhCD2P6BJNNd4fqWEh2NUhCz1W4zw35ZS
	 tGEtAd0+36dkamq7T0JuK+gdgsWRyWEvCXpJd3KODIOzAKmjAAD/DLTadu4aIjpJdS
	 o826gzrnYFBYmmfQ1SIankl01187LLUL83uINjVze0Dnc3SU29Zii2NsOngghfSfI3
	 0Q4vmGy4NbmHvjOZV9je0H8kpzo7Jgm9ZungQya8OsPtGWfpB4MfKqzEpFeykZLuXU
	 MPO3vxw05+hXA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 10CCC52435;
	Fri, 11 Dec 2026 01:51:21 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?= <devnull+me.dawidwrobel.com@kernel.org>
Date: Fri, 11 Dec 2026 02:51:18 +0100
Subject: [PATCH RFC 7/7] arm64: dts: qcom: sm8250-xiaomi-enuma: add the
 SDX55M modem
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
Message-Id: <20261211-work-sdx55m-rfc-b4-v1-7-760486466777@dawidwrobel.com>
References: <20261211-work-sdx55m-rfc-b4-v1-0-760486466777@dawidwrobel.com>
In-Reply-To: <20261211-work-sdx55m-rfc-b4-v1-0-760486466777@dawidwrobel.com>
To: Manivannan Sadhasivam <mani@kernel.org>, 
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>, Bjorn Helgaas <bhelgaas@google.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Abel Vesa <abelvesa@kernel.org>, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Kishore Batta <kishore.batta@oss.qualcomm.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Chris Lew <christopher.lew@oss.qualcomm.com>, 
 Daniel J Blueman <daniel@quora.org>, 
 Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
 Johannes Berg <johannes@sipsolutions.net>, mhi@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2212; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=5dGgXIkJl83EHBH7ULcRAPHnX0tTAvur2gJpJfUr3e8=;
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWRLh4u51rYKWE443vvvpHZzXXncreqXQhnl01wi//BPr
 vV3O/Ooo5SFQYyLQVZMkUUvLWiPVfDL7+9e/A6HmcPKBDKEgYtTACay7STDb/ZvLxbfeq9VZ2n7
 Mca8+GRt7D7G47fLGf1ysvYtir49bQXD/9CorI+N3AJNEkK3RDfwsrX2++llye2TuzL3+4JslRh
 ZDgA=
X-Developer-Key: i=me@dawidwrobel.com; a=openpgp;
 fpr=B64A778E0E64049A70C831C8B7B81FA12B282A92
X-Endpoint-Received: by B4 Relay for me@dawidwrobel.com/default with
 auth_id=901
X-Original-From: =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Reply-To: me@dawidwrobel.com
Content-Transfer-Encoding: 8bit

From: Dawid Wróbel <me@dawidwrobel.com>

The Xiaomi Pad 5 Pro 5G carries a flashless SDX55M modem on PCIe2.

- Enable PCIe2 and its PHY, and describe the modem on the root port as
  flashless.
- Route the controller's MSIs through the GIC, because the modem's
  writes to the DesignWare iMSI-RX address are not terminated in the
  controller: they reach the SMMU, which faults them, so every MHI
  event is lost.
- Drive AP2MDM_STATUS (gpio56) high, as downstream does; the modem
  stays in SBL unless AP2MDM_STATUS is high.
- Drive AP2MDM_ERRFATAL (gpio57) low, as downstream does.
- Configure the MDM2AP lines (gpio1, gpio3) as inputs.

Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
---
 arch/arm64/boot/dts/qcom/sm8250-xiaomi-enuma.dts | 49 ++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-enuma.dts b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-enuma.dts
index 45bcc0438138..a91988cf6d8b 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-enuma.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-enuma.dts
@@ -22,6 +22,55 @@ &display_panel {
 	status = "okay";
 };
 
+&pcie2 {
+	msi-map = <0x0 &intc 0x0 0x1000>;
+	pinctrl-0 = <&pcie2_default_state>, <&mdm2ap_default>,
+		    <&mdm_ap2mdm_status_active>, <&mdm_ap2mdm_errfatal_active>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	pcie@0 {
+		wwan@0 {
+			compatible = "pci17cb,0306";
+			reg = <0x10000 0x0 0x0 0x0 0x0>;
+			qcom,flashless;
+		};
+	};
+};
+
+&pcie2_phy {
+	vdda-phy-supply = <&vreg_l5a_0p88>;
+	vdda-pll-supply = <&vreg_l9a_1p2>;
+
+	status = "okay";
+};
+
+&tlmm {
+	mdm2ap_default: mdm2ap-default-state {
+		pins = "gpio1", "gpio3";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+	};
+
+	mdm_ap2mdm_status_active: mdm-ap2mdm-status-active-state {
+		pins = "gpio56";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+		output-high;
+	};
+
+	mdm_ap2mdm_errfatal_active: mdm-ap2mdm-errfatal-active-state {
+		pins = "gpio57";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+		output-low;
+	};
+};
+
 &wifi_0 {
 	qcom,calibration-variant = "Xiaomi_Pad_5Pro_5G";
 };

-- 
2.56.1


