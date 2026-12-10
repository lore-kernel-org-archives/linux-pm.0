Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903858;
	b=kroVvJU0f6VwQzJAur8kcbmQFrPEKDo/2Px49xBB/Vwv7iABVBI5EAcJ9vr3nYcxyk7N
	 bF2p6nAp/9CONBGni/XhlkcjYMt+Iww/I66SzQDTEsPu18qB1XMs/b+BZ2RxYNe11JJv2
	 C2+xV8Lgeg1eLLcYgyrx3ivxfR0fWg6Ebwk2d9IxgLDiw1PU35peYJII0t2eEu5WJF8qV
	 PRBTBIjMK+Uk+Rn3TjDr5jsmjXMPo7gBx32P4In30rMn0VNiSp5vtq1x0jmdJtYxsLxvf
	 8q+YxUQnffhGqYQIkOw42aK7bN3dNSqnCIJTb7vb1eRq00bvy2kOghyq1JLsnN+CjTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903858;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=b5f4NYSJhPkASGQNiyD3EImRJYjMfqmPwaBt2n177J0=;
	b=yDIrtN1BwI4WsUeBJWvJzwQfeLUjvjCb3Zkf+a3lSn8QAtWF6KDSP3dJ1Urt4WXPRbGl
	 nKMdPpG0jF46tc5bZLvzD1c8NuBZb8nZsONpLM8GJd2KknSx9RFGs+0Bpx9V6MZeKjqeY
	 0AKgMt5vIuoFdmxYJvxDP3+OCYAiNkkDGEV0193ItSWXqe+Cj6Xg+jsfjxYTr8ODgQR3w
	 O9l569be+9piuEH/szVJBdR2sabD+1dZHpviVLOTHXhqyJYSEVzeIuSjbzqUCacVle7GW
	 gchUINC2jCYyvEWL1Np6TeKDn8F/k1/b+y4pG/N+4LoOYEHHgDR0U2MM2Tqh+MyTxJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="S+E/ylLD";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BWbtBf33;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B3D606A339
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B3D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=S+E/ylLD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=BWbtBf33
Date: Thu, 10 Dec 2026 11:57:35 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903856;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=b5f4NYSJhPkASGQNiyD3EImRJYjMfqmPwaBt2n177J0=;
	b=S+E/ylLDr0/v/2fky8+cH8V7WRCzC9K0U2PR5f1/LVf62+rJu9kVDVOU9LSO8TKq68V71C
	ZalDB2HHjY5FzhZ8mVVwMwe+vWqQQIrrfTotAkgmGfoBmvQUWIP9WSCZOVpy9elLEtjx//
	U1bjMyA/lm3q+/WZIeC6oF+Cm9JPpzzFjwS1CAccR6BkIoeCKjGeG5eIbZ01FVsNivid9J
	QboZ6joP73Z1Re+kJ4P6rjpEd06AZZVdt6XhKfyoW/Se5AzY0+qjhzD6JEwDnL+/YSX8MC
	WHApwYP3I0JpnixIrpaD7uCI3FCouQHHripbPu4LvZzpDpal2L3RvTvWKH/tww==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903856;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=b5f4NYSJhPkASGQNiyD3EImRJYjMfqmPwaBt2n177J0=;
	b=BWbtBf330AocMrAvvHUsgWdF4rn04Wartz7elCPdeDEYJ7IEVF7DuMGaWVUWkRt2YQsCqZ
	nkIDOzBu8OCbQ0Cg==
From: "thermal-bot for Tudor Ambarus" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/samsung: Drop redundant
 composite object in Makefile
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261026-acpm-tmu-fixes-v1-12-0637431b7268@linaro.org>
References: <20261026-acpm-tmu-fixes-v1-12-0637431b7268@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690385510.2286038.10109172438962718337.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     5fa459f393c1c0508d266a31b886fddaf57f6cda
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//5fa459f393c1c0508d266a31b886fddaf57f6cda
Author:        Tudor Ambarus <tudor.ambarus@linaro.org>
AuthorDate:    Mon, 26 Oct 2026 16:01:29=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

thermal/drivers/samsung: Drop redundant composite object in Makefile

The Exynos ACPM thermal driver consists of a single source file
(acpm-tmu.c). Build acpm-tmu.o directly under CONFIG_EXYNOS_ACPM_THERMAL
instead of wrapping it in a single-file exynos_acpm_thermal.o composite
object.

Signed-off-by: Tudor Ambarus <tudor.ambarus@linaro.org>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261026-acpm-tmu-fixes-v1-12-0637431b7268@lin=
aro.org
---
 drivers/thermal/samsung/Makefile | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/thermal/samsung/Makefile b/drivers/thermal/samsung/Makef=
ile
index daed806..d5b6e9e 100644
--- a/drivers/thermal/samsung/Makefile
+++ b/drivers/thermal/samsung/Makefile
@@ -4,5 +4,4 @@
 #
 obj-$(CONFIG_EXYNOS_THERMAL)			+=3D exynos_thermal.o
 exynos_thermal-y				:=3D exynos_tmu.o
-obj-$(CONFIG_EXYNOS_ACPM_THERMAL)		+=3D exynos_acpm_thermal.o
-exynos_acpm_thermal-y				:=3D acpm-tmu.o
+obj-$(CONFIG_EXYNOS_ACPM_THERMAL)		+=3D acpm-tmu.o
