Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798175234;
	b=r3OCuukKuMXz9+fl4ocKi6q6irxyAf5rnzhA5hMTzgkyEJwZQi+DjFA12nG4Ej4SNk3L
	 NlQ5jTIpGhpt1ZXVGOzPI5Dn8WnS6E3gGr/nZ84N18TwA05IWkW+rH+7BkiddQs8iXxQu
	 G3zyiuZ4yR57yzWi+Ql0/YZsDne7z+5DmgQ3Tz3b2eo63Ila+r1E0hb5KQZgiBkHxPico
	 ZmTLOIaVE+2TJ1yanCJmXTKfZf6a1bOIDDCdO5JwD9Uu32k2QaaNHKpsmYD4DqNjd545S
	 v8Mn/6qUJ713YHtXaNCzif/lQu551VtG2Rja5HT6zR2fkEOLw0igXQ6YY1wfk+OQ4iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175234;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eGPGZ70dNzhTbxbs6t6YEE0xwRDpZFQXjq9y7YNdvKU=;
	b=R2s8FNtSm45F4pW/NE4pUhnXVY1txcSO8d6pNcZ2+hec38v274/dKqIUodemSnBhNhxI
	 xojd7LxGToUYZi6faKW+2EeCP8EcQKsvSJvf0T8KgpwJDMoc0S/LZy0h53bAPn3sD7FGr
	 oU6u4vUUzEktdtgok+bG6rpwuEYMDrQaSA/4dfXdZwU8fuldbMmHEiqPVYqMlrizeyDdg
	 fMnia6PF0uLOrR8kH5dNoJi9eYKJvOE8ajiDiMGeW8sLoQeaWiYyWOPa0uiDNQ+0jjjBm
	 a8v4maWuQh0PQLeh6UeGFp9zljwpKzE9CQeK+yFrqcE3yU7kb1S0YnLGwtVBWCYPS6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDIoYvax;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F51606A680;
	Fri, 25 Dec 2026 05:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDIoYvax
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798175234;
	b=MQQKn5P+7iv6sIDWMmdpzt4cJU4xojNXLF+WBPevp26lWH3PWJCqKHKFC+kHGWWOX4Nx
	 T5SdfiSvQfcN0G+TMJFbW4f/qrrKrX/3XUqGwmHuCybNN+Y3SEwppli2MgSp6GW37rNPU
	 xu8bjTk0XOU5YV8/RJymFM/wpZ5CBumujIBpgTx+zUEiS5GnojGE+fSzH3VczkqlCPD/2
	 jLERQcPCdlD6EXfn7U8PfNaECyQ5yT3WyqyTo7WdfCdd1AIziKQPcKyJhAQOG5cmuLcHh
	 dwPsuUmaDFjoi5q55HcdFataf7Pe8B8wNrFrSUkvJ5/NmKMWJfBQp66Zgx5ryUxsv7w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798175234;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eGPGZ70dNzhTbxbs6t6YEE0xwRDpZFQXjq9y7YNdvKU=;
	b=PYLwwuHzN8ps5x7slU7NmPDPxvg/B4h3iKDTcT5oL0EGRD6tpTUrHr/tvpfMklXbKr1o
	 0i1JjON9QCXcb8O+5XmJ0k110yWDTgy0HlX9LoqyaeM8xN9FVw+h2xBw9c7pAbbGwmA3a
	 GCl9QlUmvk69H8iwlkff2hKAwfE950At/frxlp9pbEswjtCn52YSwJrSnDkjZpny6XU6J
	 1CMJhSF0b8Tdx5eqdCeV30+C05a380h6Fzh3IXRe+0J5m0Mp0MOuQrri1auF3GPhuw4kF
	 tUaNDYePnmrXIh2zof8d70C7dXyFUFWQY0Jbpj2n9JFwNakhJYYBrAOj8EL0arXhTyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B45B1F000E8;
	Fri, 25 Dec 2026 05:07:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798175234;
	bh=eGPGZ70dNzhTbxbs6t6YEE0xwRDpZFQXjq9y7YNdvKU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bDIoYvaxdwebc4LEDS6DXrakBaHD+igDB0Jy6R7r88gdtbHOS0fEd2YER8EYeDOHS
	 hM1t66P6/aNM5/dXHX3O+WZapT9h/+RV6liL9y+R/4KyeIdfIIHsUwnAj9TEUuC7Ul
	 6SrcmqByfLwt8uv8bXbJc4pIAaFflG9rKubcRfJmCsASUneuAV17kVUB0g+EIZIfER
	 VFJBKiTve2LgXdz5mpEyPLJFzX8g0E52zaa9ZCFa8B1KTUVnFcLsfYoVl0N+jkLYU0
	 W6jTkSM2i+bDfsTkC2YT/jfCvfXXPE4O95c13LZqdCnViyqO17iFNWiNuzudKD8A0W
	 neNgMyyxjTsNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A233F5784A;
	Fri, 25 Dec 2026 05:07:12 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Fri, 25 Dec 2026 06:07:10 +0100
Subject: [PATCH 3/3] arm64: dts: qcom: pmi8998: Add DCIN plugin interrupt
 to the charger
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
Message-Id: <20261225-smbx-dcin-v1-3-c20bc0c253cd@ixit.cz>
References: <20261225-smbx-dcin-v1-0-c20bc0c253cd@ixit.cz>
In-Reply-To: <20261225-smbx-dcin-v1-0-c20bc0c253cd@ixit.cz>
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
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrLfn+x7LAVprmXBm+Nmporel8eKzR0HAtlWmXv
 kxsRUTgT9KJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCay35/gAKCRBgAj/E00kg
 co+5EAClseuh5gaSnvbRWgSNUWnFCPnZn0sBw5hMsdLOGHgjZWfS2vTHt9o5jkHU36Q5ZqoXzBs
 h1i//An23yR2WN2vygttMJjmiUJCQFQdbpJ/c1D1nL6FEWXTeVE0K3FSUh8+++6zw0IznOVF6Rh
 eV/Bz+Dew9VpxRKrPEgHzw9q9mIliUXifH2703bTcnv2mElPPoSGeq/7ENdSzuOGP2h506RYlhb
 5ytiJfDe13U9hfARKANtUihBkj7Xdu/SAZM/3jA+EV4i0SI2jth15lKnLg+oKhAFu615o32Dq4G
 PKBEiZhc8LAdsmI6UBQo5rMR2opH6ge8TcvSwbxEC/CNf1uhRZhGgE8lRoONiqoREHu0NBGe3nQ
 yM6fR3U4IrhqDBjxbU/HHre9yWFu703olecqOe9Psa27uF5/U9xeHb+/GmHFxnH8jkggv367dkd
 PZNOf55kqVshHAtivP+MUA2NidAkWR14Peaq6v/FOlHrHfHR2I7+9OFZHX3+o/Ux5GTJt5LlAX0
 FbBjCzJqd3uQ4anuTE+z0Do8JhDYaAyMf3zswHGH+9TxVUCO/Tx//ZW0a35ky1FxVFGHj3GM2/G
 oPypjupUcgFY6bmrVokElu6tjVbOAeoQby+JMgQNom8FB7ClvnaITxp9NRxMIzd5zK8W+w2v4Jg
 LQJr6ZTFdlEZy2w==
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


