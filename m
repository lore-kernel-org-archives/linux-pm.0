Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509331;
	b=opavDBhZvzYbe9+Oa2/kD/XsLa/fxYMLJYzXKdWFS0m8BR7/DJ+5NWWgX/PlAQ3IKU0k
	 M5pQCmHzdHKPVraqMMqsIiV6woln1LIDOROv7Wo00uH6VWfWm0jRqqw+2dG+phrKO9jrT
	 VTK5NOikjQ6cCOSsqemndGCqfuU90wTNRjIVC/Jz2cCoQju2tg1DTRlcAZkIjBmm9ACip
	 +BHKqzjWP0v4n+FWVPLZv1U+VKaRDI3PW/Shnqmmg32wk7Wds3kQe+r49zq7vier1joQB
	 xYTswiRtSSXpF+pVbL0TyyU5UULr4NIVBQyOnoVScy7Y01FSTQojpGZmc/uWpFIY9ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509331;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ysstyB+xDxd6FmNPYLoKpxvUqEL/3vpb7r0arjr8P/I=;
	b=2ONqMOK/fBtnUKHGMI+t79zwYqCack+hoikMp9hlg2ar0Pm4kDRnGEpPnVCgafyTgH4p
	 QWFcO7iZRFXdYLXEWWGVh3oovLjBGagFNVU7DYVutz80c5Nk9vo78Q7qrUfAt8BN+tJF4
	 g5qMNCGu6czoVUs1RGTaVE5+1hxLQMsShID0sP/wd7krSAA/LtWVJNUCOy5/JyqGqsTNT
	 iw6suYBrfkLmXuSph1C8k8EQkAUlVHFlSqUVT4GG7SLZ/Q8Ar1v8kW26yBB6FhYg1+BoD
	 O1TFBCG28LdmrzFAUMbxEeVgmZul5Qd6U1PhP6a0N7Y4nFM0jf6HptXydfbKqZiQliA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D1B606A335;
	Sat,  5 Dec 2026 22:22:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F24301F0092B;
	Sat,  5 Dec 2026 22:22:10 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 88758182060; Sat, 05 Dec 2026 23:22:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Kaustabh Chakraborty <kauschluss@disroot.org>, 
 =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
In-Reply-To: <20261128-s2mu106-fg-v2-0-2c3142e05aaf@gmail.com>
References: <20261128-s2mu106-fg-v2-0-2c3142e05aaf@gmail.com>
Subject: Re: [PATCH v2 0/3] power: supply: s2mu005-battery: add S2MU106
Message-Id: <179650932954.293755.501902174425823619.b4-ty@b4>
Date: Sat, 05 Dec 2026 23:22:09 +0100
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0


On Sat, 28 Nov 2026 01:32:52 +0300, Adil Hüsrev Tepe wrote:
> Add the Samsung S2MU106 fuel gauge (found on the Samsung Galaxy XCover5,
> Exynos850) to the s2mu005-battery driver. It has the same direct
> voltage, current and state-of-charge registers as the S2MU005 but no
> MONOUT averaging, so it gets its own compatible and match data. The
> XCover5 does not wire the gauge's alert line, hence patch 2.
> 
> This supersedes the standalone s2mu106-fuelgauge series [1], as asked
> by Kaustabh and Krzysztof.
> 
> [...]

Applied, thanks!

[1/3] dt-bindings: power: supply: samsung,s2mu005-fuel-gauge: add S2MU106
      commit: 612015e94293d73cfcd9d169f1acd6e7fa825c73
[2/3] power: supply: s2mu005-battery: make the alert interrupt optional
      commit: f6bff06f4add3046cec79ec29063e67eb2896aea
[3/3] power: supply: s2mu005-battery: add S2MU106 support
      commit: d32fe444d7d1625c229dc2be345b96a81848c821

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

