Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839316;
	b=sxvylunWzGPlPO+L81reLLgPHEnQFcay7pwPytLfLE9qwF9f9ksPAhBWWwFM2a8yPxM1
	 ml4FiaGJ3tITNp8FBv6Lw/sjWTlF7dG+VGc0Sc94btBOC/KpPvMsEjAqJGW/0SvCxqM8m
	 J7sa9qYhcyA30Xfuah7bRip7obgPw4Y698Q0jvY+9X3ao5JtHRtWmQAdKNVPmJ3op/fHC
	 svHc8ewLiNIWyr2Xy+VkQLQCJdPF02ipuENQ0/5vmai1BM7gJi43HcmcknN/SZqX5aB22
	 79bjwpGZHfTstiI5lPDNFEDhZZNcOJ5qV6gKA+i9z63gUL6tFPQmBvtWUVTuG6f8mqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839316;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QiEqMp+SGBJpB88f6gStwkqCUbJ0dS427MKdpsV6Zc8=;
	b=BDXRJh39nJvVfrOke0O19oh2PZIxBMYOhtODPwtRBR246Wu51cHB/aSH5NtNl8xKwJZB
	 Q5mZvjt1Vtsv9UIA/WwEQViREoQaAjn6J/mfdPe+m7NAAPNYuLFQm1yf8P05c57+8PCcX
	 DVaPQ6/gQdnzYZPTOBI16qNC3JYCPqOael7lfqPDYy4X3xsTNFRT5B3SayRWzVTpPukPq
	 K9mh+1iEaoKaiQJDHMYCTHxvXSFq+laSfx8uOGyw0L7KVx2gtw0ZnftuZtO4iWLarKHUL
	 cPpwSn+HSjUyzIkhfMpiScGyPJu9Pen2pe5wekszfiDYBAtuATJlPtVriuhVnUeXhzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MWhHY8vF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE376606A339;
	Mon, 21 Dec 2026 07:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MWhHY8vF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797839316;
	b=QG4MnhZYm8wM/qG9BFJ6z3HF+xbirmJSHvp6tKfUfnL2lPpH4D7xCl89jZDFhasLB8cI
	 mQDFk1EYhfTL08p+WZKR23ViFFP2xmC41WWfKyTPWMw4q7/0xE6vr7hsdIb8UhwGkrMjW
	 LQ/HjHqIazS/wmvor39i0HFwELZEIVkyCtRrrQf4JZaUSMWbJi3/WRx6ftTtX94ZXLxU3
	 JzNlNeAeIMc2K1+mNNxQrZTrGOpmJyB2gjtzqOfJnjrTua25WRvMhEraxvmnWc6PHI6rj
	 /toMVLd8OJCG7YWotjc5YhXAS46pEafd7vBChLzKHZ12LyFnl7dlBtCv3XV/6+G5MLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797839316;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QiEqMp+SGBJpB88f6gStwkqCUbJ0dS427MKdpsV6Zc8=;
	b=zmclAhkmW18pmxU4T9GNRVLAMe/pAfi3wclvhNFmg8yuJHj7ghd80DXxDzO0Yz5iICRO
	 kwmk9hY5Lg+eqIMCv7Vez3wWNiOrc3vOzCkfN4Vb59Jh/tPw63QI/UQy9YQopp7GaPO3O
	 sQEAbNnsKukpOCNON8rXulezEfpHgQGeG/7VX/Zu9Pc0fHb4Cd6d2Zd9MmqpI3oNl7J94
	 Vcd+PJye8By3U+iSouZt5V08riOTcCkvoHc6r4npZHmjBm24Y1i8vFAvxST7durS2cZOI
	 YhF/7+7zSeLfJTqgDfrvFbF47RttM4RN2IpNLFhs/y7v7/W3xbZJwHzntuIw+dE2n9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CA8CD1F000DA;
	Mon, 21 Dec 2026 07:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839316;
	bh=QiEqMp+SGBJpB88f6gStwkqCUbJ0dS427MKdpsV6Zc8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MWhHY8vF19S59apbCchyZ+nq0/xHjjo/rQ/XqCCRggoBaUPz2sEl2RtOmLqhBDRvX
	 dZL2XjaQhzd83XtVRTE5ScLuYs+IV2r2lFqbWwBGC2YL7sbNCjiKP9zxekW/ggn2wo
	 RSwbiojZtyMB7gr/duU6uRwQhk0VA75zqEFMnd/gdHWI+cL4QnByoe44nhuZmVhAyX
	 q1KaIExbHjUxOGiQLsQ/8NSn5NEen9T86GL79PYrVLA8ItY5FWOylwWvakhJt4WOdU
	 F/3wo/RsHd7PVCfsE7y2g9sUlDCpfvGcqTN1girfkGMkGKcvRdSl7Tq/r/dAl5N57N
	 a/+IG2eFSnJ4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B7CC56036;
	Mon, 21 Dec 2026 07:48:35 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 07:48:25 +0000
Subject: [PATCH 1/5] power: supply: max17042_battery: Treat a missing
 platform IRQ as no IRQ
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
Message-Id: <20261221-b4-max17042-v1-1-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
In-Reply-To: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
To: Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, 
 Purism Kernel Team <kernel@puri.sm>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839314; l=1877;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=hddf7EaffwGTxYthczzneX+ZnT3vBSJa7XgoCImgyq4=;
 b=BwyAg3byaFN8U3faAvdSRfBVrNakqU1pOen3yO+7USKl0fs/G4uqxS6peuxcSbzjWAy1VWqjy
 3WC3MIq9OtFBZkZIReHIgWiBRRry+FaywsJN6Uw3v45aPAoMijNoYll
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

The platform driver serves gauges that a multi-function device registers
as a cell, such as the MAX77705's. Such a cell may have no interrupt,
and max17042_probe() supports that: irq 0 means "no ALRT interrupt".
But max17042_platform_probe() uses platform_get_irq(), which logs an
error and returns -ENXIO when there is no interrupt, and
max17042_probe() then passes that negative number to
devm_request_threaded_irq():

  max17042 max77705-battery.0.auto: error -ENXIO: IRQ index 0 not found
  max17042 max77705-battery.0.auto: Failed to get IRQ

This happens on a Samsung Galaxy Tab S7+, whose MAX77705 gauge is
registered by simple-mfd-i2c without an interrupt. The gauge then works
without alerts, as it should, after two misleading errors.

Use platform_get_irq_optional(). Pass a probe deferral on, and treat any
other error as no interrupt, as the I2C probe path does for a client
without one.

The code and this changelog were prepared with the help of an AI coding
assistant. The submitter has reviewed both and takes responsibility for
them.

Signed-off-by: Erik Peterson <emcp@enser.io>
---
 drivers/power/supply/max17042_battery.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/max17042_battery.c b/drivers/power/supply/max17042_battery.c
index e965659cd49a..71f2e82833fb 100644
--- a/drivers/power/supply/max17042_battery.c
+++ b/drivers/power/supply/max17042_battery.c
@@ -1608,7 +1608,11 @@ static int max17042_platform_probe(struct platform_device *pdev)
 	device_set_of_node_from_dev(dev, dev->parent);
 
 	id = platform_get_device_id(pdev);
-	irq = platform_get_irq(pdev, 0);
+	irq = platform_get_irq_optional(pdev, 0);
+	if (irq == -EPROBE_DEFER)
+		return irq;
+	if (irq < 0)
+		irq = 0;
 
 	return max17042_probe(i2c, dev, irq, id->driver_data);
 }

-- 
2.56.1


