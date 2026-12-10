Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918424;
	b=pleqAhN8RdcLxM00SBcsyjS3TV/8R6xY77O/+3wKArfJTWTDKsJKq/W7Ayc2tQ3yThWE
	 wreGmySxA8d4+UL/8TVwLJNp2LENF05Ta04J4FvrQQUxBKY/SBVtu/gyUi/r0n2ykmaiM
	 d1Qd4mHbEVMx2fK8vwLyrNoocfcdSx5HhR+OMTJSep3PMT/qjfirHhw1MACP6IJwK60AN
	 JhIO+IYut+MzERGDnbZENwpP4n2wJafNbO421ldwuQYEDYAbOI9Y+WrlIgWaWPI6AraeJ
	 HOCGve37jpUPpZzG3TS1GHZf1f2xka1Nax16xDQ5IlHR/nP1RQH53a7TeSBaPf6B1fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918424;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=W627ocVyG9wdE4BoGQ200oQobWS7LGeQ9UxZvqBwbvg=;
	b=b3V2Dbpa4EHl3gg5YD8bEks3AWQ2DCSrDz70V7Y6V2zWOvd0XkGjtTNpIvANQamqiDHi
	 EW9Mk5RSv1kwuTMM5QH4/6a9gA5IEqg2fJUyvQBnCrqo/Y8MKB2ladNZcOp7vtgNfvsaB
	 spgEqWazRGdtzHrCH60NtdpShnU/n7JZDRPn3kSpbNr0aCMJWiHApJnWYIhvnfj8ekAW4
	 o5Lz9pl4+3VpnH8Wk3KB9lwD07+MwMZS01P/F36po0ADePJxHm/m0VUOHPQXglf6IF2pB
	 nPrBk9KDgQZAjv6nFgo9nU3QP6ufAKOy6QNzFvCkhVdNnYivMF1TxBuv3+d4wkKK4cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3ENC6x2C;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=esLhAbVx;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDFD606A6AA
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEDFD606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3ENC6x2C;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=esLhAbVx
Date: Thu, 10 Dec 2026 16:00:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918421;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W627ocVyG9wdE4BoGQ200oQobWS7LGeQ9UxZvqBwbvg=;
	b=3ENC6x2C3GSQPdnUl/e1lJvO8cwVl4B6NIraec5R1dBxvJgiiD35BjqqGPT6+Xk9yD3awI
	YQyXda0TR09Sex4E46raZhKTbqU9O9kMLDbzW3kCeoyr/ugL15R647uS4ucPNAXmAo/Pfh
	d2e/M4vgskxaPs3NPE5Xi5+kccFJuZ5D/eFcxrJD/LpMatc3XVvliAT0i+bLsjePlOJ6az
	ZfhpTUc9Ai+eO+6RrYQUa67vaukw+fS8JR8f+EN6BRk3x+bYAT7QRcKbvGn/g7s6TeaLMF
	o44Qtf8AheQDG4zaJIQLXOzIyLR3KfPEacxRpojfaUHanNC6IyBsKO2bs/mORw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918421;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W627ocVyG9wdE4BoGQ200oQobWS7LGeQ9UxZvqBwbvg=;
	b=esLhAbVxVuxgcOCvfeSUppKXoCa360NulVlDvoU/lPKUaVmc8UjRab0tZWLa9nd/V+zxII
	PymJLHhg/7cKTiDA==
From: "thermal-bot for Maciej Wieczor-Retman" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: executer: Fix NULL pointer
 dereference in AcpiExStoreObjectToIndex()
Cc: Dot Slash <jyjuykuytweg@gmail.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Cba9799356cbdc872dc0436a0ff03567637bca801=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Cba9799356cbdc872dc0436a0ff03567637bca801=2E17951943?=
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
Message-ID: <179691841883.3153827.10154712110982252101.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     036c50152fc9460b10da92d3ccba25054c4c6a85
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//036c50152fc9460b10da92d3ccba25054c4c6a85
Author:        Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:38 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:58 +01:00

ACPICA: executer: Fix NULL pointer dereference in AcpiExStoreObjectToIndex()

Fix a possible NULL pointer dereference when trying to store an empty
buffer into an indexed string or buffer. Source-buffers are only
allocated if the Length is non-zero.

Similarly to AcpiExConvertToInteger() reject empty buffers with an
error.

Link: https://github.com/acpica/acpica/commit/077d74a42549
Reported-by: Dot Slash <jyjuykuytweg@gmail.com>
Closes: https://github.com/open-acpica/acpica/issues/1193
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/ba9799356cbdc872dc0436a0ff03567637bca801.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/exstore.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/acpica/exstore.c b/drivers/acpi/acpica/exstore.c
index 86be6bc..cd60fc3 100644
--- a/drivers/acpi/acpica/exstore.c
+++ b/drivers/acpi/acpica/exstore.c
@@ -295,13 +295,29 @@ acpi_ex_store_object_to_index(union acpi_operand_object=
 *source_desc,
 			break;
=20
 		case ACPI_TYPE_BUFFER:
-		case ACPI_TYPE_STRING:
=20
-			/* Note: Takes advantage of common string/buffer fields */
+			/*
+			 * A zero-length buffer has no first element and a NULL
+			 * Pointer (see acpi_ut_create_buffer_object). Reject it, as is
+			 * done for the buffer-to-integer conversion.
+			 */
+			if (!source_desc->buffer.length) {
+				ACPI_BIOS_EXCEPTION((
+					AE_INFO, AE_AML_BUFFER_LIMIT,
+					"Source is a zero-length buffer, no data to store"));
+				return_ACPI_STATUS(AE_AML_BUFFER_LIMIT);
+			}
=20
 			value =3D source_desc->buffer.pointer[0];
 			break;
=20
+		case ACPI_TYPE_STRING:
+
+			/* A String always has a pointer; a null string stores a zero */
+
+			value =3D (u8)source_desc->string.pointer[0];
+			break;
+
 		default:
=20
 			/* All other types are invalid */
