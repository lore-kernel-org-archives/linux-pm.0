Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.142.111.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018548;
	b=VNNn4mTCWpSUxt0ebPvOdsC4Y/tbBnbCa2al8FLA8BjD/I0wUrzVY+MhzWtJVXwZhiqf
	 jrOTK77rEtbl182y8qFVfmelnmslxXK2TMlFZTna6W/d379NpQeSVqQYDn+vygNyQ/wDq
	 GTPJaKCSyICWLXcgEpG+Lt+UPqj97msBZsl1sDCOwCZAnfQ5N76d0HOYyKn0nmHIxv0iw
	 +9D/FmhEO7u+2JghITL5y9I59AffnSU9dLKfGsOoPj5Z0Bo9sEKil1Y3XS7SLWhFfQAt+
	 vIV7z3m49N74hQzDVU4ck/MlReM2KnhkIeDbXwSPJiDVx7f783wSOMS0af6A6QTvyRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018548;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Sonic-CAuth:X-Sonic-ID:X-Spam-Flag:
	 X-Sonic-Spam-Details;
	bh=0rwflfaIs+CtNNzBffYanrAsbLnJs6PEsNa99Ti5wQE=;
	b=Y7HaA1FtWS1jvpgEU6vY0fxiAXmjwUZ8ad9mAu3C7mQ9V07iyYpuJZBR9wHPfBeQ/mtH
	 QyJ8FuZ0SlJiDPohBt8S+6qxgiz0Kf3rYzevUkdhDeltA0yCafTH3zQxDD62a2X/TSs/K
	 nu9+0030DKIKbMrP7BTaQm1HcA+zUh+JGq29BV3l00Mn9+zYVywyU+um/Pb84x1RC2YWW
	 DY5ZaHPG55Uz0GMiuHsTciSGtPLrYtte33lX6n2wahRHZfninjp+vO0XNgYxaT/C9oz1B
	 9LxTyZ3R4m+YTSSxHeR7cJIKB+HOIetB0xVqjMcEDEB/eBMm0v5m48h+l0j9PHKbnpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=murgatroid.com;
	spf=pass smtp.mailfrom=murgatroid.com;
	arc=none smtp.remote-ip=64.142.111.80
Received: from c.mail.sonic.net (c.mail.sonic.net [64.142.111.80])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DAE606A31C;
	Mon, 30 Nov 2026 06:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40DAE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=murgatroid.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=murgatroid.com
Received: from fred.murgatroid.com ([70.134.61.105])
	(authenticated bits=0)
	by c.mail.sonic.net (8.16.1/8.16.1) with ESMTPSA id 6AU61xGN019515
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Sun, 29 Nov 2026 22:01:59 -0800
Received: from murgatroid.com (tare.dyn.murgatroid.com [10.0.1.21])
	by fred.murgatroid.com (Postfix) with SMTP id 3E8802A60349;
	Sun, 29 Nov 2026 22:01:59 -0800 (PST)
Received: (nullmailer pid 4049061 invoked by uid 1000);
	Mon, 30 Nov 2026 06:01:59 -0000
From: Christopher Hoover <ch@murgatroid.com>
To: Heiko Stuebner <heiko@sntech.de>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org,
        Christopher Hoover <ch@murgatroid.com>
Subject: [PATCH 4/4] arm64: dts: rockchip: Enable the TSADC on rk3308-rock-pi-s
Date: Sun, 29 Nov 2026 22:01:47 -0800
Message-ID: <20261130060147.4048953-5-ch@murgatroid.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130060147.4048953-1-ch@murgatroid.com>
References: <20261130060147.4048953-1-ch@murgatroid.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Sonic-CAuth: UmFuZG9tSVbeNEKMt/it0XhDF4Z1EXNRCcbjUoSoHp11tLHkl4hiRcJcB0yRlKl8I44v16T+lFpRLIrd1QTK55Ga2uQF9ZXbUtECKCC3poc=
X-Sonic-ID: C;7rYJjoPs8RG/7KV9W/3N/Q== M;8KAdjoPs8RG/7KV9W/3N/Q==
X-Spam-Flag: Unknown
X-Sonic-Spam-Details: not scanned (too big) by cerberusd

Enable the TSADC, so the ROCK Pi S reports its CPU and logic
temperatures and the CPU zone can throttle.

Signed-off-by: Christopher Hoover <ch@murgatroid.com>
---
 arch/arm64/boot/dts/rockchip/rk3308-rock-pi-s.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/rockchip/rk3308-rock-pi-s.dts b/arch/arm64/boot/dts/rockchip/rk3308-rock-pi-s.dts
index c1e3098b9..4b5b79a0e 100644
--- a/arch/arm64/boot/dts/rockchip/rk3308-rock-pi-s.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3308-rock-pi-s.dts
@@ -336,6 +336,10 @@ &sdmmc {
 	status = "okay";
 };
 
+&tsadc {
+	status = "okay";
+};
+
 &u2phy {
 	status = "okay";
 
-- 
2.53.0

