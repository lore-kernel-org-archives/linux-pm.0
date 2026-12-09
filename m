Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778967;
	b=K3OMsVR2JExzjUAOXH+PVcU363vfbU2qlbo+xxfxUCBknNNzPlRVS/b3DPhDdHX1a1HU
	 cr57ebDeYO8LH8m4AxrIlLlQGiIP8KzJxa07xRJf77U+3Eye7Xd7GZ3CmHU7Bj+dt5Kyk
	 kxRdgRe9tY75F1IbHP5vjzI9Zwka4OFxlhlBHUHUhZxO/65JDAOXHFQJeT6g5cjq2UTBc
	 X0Da1x5NovyLab2acMqN2Phh6UU2WJPmTnDETPvpv65GLrdr/SZEk96CZyGgd3W7IEnDH
	 hHul08gKXjCiJ8ANwwOgDBLkI2FFL5IiHrOnB6WlHOkXiixJRhsZ6ePA1AvC9CFyMYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778967;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ITwqwWtupJoIwVGUku4YEBdQX2JbRcZSCpvjIJByn+A=;
	b=1fhHaHNILLC+u1OSHTssexFrpevaVie9GKcAmct7cqcVf6wgS9cKWQgsA5gPvH9defPm
	 Qo5CE9MUBE3co7MU2CfFwtFCbQz1G3G46q+cdEQ95uzFNe4zeSUp8xNBrqT0dwXfgp5gL
	 At1NUfNP99i1H5S77mU+jV5KVS0EyFDRxj3rxOtT5PyDqIEPOgbxRHWk9FrabwfhgBxy3
	 R2v4asE2LCOSlyEk4xOSCxYWBYAnkE5zOLel8GkOHnW7t4UZzxkODk+cpE2fS0eXSeI4H
	 S+QskMYIun4/cZeFjLV4ssJkllExWrz0AEV5ULDjbemXmJqf1hg39II1nMaQ/dQmHfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LQUJjGo6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEDD606A686;
	Wed,  9 Dec 2026 01:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LQUJjGo6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796778967;
	b=yCTvDh6ErrMm9pQnLhrzpDraia6Ntb1TOL0YuElJ1985CLSotP9bL1r9t9hC5+aNHYMU
	 d6elfh3606hKUTCKgpHh2s1CUCWe8ZCitWl4p/5F0E/6gFXu3IGxlxucPuKnQJsoZnGqG
	 MEn2rIFAVx6luvrACA7mJWwK3nIzvp/bbZPzQPA8pTAwpBGJBJfbi/n5llBWyVEvUL5iI
	 d+xZIKV/jGrwG1JBS+4Zte4lub6HnelWm3jTqMeYf3J9i7njWAy/ly3L4LCWiUVz/PxiI
	 w5Y+YRWph9HID1Is/DPVCrgiV1OprUWRzZXEtuMwNhAs440Q+4OJjni5tY6g97Y6rkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796778967;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ITwqwWtupJoIwVGUku4YEBdQX2JbRcZSCpvjIJByn+A=;
	b=Ghhe0XQQYBd0WaPjnlvvSuXijxBhqSglYPtKTWe4/iHgKb8jcaN0lY6YIT8j6Pz1CJfE
	 RLO8HzB+jSxgJddq+mNM7enmG+BSidvYIF3tea6EcyzlG3aaMqT+SCsM4bxivg6GmqE0e
	 AEfU8pJiR6n6icEcFrykw/ptbKf+cLzgaiBQP7aAsrG6rvPSjlOblk8gGzepXmXr2Wm/c
	 Rreh8f4H1a7akcqNaW+cRIznft6WrhCRs+PSDwJ8J4k4qwkfiyrNLUwXb8HFFn+203JYz
	 7aNVq8jKAMzPnFARSXO93YhftLVJYQibLL2FkHHYyA7B2Ziml0N9wXn3y8HVbXtJp3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 42B4D1F00A11;
	Wed,  9 Dec 2026 01:16:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778967;
	bh=ITwqwWtupJoIwVGUku4YEBdQX2JbRcZSCpvjIJByn+A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LQUJjGo6QeF3WVU8Cjsn7egsZ40Shgb92HzNYFbjtE0thwxgey3+w3u5RCOzk44BD
	 BYgmeae8z16/Bpu3dGq3G49gLyVBsMqocEQEAzwpSsBd0FXQZi5Fk5tgOxwxQxCjwM
	 +5OD90OEqn+YjYfVkARSi4I9fLmzwcjUDcGK6YwPiVeVMiqseDnuLgrJD7WnZMY+AH
	 A30iRC/yO59idEDomODzz2+q5RwMki3TxwmZDTZCCa26IPnHAlGPcBaLlpn1U1lE0i
	 6LjZ6c2xTb55Zu38cgvflwLUkrcNdULY4/t86OjBOLkPBLYt3dyRGQGmP2DdmOAfOQ
	 i3IG7a1foGJBw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2141651694;
	Wed,  9 Dec 2026 01:16:05 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Wed, 09 Dec 2026 02:15:57 +0100
