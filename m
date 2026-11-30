Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.142.111.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018548;
	b=tWkpoKss94d8JkmVB8/u9El31oXd/h3kVFjNVmtyrW7Z7AEahFynSuZxwQLkcqVFJyOT
	 xtdvsmylIufqBJUeN/ok0ukiV0X3oa/4CE2rY9PE2Guc95vlQHeibQNqCoThLULLZ7Qwb
	 vgdSZnJXfK6w1ipKjzIteC2HwnH/LX2JNcGhrjV4nBE9qTy2u+b+KcgnoXzJ858wwa1NQ
	 YmD8ZxMn9If3zGTqUxI6/mLX0wat8B5TN3dZD999YAErXcI7B+6bLp97UiDUnGALqtqjp
	 wSZWSgx8axGPhByTXHFXtgqkC4HsGjUHtFvTovn//MLI1CAXH+IOtzhVjjjR2cVD+vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018548;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Sonic-CAuth:X-Sonic-ID:X-Spam-Flag:
	 X-Sonic-Spam-Details;
	bh=e+TKlC7hpm5k/9HoF2cpmTWhR/1y6VmmFY0eII4u0KU=;
	b=02sjuBfrJGa1OObPH1B+66L5s/wlWTD6YPa7zlRd2wK1CEkauE4U7iB1KShBoSEOqMoM
	 +ukKNtKArWTnlyBjiIqcIo5cTs+uY6qZY7GkRczc9pYhsOsoET1zHlzGG9FuQ4NfuJ51V
	 52NnNZ5siJWSxEjbREfKWTU1uwALJE3eqkxBaUFvJmjk42DzXlJ0xg2KJKQOLE5Yd5BxX
	 wyJtzG7daYFMQVUcoHkBZL/aAoNsh3U/xXYw4dD4xGVtzz/BL+KkDvPxViuiGa2YMeRvt
	 8W3EV0X/i+z28OmHo+EogF459GihTo2HW0IRigwQ14LXII9Kib1f25KqEF7h6aSkNbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=murgatroid.com;
	spf=pass smtp.mailfrom=murgatroid.com;
	arc=none smtp.remote-ip=64.142.111.80
Received: from c.mail.sonic.net (c.mail.sonic.net [64.142.111.80])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA58606A325;
	Mon, 30 Nov 2026 06:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA58606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=murgatroid.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=murgatroid.com
Received: from fred.murgatroid.com ([70.134.61.105])
	(authenticated bits=0)
	by c.mail.sonic.net (8.16.1/8.16.1) with ESMTPSA id 6AU61tkf019390
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Sun, 29 Nov 2026 22:01:56 -0800
Received: from murgatroid.com (tare.dyn.murgatroid.com [10.0.1.21])
	by fred.murgatroid.com (Postfix) with SMTP id B3FA72A6037E;
	Sun, 29 Nov 2026 22:01:55 -0800 (PST)
Received: (nullmailer pid 4049039 invoked by uid 1000);
	Mon, 30 Nov 2026 06:01:55 -0000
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
Subject: [PATCH 1/4] dt-bindings: rockchip-thermal: Add RK3308 compatible
Date: Sun, 29 Nov 2026 22:01:44 -0800
Message-ID: <20261130060147.4048953-2-ch@murgatroid.com>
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
X-Sonic-CAuth: UmFuZG9tSVavo/5UNn+fS4VjXxEbaLRE/x8ESKSLTcnROnY2Q4qkuhBgR9Mh+/ZGnAVZEDECz/PLZSYNpIuqlPjVjXdGTKIFT2e6F3zO9M0=
X-Sonic-ID: C;OoL5i4Ps8RGo86V9W/3N/Q== M;PLQVjIPs8RGo86V9W/3N/Q==
X-Spam-Flag: Unknown
X-Sonic-Spam-Details: not scanned (too big) by cerberusd

The RK3308 has a TSADC with two channels, compatible with the RK3328
TSADC apart from the channel count.  It needs no GRF.

Add the rockchip,rk3308-tsadc compatible.

Signed-off-by: Christopher Hoover <ch@murgatroid.com>
---
 Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml b/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml
index 9fa5c4c49..f623f1fd8 100644
--- a/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml
@@ -17,6 +17,7 @@ properties:
       - rockchip,px30-tsadc
       - rockchip,rk3228-tsadc
       - rockchip,rk3288-tsadc
+      - rockchip,rk3308-tsadc
       - rockchip,rk3328-tsadc
       - rockchip,rk3368-tsadc
       - rockchip,rk3399-tsadc
-- 
2.53.0

