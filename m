Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903851;
	b=1qH2uZ5IdKmYJ+RkOt5bb20vFbJHLXNdM0lKawZK53ftwfilPpF9V8ZmjQpedye5Rh3P
	 Zo0IRRnFeIOw5Bde5ajjuHtLVdZj9VRk/sgXd3AsXNNARrNxPTdPBGFNTyra6RuOmewZt
	 hLCK3yfkz/V/qUpk5Lq6FDJTXTkLDufu4PLi+fUlXs56J8pA5a2fdvniuOB4HZcLfyPRw
	 zC1bG6NafdWthct+63FaTOxEUNQVKinZ0RfcsvVmz68HZiq1tLQLYN8tKDYwyMAkYuGub
	 MzFJ6CjCISKKL+Z+YyrUCdNBSnQgA19n4RIEDxMNJbI9a9Lx4PQb4zqkdGnC0ECGl9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903851;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=u1fxQN1vWdvALc8xq4tRNmatRPm80GA7+mbakwTYreg=;
	b=t2R8vBtNn61ONo9U36u/USdrC1t/tiLeAOlu+cH3s7z4L/2k9ds/PN9RxnvdY8FhjYSD
	 ruHPJi8zSwer7DbYN20BZonSH3/jn4Xf+K/h7gVH8gIEaVhJI/WFqsutRAi6m8uX+EHux
	 HmXx7BRBrif1tB5gqByuaqlHh+nyLp2JSgaFWOsA4c+gqeZW2SUnpjEMtae3+IYI4a9iL
	 LOhj7xOa9RQXOF7veME949aWQzEklnxVeoULby74mUAoum23QfajN/gAAYORP/O/ohCUW
	 fL31bsnagf5pnfOPr78yxxZfy0aEB1tFT09S0XLrgMyekaQkKJ94ZFWxD/0k2yyGmYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iGMv69FR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=FS51qiE5;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82977606A323
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82977606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iGMv69FR;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=FS51qiE5
Date: Thu, 10 Dec 2026 11:57:27 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903849;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u1fxQN1vWdvALc8xq4tRNmatRPm80GA7+mbakwTYreg=;
	b=iGMv69FRfUixpWdJwm0yY3hRNGlu0LkVuq7YFGzpJSH3U/ykk3UBq6SUab2exMh4HMDl59
	bYWbVPeIrwWKgs+rEfwJVd1bAhi8QPCK5YNMe1UdtRwspJVHeoEf1dtNuhxXH4pPHoLFgC
	ptYQ/qzzeYcR+Eaeiahbcud7l1D9+IVG4B1wE6hotylbvrhgxp5qZOa1vKub/FgYdvvoxv
	1er2fnJZAn+ODsibexa+5yL8Da9UTsK133XGmxzo0WR9w3qIQBs01CgbORnWUZqVHdf409
	KbzHU/woW+LvUnpjWTYEvp/u5YOCqeG2oVLXTMzKATxbrQDQf+IIDmTTnR509A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903849;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u1fxQN1vWdvALc8xq4tRNmatRPm80GA7+mbakwTYreg=;
	b=FS51qiE5Z8mz6iCkiihelekBAlGx1IicCKMas/nDc48xhBfIZwnZFR7NTy1tz7sWoHj2Kg
	VVsoGmAGGSL6TjDQ==
From: "thermal-bot for Yaohan Li" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/rcar_gen3: Check for
 sensors before reading the fuses
Cc: Yaohan Li <shunsheng1218@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 niklas.soderlund+renesas@ragnatech.se
In-Reply-To: <20261126013626.2168810-1-shunsheng1218@gmail.com>
References: <20261126013626.2168810-1-shunsheng1218@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690384762.2286038.555230818672909240.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     91368ea08f184bbd698fcb992f9a38b28fe08e89
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//91368ea08f184bbd698fcb992f9a38b28fe08e89
Author:        Yaohan Li <shunsheng1218@gmail.com>
AuthorDate:    Thu, 26 Nov 2026 09:36:26 +08:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:19:02 +01:00

thermal/drivers/rcar_gen3: Check for sensors before reading the fuses

rcar_gen3_thermal_read_fuses() reads the THSCP register through the
first TSC. If the device has no TSC resources, priv->tscs[0] is NULL,
and the read causes a NULL pointer dereference.

Before hardware calibration support was added, leaving the
!priv->num_tscs check at the end of probe was safe because TSCs were
only accessed inside loops over the discovered sensors.
rcar_gen3_thermal_read_fuses() introduced an unconditional access to
priv->tscs[0] before that check.

Move the existing zero-TSC check right after discovering the sensors,
before reading the calibration fuses.

Fixes: c3131bd5586d ("thermal: rcar_gen3_thermal: Read calibration from hardw=
are")
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Reviewed-by: Niklas S=C3=B6derlund <niklas.soderlund+renesas@ragnatech.se>
Link: https://patch.msgid.link/20261126013626.2168810-1-shunsheng1218@gmail.c=
om
---
 drivers/thermal/renesas/rcar_gen3_thermal.c |  9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/thermal/renesas/rcar_gen3_thermal.c b/drivers/thermal/re=
nesas/rcar_gen3_thermal.c
index 9c64cbc..a96f02d 100644
--- a/drivers/thermal/renesas/rcar_gen3_thermal.c
+++ b/drivers/thermal/renesas/rcar_gen3_thermal.c
@@ -557,6 +557,10 @@ static int rcar_gen3_thermal_probe(struct platform_devic=
e *pdev)
 	}
=20
 	priv->num_tscs =3D i;
+	if (!priv->num_tscs) {
+		ret =3D -ENODEV;
+		goto error_unregister;
+	}
=20
 	if (!rcar_gen3_thermal_read_fuses(priv))
 		dev_info(dev, "No calibration values fused, fallback to driver values\n");
@@ -588,11 +592,6 @@ static int rcar_gen3_thermal_probe(struct platform_devic=
e *pdev)
 		dev_info(dev, "Sensor %u: Loaded\n", i);
 	}
=20
-	if (!priv->num_tscs) {
-		ret =3D -ENODEV;
-		goto error_unregister;
-	}
-
 	return 0;
=20
 error_unregister:
