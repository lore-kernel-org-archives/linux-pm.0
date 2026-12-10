Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918416;
	b=xoqe3EO8Ukny/jDywvcGlTkgE7MaKxbcGge82GPCbJkZ/0PqpaPBmOynkvafuB56mLPn
	 Vc3zxbH/Iz7hyBw4ye2/g1uFOl6qBwOK1zVhH5kvyBCcVjvYgHlsCIUz4HAZqjA59Tvld
	 OrtvhZZbVB6coWTCj3D0f9pJeW/nGiX7fvXZZlzouiz2Bf4hvB4sIk4CEDCDHTCXiIGq9
	 Yt0qMkwTwoiTHFpnaKvFM0Jg3WPWRpSslCmVsjZxt/HoZ59Oasp7V38+7qT2LNTRzA4lk
	 tL4JNrHLAP8XeS0A1C1CSlAxnipMobslUPKYWaI1eXRI7TVSz/jAoDQX2tJI/pJchSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918416;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=5+iIrRJXWRuYtoviO5vpl8RCetjNqItlRlRUQNfihsM=;
	b=IJsqIyPxVsnOdDKds8q4MkhDezuRpAXPZM0dA/HVU8M/18XXGTdKD1GH4ikCeJwwRPcp
	 rTBrUrOXJ+B8nmJW/cYXc7Hn1lwCkHcHL68GE+29CHlpo2TgYWeTf4wXx73akhoh9M4FZ
	 XaIUbzwF5/7F5xpJJIqQlQTjs1fQ+9isHNB1j153OcOYfo2CQ2VbZw0Y11yLtVsefYwJw
	 pDN1larHMRr2Yr4ZtIcGdqQQnETr4kUazwCyVB11np51yBalB7ldAFdzZ0E71Q0Z0YzU4
	 w7JQk7H0hRUH9ofsFbXA7IFNISidfsVDwQI8rX/ODmkMVVOoYaA5aQrmYYpuK7dDDPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=B+3i9eZW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=N1iR1qdS;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADFC60A2622
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ADFC60A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=B+3i9eZW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=N1iR1qdS
Date: Thu, 10 Dec 2026 16:00:11 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918413;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5+iIrRJXWRuYtoviO5vpl8RCetjNqItlRlRUQNfihsM=;
	b=B+3i9eZW8DwsSogC14aNIAwL1Mjc9BZ7HlMrw9XBsGePy6QvL8rwwPdwK95sn2mLqV7VG6
	OBXgHr65rQ9rsgCbWRPMyjzaSdulpxMTOFGMMLirvhORhp5wvuqxig2nP0KWsL4ve4rAe7
	ZebOeZAmxcyxsk4Ei3NcoAzi/e+2Z0f7bg1V+wIAUVe2UUwc9/+ob3qObm7EmGgp9iMjqv
	ySkdSpTRhqf7xFtg4GBAuj9PvKSGuO9C3ZaGqc+W4cKlp6nSKEQEzsePevmNsl/Fc9GMHk
	1MFO7bW0AIeBmT4RjxnbaXLHqGsydmzOsUf48oKq8F1UZs+RYaHxMi6pjeqE+Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918413;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5+iIrRJXWRuYtoviO5vpl8RCetjNqItlRlRUQNfihsM=;
	b=N1iR1qdSBuQ+zS7IeVR7mDI6ks+Jkp9PnbwqXT1jKxYb3wQG9u5SX3SK0ROUieL/SzKPOU
	ccXIEM4EqGSbDwDA==
From: "thermal-bot for Mario Limonciello (AMD)" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: Add ACPI_MSG_DEBUG to set
 KERN_DEBUG for debug output
Cc: "Mario Limonciello (AMD)" <superm1@kernel.org>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Cf8a7b2b9416e1de4675bd5867472641c51fc13e0=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Cf8a7b2b9416e1de4675bd5867472641c51fc13e0=2E17951943?=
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
Message-ID: <179691841132.3153827.15302070916901127542.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     b28986ac994fc0205832c3c46257cf9ffeabe99c
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//b28986ac994fc0205832c3c46257cf9ffeabe99c
Author:        Mario Limonciello (AMD) <superm1@kernel.org>
AuthorDate:    Fri, 20 Nov 2026 18:18:42 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:58 +01:00

