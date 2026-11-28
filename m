Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908622;
	b=0r3x4SpN6/zOOzOW07VOp8RKQ2fYBQYN/dP8C9/KzMKAxEysQNK6IRI5JHzoOh8NDXEx
	 erb30phbJeG6UzVM5O1OhsuqlQBa2wPrT8lPHQZCTTOIoSAAUDpbgQ5xPCBp68l/5l7vi
	 vrPiGZaGs8e8gf+WGarff/O5DyQWH1m+kSY/NiUkybj0fNtNZ/Cnm8TsGoKEeY53X3TSB
	 fT0CBQVU//p+h/y4saU6yvxlD97Nx8515aFqA3zvjC1gLATYmNbZf5L5yMHkpHHlGR4u3
	 no0EB7OlBv6HPoquNjXwHM/NLShojCskAOMYUjuyJ6Oo9xfEcKDMg+ln6UOReEqVILw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908622;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ctrWiQjK9ghYJV7ldbp3uNX2qpQL5lvdrq1V3Zo1Qp4=;
	b=iW/8r2ObZyTRcII5Isr7cn8iCFWCEuIIn+vWuM+8/VH2mWTPeKyVU+ordWwuvzCkoAPQ
	 qgow3CJLf5ixivevxGPLaITytN4owXkBZVmM5599st5R8hrVyUKyYdJnVp9AFoYDW26hT
	 mJ7GDkaISMQGdcsJWp4OJZILsIxbD9oRf+lPIS0A224VhAvk3Gw1NJPdmI5ydicVbU5Fq
	 TeLVgkupHKkH/AJWLJE7CFAqURD7EI7Yxhf4PK0DH3JsvqVLbOkfKuSEtk//LSksFun1y
	 HXMc4tTecKCMu2/u0awOW3os8CjGIHrz4HINyICJgVCbUSXdWwkpju0aGvwVKcMVF2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7528E606A31C;
	Sat, 28 Nov 2026 23:30:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFC6D1F00899;
	Sat, 28 Nov 2026 23:30:21 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 669E21806D6; Sun, 29 Nov 2026 00:30:20 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Serv Pol <servpol@tuta.io>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Conor Dooley <conor.dooley@microchip.com>
In-Reply-To: <20261021-gl-e750-mcu-v2-0-9bd7e7c2e0e1@tuta.io>
References: <20261021-gl-e750-mcu-v2-0-9bd7e7c2e0e1@tuta.io>
Subject: Re: [PATCH v2 0/2] power: supply: Add GL.iNet GL-E750 MCU battery
 driver
Message-Id: <179590862040.309359.5612784242914958013.b4-ty@b4>
Date: Sun, 29 Nov 2026 00:30:20 +0100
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


On Wed, 21 Oct 2026 19:33:42 +0000, Serv Pol wrote:
> The GL.iNet GL-E750 (Mudi) is a battery powered LTE travel router
> (QCA9531). A microcontroller on the SoC UART drives the OLED status
> screen, monitors the battery and watches the power switch. The host talks
> to it in text lines of JSON; on request it reports the battery state, and
> when the power switch is turned off it sends a notification a few seconds
> before cutting the power.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: power: supply: Add GL.iNet GL-E750 MCU
      commit: 0ef0e8c5a5c9ff593804b87d1593608058e62a89
[2/2] power: supply: Add GL.iNet GL-E750 MCU battery driver
      commit: 63891e7ef8a62e66997783ca2929c0ed252469d3

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

