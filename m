Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903998;
	b=nAZdBlHwX5MZP9kfPv6Ab4u1/v3c4QmCBLvO8x6st8uyMbgkPhOrF7KnRKZbYqstfaff
	 ZN3f7JBQYmKmdz0sskZFzuQl2+EproKf2B61vI/jvdX2ynrUXzWzSRG9Mub9efcDAH2r2
	 1z4A683kaKNpYWHCA+rCFzjVLfMKAycpCNKMFVJ1rOfrJjZwZzXMNhv72j0IxNajN+Don
	 EE5zcz9KBwYmh/SN943UFwink8kQNHtjxLY5Q27IQN7JoAoL1Rz/ow67pgcFhmJbdChmS
	 S+EFPP3WsE7gC1+1cZvwmgr4RX9LH+iRZSjhfkWXmXsQ9DXWDLw0DylX+hVlSkc27Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903998;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=UMx0DRYa1NH11ra0UvKVS6ivreVkp0reZ5+t/zleGHQ=;
	b=1Sz/eNtym2K+lkZMdKgbPyqpfCG8rYd5QDHPJzoPLfYkFGL5MBDv4graeoqJOPjUtNFd
	 6rBfZTPWRwNrshC2M5xmmXWUvIrwqZokttvq77u741Vayvdcb5aNPgdsFvH+2QGwJ0WyU
	 RP7sW10b1QlqRIHfNNhQYyxhBkUXKi+yITxR12iGtrUXJkJynl240BkejX1txQCuaTpM6
	 OZUfWvoitZRoRUiPOdlT1vewYIZTggIcHuCun6DjgQAHwgjuoH2sDTmSD0Xz5/CJ1UhBk
	 rKg06Es4UaDY+kjEq2uk3qyuPtWUKpkUbTy436BoEaLj4ESp+AAC4xSOam8cPMU/3sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=tLmhwCXy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=EWK4lmuC;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7030606A327
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7030606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=tLmhwCXy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=EWK4lmuC
Date: Thu, 10 Dec 2026 11:59:54 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903996;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UMx0DRYa1NH11ra0UvKVS6ivreVkp0reZ5+t/zleGHQ=;
	b=tLmhwCXy3oRXweBl0i1O6Un1R+/5xsLi/XZ/5iG8NZatAGVuxLkt9xVWIE9g8oizmLkGqT
	t9wf+h4T0/TO0i4PPsJlfmWthhWAUAWb1Q6MPKmQk7i4Ew/d2J5EBxsNGXjDMnSvil3DPX
	B5S9+9m9sPOlyBfczsxiPjrgXuQ4rK4CTTpsMgPu9PPC/y+Q2NGr3peraX14ygUKeAzL+O
	yONVDV2G0pvxCH2iOVKURuT4p2zKmtCrYdsHyiG/5id63HrNO0H7lHay0c/NdaFX6PldbF
	1wvpImxIBm3HJ35tNmQkwSHqhohyEXbmSpr53StUTCD/qmqKnj5hPyrGwrADWQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903996;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UMx0DRYa1NH11ra0UvKVS6ivreVkp0reZ5+t/zleGHQ=;
	b=EWK4lmuC8fr4rYL8mYss1qpmMboPizpE1RLIWXrDqXdscAL6tNPKt8VjNrVC5h0+Bwi6dx
	nT7v8WNPYGibiCBw==
From: "thermal-bot for Leonard Lausen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: Executer: Resolve package index
 references used as integer operands
Cc: Leonard Lausen <leonard@lausen.nl>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C1874837cbfb6cf86ad54b4f64fab3a3255521a7e=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C1874837cbfb6cf86ad54b4f64fab3a3255521a7e=2E17951943?=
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
Message-ID: <179690399457.2286038.18049741129075832097.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     a7205960c890942800e449a5f74d3854354fb856
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//a7205960c890942800e449a5f74d3854354fb856
Author:        Leonard Lausen <leonard@lausen.nl>
AuthorDate:    Fri, 20 Nov 2026 18:18:48 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:59 +01:00

ACPICA: Executer: Resolve package index references used as integer operands

Resolving a Local or Arg retrieves its stored object but does not resolve
an Index reference stored there to the referenced package element. When
that reference is used as an integer operand, implicit conversion rejects
it with AE_AML_OPERAND_TYPE.

This prevents FAN0._FST on the Samsung Galaxy Book 930XDB from returning
status whenever the fan is running. The method stores an Index reference
into its fan-speed table in Local1 and then uses Add (Local1, 10, Local1).

Resolve a remaining package Index reference before integer conversion.
Release the replaced reference inside AcpiExResolveObjectToValue() - it
seems to be missing there with even a comment mentioning the
non-existant reference removal. Limit this to integer operands so Store,
CopyObject and method calls continue to preserve references. Leave
Increment and Decrement's synthetic operand resolution unchanged; their
reference-target handling requires a separate fix.

Add a standalone ASL regression covering local and argument inputs,
integer conversion, reference preservation, target replacement and invalid
operands. The extracted fan method also returns the expected status for
all defined fan states with this change.

Link: https://github.com/acpica/acpica/commit/aaa58f4b62a9
Link: https://github.com/open-acpica/acpica/issues/908
Signed-off-by: Leonard Lausen <leonard@lausen.nl>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/1874837cbfb6cf86ad54b4f64fab3a3255521a7e.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/exresop.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/acpi/acpica/exresop.c b/drivers/acpi/acpica/exresop.c
index 8127d40..87d04b7 100644
--- a/drivers/acpi/acpica/exresop.c
+++ b/drivers/acpi/acpica/exresop.c
@@ -376,6 +376,32 @@ acpi_ex_resolve_operands(u16 opcode,
 		case ARGI_INTEGER:
=20
 			/*
+			 * Resolving an Arg or Local can leave an Index reference to a
+			 * package element. Resolve that element before integer conversion,
+			 * without changing reference-preserving operands such as Store.
+			 * Leave the synthetic operand resolution used by Increment and
+			 * Decrement unchanged; those operators also need reference-target
+			 * handling when writing their result.
+			 */
+			if ((walk_state->opcode !=3D AML_INCREMENT_OP) &&
+			    (walk_state->opcode !=3D AML_DECREMENT_OP) &&
+			    (obj_desc->common.type =3D=3D
+			     ACPI_TYPE_LOCAL_REFERENCE) &&
+			    (obj_desc->reference.class =3D=3D
+			     ACPI_REFCLASS_INDEX) &&
+			    (obj_desc->reference.target_type =3D=3D
+			     ACPI_TYPE_PACKAGE)) {
+				status =3D acpi_ex_resolve_to_value(stack_ptr,
+								  walk_state);
+				if (ACPI_FAILURE(status)) {
+					return_ACPI_STATUS(status);
+				}
+
+				acpi_ut_remove_reference(obj_desc);
+				obj_desc =3D *stack_ptr;
+			}
+
+			/*
 			 * Need an operand of type ACPI_TYPE_INTEGER, but we can
 			 * implicitly convert from a STRING or BUFFER.
 			 *
