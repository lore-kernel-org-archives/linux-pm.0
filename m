Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796518906;
	b=g8EYVANMk2mS/0tcSmqnRTzU5XxStJAPeTiN5juZLe94rhsyJ1kSy34MUPmjgJswo37n
	 XOWw7IbY5hbf7ci37FEJwF47lOV174Br5ndYrD/jCPCzEzX00tHTVCqt8kbXI0P8IUB4n
	 uG3vPjunGES8H6r0/iN5OksrsWbqdw2Sj02cjfdGUX/GuaHAeeLuWI4vcrKTNbqJbMmY4
	 Z0wSuRNvLSFzGXN75/zrL2caEcoiXL02onM6PzI1GJR4QvYkkgKKlfjKmPNpa4Jh3Zb3W
	 WUFhiF3CM+dLdYkLOSulYcym5nsPi2eZyRc5ZaNIjZ0CUg4GhHptEmDQ7d94EGDxbZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796518906;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=zE+lcLnDFVbA3aDFQJg9Zqaq0XlmcKvnIaFGxNHFlz8=;
	b=dRe9hrTlwSqtDallYC3YTvOdExAJF/AGP7SsfBd3uTUT/v8MmgBz47NGgnFliq4UeyK2
	 ccdm1wQH+cJMoDt2WsjS/phIBhMGKzfsdzZR+2D5DklOgMGxOH2yAVbykMQO3fBbLqumo
	 D2FOejcm/N2Oyufv7Bs00Vbq0F/WFXhEeuvTYRfx4gr9OPMDrA+kams3SGmo32Hl7SAQy
	 LV0Oo6LcHoKQ7MZtp8leLQwNYeQdloJjQcTZ8iSB98Turzig3RYldNfLyL/YMAzRKBDu7
	 u+FMSlyh0RjK8iF4eGEQJ0qCSUf2EOpRyqiZOR7TmmxX2DBx934SvEnvs4tHrLPDVhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B62606A31F
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 01:01:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A29D41F00A10;
	Sun,  6 Dec 2026 01:01:45 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 0F69318205F; Sun, 06 Dec 2026 02:01:44 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Sebastian Reichel <sre@kernel.org>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-pm@vger.kernel.org
In-Reply-To: <20261129-s2p-d73-v1-1-310b3713d28e@mbzuai.ac.ae>
References: <20261129-s2p-d73-v1-1-310b3713d28e@mbzuai.ac.ae>
Subject: Re: [PATCH] power: reset: ocelot: Use
 devm_register_sys_off_handler(RESTART)
Message-Id: <179651890405.310058.10573907710222884981.b4-ty@b4>
Date: Sun, 06 Dec 2026 02:01:44 +0100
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


On Sun, 29 Nov 2026 11:28:58 +0400, Arina Kharlamova wrote:
> The driver registers its restart handler with register_restart_handler()
> but never unregisters it: there is no remove callback and the notifier
> block lives in the devm-allocated context. The driver does not set
> suppress_bind_attrs, so after an unbind through sysfs the freed notifier
> stays on the restart chain and the next reboot calls into freed memory.
> 
> Use the device-managed registration, which drops the handler when the
> driver is unbound. The priority of 192 is kept.
> 
> [...]

Applied, thanks!

[1/1] power: reset: ocelot: Use devm_register_sys_off_handler(RESTART)
      commit: a543e120d437eb518c9b27182eb1d219194b3c77

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

