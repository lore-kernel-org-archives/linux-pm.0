Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156043;
	b=Rebo11M4cmOqomoZIxBsnANVxhgVOWJEavDOw0EGq5wgmRG3DsQ8TcZDNxvrW7VYwrao
	 ZlwFfRjiRUEtbEjiV2F86hFOdiYJ4n5Oiha/Nue/oLMuEDDUJckj/tgnoD/lGczsJcK7l
	 TZRyYN6ih47owBrHFRY0+iyEnYI0VhWQDS7vqJCQaJ2YUJRVMA/70W9nqdv6KGnc8w21Q
	 DqsTQwMCN9nRbUUBJf/OWypLqfvFz9v+nuYAOClurRF9QzF9FdSN0EQCXZPjWdzwOjSTo
	 k91nMvqX8VQvLyrBZOkQguhdvpw8ow0jHnAiuEuKWRqfkenlgwRkzSrmfJOmg5oY9JA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156043;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jqGv3VpsvAgx7h8qj5kr7yAYiZ2ilt8O+8FiJhLeGF4=;
	b=j3A2QNHd6aRaOZQ2InOya43Yb4/B7S5kRuNaBLrHaYysD0cSbNVqdDVJPhPU8HSE23NK
	 gpN1oYKwy2wDT97N2ZwQuv1U76vpf7yGlc/j768NAr0LChn0BayGPxddsMJUIfX2x675V
	 gNrzryoFX1xCybP179cfgKRRGAQjgrBTF5ofOmlxJ35z5oI27GSkfmie4qstnwctA2aeN
	 TH5Jv8amorCxTLE1yEYgY9SUo/rADAlpIIjHZFiSZao68jiaCd0QIJloKbX42aCzLJ97u
	 98Dq9IdNJt67GdS6QVVJLsO2dgltUrnR7jGq/oZHxo2qIW772lcxVTcy9xjci6kmdmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BjeS/Yaz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C177060A261D;
	Tue,  1 Dec 2026 20:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjeS/Yaz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796156043;
	b=Brz4rauxLzGwWwX+XG0zMw5UyCWP6rt7BHFRRc1zT+kIPaEvH1+TLCPEn/mdV+TclAlB
	 alMaAr33rdddY/m6BULn1kaBuDB1UbUI4G0WiAOinnwBA/z3ur9fPkn3IrxkN63hcZUas
	 bAk6t7SS4QPwnJaa+wW3DclCwcRBq5Kum2W8d375qGb0YKyTUS3cJe7fiY902nVNTVDpK
	 XNceK9FVIVLVyGQkUi+ZBamV7O2qYj8FdyW9MsYTv8w6S1UBB6eYJKc26S/1uG/ec2gVQ
	 vO2Jv2zj2wAPps1uHpOygykSnkAmn4nxqHnDiQoRm3gNOwFxpjJJ+PHGxdVOPD8YINw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796156043;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jqGv3VpsvAgx7h8qj5kr7yAYiZ2ilt8O+8FiJhLeGF4=;
	b=WGewnwrD5RARIe6Bwl2mE9hqeC8dx0jgNuptNjGH4V8V7Hk2idl8cDOGodJMCK6B+ZW8
	 QHpnoCuQDk0JyC0xueVxIe0eC0TDI2JyJrXeknb6ykRMjFX57+yzDVD/p0cdMeddBDCAo
	 NIpmF8E18pEmVkQ2XaMLno1HRUFQcJtwn38j66osMn7aPck+RM3u4zpgXVHDcNkF7Vpgy
	 5CU/sc1Uak+SAbIipntpn2IOxNcCMx9fAHAPKn3KWtM7j+EHOhah9hWOpHKWHTZ3Vryth
	 BK0OJl7ikXPMV6ShnR3eEBXsnpP3ORP1K1MDDN+VH4WuBXAr2vdAiHgeSJSzuSvYajg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C96581F00897;
	Tue,  1 Dec 2026 20:13:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156043;
	bh=jqGv3VpsvAgx7h8qj5kr7yAYiZ2ilt8O+8FiJhLeGF4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BjeS/YazQmVmgOLduWWQ3y8p0C4MLuF0ZGnP/s8Xb3HCu+TyE/vp2bXRigsHYsJYq
	 RRntMlr+FUTEIMfPjI5sk/7RiXn2GD20K2I8YmPmab0eGmBqv/1vLNyRFUqPDeRIf/
	 sUeANr1NaUxgmSi/AI4MeQ1ACpMYGRuUUhABifsvLKY50GhooflJz4CWaA9IdUoGYL
	 bg+GzkNuIsAfpdwopyecRHA0869M+qz675HlqWyfG8rz17njlS6nOBTC07hc+H4tfj
	 Zpb5sYnFUTEnIIjKFOsgwBQfS0JxTORXVILjDnyWbYuHh9gX8QTqnIUnX33Nhtyltd
	 LHR1EMhTgJvQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 09BE24F097;
	Tue,  1 Dec 2026 20:13:43 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Tue, 01 Dec 2026 21:13:00 +0100
Subject: [PATCH v6 12/13] arm64: dts: amlogic: Add HDMI TX PHY node for
 GXBB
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
Message-Id: <20261201-meson-drm-create-hdmitx-phy-v6-12-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>, linux-pm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1065;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=2BSULrr7c4it/gL8LbbgZd3giDhkXV1aBF1tNRiLY8s=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQza/Vq7ChVw28Uq/Lbxfz/Lcqd2zvzhYzV+B+81qu7+O4
 g+03Q06SlkYxLgYZMUUWfrnWp54d/noma971FNg5rAygQxh4OIUgImsZmRk2Lpris/voBmlQrFH
 spTELhfeVTr0hPv91yPeD/zM47JPdjEy3CtiufhbI/0ZW37STke9pevYLhyruaQ4a4KibVfsZ7t
 tbAA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Describe the HDMI TX PHY as a child of the HHI system controller, with
the amlogic,meson-gxbb-hdmi-tx-phy compatible and reference
it from the HDMI TX node through "phys".

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
index 5c2fe9dc4f80..1e724958f4c5 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
@@ -316,6 +316,7 @@ &hdmi_tx {
 		 <&clkc CLKID_GCLK_VENCI_INT0>;
 	clock-names = "isfr", "iahb", "venci";
 	power-domains = <&pwrc PWRC_GXBB_VPU_ID>;
+	phys = <&sysctrl>;
 
 	assigned-clocks = <&clkc CLKID_HDMI_SEL>,
 			  <&clkc CLKID_HDMI>;
@@ -324,6 +325,8 @@ &hdmi_tx {
 };
 
 &sysctrl {
+	compatible = "amlogic,meson-gxbb-hhi-sysctrl", "simple-mfd", "syscon";
+
 	clkc: clock-controller {
 		compatible = "amlogic,gxbb-clkc";
 		#clock-cells = <1>;

-- 
2.56.1


