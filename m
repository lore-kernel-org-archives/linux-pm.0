Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918410;
	b=TvKsTGMfpvJjFTLLz51ybMx1PuAk9ObV4Jw0QLvHLpNZdP+yiLiGr8xW+qhop/4t9pL9
	 iYjceerUVvxWBBPYP9PF8h3tuBzcWM/M8N3kVIVyQoatfUUx+bHfMAaweOiVnIRnjd3rY
	 z7vRoiiagptEqDQOTbAlh5sdW6IEyxd+xjGVy3KwvHhptdh/kf8xqDF1OGy9Yyvao2ysE
	 znFbnroAkAgZjzokzJka4JKJxdIDZgJQLfwe+oHbUJWgp6OT2Px6hugjX2MIVyqr1N90v
	 xVNZlC5Bxo47J7/0xanEufD+P9e98jDuvx9iSPhvPVLaNYr3M0vw6pllOLLmDuU6BVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918410;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=W1dkK/8gQ7YkvpWGqzWVt0ekknEXKl/r6VQf15fzsAc=;
	b=ccCh3apFSX5uENOpkrGOWkQWbMVlqTFq/ayYBDnTZnfsavN47HCaqz2c9LvMQ+kcO20N
	 xE5XiWhp0u5UCkaVlKs/9SyuwuUtkPnpkzqvL3IbsZPPMBUtQ8ly1nVRHr8cAidC40m1c
	 JG5s7W1xfoXoZpdaVR7b4ki8I/ZG36O1SScSjwRJIp1ICZAPkRNWWM3Pl6TMCVvhN0R8+
	 c+doNmQ3ZyveWVV06eh3XXmSVz0AfC9lKtCtBa/11vbSb6I4A7PHUaBEQA55onCEbqdcc
	 0AGnZgzn/J3o/G1K+PXHdIeOlWEfZlIA0H7mWsOeM8wsD+oE9FO5ghRzbygjW1+NB3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="OuF/uu91";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="/ZP+hl6R";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66897606A68C
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66897606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OuF/uu91;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=/ZP+hl6R
Date: Thu, 10 Dec 2026 16:00:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918408;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W1dkK/8gQ7YkvpWGqzWVt0ekknEXKl/r6VQf15fzsAc=;
	b=OuF/uu91PxuWUjaCVVyd075ndE42x4KGPZuSG+qWe0cTCQjuiJh/i1PhARXjQZfFWNM3an
	pcS/V4rstCBgLhcB6hY++rP/rqc97vPzhp7nRgl+U9a+s6yvAHzRa4WCXDdioepy1g/q9f
	sSaP39IGQHAenYiDJSGystsYIgMQrdGQ+NuDcp6woC/1U5z+3a+FWsMi4PcFHG8/jDekPb
	gxLllF+J0e+JE2wxAFRScE2OCXl32eFakgWG+KIcBQ+nIc6wYUhNmvGR2jDck8nVDDV9Oh
	P/Ts8wa7mKdBebxaPycS5OnqW1wM/VCUX3n5GEVmodvw6nX60mMcU06B7I4HdQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918408;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W1dkK/8gQ7YkvpWGqzWVt0ekknEXKl/r6VQf15fzsAc=;
	b=/ZP+hl6RE5XCzFWywsQCwm53imwpCOxWaH35GV6trqclVX3lVC3XgblozXmarlPywvYVdI
	LL2OBYzOsTWcohCQ==
From: "thermal-bot for Maciej Wieczor-Retman" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: iASL: Fix the truncated count
 of external control methods
Cc: abhinavmir <atg271@gmail.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Cb31935b7374f82590eaf14eca26e0a013bf0d0ba=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Cb31935b7374f82590eaf14eca26e0a013bf0d0ba=2E17951943?=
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
Message-ID: <179691840563.3153827.2801613344802363871.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     76d83ecf7f117af1ed507761ebd3802819f36596
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//76d83ecf7f117af1ed507761ebd3802819f36596
Author:        Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:45 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:58 +01:00

ACPICA: iASL: Fix the truncated count of external control methods

AcpiGbl_NumExternalMethods counts the external control methods that the
disassembler finds in a table. Its type is BOOLEAN, which is an unsigned
char, so the counter wraps at 256. A table with more than 255 external
control methods gets a wrong count.

The wrong count makes the disassembler print a bogus warning.
AcpiGbl_ResolvedExternalMethods is a UINT32 and keeps the correct value.
The two counts then differ, even when the disassembler resolves every
method. AcpiDmUnresolvedWarning() subtracts the counts to get the number
of unresolved methods. That unsigned subtraction wraps and gives a very
large number. A table with 300 externals, all of them resolved, reports
"There were 44 external control methods found during disassembly, but
only 300 were resolved (4294967040 unresolved)".

A count that is an exact multiple of 256 truncates to zero. In that case
AcpiDmUnresolvedWarning() returns early and prints no warning at all,
even when methods stay unresolved.

Change the type of AcpiGbl_NumExternalMethods to UINT32, which is the
type of AcpiGbl_ResolvedExternalMethods.

Link: https://github.com/acpica/acpica/commit/36a5217a09bd
Link: https://github.com/open-acpica/acpica/pull/1221
Originally-by: abhinavmir <atg271@gmail.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/b31935b7374f82590eaf14eca26e0a013bf0d0ba.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/acglobal.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/acpi/acpica/acglobal.h b/drivers/acpi/acpica/acglobal.h
index b6e3151..9a27988 100644
--- a/drivers/acpi/acpica/acglobal.h
+++ b/drivers/acpi/acpica/acglobal.h
@@ -287,7 +287,7 @@ ACPI_INIT_GLOBAL(ACPI_PARSE_OBJECT_LIST, *acpi_gbl_temp_l=
ist_head, NULL);
=20
 ACPI_GLOBAL(u8, acpi_gbl_dm_opt_disasm);
 ACPI_GLOBAL(u8, acpi_gbl_dm_opt_listing);
-ACPI_GLOBAL(u8, acpi_gbl_num_external_methods);
+ACPI_GLOBAL(u32, acpi_gbl_num_external_methods);
 ACPI_GLOBAL(u32, acpi_gbl_resolved_external_methods);
 ACPI_GLOBAL(struct acpi_external_list *, acpi_gbl_external_list);
 ACPI_GLOBAL(struct acpi_external_file *, acpi_gbl_external_file_list);
