Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798226940;
	b=tALy455vgfppXENqU/v2ufQcTRiBnosvmJZV2lQcWJJyRWwP5+tYBq5TNcVuAiHWiufZ
	 DuuKG38Eqp0hRBxUqasGN1fEwkd/5qRt3KgKl3Y/4DWGuv3JYonk0Rx39xWXfmjy+Rxcu
	 p9S00GVgqfBO3Mlk7c6D2NEJsnt9eZhSn0PDBzZrcWZI4mn+PPRiTrtTdfk1i51gF9TFC
	 6Ptw6Ffek5HPd0wNcDSiGVA8vrvkArYdDKuF4riFMSw+UaN+txAfFPqweqrcwvuFRJi3x
	 +hHXUuM2lWNBD5jLzfoHd1R3O0sqMST2p3Vk+jvP1uhynEBLZlOLEQdFczpuSG0IsBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798226940;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eGPGZ70dNzhTbxbs6t6YEE0xwRDpZFQXjq9y7YNdvKU=;
	b=zDE2gikSKuq6+DyHhFy0fUG7PIy6A7k04a4WUqOc2cERwWc4ROkmOZ3JCcjIgbz3o2Tc
	 s0/EeQSFs9VH7cXuQzA0WbkN6QKwNQqYcQcHuegamCoBu0MaJQFUgeDO51Bdmdxhb8O9L
	 Cs+rafv8ZuinNBb/u6cDZ0+svHYHlq9OIB4c2RSg/YNM6x3uHHb8d2j9UerG0SYKBY4+7
	 i1eJsLAuAfLAG8ICBflzGdY3A/5rUnMsjmZKB4/8kPLPutg9hL8+306vFLEdbZ23xlctx
	 JGt+XGla2s1Av60ka76ey9CgJVzmKR0EBPXEQdrnZEPam59r3vJJ+tkMyxkr5URqEVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ejRTt/wf";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67866606A681;
	Fri, 25 Dec 2026 19:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ejRTt/wf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798226940;
	b=PowoxoBoQgp4IVo9/OlOzIuOPqTmftNl5lwUMlxZ5J59wZLPxZlYz1KCsg1e18317unf
	 6owJ4oul4nj1UHkPwAdF+deFAz010lud3vQoRy23jfo6t0CO6DBziIPRAvu8eFAipInAC
	 eScAVPFlOMMTPK0D4SPjiOI4C2oud9FBR+4KXyd40ZWNqOyJXgINRs10NLzUAW+LT/rGJ
	 F0QRS6hcAVHts3jpcaGMVegzpNQaqnplOv1D5Whi3g/zFeRPgpRNPaDRg7c+k3yiLALPf
	 p5R47QdC3W0LKiD7e5ASj9xnLTAzfaRmod3oTz5z3p29ZF7yzQ8GQdfZpynjO9ivaaw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798226940;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eGPGZ70dNzhTbxbs6t6YEE0xwRDpZFQXjq9y7YNdvKU=;
	b=poPqEkV6+xVb+JmDBHOhygBb67V0salhPcES9S4/Hp7PA3ivYg28hoQOvvJp+gynUHo9
	 OWlTZH4/LCRxkfaixBVOHKx5Uh0Pne4TkkkBYtyZpFgzUOX9O8+8jlw/XhsZ5NuAJU8Ay
	 Hg0s2NLDyOk784u2pwq1yR7WMeHQ8UH9FEyEKw96xzjvSDoYY5qv+3KNviuaQmqCvgCJx
	 FvIeCDIuv8wQbjfgklmFzJrmSwpdkHQvmn4SOoeVCka62h0IOzpoOINprjXJ39BdgFsKw
	 HIjO1R7Q1IJ4abHp9QW8I4/yNqMWz2aPfpFINfhgrata5hHp08yGtC75OugW2EME/AQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 660201F000DD;
	Fri, 25 Dec 2026 19:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798226940;
	bh=eGPGZ70dNzhTbxbs6t6YEE0xwRDpZFQXjq9y7YNdvKU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ejRTt/wfnEmzUE8tr8wTsKMzXlF/sRaltx8/lcRwbitLiOLPhuAB0WMfTqlpb9Yck
	 bVI0JD9VhLVIZh8OFaQxY3Z/tiJNQfVaIdAKIPLlAVd7wmrKHCpmybTV97cLzIYlh/
	 PKSyxSajVy4bMyrtv2T9R9O2rnaZuy+1CQWbVdqqN3ZSK8t0mjC2VExtGV4qTECSC6
	 NkUhbIJRynKDdrhTaUbpc45EUYKkm9nu57/l4XoCzTJPaKZfv2xgsPubNi/IVXY/UJ
	 PWselnl2PLLVCeHBOQ8L1PcSDk+sOxRI5IsLFq1uns108fMtorvXL69mIUP77+fgSP
	 hxVrw3kq0+AAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE37B57A50;
	Fri, 25 Dec 2026 19:28:58 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Fri, 25 Dec 2026 20:28:56 +0100
