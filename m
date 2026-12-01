Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796087576;
	b=F4jXvdQ373BM0jGR9R+yKPylDTG6B8nXJ/XrYLdC2YrNxJX7VNQzTWfJWPrp7qxoXCGr
	 hHJFgww2rsYNflJae/lZ3TVT3kI1ieUtjV8Yl+aP8/J0HwK1ocpN7oshTfKjEKZ97xQ3V
	 E309XE5qAFVJQFqcFumF7FLlv/KH1ZnE7fCgjdzd1orBT5hVpvXzCDBvW95uSHwnL8SPv
	 pe0kc0Pwe3cmzW3PNypt0IhgJNYMAn8KRfbXf0N/r8IGfpSKLgDnWme+YrRhCNB0igyJr
	 0l69fetVB5fAaSZlxoCX/zTA0SEiSk6XE9AugcfjIushFybKYc220ui6MJzx+9uDk+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796087576;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=y7P5NhICRqKG52vi6LY8jaGOUs8MHzyRsPR2XtQJnFg=;
	b=5IvEdVs7ZcuErOptUT/G5zcjVksYU5e6swnpC4FUSBRWrQLVkVqteFFOmWzR/3iCHUcy
	 sCRDTDmzKeDLM7A7jt6rns7d2GezjONt/oSrh7IJDJpN8jOkbnA4GDcFYWK0AtrUHZKdR
	 0riPCwRGPDc9tQm5+AIF+yYuBsL4EnBkXuyfLZ8lSvQ1rucVXaowqRgdv5i64MGuTjgN1
	 oyp3kD7LKVci5Y+9nwPKSpezMFJuudbrib09xuoN32AYUi8qukGHVMqR/S+Bnvp9Ys5PN
	 FNC613zP6IiDMzGecQpaIvuGM+4F0QAletpmvLiwGOCQbips62BnAIqoIX6essOSwuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B1F606A327;
	Tue,  1 Dec 2026 01:12:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90EE21F00893;
	Tue,  1 Dec 2026 01:12:55 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id A9A63180BB6; Tue, 01 Dec 2026 02:12:53 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Sebastian Reichel <sre@kernel.org>, Hang Nan <2122295973@qq.com>, 
 Ryan Brue <ryanbrue.dev@gmail.com>
Cc: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261129-power-supply-epc-lockdep-key-v2-1-0aeb53501340@gmail.com>
References: <20261129-power-supply-epc-lockdep-key-v2-1-0aeb53501340@gmail.com>
Subject: Re: [PATCH v2] power: supply: core: give each supply's epc_sem its
 own lockdep class
Message-Id: <179608757368.474244.5839104220828717898.b4-ty@b4>
Date: Tue, 01 Dec 2026 02:12:53 +0100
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


On Sun, 29 Nov 2026 23:19:43 -0600, Ryan Brue wrote:
> Since commit 9f7f7a859451 ("power_supply: serialize property access with
> unregister"), power_supply_get_property() takes the target supply's
> epc_sem for read. Every supply's epc_sem is initialised at the same site,
> so they all share one lockdep class.
> 
> A driver that reads another supply while holding a lock that its
> get_property() callback also takes is then reported as a circular
> dependency, even though the two semaphores belong to different supplies.
> sc27xx_fgu_get_property() does this with data->lock and the charger, and
> a fuel gauge driver in preparation did the same with its charger:
> 
> [...]

Applied, thanks!

[1/1] power: supply: core: give each supply's epc_sem its own lockdep class
      commit: 7eea980e2fcc3c45235804c4824b88a1c0ddc3bd

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

