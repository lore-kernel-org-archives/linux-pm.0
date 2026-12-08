Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796748280;
	b=ydEgFaDXdvWUw38BgGwuyeXV0xAoP99Jy1gN0Mxx5DJwyefc3p3NkZMJozoJSu1frnMv
	 1/ysT7BKUHAmoYODiHmeKNOajcTRbl0Kqd+8sVXBekuWIfvo6miAaJr5IqxshZkFLUv+n
	 HgicA1EyLYWforcUTUWhQ/dNu917NFHiMo385oq9vg/ShdN/gWtK0cIltDrjuiwKORIyI
	 eFrUZplahF2WcAyzf8ls6FldZpx+2dBE9UY0he7EzIPOwUX4wpl91+zQzp1vz0T1OA11e
	 307Y4htvRRCc9kXK/AuRDdxoLSQvvbDXrrP1iN2Kuvurei75EUojIP+PdMs6lPdVJ1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748280;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=24L4Wgnd79cWbiSIZJTe3sP5GMURR8CHjjduK4TEfXw=;
	b=n+CCWJrkRhmJ5J/ntdFFcmnXntGzScbXOSLnMoaz1DJH4gdc8vLJCggB8YNIA4A2nSej
	 KEioKWPnmLk9tUUgS/DFK74VS6eH5tr1bLh735jKhdFn8h47LS3tePjxu6/Hem5fYF9sn
	 k/olpp+7hjb6ju+cnS0J0CIsSkGduE3nHfaJ6RwFM01xh3WwYg3TDCnKyAv0roVPvt3lv
	 rXNbthYD1Nz5A3/sy/9wfizSTfpILzWnxJ0JAXklm9ynfx11DeqH4vQJZ2J03nQwZvW63
	 Ld33MHvLw6esPLkSK1UpCkLuqKiemKeQQaqOFJgBOE7imLNWCOteEdFju2K6+kLYcMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cuy3Lpr5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE8B606A68B;
	Tue,  8 Dec 2026 16:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cuy3Lpr5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796748280;
	b=Q68zKCMKuaNFyrRvUF3CXmTHAACf6X7YWu6na2QfuGbjpg5N9yxKQGCaN7nRw5/b2Ew3
	 T0HBDUXc9KSwtvqAEwEiOgD9ppxOCdk9RblosXABDHE/P1cgExt5ooP0WQb2oFfay33fm
	 JkgQELKho7iQmQt5qMackpPKhD9avyzU72qXEVV6FnR6by2Z5a4ZzGfL9lFYcgheYIth2
	 5s2N3QGQYLp5qPawk3A5J9v6cRcU/5rFA+CYXVovQwK9tSal/olSfZctYIN7eWk4ALzcO
	 MgTrl574MB1RnXkTHhqy2Sg+9qa/m7vniGYs8MvBeXfDPnqrtHbXIUfJk8ngKMnmZag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796748280;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=24L4Wgnd79cWbiSIZJTe3sP5GMURR8CHjjduK4TEfXw=;
	b=kPD87m+ae+tAUMYnEpRjh5DH39byMIdI4MXHibVad+3cLTdsdkIia2McZOlCwAzoVeqZ
	 I7YjiQb5cpJ4rA1PfYar3LHher+KZdx948PW1zH65T1gALkd2AK5s5Qo2cZfvK2ssKCIP
	 Yip7DSLuQ+yPag8hq+WAX54w6vVfLrHHZhFIvVxPH5t5Y4K++8SCVLs+Lk1T8p+r+HRDp
	 EL0WF5JzRRnFGZCjKnRbst3JW0dawwDwVo8I8F6x1hfChv/tfZ5N/q4VhXs9+fFK/+TcH
	 cwUDzV2CO0QzQpvL5fc4E2yYW5afYmBaSjz34VZKfQ2suCeIOpy/JRljGii/Zxiuuhw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 80B3D1F00A17;
	Tue,  8 Dec 2026 16:44:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748280;
	bh=24L4Wgnd79cWbiSIZJTe3sP5GMURR8CHjjduK4TEfXw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cuy3Lpr5EirbI0LQpcIH7dA4ZwedNSAIzjGdjLJGXelqMagV74ILry3o8w47+DqhQ
	 P8sALj3bd4fHDWDsSDBmJBh8p8qEzf9T4fTE4h6CTkQ2VSfsVxzPaihlApHKo8hyK6
	 nDKGY7Q7z35GKtllAWkKtSR7FoBH/bVx6hZwq1Juz7jNUYqCm8yW3mPz56RdmROqXQ
	 q2LQ2iAKPH6MK/PJYglU8jnA8uYPdjwpvHulnI7aeGWR35OFmNA2xt+1BPF1MoZwZu
	 dhcXuZIMMngqG7ZyXoc9HLw8T7/Kv7j3Y+Du8ocTD7fC2pusnFGo87fntsSLFGiAoI
	 rgJok7SYbe0EQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EA58351434;
	Tue,  8 Dec 2026 16:44:38 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Tue, 08 Dec 2026 17:44:33 +0100