ACPICA: Add ACPI_MSG_DEBUG to set KERN_DEBUG for debug output

acpi_debug_print() emits ACPI debug output using multi-part
acpi_os_printf() and acpi_os_vprintf() calls without any loglevel
prefix.

When acpi_os_vprintf() processes a chunk without a loglevel prefix
(printk_get_level() returns 0), it prepends KERN_CONT. Because the initial
header chunk lacks a loglevel prefix, it either attaches to a preceding
unfinalized log message (inheriting its level) or, when split across
printk buffer records, falls back to the default message loglevel rather
than KERN_DEBUG. This can cause dmesg to misinterpret and colorize debug
messages as errors.

Define ACPI_MSG_DEBUG as KERN_DEBUG in aclinux.h (with an empty fallback
in acutils.h for ACPICA OS-independence) and prefix debug message headers
and context switch output in acpi_debug_print() with ACPI_MSG_DEBUG so
that printk records are properly tagged with KERN_DEBUG.

Link: https://github.com/acpica/acpica/commit/802446cd7816
Signed-off-by: Mario Limonciello (AMD) <superm1@kernel.org>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/f8a7b2b9416e1de4675bd5867472641c51fc13e0.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/acutils.h   |  3 +++
 drivers/acpi/acpica/utdebug.c   |  9 +++++----
 include/acpi/platform/aclinux.h |  1 +
 3 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/acpi/acpica/acutils.h b/drivers/acpi/acpica/acutils.h
index 9049bfe..6b06f12 100644
--- a/drivers/acpi/acpica/acutils.h
+++ b/drivers/acpi/acpica/acutils.h
@@ -100,6 +100,9 @@ extern const char *acpi_gbl_clock_input_scale[];
 #ifndef ACPI_MSG_BIOS_WARNING
 #define ACPI_MSG_BIOS_WARNING   "Firmware Warning (ACPI): "
 #endif
+#ifndef ACPI_MSG_DEBUG
+#define ACPI_MSG_DEBUG ""
+#endif
=20
 /*
  * Common message suffix
diff --git a/drivers/acpi/acpica/utdebug.c b/drivers/acpi/acpica/utdebug.c
index a31e074..d031c5a 100644
--- a/drivers/acpi/acpica/utdebug.c
+++ b/drivers/acpi/acpica/utdebug.c
@@ -155,9 +155,10 @@ acpi_debug_print(u32 requested_debug_level,
 	thread_id =3D acpi_os_get_thread_id();
 	if (thread_id !=3D acpi_gbl_previous_thread_id) {
 		if (ACPI_LV_THREADS & acpi_dbg_level) {
-			acpi_os_printf
-			    ("\n**** Context Switch from TID %u to TID %u ****\n\n",
-			     (u32)acpi_gbl_previous_thread_id, (u32)thread_id);
+			acpi_os_printf(ACPI_MSG_DEBUG
+				       "\n**** Context Switch from TID %u to TID %u ****\n\n",
+				       (u32)acpi_gbl_previous_thread_id,
+				       (u32)thread_id);
 		}
=20
 		acpi_gbl_previous_thread_id =3D thread_id;
@@ -168,7 +169,7 @@ acpi_debug_print(u32 requested_debug_level,
 	 * Display the module name, current line number, thread ID (if requested),
 	 * current procedure nesting level, and the current procedure name
 	 */
-	acpi_os_printf("%9s-%04d ", module_name, line_number);
+	acpi_os_printf(ACPI_MSG_DEBUG "%9s-%04d ", module_name, line_number);
=20
 #ifdef ACPI_APPLICATION
 	/*
diff --git a/include/acpi/platform/aclinux.h b/include/acpi/platform/aclinux.h
index 9b30bb9..5e2ed5e 100644
--- a/include/acpi/platform/aclinux.h
+++ b/include/acpi/platform/aclinux.h
@@ -169,6 +169,7 @@
=20
 #define ACPI_MSG_BIOS_ERROR     KERN_ERR "ACPI BIOS Error (bug): "
 #define ACPI_MSG_BIOS_WARNING   KERN_WARNING "ACPI BIOS Warning (bug): "
+#define ACPI_MSG_DEBUG          KERN_DEBUG
=20
 /*
  * Linux wants to use designated initializers for function pointer structs.