Subject: [PATCH v2 4/4] arm64: dts: qcom: pmi8998: Add DCIN plugin
 interrupt to the charger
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
Message-Id: <20261225-smbx-dcin-v2-4-fc07f2c9d1ab@ixit.cz>
References: <20261225-smbx-dcin-v2-0-fc07f2c9d1ab@ixit.cz>
In-Reply-To: <20261225-smbx-dcin-v2-0-fc07f2c9d1ab@ixit.cz>
To: Casey Connolly <casey.connolly@linaro.org>, 
 Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
 devicetree@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1367; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=DYRzzNODB46rAK/Cw5BUHZnjMBd5GIhehrvvpEp7DT0=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrLsP43fcnouEhoj4M377VFtMjbdd6IeJpFQhHw
 j3h/ImTu4yJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCay7D+AAKCRBgAj/E00kg
 cnhMEACVsz7yPO1+5i2Oh5JkkOYUmfgzSCmVpYo0WMM91jsEjfwDQXNzFAKH5Z20giEqVqZygYq
 4hhn9UhgUisHflzCIQ6uV9NPW0XqiStqJxl6ZiOeRj47jqQex8dHojEpXPS2vdwePXhGmhWfs7H
 A9Sf1LFfa53TlXt00ySavrMSEI2wJj9ieltGNigZzubuUPr8h0n02Yz9RRsloXj3dEdp6eMlYgA
 7BwWX2vZ4oGoADy5qxs/acK6nVZD3ecJ0zX8uLCJqitcg+MK7dzna2rlmUhQHpi1sPbOvDS6q0L
 NYCqAsOGol4COWu4uWqFOqIfy/9x/Ox1NeBEpdp9oHHBza63dj43xdtkd2U0mJ7wOknGH7v15ix
 RxgMcD3lu+pSzEq5lUbVDGR6942u5fbGrwDlKgkqvXLghq/rzUu6hISGW7HX7U3VBu2p7f6nusV
 AFHWRjgypSVqD4rpJ0xpjZU0YOpdXlix6nj8x6jDGu40hdlyyGVMbP+MFvR0a1uNwMGVziznqvK
 qEIXnBDJ/uNCEgmsdD3qoQsTgVitn4pxmsBkAKrJp5ntbH9IsN0drvK9TvR6zYA/k4lydX2W/h1
 6fsDWF+4TXOv9GuVt0V/o6aF7qG7DA3wTcA4RTcA1a0B/zWzxYt3ygxm0wq8SgM7VDHCpQZD51b
 Ln7FiRZi8TQwq7g==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Describe the DCIN plug-in interrupt so the charger driver can react to
supplies on the DCIN input, such as a wireless power receiver.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/pmi8998.dtsi | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/pmi8998.dtsi b/arch/arm64/boot/dts/qcom/pmi8998.dtsi
index c2e09179b1770..c08568af0e30d 100644
--- a/arch/arm64/boot/dts/qcom/pmi8998.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmi8998.dtsi
@@ -12,22 +12,24 @@ pmi8998_lsid0: pmic@2 {
 		pmi8998_charger: charger@1000 {
 			compatible = "qcom,pmi8998-charger";
 			reg = <0x1000>;
 
 			interrupts = <0x2 0x13 0x4 IRQ_TYPE_EDGE_BOTH>,
 				     <0x2 0x12 0x2 IRQ_TYPE_EDGE_BOTH>,
 				     <0x2 0x16 0x1 IRQ_TYPE_EDGE_RISING>,
 				     <0x2 0x13 0x6 IRQ_TYPE_EDGE_RISING>,
-				     <0x2 0x10 0x1 IRQ_TYPE_EDGE_RISING>;
+				     <0x2 0x10 0x1 IRQ_TYPE_EDGE_RISING>,
+				     <0x2 0x14 0x4 IRQ_TYPE_EDGE_BOTH>;
 			interrupt-names = "usb-plugin",
 					  "bat-ov",
 					  "wdog-bark",
 					  "usbin-icl-change",
-					  "chg-state-change";
+					  "chg-state-change",
+					  "dcin-plugin";
 
 			io-channels = <&pmi8998_rradc 3>,
 				      <&pmi8998_rradc 4>;
 			io-channel-names = "usbin_i", "usbin_v";
 
 			status = "disabled";
 		};
 

-- 
2.55.0