Subject: [PATCH 1/2] arm64: dts: qcom: sdm845-google: Add MAX17201 fuel
 gauge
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
Message-Id: <20261208-pixel3-max1720x-v1-1-827edcc51ca5@ixit.cz>
References: <20261208-pixel3-max1720x-v1-0-827edcc51ca5@ixit.cz>
In-Reply-To: <20261208-pixel3-max1720x-v1-0-827edcc51ca5@ixit.cz>
To: Sebastian Reichel <sre@kernel.org>, 
 Dimitri Fedrau <dimitri.fedrau@liebherr.com>, 
 Dimitri Fedrau <dima.fedrau@gmail.com>, 
 Thomas Antoine <t.antoine@uclouvain.be>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>, 
 linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2208; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=LquefT7qnzArWySkHdzsR0ankYZpRv07oFZ8lxVgbnc=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGDP1+PjTBIloflcQISVIlfFTec0k+VVgB4hV+
 +KLYIMY9HeJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxgz9QAKCRBgAj/E00kg
 clSLD/wPtk2hCNWzWFZDaOxihnTHKT0MkOPa526yfy4lEmCxAXHHCdow0eHaYHTT/avHUqI+72t
 B08fdKTBZfDkPJX2iVCD4ohqy3h+Ye5ZLBGT9m3iAXQflFs5EtT4Terg6MFnIMOBeODedLUBUeV
 Yyptqwq/Mk48F5hzwvb9a5tT/oYTsqRT4Ff4/TFTx8PWbS38tA9WEHwPHv5wONmmz0ceL0VUudu
 h8G8S6jwfvWQgDBxnKnObCU/2X5eHmAAKqGgfZMpCFkUDT1A/WObIgdjz/QAf39KrWVrh+NyDe9
 OQ6kvPAE2QPd111W+jxTHC6A8QjuvaIr8lIWAcgriVEbLzrFVkkj2+cjAOUDBrGBlFT+hGIO0u/
 JZPly3M3d14Pq/7H68LJcgtiJ3It8528ltx1N7dmCO80s5BVAcqUeNFJoUul0fBjykAk+cdJH9M
 TqmtWyWBF3oalFVA70yTHPylGkR9AIKfS8J1G2khYErJ9O2Vdh9R5urXXxYlD5q8Ykby1G+zS9o
 XH1EOZdszlifALr+Wcz7FoPJez8q9FCo+RRvP+rSvARrhzJfgQMVSao9i1l1hWH91XV7zyLT/OJ
 32604kLgP/HQObFbQQc7OotXDB8QGqXcCssfIIGPfCPUxxZzcb5D+2P62uWJ/8/+wmXgFWL03Tu
 m9mi+/xmvBoPnXw==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Both the Pixel 3 and 3 XL have a Maxim MAX17201 fuel gauge.

Enable i2c and configure the fg interrupt pins, and describe the
MAX17201 node linked to the battery and PMI8998 charger.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi | 30 ++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi b/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi
index d811f7cf35e48..a85e783437e9f 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi
@@ -549,16 +549,34 @@ nfc@28 {
 		firmware-gpios = <&tlmm 79 GPIO_ACTIVE_HIGH>;
 
 		pinctrl-0 = <&nfc_default>;
 		pinctrl-names = "default";
 	};
 };
 
 &i2c12 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	fuel-gauge@36 {
+		compatible = "maxim,max17201";
+		reg = <0x36>, <0x0b>;
+		reg-names = "m5", "nvmem";
+
+		interrupts-extended = <&tlmm 62 IRQ_TYPE_LEVEL_LOW>;
+
+		pinctrl-0 = <&fg_int_default>;
+		pinctrl-names = "default";
+
+		monitored-battery = <&battery>;
+		power-supplies = <&pmi8998_charger>;
+	};
+
 	/* Bottom spkr (right) CS35L36 @ 40 */
 
 	/* Top spkr (left) CS35L36 @ 41 */
 };
 
 &ipa {
 	firmware-name = "qcom/sdm845/Google/blueline/ipa_fws.mbn";
 	memory-region = <&ipa_fw_mem>;
@@ -640,30 +658,42 @@ &qupv3_id_1 {
 	status = "okay";
 };
 
 &qup_i2c2_default {
 	drive-strength = <2>;
 	bias-disable;
 };
 
+&qup_i2c12_default {
+	drive-strength = <2>;
+	bias-disable;
+};
+
 &qup_uart9_rx {
 	drive-strength = <2>;
 	bias-pull-up;
 };
 
 &qup_uart9_tx {
 	drive-strength = <2>;
 	bias-disable;
 };
 
 &tlmm {
 	gpio-reserved-ranges = < 0 4>, /* SPI (Intel MNH Pixel Visual Core) */
 			       <81 4>; /* SPI (most likely Fingerprint Cards FPC1075) */
 
+	fg_int_default: fg-int-default-state {
+		pins = "gpio62";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-up;
+	};
+
 	panel_default: panel-default-state {
 		reset-pins {
 			pins = "gpio6";
 			function = "gpio";
 			drive-strength = <8>;
 			bias-disable;
 		};
 

-- 
2.55.0


