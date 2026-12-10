Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918453;
	b=OQyNWg+cCghGb3CaPaqhIxuEvLLDV3tDbuUujQySkTJEO1xPYt/9l3b8vyVrPRj0Cl6N
	 c6W5XkaxLz98mrZhS5lAqp0tzwXEsF/NKaDqQs6vfaQ6AfbSZ0zGVLmaPtflNejouTqKg
	 B0RP57Jsyj0y5LGZhGcRWl7T7s9XsvZJvmZLfUDJ/ajHnhxKH6VEvU9GVu1QRofwn3Yiv
	 YZRDc9UGaqUx/cxfxzVZ7UwQdujeCRYmWkD3nRifv85BPGuel5Ii9y4xAKSl9sKFk/qFW
	 q+qNApAYZ+UsJH0CCQmbYs0FSAdyDkcvae98rYRjExrKsPLl/XAMqZ+agGtdo/oFRsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918453;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=HFjsQDvJEswyNaRrMdur7z4TxjqDk4ZbfYRc3RR+xZU=;
	b=EemkCtbyvrs0s5SMB4Xvc7eehS0lhM4+8eC3upkaP3pjvJjvY7YPylKRBHbL9oPeHSD6
	 5Ox3giDkT8tZAKkYoFkQCdO0ifW5pZ3MGr7sJv4gceTsFOJo3nQdgFFEk2UMsLXHaxN3+
	 XwygDuhBHYApx4wxm9wSjYtHzykdJ58OVuVH+JsAIEtIfv1LEfq5mXRKvy+EJR4HljRLF
	 YR0sb+JOXSMZ/lZq95XCDSoXCa2IA/pkV0iqzpWyD0hc3/zjQhEc3l4qAJga6Qc0DsVax
	 KkmwHtGZhjua1cUS5+CVKZjNpCazK9SzhErQf1vlZ1bwe8BCp0T4sx+dZ17fDzdD67Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CQlHgZIA;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=oBsy185k;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FBB606A334
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6FBB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CQlHgZIA;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=oBsy185k
Date: Thu, 10 Dec 2026 16:00:49 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918451;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HFjsQDvJEswyNaRrMdur7z4TxjqDk4ZbfYRc3RR+xZU=;
	b=CQlHgZIAIztnYqBZKBaFu5Fud4+ebXZ+bTvUmO4BggYZHwl4jtl3R7jOnaCUxHxgkloJka
	ZkqqZBw/Eiz69eqN0ZrBFk2gdTQcGHuJJQzB8FjuIbCoX0Rs54RRLYCD4iGdYZ1/Uh2Q/M
	oSAOUTlaidxeB0Q/x8XJmo6BSyrLB/i89Mp4LxCx1W6GqYhffgTw1fJG4atTqeVAM+iegq
	KvrEq0MfqyDoN2wFpnmvC9LpaCe9Zc1BQWAIbYeTEoYWWH33uoHVG75XqFxh7Pabrrimqo
	X8krHAFO3haIoJYj4KT7355XWWTapd9O4azNfADo9AaFXBPHgDYqcne+JzvgoQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918451;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HFjsQDvJEswyNaRrMdur7z4TxjqDk4ZbfYRc3RR+xZU=;
	b=oBsy185kRI3f87jF4aX20Rr5JvsHLKfmXa/0pvU7uXIee7+RIX88KCoMmoKcwVtzU+H2rM
	M2fwKrx0WRjLLtDA==
From: "thermal-bot for Colin Ian King" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: components: Fix typo "Supress"
 -> "Suppress"
Cc: Colin Ian King <colin.i.king@gmail.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Cea95dedff9e3c834ecf6612ca51a9392f26c20aa=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Cea95dedff9e3c834ecf6612ca51a9392f26c20aa=2E17951943?=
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
Message-ID: <179691844985.3153827.260920545205447302.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     fc9b68e02f8108d9889eea0ac85f45fa84188163
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//fc9b68e02f8108d9889eea0ac85f45fa84188163
Author:        Colin Ian King <colin.i.king@gmail.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:22 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:56 +01:00

ACPICA: components: Fix typo "Supress" -> "Suppress"

There are typos in comments. Fix them.

Link: https://github.com/acpica/acpica/commit/b4c87a6253ad
Signed-off-by: Colin Ian King <colin.i.king@gmail.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/ea95dedff9e3c834ecf6612ca51a9392f26c20aa.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/exconvrt.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/acpica/exconvrt.c b/drivers/acpi/acpica/exconvrt.c
index b51f20d..ce5bdf5 100644
--- a/drivers/acpi/acpica/exconvrt.c
+++ b/drivers/acpi/acpica/exconvrt.c
@@ -334,7 +334,7 @@ acpi_ex_convert_to_ascii(u64 integer,
 			hex_char =3D (u8)
 			    acpi_ut_hex_to_ascii_char(integer, ACPI_MUL_4(j));
=20
-			/* Supress leading zeros until the first non-zero character */
+			/* Suppress leading zeros until the first non-zero character */
=20
 			if (hex_char =3D=3D ACPI_ASCII_ZERO && supress_zeros) {
 				continue;
@@ -421,7 +421,7 @@ acpi_ex_convert_to_string(union acpi_operand_object * obj=
_desc,
 			/*
 			 * From to_hex_string.
 			 *
-			 * Supress leading zeros and append "0x"
+			 * Suppress leading zeros and append "0x"
 			 */
 			string_length =3D
 			    ACPI_MUL_2(acpi_gbl_integer_byte_width) + 2;
