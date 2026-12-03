Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308646;
	b=k1b9ur7DFp+/1nxrRBM7qCo97YTT9lvjM87jDbfx3XXidmJMTNQlZxZ+CwbF3GEvrj3n
	 msvol2rFmdoOB3shx95txlDz9xTugSXOMtfmRAoULTdDWzxGNgzEQ3123ByfTQhlAruA1
	 iHd3/KrpS5pQGLdSKhDMNxgeqSXCw2j3MFG0n1YNhJ/Fh+4mQqirW1PKqYOYWOfbACqcA
	 87E8B50+U99pQFZqkC0lAyJggSU8KOwAc8/5JzgJvZvCHF39zM9RY12m+3GShdI8/GCia
	 qCShpxo4LsXGxrYaWfLIUVjJ2/YmSuTtl64Q7uGDckPHG+9SFCRTXaW7Ccz7oFz8aiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308646;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=p7hBBogKRFxMmx5xF4XfoDy5oFqXjcW36ulfeXH7o7I=;
	b=GIrNKXYc59W4lPypFaRx6IaO+qgZb/tm4GIGY+cTljQtYO9q3JsDFg3UqjcKVAKOHmsL
	 cvhIkUtbhi8HEHKiVKJnnre7I6F101KJdEiZOAyRudeT6gdankAmQnof8aqQpr063+h7P
	 rUFBpjmhy6ryA07TpWpyt7IahIsfY0K0Gd3oKHseD8M5eB6c954moGlgVySEATNy+nBhd
	 8d5n644/rBo/XceCAnmhfk6lz0XyBatNV6Ta5X3zaruknxF39E2UFV59fgmaRcBlhMOPu
	 MUV27cPVqHnv/0r5Sem2kldCj9QnnqsJJw01MUpHCcUB0295E6+UVHvorqtRX8d6+hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=qz1b84Rp;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D82606A33B;
	Thu,  3 Dec 2026 14:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D82606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=qz1b84Rp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796308642;
	bh=CFzdHNdGEhk+7l04sTtj7tbhH/wyAl4Mfijm0tFgGLQ=;
	h=From:Subject:Date:To:Cc:From;
	b=qz1b84RppvEYKeI7cx8pt4DZDlCEiFS2TfTGsF7Tvf1n7V6jfDf/CwWg232tB1Xbe
	 yyRAfg5egvIMWRYxEABSxz5D7/z+y7BjnlwasmVg7AkMVZRsXkEhWx7RCbPtU4hxVG
	 HVBGt/c5ZXxHwCnRQjli7wIpD0KJJu/1jpYhz7cuhh0444eU9dH/fYxNO99bPiaEr9
	 cPiIE2yZyH/ducmoJN7libQmx1dO/AU1GOH5lSKXDk9MC3OXE2rWYavhZamlY/zWoR
	 vQpDUg+9YUnHAbMmt/af7rUkQ34FcgUHqg9+6yQWVEUpKdAe3jT0AiMmntNXkcHx09
	 1i/wgFeve7BHw==
Received: from johnny.home (unknown [100.64.1.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: aferraris)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9862B17E0657;
	Thu, 03 Dec 2026 15:37:21 +0100 (CET)
From: Arnaud Ferraris <arnaud.ferraris@collabora.com>
Subject: [PATCH 0/2] pmdomain: mediatek: Add support for MT8196 Ethernet
 domains
Date: Thu, 03 Dec 2026 15:37:10 +0100
Message-Id: <20261203-mt8196-net-pmdomain-v1-0-5a2afa7a2486@collabora.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrB1IUhT1KuIiJtN2CvkhiVIQ7
 25sl9/ivQMyJaYMU3NAop0zB18h2wbMW/sXIdtqUEL1UokHujLIsUdPBaOzwWn2qI0Vg9WrIdl
 BLWOiJ39/13n5O2/rh0y5V3CeFy81IyN3AAAA
X-Change-ID: 20261203-mt8196-net-pmdomain-acd08dabce15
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=725;
 i=arnaud.ferraris@collabora.com; h=from:subject:message-id;
 bh=CFzdHNdGEhk+7l04sTtj7tbhH/wyAl4Mfijm0tFgGLQ=;
 b=owEBbQKS/ZANAwAIAdPrtZZruZGWAcsmYgBrEX6g6pcPd2aGaQjqMkdeaXPHePmm2hqa/LlyI
 porl1+a2FWJAjMEAAEIAB0WIQR5bbOT3D/0AiK26iLT67WWa7mRlgUCaxF+oAAKCRDT67WWa7mR
 luanEAC5UnsVjutT3sHQkZhE3D0nMUX7YMZeivcZoZmaWtG8gnKGJ3zLNu5m7Pt1E9qft8Opx4n
 caQZcuVu5c/CkcsvdvEXM/nwnx9Zlu1yGZzjWIh2KtUW2CKziJjMOma/jxofVz8g9LQDrYDpHGG
 Vb5refLhykEGgmSs7TQAlpB6jqaNkseGgN49zIMRutrArgM7nutJJ5L5L4N8a7MteH6TwzDCzDz
 DkIFGW8+x+tDxTPCVvN3Wz+/XEHBBFB3t6ZYSffhBIqOpnYulFRmoc46UaLuPwYPeG8eRTn7LqW
 jsJR7kphYo81NsUy1dZGbpH2nDsxBqRevlyMs1CTVxnK+IZo9+2uJj9Eyqxl5cCqlArcHh52CtU
 9+mlnIqZnA1xyDdTGdBVJW/i+WAGuuG5Mkij1YYbvC+ZX+uDydca2cyv/eBXEujZ7HyL9goCl9A
 B3ZHtYe0v/rFH+hd2YeqU5pdD77odWBc/sojbde/HOAR3RAvaYy5yV1yx60JPsNKJmakNfBquzf
 jRrgzrkuwE1aZpVZxqNCaz7SUQCQ7/hkXqh5ebCfCwHv1nrDc+Gfrd6OHfcujsWxOQgTmsZCphf
 QtmL4vR4UaseGL9AJWw3JeI3U7KWiCp0wufmoXa/VS/77Zfoh1DtkOmesqwgQkQrmSQPyNyfrZy
 o9plNTouUgssyvA==
X-Developer-Key: i=arnaud.ferraris@collabora.com; a=openpgp;
 fpr=796DB393DC3FF40222B6EA22D3EBB5966BB99196

Add support for the Ethernet-related power domains of the MT8196 SoC.
Those control the Ethernet MAC and both HSGMII PHY IPs.

Signed-off-by: Arnaud Ferraris <arnaud.ferraris@collabora.com>
---
Arnaud Ferraris (2):
      dt-bindings: power: Add IDs for MediaTek MT8196 Ethernet domains
      pmdomain: mediatek: Add support for MT8196 Ethernet domains

 drivers/pmdomain/mediatek/mt8196-pm-domains.h     | 58 +++++++++++++++++++++++
 include/dt-bindings/power/mediatek,mt8196-power.h |  3 ++
 2 files changed, 61 insertions(+)
---
base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
change-id: 20261203-mt8196-net-pmdomain-acd08dabce15

Best regards,
--  
Arnaud Ferraris <arnaud.ferraris@collabora.com>

