Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308645;
	b=p/GcJxBkAmfiUrb30UOYwDfoxs31uszyo0fyAUhZovpQRIL+pekPZHaldItS2B4ANgho
	 bKwei7WNOyxT9+vbzZSExZfURXeivUtkkfblPvnJU0jNJVoWga2ayFbPvVIvSBUprd16H
	 LwYJdsfMDGPfMO3MAMixmXHDv3/ul53eWzd8QWzRBoVrIFewQEasoMPRRxkzizsSpdX5U
	 RcrPhmt9+WmeLrmPdPW4TZV49iklQyrrY/sPIC/lP9EBj/xelGlzAOlLjIz3ygjYFCq+X
	 M1gjcmXIFcRn7UPkmGw+Q/9zo4J2KIQjyihOFcgeowa0txsz0KAc3ztNP+FR8kxn6SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308645;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gsMCI8puro8jOxzd5Wy8EZxToXil30PrzKSNLngNakY=;
	b=dchtYZkCbef0t8CKAGU/KW/r5ODAXQC/Vj6G15mpicj5fJXH7cVRDgLcfPZeJpKZTv6X
	 tdIRYjUJZBEKiN+8k0lWHsB9qdzGWhFnjvxFYW+HjldBAWsm3MZ9ThZOTFxnzu2v669hC
	 01lFaFH+EZP1H2nNgoLDuZA7Gnzy59IBt+eU+ksyJonJssn0w0xqOo2hVhENOuMzHGJbY
	 JjK19EV2DLTnbuMmJQBNov0nsuUe0oeu9XGunN6z4ZfuRo+VtueJ9O/bHrcCzaK15Ty6f
	 9EOIXAwl6Or0n06LyKnNn+j/TXpq8LZy8ITGe8z6pKP26IK6zUsK3ybIbNW9YBMKYVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="KUcbLz/e";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF34606A33F;
	Thu,  3 Dec 2026 14:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CF34606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KUcbLz/e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796308643;
	bh=1lPFWe01sr2rbl+6jqKgsa25Ypt7fYm9XOtKN67/65c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=KUcbLz/ePHfQYycLmhoyTekqJImhtwbokjlvictGTIKP9Qo4qcuXdjo6VnDoonVIg
	 mUYvPJ/v54uGVT6baBO/BCA2OlVt3zMdAsicRkcBPpf1DuRBHcbt12j4+isEeDolWL
	 Ee4Wg91UXSgpUZqmDq3mErP9rMSAVbkEJ3A2P7gLLsFMLjFrk4GTBlkCk2XsLXnP0k
	 9FY+4KhXtzjxrn37Dw1npaLoYNagds62OIYmxfM2T0o2YF8+GO/vTpjChEzgpOPMIf
	 /fLLckBKhEzX7y6241MQ+9uqeuCV28flIUEeOGELHCiw65BCqEC8yfZd3hcJxzV7Y0
	 kZxhRrXL74huA==
Received: from johnny.home (unknown [100.64.1.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: aferraris)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 6664017E0883;
	Thu, 03 Dec 2026 15:37:22 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Date: Thu, 03 Dec 2026 15:37:11 +0100
Subject: [PATCH 1/2] dt-bindings: power: Add IDs for MediaTek MT8196
 Ethernet domains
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mt8196-net-pmdomain-v1-1-5a2afa7a2486@collabora.com>
References: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
In-Reply-To: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, kernel@collabora.com, 
 Arnaud Ferraris <arnaud.ferraris@collabora.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=912;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=1lPFWe01sr2rbl+6jqKgsa25Ypt7fYm9XOtKN67/65c=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrEX6hBlj90i7x7aVAtDPe770GKgt8MIM18pv1g
 ZD2xj3srA+JAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCaxF+oQAKCRDT67WWa7mR
 lifwEACQatMa/A6OcYhawtvXPQ8m5s8yTSIKI25vDHNwQeu8SAFkz5UeeUgW4MVp8XAy9539v6U
 g6QBSmepPueopYxK1LgyglSoSx1JGzg5M4n9CzAKZe+FEs8fa43Lxtie1+BIeklRoLG/zh/mlAU
 FB1VkrOdORR9HrzwnOOstsVMrPtssC0ueA4NRlPwVHJDNHx6oeeXCaJB9lAmhxS3Gv0aZ/i7NEL
 udn9ofS+ZMKctWHra59SWS3NUPSEDRfVtpNPlYxLc6YFGgTxQDdxm1Z2i0cgfcFKOFRr2ylVvzz
 6f0iRw1ksiqHb67F+93ouL0YeqwmzkY+azZvZYvShE5LimLmdmxAbI/SqQEYuOsplvbUmERWNxY
 lKcOC4Q74v8t5N4tkXeI3u0kV5ie+I6DaB56V5nEQF8cIl29QTPSAVaYmvYwmmC6jDpWNcKlz7a
 PIXCMTR72eNJw2egrn7M9PrDuSkC1gz51Gd8x785BOs8Z8fT7KNR1f+DayMQJX2HAGp5lu4g0IR
 PNkHdB7uZBFpVNiQL3trg2S+gH6t/TV2LKelF+ga5bFDCLf8MsE3o3IOxdsn9DtdJ9VAYZRhug0
 w8syc75ANjOatiilsxjx5jZRDDHcReTAhh0xPS+79Y4SXkejQDOVmzaSJJ7grYANF32/rrLpRjB
 wGEAwjHlP06MLDg==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196

Add the missing power domains for Ethernet-related IPs in MT8196.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
 include/dt-bindings/power/mediatek,mt8196-power.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/dt-bindings/power/mediatek,mt8196-power.h b/include/dt-bindings/power/mediatek,mt8196-power.h
index 085790bf81241..93c9c1833f8ae 100644
--- a/include/dt-bindings/power/mediatek,mt8196-power.h
+++ b/include/dt-bindings/power/mediatek,mt8196-power.h
@@ -25,6 +25,9 @@
 #define MT8196_POWER_DOMAIN_ADSP_TOP_DORMANT		14
 #define MT8196_POWER_DOMAIN_ADSP_INFRA			15
 #define MT8196_POWER_DOMAIN_ADSP_AO			16
+#define MT8196_POWER_DOMAIN_PERI_ETHER			17
+#define MT8196_POWER_DOMAIN_HSGMII0			18
+#define MT8196_POWER_DOMAIN_HSGMII1			19
 
 /* SCPSYS Secure Power Manager - HW Voter */
 #define MT8196_POWER_DOMAIN_MM_PROC_DORMANT		0

-- 
2.53.0

