Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903970;
	b=P67mkH5Nu+2ojcXUhbOxT4zmg9mpIaJHS5qp7wdVgYoelcL1vWDiSjtsb1D5aZtSEHoE
	 OXf2Xy86ZECEBH5ouXmekPvXeKZjc1Xghz1/3bHDb98WHHy+hECsSlYg4fY0uRFO8eVWT
	 fE9WhEi4G6+uJcLVyr4pLRKFPSs7BxunfrHtgBHIcqIVDgL2JTOUxsYddjt/rqIUIcsuB
	 u+2bsE7NnO46OovR7lg1vFsa/M/JeJc+YG9CcFlOHVS03LmCbZpn4zeWSNz69dh/PEc+2
	 EW6qOaOrkaD6/qxWwcbS8gWbEA/6buBox+AWin40nL9/ewa5UwpfmOUzdDtgOWfhP9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903970;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=tk/oMEM0pmZBNQfR6ZzQYLKHaWIx4f+K+1fxXeZ4yUM=;
	b=0RmtB4yGOo3SYIkMqgGxU/PPm/Xf42UUQUyUbZvIVBZCvdba/o4HLSiC9+04k9YMWFeG
	 d0fZMgzMkvfZqlppG7nz+QdSqYHzhbrXjdWb7PKBGbTdEVajSP0YTLnOZoS2WGCa13MNR
	 xPAveJtilafCbayUkodNCXf8Uje2m2DE+efWk/Ge4AEshSFq2NyfBvv7RrZYNJsP0DSxZ
	 Te+RqKxjym1zTV6xS0zu1otc+aeGEC7E4XyoXNv4gAhAc0CL2KgcjmlJSVEY5XIK5qDxM
	 4kEWoeA1yuaDvRFN+swTZ3/eZlQxMYLTR+PZMc5meRph+yTaoRdumLzuHEnglWfJRlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HkvlVlIO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sWN83yKp;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 472A2606A32D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 472A2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HkvlVlIO;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=sWN83yKp
Date: Thu, 10 Dec 2026 11:59:26 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903967;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tk/oMEM0pmZBNQfR6ZzQYLKHaWIx4f+K+1fxXeZ4yUM=;
	b=HkvlVlIOf9p3oKlpO/ZUZPp6lbQsM7Wrb9y6nOm0vsIsi98rBhigvflXHjH3l71yvmD7kj
	n85qCP0OS70Feosc64t7PYMKhFINrrh59kqXRn0vpEAQTqVJjd3m6lkjIJRV01Vb3itFz3
	DU8qiVOZfC9NwsJD9vuAYWhx+3z2qajV46ztJDRdfVDEYkjCpxygvK514IKeZ6+4HAOU8x
	8awApHSkAv9Htjq3mlM6SQld0AqplsHtL5Jol6SbugDij0UkEOVMHqT3Aj7kOieV1GpFWV
	7sjHiKiwNXW6Z1MZjWNqOpIwr9aiXJvvwoP+/pJQFApwCWQtpzAXrtzF22kKOg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903967;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tk/oMEM0pmZBNQfR6ZzQYLKHaWIx4f+K+1fxXeZ4yUM=;
	b=sWN83yKpB2ExohvC/aUmvWdO59JQAdwOTucUTcUGZuul3Fx6rf9XWH7VBcGGfC6yVycq/m
	I0yuCkxbwf3UkEDQ==
From: "thermal-bot for Maciej Wieczor-Retman" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: namespace: Fix memory leak
 around compiler alias flag
Cc: "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Cd6c2659bc726818faad879203b1703801154125d=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Cd6c2659bc726818faad879203b1703801154125d=2E17951943?=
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
Message-ID: <179690396616.2286038.4523241380344039688.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     1ebd0426257f58570c5fb446935088e5441f1b2a
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//1ebd0426257f58570c5fb446935088e5441f1b2a
Author:        Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:19:02 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Thu, 26 Nov 2026 14:41:37 +01:00

ACPICA: namespace: Fix memory leak around compiler alias flag

ANOBJ_IS_ALIAS is an iASL only flag that shares the bit position with
ANOBJ_ALLOCATED_BUFFER, which is a flag used for runtime installing
methods. Due to the bits matching a memory leak happens everytime a
method is loaded in acpiexec (using AcpiInstallMethod()).

Check the compiler related flag only when the code is ran by the
compiler.

Link: https://github.com/acpica/acpica/commit/b01f4e055910
Fixes: 8d7987340301 ("ACPICA: Add alias node support in namespace handling")
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/d6c2659bc726818faad879203b1703801154125d.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/nsobject.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/acpica/nsobject.c b/drivers/acpi/acpica/nsobject.c
index 49d9d91..6eb278b 100644
--- a/drivers/acpi/acpica/nsobject.c
+++ b/drivers/acpi/acpica/nsobject.c
@@ -175,8 +175,11 @@ void acpi_ns_detach_object(struct acpi_namespace_node *n=
ode)
=20
 	/* Alias nodes point directly to other namespace nodes; skip teardown */
 	if ((node->type =3D=3D ACPI_TYPE_LOCAL_ALIAS) ||
-	    (node->type =3D=3D ACPI_TYPE_LOCAL_METHOD_ALIAS) ||
-	    (node->flags & ANOBJ_IS_ALIAS)) {
+	    (node->type =3D=3D ACPI_TYPE_LOCAL_METHOD_ALIAS)
+#if defined ACPI_ASL_COMPILER
+	    || (node->flags & ANOBJ_IS_ALIAS)
+#endif
+	) {
 		node->object =3D NULL;
 		return_VOID;
 	}
