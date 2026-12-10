Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903990;
	b=HVImlms1taC8MLwNXtAQQvQMPADlhW7wsq6VJQ0IVFqchOV+oq2+DxYPfwuiZaYKzo9e
	 l8TW+NHrrgR0L6DzQVgUfRME73TeFEH17Djte13Wx4s5S2yeWrH11tVxG65mYr9HIiTLL
	 TP+PuiEDE0PBRiR6FRXjIbhr5GMgAL34ov0CnR4eyiORXq9ch/5IK35gmWXVTliKohFri
	 k0trhF8kqDOWPZCxP/pGFElPmYL8+o1zpycyQYhC/4rnfIF2mFOHl7XBSHuNOP6g3B1go
	 KZWX8eWeEC2rjzOzP8ms4LaLx9/LgQme/dC/xDgfChsQv1Vo2yy9I24F5ancbBdtjoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903990;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=IjfYpMWpQKNwvrpn/ghqlucWf/pBok+SstDupk6aBoc=;
	b=oFsFcoChw7km25rvL4+dnUQIHN2HBNA3CcxGUaZqHX1PR9mWzLnSizTfG8Zpx32hUAxs
	 IczadQhfSt6xmXqKo5NNeg0dUzt8mBVK895ZwhRjrZLJIQf6QuHfbhSoEaSTQxMouCW0d
	 db3ryqE8KncDRwNbM+x2X2dmtXevjH+3L48mpVRIov90DkVxO9vx1LswBLk/wHuNfJ5Hu
	 j2pJVHBuZr0JnAEzMPK60U99YH4IbTYF6qsoIMunLf+XnslGIomgcU+YECFQqE4GQBT46
	 h53Iv2cASLURbBvx3y6LtTuadNGIBfnEeTP6GKhtSHfZjGIBmndX78sauUFefhZThww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=WjUSRKdJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZUJX3axU;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CEC606A323
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13CEC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=WjUSRKdJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZUJX3axU
Date: Thu, 10 Dec 2026 11:59:46 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903988;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IjfYpMWpQKNwvrpn/ghqlucWf/pBok+SstDupk6aBoc=;
	b=WjUSRKdJux48CvzjWjsnOQ40rF2L2U70xfeaXITP06HKoZsXj52SbNSub1r1MjMotebMqm
	z4PKQnjUMaJUY79Vvuk9LbkESfg9IQFGCwpczcQLpGXtjseCXvdaDeazMObyPDzEe7IU7A
	JXmjaxxSb5cm/TWk6vVgBkmemo29jUj1T0dGkN2WshL3bvVGILcC+BX54wrm4pFM5oJUrJ
	wAkdj1+XvuHkaCE9RwdMuuOKBvwUuE28ooUbczwDNMKOQ4i9xMVggJh77eRJu7rMwnM4cn
	5tzpWG3lCDKEPf89bvUQyT802GuyMU1VQO4dpJT3EcS5RrPo0DfgQ5l/E5t9WA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903988;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IjfYpMWpQKNwvrpn/ghqlucWf/pBok+SstDupk6aBoc=;
	b=ZUJX3axUSAxcW9qqtJpnsnzATVf++M1VIKGfwo4jdYBOA195Kl1MmH2Ag4nX6q6HKKhG6r
	rs88xahWSsoj4jDQ==
From: "thermal-bot for Maciej Wieczor-Retman" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: events: Remove redundant code
Cc: "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C5071a5286e570bc87844df41525ece3738601784=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C5071a5286e570bc87844df41525ece3738601784=2E17951943?=
 =?utf-8?q?29=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690398651.2286038.12596568752342996757.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     2d80b0158406779562c4c9a94f88080d55e1f3d2
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//2d80b0158406779562c4c9a94f88080d55e1f3d2
Author:        Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:53 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:59 +01:00

ACPICA: events: Remove redundant code

This snippet happens inside the case part of a switch/case statement. It
only checks whether the switch and case value match which makes no sense
since they will always match. Remove the check.

Link: https://github.com/acpica/acpica/commit/a7f8f92b0422
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/5071a5286e570bc87844df41525ece3738601784.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/evgpe.c | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/drivers/acpi/acpica/evgpe.c b/drivers/acpi/acpica/evgpe.c
index f748055..578651c 100644
--- a/drivers/acpi/acpica/evgpe.c
+++ b/drivers/acpi/acpica/evgpe.c
@@ -489,18 +489,6 @@ static void ACPI_SYSTEM_XFACE acpi_ev_asynch_execute_gpe=
_method(void *context)
=20
 	case ACPI_GPE_DISPATCH_METHOD:
=20
-		/*
-		 * Re-check dispatch type. The table may have been unloaded
-		 * and its GPE dispatch cleared while we were waiting.
-		 */
-		if (ACPI_GPE_DISPATCH_TYPE(gpe_event_info->flags) !=3D
-		    ACPI_GPE_DISPATCH_METHOD) {
-			ACPI_DEBUG_PRINT(
-				(ACPI_DB_EVENTS,
-				 "GPE method dispatch cleared during wait\n"));
-			goto error_exit;
-		}
-
 		/* Allocate the evaluation information block */
=20
 		info =3D ACPI_ALLOCATE_ZEROED(sizeof(struct acpi_evaluate_info));
