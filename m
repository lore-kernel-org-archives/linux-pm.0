Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903862;
	b=y/YB+6t60LBgwE6JnocFc2gflVUZGouBeKotbXmWQ99g+EsH50sNsSKngnFOiu5XwThx
	 PZKHudSgih0jiXKPnM6LZX/cXp7M202pq0hfltqIpdFC4P/yXOsBQRZEAaU9/qJqYwGM7
	 9VTjlHOiFr6/ghhlIQ/GMMUNnsEsvmKlEuucgUtlj37ohwew3dKOci9zmS7Z5QErYHNq8
	 xzXUFBhbHy1x4RZmSEa1UYmUC24WywzTm0bg9kYh16dD/oeh6aKgrtxy1qDeXORQ61fZ6
	 l0Ha4ES9Kk5RnQtpNy+m13cumakGbBpR+2JPZD2Bkh0R3hwG7/58jHutnsuuIXfUzwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903862;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=zdPESsw8uTS5zaYmke2wATHTsSjjgR0cC3OxnELcRL8=;
	b=Ht4WBzZoDZCq99yUmShABJ0mRsjO8yioNw5nzjdOmcmoraGZlEJ/P0Od9Hmh/uJSuozs
	 PWB1U6CrodVVZyIr1gY344uatHqJoeI5yzIxG+VF/b3B1Bf+vQ0gyqzHQjhpIxTcePvNJ
	 D65tu6lokMUuVr2IvxgR7x6JyYDqG/Z8zHYIgfEWutGLUZXTrBPC1PEpqq0xiTqgtnJ84
	 urru8TUxrHyI1XmRvo1TznCkr42pkGTi1MirEzX7C9HHvxaw5B/ILvQHYRHVrkpqaZAje
	 XQLzjgchrL712jATfYkgpqwGKzxt4OVaCcGeNsrWlKOGdfmEIAOV6P/PJzjG8zdMrFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cPF1IRbs;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="/o+LRPXo";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD14060A3801
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD14060A3801
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cPF1IRbs;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=/o+LRPXo
Date: Thu, 10 Dec 2026 11:57:38 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903860;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zdPESsw8uTS5zaYmke2wATHTsSjjgR0cC3OxnELcRL8=;
	b=cPF1IRbsfRJGyVUPx4qadicsYMDJWE95vjDap2mrxoYWth2c/s2DefdU+tIeI9yCxGfKWL
	q3cCuFiUsb8u74RhamnDGDEW8CFv+Xp6DZxZzL5jJFZZsa/+MfS4RmqNH9phcSIS4OHIrc
	lArZfVeAYrPc2K3Sa5mVgAATghzNiRa3G8axEt6nfLez3mTHIcGmtnHKNKwFNLmrmjqsFz
	nWHhN5WqC7/Y1ymSP3N1qcuPKLYh9STEZPY1eWLlkeAxSiParzFzV4Q8WiyVPe4XNMsh/z
	Kj/icac7gHctAUFVo23kmC0oOQ1DHebKEcmBGm7YqT2KgKOj+wkD/dyrfJ28tg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903860;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zdPESsw8uTS5zaYmke2wATHTsSjjgR0cC3OxnELcRL8=;
	b=/o+LRPXoOpRe69/fgpw2sOwNwQ/Q+NjBb7fkfZ0Wgd6WaNEIqUgcuvBdH/h2hQwahlgL9Q
	wEMWzEzZpGI1tBAw==
From: "thermal-bot for Tudor Ambarus" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] MAINTAINERS: Use linux-pm mailing list
 for Samsung Exynos ACPM thermal driver
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261026-acpm-tmu-fixes-v1-10-0637431b7268@linaro.org>
References: <20261026-acpm-tmu-fixes-v1-10-0637431b7268@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690385849.2286038.3826081965476138098.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     71b42b5b852840f5e8f671e534fa0adb98bd96d6
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//71b42b5b852840f5e8f671e534fa0adb98bd96d6
Author:        Tudor Ambarus <tudor.ambarus@linaro.org>
AuthorDate:    Mon, 26 Oct 2026 16:01:27=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

MAINTAINERS: Use linux-pm mailing list for Samsung Exynos ACPM thermal driver

List the power management and thermal subsystem mailing list
(linux-pm@vger.kernel.org) instead of the general
linux-kernel@vger.kernel.org list under SAMSUNG EXYNOS ACPM THERMAL
DRIVER.

Fixes: 05657c7822f2 ("MAINTAINERS: Add entry for Samsung Exynos ACPM thermal =
driver")
Signed-off-by: Tudor Ambarus <tudor.ambarus@linaro.org>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261026-acpm-tmu-fixes-v1-10-0637431b7268@lin=
aro.org
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index bb631ab..e9a36b2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -24983,7 +24983,7 @@ F:	include/linux/firmware/samsung/exynos-acpm-protoco=
l.h
=20
 SAMSUNG EXYNOS ACPM THERMAL DRIVER
 M:	Tudor Ambarus <tudor.ambarus@linaro.org>
-L:	linux-kernel@vger.kernel.org
+L:	linux-pm@vger.kernel.org
 L:	linux-samsung-soc@vger.kernel.org
 S:	Supported
 F:	Documentation/devicetree/bindings/thermal/google,gs101-tmu-top.yaml
