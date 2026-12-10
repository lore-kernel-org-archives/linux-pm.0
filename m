Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903815;
	b=VdDxPExeGA7AviMHaolwplbrJ1HFrqQX0iGcJIOkic++L4wphQq64qXS3fqrvjWD0Hy3
	 VQZUsGtD5YILE3ymsfboo8dnmL0y6Z0oGVl2bFvsKDKxPGCkUH/0d8M4dqC5l18hdZPbk
	 BMPOb7w1o8r3GEQb/O2iyTEQgfVzfT4dY2RFwoYQqmDhHCJ5q1lccRMjoaUtfEf4WawHv
	 xNOmrrUYBrZNo7+rpKF/e+lftiIxhSIQbGUkBuqSeb9aY7GepLkbfZymnyr/IuoY26brY
	 +ruaAPBMlhLa6zUwrxRClN303cDhh4Dx6YPfoI6o0GCGicSXjFGOhI4R+Fc48BoGhlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903815;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=LnnPjE7HZDdlTepzK0xCU7Itfbv38wTHm5aat/heviE=;
	b=iEFZLbWpzzk11FHMYQn6O/WN9u66ue+R3TJCRvPLBpHP/qAMOX+8doltf2pV3pfP0299
	 7klt8EVbAJZreBOVuc5aHxc8S0DMwHO/pWVx0jmzrRg9ZFT1IzhU0isD+THe9zKybRduN
	 RJll7g50q0ssyHcoHKMpbuqYbvwQYGGPFuoLDsfEEKdO5ZYkKU3c6HV50bkUyJYK4+D55
	 SxU5GniTIi4hH/Ng+sLaWc/p3y9GBSkBH2/ZXchjXIUE1K361XaGwYHYMW21gosx+ZnZX
	 zjn6QZH/Rq9xa8NCXocqkVETRuCjh+4zibJ8AqA8rBjI5QJDtZuPaXLuQVtup/DNEkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BPUTpNTb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wYfYT2Lp;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B53606A323;
	Thu, 10 Dec 2026 11:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B53606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BPUTpNTb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wYfYT2Lp
Date: Thu, 10 Dec 2026 11:56:51 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903813;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LnnPjE7HZDdlTepzK0xCU7Itfbv38wTHm5aat/heviE=;
	b=BPUTpNTbI2k4HOns61ufeU4jgIYViKqhAsjs0MMs7da28cQDDSid/eAQ7ws+veyFvl7K8J
	6miuwxxVTdksg7U5EjBdkSR5mPqwo8Qn7RZkyGQG+x44RWHIUWkDOVhHR3BRNshL0RBI4k
	OtHgWLPrxR/sV8QBfnRQA9pWBlyoyK7EuJPXPpPXSSDdVjyv2TVXYATUVTDhgxb1pBUUpV
	qcs9DcdEoBG1NsxwU3wN6Md71CFQRYilSlcoBdvbfT/3er5Ky9G+sieyHLEiwA0uqdRPpW
	IPjVzt+kD6rOHvE/dVcqIH9r7VB2KJsCJpUgikqOwOfwbKGFcxp2RwJHJcBpdQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903813;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LnnPjE7HZDdlTepzK0xCU7Itfbv38wTHm5aat/heviE=;
	b=wYfYT2LpAUw+3SOGb8UScGyofivWUZXDMtPV6thKrJ0S4VxFNmz5V6cuCNflle48sxGuFJ
	0D+o764Y2MudJECQ==
From: "thermal-bot for Lee Jones" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/imx91: Use
 pm_runtime_resume_and_get() in imx91_tmu_change_mode()
Cc: stable@vger.kernel.org, Lee Jones <lee@kernel.org>,
 Peng Fan <peng.fan@nxp.com>, Frank Li <Frank.Li@nxp.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261203195529.3063246-11-lee@kernel.org>
References: <20261203195529.3063246-11-lee@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690381105.2286038.16241286807688370421.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     daf3a6de9acc6b1a219992d432a93eb5a74e0053
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//daf3a6de9acc6b1a219992d432a93eb5a74e0053
Author:        Lee Jones <lee@kernel.org>
AuthorDate:    Thu, 03 Dec 2026 19:54:21=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Thu, 10 Dec 2026 11:31:32 +01:00

thermal/drivers/imx91: Use pm_runtime_resume_and_get() in imx91_tmu_change_mo=
de()

When enabling the thermal zone, imx91_tmu_change_mode() calls
asynchronous pm_runtime_get() and immediately writes TMU control
registers before the device has resumed and enabled its clock.  On
error, it also returns without dropping the incremented runtime PM
usage count.

Use synchronous pm_runtime_resume_and_get() instead.

Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal m=
onitoring unit")
Closes: https://sashiko.dev/#/bug/linux-c0418783-a24c-4ee1-a794-72b47eb4dfce
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20261203195529.3063246-11-lee@kernel.org
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
---
 drivers/thermal/imx91_thermal.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_thermal.c
index 6d0aba9..081e9f8 100644
--- a/drivers/thermal/imx91_thermal.c
+++ b/drivers/thermal/imx91_thermal.c
@@ -206,7 +206,7 @@ static int imx91_tmu_change_mode(struct thermal_zone_devi=
ce *tz, enum thermal_de
 	int ret;
=20
 	if (mode =3D=3D THERMAL_DEVICE_ENABLED) {
-		ret =3D pm_runtime_get(tmu->dev);
+		ret =3D pm_runtime_resume_and_get(tmu->dev);
 		if (ret < 0)
 			return ret;
=20
