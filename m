Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778968;
	b=mDAbXthJ35PNEJ9MuYSULgmVVb4bSgaWWBR5OA/zQbcJMSR109FYhan1jdTM0P0GQ3ow
	 AegiQn1RglTE9gzTvrLA3PRvM4at800GTLViveYyum7ANQu+iBcrQjRnnLSZayYwn/C74
	 XpHTVHwmsJu5jsqA025DKxU0tBACE0mLLKuqGAc+5f9mAD/kKclKE9Sz7XLTTX0gbtUVk
	 W828utBp1Jq4pXqyBuFUxRD8+hSvzRGjYYgpEMbA2a6fj9VZA16dmq7MOah56F2RvDSgW
	 FioqN/4ucYXO/ezGgh+jHuvSKSkIOMZrtZf0A9xWgte3UYV+SnGkq/m7RExiS5A1QpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778968;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cY2VpYgeaiE3zwIOass81lRIHSywN/9ESPTb9YtJkHs=;
	b=kqvHeiAfwr3aoIC87xTucLs5vH9KyTL89yFUeKKIhT1+etRMskOqThDqq7rdSdej3s3e
	 DYwCf7OlO0BrxdcgT4XoJAdSY84fkMGgK0x8kZB8YErnQDC9VdoDTOsSrDMsO/57Jiu8y
	 Tpwj4lbCZgEr2RVvsUHt0gil6FE5onhZiVORDx/Uto+5+VJeqzg7VdKe8K8TV1yi0CzxW
	 oEf/esjk0ljokOVrpus9oQPVaV0USwUhTgBT64lC6ae9+gh7FiCu42L3EyelgyqJ7Caa/
	 v1tcrg/sVpFwW89yUemavzDUvffR+gzpYS4wSYR+GE8tCR1Relx2VM9H9csbowfEgzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kblL605K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50333606A68D;
	Wed,  9 Dec 2026 01:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kblL605K
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796778968;
	b=MscYatfA3vF26lCsL/tVlOZtaZtx6l6pY+Z9J6sm544OXdawJEyPPlOkffOEWw9tGKic
	 iJL1On2CrZtLZDEhHntJCB4qwpMdzLmb6zjKzcLI6n5matETw0X6see2Knwn+wJ8vB+ca
	 Xu8+TLTuoPI2G8ELzBLpTu/cFB22Ttf84YBccsH+jsxmsjc2wKbw30f9jlbuyOjmu/fLT
	 cWjrzWpIR16q8Rb0NQ2NLHJvS6mxzmy2Hsu1xdVtcKiAmOqYvuSJdXIVnKHYIDKhQz+rP
	 xlylilgvaNpaKB4c/YVgQ5IbsWfRiYhJcliu5+czsEzqpb41mJKLIL2eloivEwl+krA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796778968;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cY2VpYgeaiE3zwIOass81lRIHSywN/9ESPTb9YtJkHs=;
	b=kuZWNJBrvrYWFtsuIt2cClBJov6NFyAZW+eLSYnvPGfk8aG96zPaooWFrL061o05a2qU
	 91DgawSYYh9ZYvFl4b7l2m983xh56WPbVrWiyNadFW6488qI0NZ4Iu8q7BO1Nm7gNpdk2
	 KwxLan2jpw5WGk66GALP4NZF2HjIm3H4fsD5AzSp87JvdawnpNqLwgRyJbmo37YKHmFx7
	 HJk9VukAeHf3UBpgyYp1jwFfOztPbJScgesKDE9MmxpWgln/k3Nru95kcziBKEt3zoSPc
	 OMa/HVXuTusWxoCLttOFkrNplCtb6w7ledyav82brFZgEVZkXQj9OEdfIRdmBpmeRNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 368F51F00A13;
	Wed,  9 Dec 2026 01:16:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778968;
	bh=cY2VpYgeaiE3zwIOass81lRIHSywN/9ESPTb9YtJkHs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kblL605KZ3A/Ezg9Ffuit7cGzQcE6McxWWfWO3yAYBWwsX98yYZQZJRlT1Tb5cZLu
	 Qhpov9CLlsZZxjGuWmjyPjv1Zc/gGwUoXZTBxkkevT6h+IWZcTny0MWn4rVe/6C2UF
	 Ki+rNZ3w++VwN8ftvyE9ldZlCFur1c0BHSeD8uuCcEbxR9XzaO8rvt0syV/n/WkiOy
	 PgrM5EOAQffmUu4yaKxbSrdMOxKimO264MFPY3fbA7NYWfxEeKPoP2/RXYIGRQwCws
	 zc/5K26DawNG/pJiSpiY0Ab0Wkyw9YSNqVxqyiOCFZhictg9GE4CEhs/HgAf3MyVTq
	 tDc1yvYW4xNQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E651151690;
	Wed,  9 Dec 2026 01:16:04 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Wed, 09 Dec 2026 02:15:56 +0100
Subject: [PATCH 07/10] arm64: dts: qcom: sdm845-shift-axolotl: Enable fuel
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
Message-Id: <20261209-qcom-ported-fuel-gauge-v1-7-44e9c345ec53@ixit.cz>
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, linux-arm-msm@vger.kernel.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1767; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=5l+rNZU1gxeH6UEdHke3EbAWjjlo8VaFujndrPFBSlo=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGKvSX4F1KPnzen6W6lGBcL7X4WE9YbcjYORwj
 svVRB5mfgGJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxir0gAKCRBgAj/E00kg
 cvhOD/9uzf7cd0zAJZkJ71X3yPJ0tmxyTWhvyW9y+5g2wvCVSoNDUZaWzOJNkDkD4QF+Yhx1sO+
 wDC4XIp6TzAxvFxMfp57Mxtu3EjnSp6aktjUtod68DCr9kAwlengEegyQNAWDpGu0RtsAJ3HwAH
 AaHtrp2zlMBwBpNXZM0ebovYE2L0XTMBZfDqlnsGQoxrCR1f6gtnHIm5Ac6BkTgKYQoal6Qgosn
 lkIKAjBBezO3cJQnOQbOlNaZvJ4A3BbX/1P2HFuzRKSMCE2QysDDg1ZGh+HttZFOa+64AOHKUEN
 m72iRsLHbaAzR4Gse+mnujM4EdgzcOEzgPEipQ1M29fW2FiZZWwj848QFCuFqTUF+kPdm4hcSzN
 4nTgjwBqFxksArc0poSbRFI+7WGZStlSSIUJDpvoGrG2Iy4Sl3YMxO/BPF2eQ7IX/sqghQwxa8h
 RIBufEYam+6td7EY0z1X/juBRMld0DV/KJDYoHJul//MOU/AQNZ21yhzfg2xRNdFj8omZKdQIJb
 BqoylgXI8rp2KtTpNjgTOlhv4hXqLnsTuxg35DhRZL4VEmyonFGbspq8mBCMzc5ym2pM3IWjbVy
 F3cfuc9LvldyatswA3GkhbGE7486y32EKhRyffE5kImBhtSY9auoJ/NgAnUsC1FJRfUTwTSEYot
 Q5Ghl5pAfmdTfeA==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Enable the PMI8998 fuel gauge on SHIFT6mq (axolotl) with its battery NTC
thermistor coefficients and populate charge termination current and JEITA
temperature ranges in the simple-battery node.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts b/arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts
index 45f63d361ea9f..afd3b12a0f02b 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts
@@ -80,18 +80,21 @@ ramoops: ramoops@b0000000 {
 			ecc-size = <0x0>;
 		};
 	};
 
 	battery: battery {
 		compatible = "simple-battery";
 
 		charge-full-design-microamp-hours = <3850000>;
+		charge-term-current-microamp = <200000>;
 		voltage-min-design-microvolt = <3600000>;
 		voltage-max-design-microvolt = <4400000>;
+		operating-range-celsius = <0 50>;
+		alert-celsius = <5 40>;
 	};
 
 	vph_pwr: vph-pwr-regulator {
 		compatible = "regulator-fixed";
 		regulator-name = "vph_pwr";
 		regulator-min-microvolt = <3700000>;
 		regulator-max-microvolt = <3700000>;
 	};
@@ -609,16 +612,25 @@ &pmi8998_charger {
 	status = "okay";
 };
 
 &pm8998_resin {
 	linux,code = <KEY_VOLUMEDOWN>;
 	status = "okay";
 };
 
+&pmi8998_fg {
+	monitored-battery = <&battery>;
+	power-supplies = <&pmi8998_charger>;
+	qcom,battery-thermal-coefficients = [9d 50 ff];
+	qcom,ibatt-sensing-source = "batfet-smb";
+
+	status = "okay";
+};
+
 &pmi8998_lpg {
 	status = "okay";
 
 	multi-led {
 		color = <LED_COLOR_ID_RGB>;
 		function = LED_FUNCTION_STATUS;
 
 		#address-cells = <1>;

-- 
2.55.0


