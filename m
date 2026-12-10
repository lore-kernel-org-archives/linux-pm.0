Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903831;
	b=iJeJMt+eXd0Gl4kpUSWOE47q09KCURqUI1zw47PKaTU9ICTB1SVnUgidqvnZIVvxy2/W
	 zupoZuk/q1oNnzxtC8weobfll1VEyI8OVJcSA40y3xqP0h0oWLXvLzDb1+GNQXFgHWeeS
	 QXNlQSGM2nfPrX7VgXNn2e24npkVV8jecjsC/8ghn5NGjEBik6N7fGg1mWI4WEQpNVU/7
	 uIPudmkFqAlEDi1JKhuVSaVfB2oc1qCQVzCwBfXQXBHPjkL47Qh6Pd2oBP2jzHLSk3xRP
	 0sXxLBi/CZLFucLU2n2Shr4uemQfg3K6ypyzXPNLz40/Xdz6nMGL3+1bDV2jnIbynhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903831;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=XrLRnbCSGAqGX6SXTHmMS50caqubjsQetcXwuOQ4qAI=;
	b=K7A3X0uE1DDeV75SW8ch419mGMkTAcLxn8KPyOW2iL1q/MqqN0/wG+KK0A0wkVbmDNKO
	 trnl7FE7r/EQaTo1YQELjFjhS/dyOv38uGQqAod7pCN6Jp3nTn4LbYv057sSu/kHU1FQS
	 p7OkjY+JnC/f6gYQorqbH9FRrMI1Ju03OaJbrZAgG95cdkMgZ7NanenXkPD4swF8aDphI
	 tnfWb6O478z5nxEAOJ+SHAJkPF0oovSdvXSFYc+x4UWB950fzyvngW/38zSoRZl03s8Jc
	 rBo9YLuGlfSspFGH3ZYbKBUx1zWKggxEVrKUj/qIaEXVKCchN7QfH9ij/B2l1rb4XgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=eo5fGkgA;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uyXb7LPT;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E47606A6B2
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E47606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=eo5fGkgA;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uyXb7LPT
Date: Thu, 10 Dec 2026 11:57:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903829;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XrLRnbCSGAqGX6SXTHmMS50caqubjsQetcXwuOQ4qAI=;
	b=eo5fGkgA+p77ijydEfZ2TuW8nKbfn05bOE1d2dq3oxRCRZZpcfe9SbqRU63C9utFqoI/Ac
	1BEls4igymYwLzm30c8x5GFxiDsm1YZNoTLnuRB7/dTeY1oCheWk7oqvSKTp9S/Jo2mGEP
	HfiXmHk1rcvbICUneu2hJgWZU0/Y0zCNRHv0pRjUW6qhfA2SD6QChwR1wMKbRoMxc9ptPk
	kyXPY+Nempd5gjmsku6HwXHMBMH531twZrd7E0sE4gk4vW2GLG0J0Fg87sODit26QYzq/m
	lcQ7ZNJyz+aEnDsvuZ/moZlqj6JTrKFHu0V0Or7TFNwdR1Otd49UAewpNyxs6Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903829;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XrLRnbCSGAqGX6SXTHmMS50caqubjsQetcXwuOQ4qAI=;
	b=uyXb7LPTctPWJdlc47uJlAgIDw+aNQFAJD7hBrLCP6pnHDNPhO06xmzh3IegcizIm5zqih
	6phGEWzqr8M0CtBw==
From: "thermal-bot for Pengpeng Hou" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject:
 [thermal: thermal/linux-next] thermal/drivers/sun8i: Select REGMAP_MMIO
Cc:
 Pengpeng Hou <hppiscas@163.com>, Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261130132741.84221-1-hppiscas@163.com>
References: <20261130132741.84221-1-hppiscas@163.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690382760.2286038.16782400711114507468.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     6a9147dfa431ff9a571eff608eca2759b26963dd
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//6a9147dfa431ff9a571eff608eca2759b26963dd
Author:        Pengpeng Hou <hppiscas@163.com>
AuthorDate:    Mon, 30 Nov 2026 21:27:41 +08:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 16:47:08 +01:00

thermal/drivers/sun8i: Select REGMAP_MMIO

sun8i_thermal.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but SUN8I_THERMAL does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: dccc5c3b6f30 ("thermal/drivers/sun8i: Add thermal driver for H6/H5/H3/=
A64/A83T/R40")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261130132741.84221-1-hppiscas@163.com
---
 drivers/thermal/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/thermal/Kconfig b/drivers/thermal/Kconfig
index 810eecc..10c9d70 100644
--- a/drivers/thermal/Kconfig
+++ b/drivers/thermal/Kconfig
@@ -362,6 +362,7 @@ config SUN8I_THERMAL
 	depends on NVMEM
 	depends on OF
 	depends on RESET_CONTROLLER
+	select REGMAP_MMIO
 	help
 	  Support for the sun8i thermal sensor driver into the Linux thermal
 	  framework.
