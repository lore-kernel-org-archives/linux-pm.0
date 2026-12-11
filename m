Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796953885;
	b=25tiSjZTlaP7qeyUBN5CVzEt60cjfnK7j1LrsCsBBMnaGVeYD+9j8mMXSo2edtCrkkp6
	 p5clsrNEn9zkB7+mcfHy1mtx41Zo/Dj7GZ6Oc10V7slSP7/3NRSqqza0oD1q+UFgTpYrQ
	 5OlD0h7yQfUPiHFWxDmCY35EDZ7881F7jcR3n0ulW4mhUP4KX4meNnUtsVQRSiNsu2T3I
	 7UwD0FsOhiQ3VIGE3gij17ixkfKkKQy3yWaE3Q8L0I3k2xlstbLo7qAYfuidenKlFz3Ul
	 lFLUED7pM6wyQVHbCwdG9MuSgfHWstFas0yZYrekYbXWdwnSHZTQz6v57StuAbmS8HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953885;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R/I45KJRmfJiVcO8b6pPL2yQhTtxf7MBeDId7+BAZqs=;
	b=TZEKRvM6uDvJJx+Q8EKEHHxC/Hs5cld9L4tDzqbLj5ui35NJqeMKox2CqznJ1ZQh6h1q
	 FtT6Okfqv746dOSDXuw0Dw58O7RVqpBLInwdiOQ+dH5DncsWtvwk5pafFxLbvIW6qxJGR
	 U2BFQ9NQ9nXXt+2LdwcdBrM4WXPvT4g3ES/aJ0fibGuAf+9dBoF91aB+XYeN+lsgo801B
	 XHdnbwiEdzHPoQl6DTTmmE8Cy245jwp4IB+NA6FkKZeu6XtJxM7Am5D2FrJpsuTL4Hi4f
	 xkUA/yxB7Z6uLLXO/eRjWQV0w0goRALTSqFNG+Js3ASJHBXDVMYsvIqwJmKJYrMV4xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeybtelR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D1F60A2616;
	Fri, 11 Dec 2026 01:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeybtelR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796953884;
	b=ePnjZzGN7dL4cxbtnPg34CcLxTRHIku9v9w19DRMSeWIUeMLzj76vHbLxutF7j1Y1vZq
	 Vsn8lLC1XGGoPkRZuNLm6R9y2Uu/G1xR4pRFUTT7L6Uon+n91am9fZuBkZf7oNitZVOKc
	 h3poIGqGM2y9vCboFvBkNMyrVwX3rlEwS0/o3jyh16XFF+/mLsRRvTUDMjuMCsKeO60k0
	 DYGsvM8byqwENJDSVsVGI4Roqv/criK2Q5NleOilp0//nxml17x9siGHWBJFCQz/vvdhv
	 Wwbr7skIIx/LD2ydUJNu/95P0GvMilps1n23skshSe2XE2yCELBaKOm5+NlRIeoJSiA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796953884;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=R/I45KJRmfJiVcO8b6pPL2yQhTtxf7MBeDId7+BAZqs=;
	b=kakzRCD6QDPriWiGcuMwDAOexjJXecwpp1O3wFTf9r2Z98g+wv8AXLDpQainprGJmYnZ
	 qQ2BVN34nMBqYezKc0oXWLrLMk7I2/er1MPJw7uDyHmcow6IhuLHh5DSDlypadV+JJziz
	 hzoV+wmzlsW9yBgvC7gwrp9czniYyebiaXxaDApR7o1LLqrgPs5ry0IKUlHdc7EmDaf9e
	 GW42OCKMYebtMb6Kt1J8CuB/RgBp/3WQWsiSdeQ9nc6F/YdEFrp4LNeRIYJEAQdwem0Dm
	 fai8Ti3INF7bKIv+juX3RPuu/Oxu34s3HsgTGqCvR+VKo9Ew0iFvrhaEVWX7HEDew7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B48421F00A11;
	Fri, 11 Dec 2026 01:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953884;
	bh=R/I45KJRmfJiVcO8b6pPL2yQhTtxf7MBeDId7+BAZqs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DeybtelR5ebOgLBDJsOq72WIvZhybCMC8cniuW2cfe52y7FbT6Xcv3QSMaEIijffS
	 8WABS2k46p9tsOYKkCwounkypDNaTgyjT6o+ag+4ecWqZ3+tmUSeYc8nsj4Oea2d+u
	 JYSUZ7IsN4YVHHPJ5c02bxt4FwQscl+cmwo3O1b3xRVX9EOIN4iC7ocWVTeqAMwtu5
	 NdF2a4QyyVSP0SQbAmLndQ9oqKaRWLiW9nFVJuaiaoWXNFNy76mT1+4kp5Q6l9C2D5
	 5hF4kOKqXVtl8UCXrzpvwO4cQONIb5MSIkw+3SY/kh73lSOK362MQ58tB+UsBdqnS0
	 1rlAYmHY04z7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DA7C352431;
	Fri, 11 Dec 2026 01:51:20 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?= <devnull+me.dawidwrobel.com@kernel.org>
Date: Fri, 11 Dec 2026 02:51:17 +0100
Subject: [PATCH RFC 6/7] arm64: dts: qcom: sm8250: enable GICv3
 message-based interrupts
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
Message-Id: <20261211-work-sdx55m-rfc-b4-v1-6-760486466777@dawidwrobel.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1059; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=dDHsvSHvs8xj7IEuuAFqje/H4o9ewK5o5nUZcuTVBE0=;
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWRLh4vx36p99G7z9hPbD6jWWsVLydz2MnjbyfveS2vxI
 VEXV9fQjlIWBjEuBlkxRRa9tKA9VsEvv7978TscZg4rE8gQBi5OAZiIejIjw6n9/P8cJ5bnc+qt
 q848WqFSFia+d+pez1s2KQdc48s+cjH8jzzjW7QzPlxUX3ozs+bOiW68JiqPxNX5c70+bz3yVOo
 +LwA=
X-Developer-Key: i=me@dawidwrobel.com; a=openpgp;
 fpr=B64A778E0E64049A70C831C8B7B81FA12B282A92
X-Endpoint-Received: by B4 Relay for me@dawidwrobel.com/default with
 auth_id=901
X-Original-From: =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Reply-To: me@dawidwrobel.com
Content-Transfer-Encoding: 8bit

From: Dawid Wróbel <me@dawidwrobel.com>

The SM8250 GIC supports message-based interrupts, and the downstream
kernel delivers PCIe MSIs on this SoC through them, but the DT does not
describe the MBI frame, so no PCIe controller can use the GIC as its
MSI parent.

Describe the GIC's message-based interrupt frame (SPIs 864-895, with
the {SET,CLR}SPI alias at 0x17a10000).

Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..833cf1ed39eb 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -6140,6 +6140,9 @@ intc: interrupt-controller@17a00000 {
 			reg = <0x0 0x17a00000 0x0 0x10000>,     /* GICD */
 			      <0x0 0x17a60000 0x0 0x100000>;    /* GICR * 8 */
 			interrupts = <GIC_PPI 9 IRQ_TYPE_LEVEL_HIGH>;
+			msi-controller;
+			mbi-ranges = <864 32>;
+			mbi-alias = <0x0 0x17a10000>;
 		};
 
 		watchdog@17c10000 {

-- 
2.56.1


