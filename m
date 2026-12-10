Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903860;
	b=KhYZM3DInDoaZc3X7uCC2xhgu2ZKyeIgRHPm/svMUaOs4/FkT4tEc1MK2y/gSRToofj/
	 BK4vZBFzroLOsWYTKQ8TvX4xLKJv69oUF3jC9o2h5Z75+D0MPtWa8xtr9wUV/e5ttlQUU
	 D7h7xIzv8uHYuLSlP5cVW/vg3f4BY6NwFBdErrkSXAcFt2SzGVtruk6lqJRiuyL5rrlyE
	 9NK8jYJRD7H3kBq5CWvkeHGazTh8PVPCkgV8wsfeDUMmzQPZ9cACvsUk/Q6S5lC7JdSKe
	 G2lujKH3smRYc+SY6F4NBJItX3XZ1euOSelpncSI9fWneUgQkDNuKRc2CHPqEsniZDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903860;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=JVY/PC9ia0JtNOqKpz8pYg3odSUBaes556zmxiq1r28=;
	b=yuut6SfAaWj9xkvabEWFk8tYh5toLH1XaRNF736yhZYWq1t9/lBoXq8MT/7TQChBaVsr
	 z0eE9/OOAeOkojXrPlXRgtw4S5a8Jp0uv5zNFAXVIprDQQmxHuyIL3wIdfJ9zbql1RXzB
	 dWyfI9AAAQWFnhveqxMNivX7vdo/H9uuy6SCdxeV+CimwIb2ppBza9d5WlkkzOjBrcNPg
	 zaL7Qt5ftUL8dos7tyaKWDJZgkabKxx8T7sU3ckE8+f4uqkGKNY4IGbzpFfKPppWKTlqP
	 5MLBeSU20m6pOpsouY1onebMcncqfni32SwZDuCOdOLH1pTZtWXL8jqErcyjAjOtVNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FbmJ3typ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=O+o7LM+8;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD7E606A6B0
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BD7E606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FbmJ3typ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=O+o7LM+8
Date: Thu, 10 Dec 2026 11:57:36 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903858;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JVY/PC9ia0JtNOqKpz8pYg3odSUBaes556zmxiq1r28=;
	b=FbmJ3typheEbqH6cvvbDPgnvpnGUvR4h4upVpMFbjeppHwYcX9p1Is01HaZipT2O7S97vE
	QifTZOBsVdt6HBGd+KRR7BDt5DkPYauDtAyRQnWx3a3BBHQ3Te87tK+W1gz+P7j54rhsFd
	C8pzyaYc69c2uW0rokPhX55WBlE6naLWMHGgd3JKjHFnwohfzlbk2kgAaVzmjZra45PGUi
	/ThhweDRHbuYdE6iG5fSii7agMHbXzVh3MT7ktMk0Sk8Zx2f5dA9Pjd4nOxGQhXaLxirnG
	54hpU2y0cU9EVqeVgTNVCkk7/aV5PujjgW0DlG77PqRa0QLjMAY5A85yYJM3zg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903858;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JVY/PC9ia0JtNOqKpz8pYg3odSUBaes556zmxiq1r28=;
	b=O+o7LM+8bkOd24warhP9GQVkaEb/2/wa5N5vj87XNPwU2Emt+aD2AquYFrPuib0tQ3wxC2
	jQt5cII1ksDiECAw==
From: "thermal-bot for Tudor Ambarus" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/samsung: acpm-tmu:
 Rename platform driver to "exynos-acpm-tmu"
Cc: Alexey Klimov <alexey.klimov@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261026-acpm-tmu-fixes-v1-11-0637431b7268@linaro.org>
References: <20261026-acpm-tmu-fixes-v1-11-0637431b7268@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690385678.2286038.5136962408590792556.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     4bfe501092aa77bb87b575a30958322c63bab141
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//4bfe501092aa77bb87b575a30958322c63bab141
Author:        Tudor Ambarus <tudor.ambarus@linaro.org>
AuthorDate:    Mon, 26 Oct 2026 16:01:28=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

thermal/drivers/samsung: acpm-tmu: Rename platform driver to "exynos-acpm-tmu"

Rename the platform driver from "gs-tmu" to "exynos-acpm-tmu" to reflect
that the ACPM TMU architecture is shared across Samsung Exynos SoCs
(such as GS101, AutoV920, and Exynos850) rather than being specific to
GS101, matching "exynos-acpm-protocol" in drivers/firmware/samsung/.

Suggested-by: Alexey Klimov <alexey.klimov@linaro.org>
Signed-off-by: Tudor Ambarus <tudor.ambarus@linaro.org>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261026-acpm-tmu-fixes-v1-11-0637431b7268@lin=
aro.org
---
 drivers/thermal/samsung/acpm-tmu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acp=
m-tmu.c
index a7d0075..55dc01d 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -595,7 +595,7 @@ static const struct dev_pm_ops acpm_tmu_pm_ops =3D {
=20
 static struct platform_driver acpm_tmu_driver =3D {
 	.driver =3D {
-		.name   =3D "gs-tmu",
+		.name   =3D "exynos-acpm-tmu",
 		.pm     =3D pm_ptr(&acpm_tmu_pm_ops),
 		.of_match_table =3D acpm_tmu_match,
 	},
