Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795923376;
	b=JZlN7rUSS1uTd231UB0bNsjMIxj9Xl0+fBoY20c5E7c7I6Q4CddAX1AN4q/B8RbwudJ5
	 +0JaFtM3fxgr3zvj4wN8kERZ4bCxy8aBbI0/FXYZJbs2iW+Rj2co3eICM+qvUbQeLfUbq
	 hurCAxWb//xVsDcBYxOO1FfJTh1jFHQagE7myXwuBPEGtNSA7hGJ7JIstpxNeFzTqJMJv
	 95mX6uv1ZgQjOIVTcRlDOBJj4NunyaQAY4wZ/ZaNOSOLRCGX8EqPJg0koI2L43ieIaWEj
	 1asvlCNxw722Ov86EKWR2hIuuHQXMkyLkFJM2DM3Z8Z9jboYEqjOOwJFQkZ57sOGK+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795923376;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=7JqYwyeqo0FaS/uphXlwBWCWSPTkXQx5A7rZ+r9cMWc=;
	b=t6wK5eJN6m8FXVviq35n4dCfbE24b2g8JwvrwGVh1PgyZLdba/c0fK5jWSdRapOtdW6d
	 fK7A/ubsVpPsFZvLTRSMP+RtVBJmN8nvYm9WEQzMFC5Z5ZW3KgKRgEpZeEB1Y0FdYKGUj
	 WNnk1eZXWtru19Fu4k0wcS4PwER9wPIo/7Y45awcfBZcinwrV0J4xaR+wuBTTnrAujoi7
	 +StTMLHRQFP5Pp9Y05qq/ISLmunNF95pyOw083YUFJuH9hVoNXdmEuJ0QOLcjjqlV9omz
	 3bQXozynuZ/WKHuyXJNJM19bIqtexRas1Uk4eRSnv8hu7oAnx33iAxOUtWM7a6KCoKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED6F606A31C;
	Sun, 29 Nov 2026 03:36:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 187351F00897;
	Sun, 29 Nov 2026 03:36:16 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 8941E1804B1; Sun, 29 Nov 2026 04:36:14 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Sebastian Reichel <sre@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Rui Cao <i@udp0.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 stable@vger.kernel.org
In-Reply-To: <20261107-mt6360-charger-mivr-v1-1-ae6fcfb21bb9@udp0.com>
References: <20261107-mt6360-charger-mivr-v1-1-ae6fcfb21bb9@udp0.com>
Subject: Re: [PATCH] power: supply: mt6360_charger: Set the input voltage
 limit in CHG_CTRL6
Message-Id: <179592337454.342280.3187420619574184001.b4-ty@b4>
Date: Sun, 29 Nov 2026 04:36:14 +0100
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
X-Mailer: b4 0.16.0


On Sat, 07 Nov 2026 19:09:36 +0800, Rui Cao wrote:
> mt6360_charger_set_mivr() updates the MIVR field (bits 7:1) of
> CHG_CTRL3, but MIVR lives in CHG_CTRL6, where mt6360_charger_get_mivr()
> reads it and MediaTek's own MT6360 charger driver writes it. CHG_CTRL3
> holds the input current limit (AICR, bits 7:2) instead.
> 
> Writing input_voltage_limit therefore never changed the voltage limit
> and replaced the input current limit with the MIVR selector: 4.5 V, for
> example, set AICR to 250 mA.
> 
> [...]

Applied, thanks!

[1/1] power: supply: mt6360_charger: Set the input voltage limit in CHG_CTRL6
      commit: 0f281bc667fd465440be7fa67a448f62d717b3f4

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