Subject: [PATCH 08/10] arm64: dts: qcom: sdm845-lg-judyln: Enable fuel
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
Message-Id: <20261209-qcom-ported-fuel-gauge-v1-8-44e9c345ec53@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1010; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=sk1pvZSrODHxprju8UfRzrGX4xamKQlIH3JaDYGrbwM=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGKvSgBUNST8bNQq8GW793rjuEhgk7r6A0OTaw
 NIQk97jjCmJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxir0gAKCRBgAj/E00kg
 cgNJD/sGy9X2irdzgIxGSmKBMK0uM/VWruCnRlByBSgH7CfZ5Gb0yRiTP3icK0pTGFgdv3Ef30v
 6M6xhWlXpHP2RfuU3o53y0gkNqOZjldD1Ul+7+f2XQB/Xbj2k6LGoyUz+csVoGwLdPqb/1sSXPf
 hyXHgF0VjK8vX874mgcZ2GiBMBh7qcI4ICN010YTxQZRfSog0v1DiU3pPHe/0ha7lzaIiHQfPo2
 RUfol5P5n5kOMdR/31njNuM8Nwb0fhht29oncf9IogyNzyiqjI7LfBPEpJrbCpVvmk3cRDiYJI5
 Bj6bA3iHIexcrsRqe0xDCY5qi8cJrqOOtlQuedcm7SozkaCHytY3f5+zuRxYZUVf6r7T7Ac1uqa
 dWyDoEnR99DDMy46ZirzxH0xKpvgd01dtuyot5VJohTyMO90Oy66MJMkSUhZ53O5IX3EKRC4GQX
 Cwit3FNE2e/MDG+h9k9x0kWdUjas/e811MbfZyEJNcBSQuzEXQ+4vNjLs6+gT37w710NB3wDBI3
 0XLo6LpdsufE4vwIfo1nOdytRgEcOYYA2JtkKAiK+Fuu3tP6aTk/N8hCu8FlxZrhMO6OVmwkWTY
 EZhzNiZcNUNpQ6B+fGBMJLx/4ydNTOq3x18B9k8c0/LlyLEK54bnq8zMshlGhkEkhhJswLilygA
 pd2GwB/rTwB25YA==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Enable the PMI8998 fuel gauge on LG G7 ThinQ (judyln) and configure
single-charger BATFET current sensing matching the board hardware.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm845-lg-judyln.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-lg-judyln.dts b/arch/arm64/boot/dts/qcom/sdm845-lg-judyln.dts
index c1c389578f4f8..a774e69c14aa5 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-lg-judyln.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-lg-judyln.dts
@@ -136,16 +136,24 @@ &mss_pil {
 };
 
 &pmi8998_charger {
 	monitored-battery = <&battery>;
 
 	status = "okay";
 };
 
+&pmi8998_fg {
+	monitored-battery = <&battery>;
+	power-supplies = <&pmi8998_charger>;
+	qcom,ibatt-sensing-source = "batfet";
+
+	status = "okay";
+};
+
 &slpi_pas {
 	firmware-name = "qcom/sdm845/LG/judyln/slpi.mbn";
 
 	status = "okay";
 };
 
 &tlmm {
 	thinq_key_default: thinq-key-default-state {

-- 
2.55.0


