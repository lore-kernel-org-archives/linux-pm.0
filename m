Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.238.129.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797455;
	b=M0LhR6tPVUGBMA+YrykAR0zoHVBxjPtGQDInWsGYi+NimHhHi1SOzd6zTXiJuVz7mxzB
	 IS9eDRDFz3R7y0iRJnb/fWOf3wBBpnb6/3cGPSPy+emuJou3W96nuOH5XL/YpXnqqNqar
	 DOOh072wt4Ahde/0KCdqggZQsIMmCgVSu2Gd+5KbskkwfmssK02O4m77CUMD1sVcLIoMF
	 A4oNn0g8tCJhZtNJUEfbmpQHEW6YxV68N7erWIb9pZs2ofgshBr9pb7sjMylM+85RcFjr
	 8rr3wHvEYcTP0V3ptzdQPc+ONf1fXyoFHk0qqJnidVfO8nHre/98xBLNNtdrENxrONA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797455;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H9suXqgFucvhdYcyWhQ5S8D+MibdMl3YJSO/o4dXmbw=;
	b=ET2rs2uM+kv8Fa2muSaz8cmH//sHbDeYXfkiW+toDD3MxLDilcb2K6E1KrxLWZ4dvigR
	 +YTgRO+ntHSWcNneKXiIuwFmichPeJCOcihfU9bXh6lzGQU7l0Bxzt5xpC1hHrTbW7bSC
	 jTQNs4sdXopCGhY4z8PH6XjaAEP2NJ2GBrHEeVQTJb5f2+XbXHJQWywEgaAsIGGkEux9W
	 gnCtTG+lWCW8edVL6So/wlPusMVPldRY0+ux+dh5eEpdpW4PyzdjZLtrf+FiOImbsZ9aw
	 +JRXuctPR/lpjOgszxGN1TVGZDtuUHMsSfBrUsIWTQw78nJ50c2yeY6jegVzk1ET5hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schinagl.nl;
	spf=pass smtp.mailfrom=schinagl.nl;
	dkim=fail reason="signature verification failed" header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=gxrw91SD;
	arc=none smtp.remote-ip=185.238.129.13
Received: from 7of9.schinagl.nl (7of9.schinagl.nl [185.238.129.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D00EB606A31F;
	Fri,  1 Jan 2027 09:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D00EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schinagl.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=schinagl.nl header.i=@schinagl.nl header.a=rsa-sha256 header.s=mail-9296dc5e header.b=gxrw91SD
Received: from localhost (7of9.are-b.org [127.0.0.1])
	by 7of9.schinagl.nl (Postfix) with ESMTP id 9A6F422E1A46;
	Fri,  1 Jan 2027 10:57:32 +0100 (CET)
X-Virus-Scanned: amavisd-new at schinagl.nl
Received: from 7of9.schinagl.nl ([127.0.0.1])
	by localhost (7of9.schinagl.nl [127.0.0.1]) (amavisd-new, port 10026)
	with LMTP id Gtgxq9PHpjzY; Fri,  1 Jan 2027 10:57:32 +0100 (CET)
Received: from dovecot.schinagl.nl (riley.are-b.org [10.2.12.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "dovecot.schinagl.nl", Issuer "dovecot.schinagl.nl" (not verified))
	by 7of9.schinagl.nl (Postfix) with ESMTPSA id AE89B22E1A43;
	Fri,  1 Jan 2027 10:57:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schinagl.nl; s=mail-9296dc5e;
	t=1798797451;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=1OEQtbG6HdlW4ZeaNfpfrEzPYiRy+A5LCjdsaRnb51k=;
	b=gxrw91SD9bmMsAXMCLzg/1K5zEVPImmLWwJDl5MhYqps+Nv/NOSk2fEcqIv3c+vhOB50da
	F2L4K5O/Oo3El9/B05neoWVuBazp10HcW6UGVaU7hZG11Omli7SnfHOyqDaJ1qy9OimMs6
	/FrJlRPb22Pnwk7jI3TjDSeS6GWEXTf86FhMtzUwadJbTlAejeKVIvQvgYapT9a30cnBJM
	EfX7MhBVXves5P53ZFfiJ+p7j+xdICY4YcicEWyX1t4LzILqrVQCgEf12fqZXY/rPHGCuD
	mFCsNn0B67/l9dnTG2YXP6TO94fGfYTV889nvKiqs8seNUfMlG/1bXsMkvPqnA==
From: Olliver Schinagl <oliver+list@schinagl.nl>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Olliver Schinagl <oliver@schinagl.nl>,
	Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ACPI: sleep: Power off instead of S4 for hibernation on Macs
Date: Fri,  1 Jan 2027 10:57:25 +0100
Message-ID: <20270101095727.53114-1-oliver+list@schinagl.nl>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

From: Olliver Schinagl <oliver@schinagl.nl>

On Intel Macs, macOS hibernates by powering off (S5), not by entering
ACPI S4. S4 on these machines does not power everything down the way S5
does.

Do what macOS does: do not register the ACPI hibernation platform ops on
x86 Macs, so hibernation ends with a regular power off. Resume is not
affected, as it always starts from a cold boot.

Signed-off-by: Olliver Schinagl <oliver@schinagl.nl>
---
With S4, a MacBookPro12,1 keeps its Force Touch trackpad powered after
hibernation; it keeps clicking on its own and draining the battery while
the machine is supposedly off. With this patch the machine is fully off
after hibernation and resume works as before.

Matching all Macs follows what macOS does on every Intel Mac.

The same result can be had from userspace by writing "shutdown" to
/sys/power/disk (or HibernateMode=3Dshutdown in systemd's sleep.conf), bu=
t
that is a workaround every Mac user has to know about; the default
should do the right thing.

 drivers/acpi/sleep.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/acpi/sleep.c b/drivers/acpi/sleep.c
index 7c1fb5b..ee23998 100644
--- a/drivers/acpi/sleep.c
+++ b/drivers/acpi/sleep.c
@@ -20,6 +20,7 @@
 #include <linux/acpi.h>
 #include <linux/module.h>
 #include <linux/syscore_ops.h>
+#include <linux/platform_data/x86/apple.h>
 #include <asm/io.h>
 #include <trace/events/power.h>

@@ -1058,6 +1059,10 @@ static void acpi_sleep_hibernate_setup(void)
 	if (!acpi_sleep_state_supported(ACPI_STATE_S4))
 		return;

+	/* Like macOS, power off (S5) after hibernation instead of using S4. */
+	if (x86_apple_machine)
+		return;
+
 	hibernation_set_ops(old_suspend_ordering ?
 			&acpi_hibernation_ops_old : &acpi_hibernation_ops);
 	sleep_states[ACPI_STATE_S4] =3D 1;
--
2.98.0

