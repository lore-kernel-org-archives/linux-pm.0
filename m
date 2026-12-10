Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903987;
	b=DYmR7g/5TlilL/fpNo2HGD+UrofDc5ER51hYX93fhWFCwU3S00ofFKJKzWj58mXJ7GGt
	 /GrkYVdtkRzIgL9lf5OK3Lm3ObgbJclNl33q5/KxQZZKe+cWWTkOi+VgKZAYeqkSn7i6D
	 AaFA6X07x/z4uue+n5NmJTWGS3ZZYgeARkW6vahufaxQlMn83WlxS6Vz3Sv7H01FOEFwP
	 Bxw27vjAVNez9sHtZECZTIq4JSttxE/nLI0lQZUE6Daio+IxODsI/FxsFVyu3Iy+mKKTS
	 fJI13XD7F16lefzFq6ktZjBnf8uxQp/FX6L0SkNwKD3lxKgqVjbar/nHs/3/v7u5Oww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903987;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=8a873dqnry1q7JzJZEb1VptyJ/l3b1kZqan9vEZNdIE=;
	b=odTUVkL29E1CpjbAFLFT89YGWGu1qI0YrmHgkqgHSXHGEHpHUzrruONeEm95rmIXfc8L
	 z1aTRq8F7ECExCEhtp/rHfsn5eukPfCDZZJBZEbJuvUtMPKYGHLlxmdZa0Bm9/oVKLpIF
	 cJJTxL8L7t45wqx3avyr8UiJsppNG4opzp4yxXPCAXlYKsfIhFbjjJAuFtZe9kfc5hMDb
	 /4wrmuk1X5cV43iJ/iRqqlYG7FZK2dTzLyerYE83iPANFx/9QUtDUJDJAzd6wZEs9znwA
	 RDa++3eGTgVliaaU2k5urunIquFOGXYAj0K1PZHJDy7yKCRbPuNyTqgIqNyUndS8z4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iEU57L6Z;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GQyuXPMW;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45699606A336
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45699606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=iEU57L6Z;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=GQyuXPMW
Date: Thu, 10 Dec 2026 11:59:43 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903985;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8a873dqnry1q7JzJZEb1VptyJ/l3b1kZqan9vEZNdIE=;
	b=iEU57L6Z304pAzOhqbKb12VbrtzFLTALFGuzJ+YtmBkXWauRDS9tYLBOUdrFXEfZRScBgg
	KCydTsv+dL1IUoU/RzoFSbvAW2MrFu17YuY+1t+Ek6yEpCsp9AHsbQdvs1zJwzcP9VGSLe
	liSIi4SRKV/dm1wY/fyjujdIhIY7OdNYv8HR7zjOIHl5aKNUbbB4/bXsmITWiEqbD4IzIx
	0Xz3DpG1MqzDu3asL+TeXBAXDCWFx+40Ag8/bUEz54skmY+dhJGdR6yk4v/foK1I9LBrO6
	nkvRedh+W1b+nho5UD3KYVgXJXzde5VktWivkxANa0bYUqHXpre26cX1kyNnxg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903985;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8a873dqnry1q7JzJZEb1VptyJ/l3b1kZqan9vEZNdIE=;
	b=GQyuXPMWXVwhN08O2AKJjzdiCaCwNjw9LhJfE296Wq4DyNTiJQYthIOdBWc9GsRfUUVwF7
	hZR2mD4d5/fUq6Cg==
From: "thermal-bot for Ahmed Abdelfattah" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPI: APEI: GHES: Poll error sources at
 their poll interval
Cc: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>,
 Andi Kleen <ak@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To:
 <20261119-acpi-ghes-poll-interval-v1-1-6f45cc65fd62@ahmedabdelfattah.dev>
References:
 <20261119-acpi-ghes-poll-interval-v1-1-6f45cc65fd62@ahmedabdelfattah.dev>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690398324.2286038.8263495605902393467.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     62d02bfcda6903c6d439c4d9194f3368d93bd594
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//62d02bfcda6903c6d439c4d9194f3368d93bd594
Author:        Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
AuthorDate:    Thu, 19 Nov 2026 20:36:51 +02:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 19:46:37 +01:00

ACPI: APEI: GHES: Poll error sources at their poll interval

ghes_add_timer() passes an absolute time to round_jiffies_relative(),
which takes a delay:

	expire =3D jiffies + msecs_to_jiffies(g->notify.poll_interval);
	ghes->timer.expires =3D round_jiffies_relative(expire);

round_jiffies_relative(j) rounds jiffies + j to a whole second and
subtracts jiffies again, so what gets rounded here is 2 * jiffies plus
the interval, and the timer fires up to a second away from the Poll
Interval in the HEST. With a 1000 ms interval, on some boots the polls
come every 1.5 s on average, for seconds or for minutes, and the rest
of the time they are anywhere from 0.75 s to 1.95 s apart. A 250 ms
source settles at one poll a second.

Rounding the delay instead would still move every interval that is not
a whole number of seconds; a 250 ms source would still be polled once a
second. Drop the rounding and use the interval as it is.

Fixes: 81e88fdc432a ("ACPI, APEI, Generic Hardware Error Source POLL/IRQ/NMI =
notification type support")
Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reviewed-by: Andi Kleen <ak@linux.intel.com>
Reviewed-by: Shuai Xue <xueshuai@linux.alibaba.com>
Link: https://patch.msgid.link/20261119-acpi-ghes-poll-interval-v1-1-6f45cc65=
fd62@ahmedabdelfattah.dev
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/apei/ghes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/acpi/apei/ghes.c b/drivers/acpi/apei/ghes.c
index 5d888c8..92d54c6 100644
--- a/drivers/acpi/apei/ghes.c
+++ b/drivers/acpi/apei/ghes.c
@@ -1276,7 +1276,7 @@ static void ghes_add_timer(struct ghes *ghes)
 		return;
 	}
 	expire =3D jiffies + msecs_to_jiffies(g->notify.poll_interval);
-	ghes->timer.expires =3D round_jiffies_relative(expire);
+	ghes->timer.expires =3D expire;
 	add_timer(&ghes->timer);
 }
=20
