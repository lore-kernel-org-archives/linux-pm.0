Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903988;
	b=Sx7iJeTUP5JfSCx8EX8zN4S6yFoBRXCyBykwmUk/CN4TZVoSgUJNO1M2MRyyMPlBIvMg
	 hqwIzJ8GFkl59lrJ9oNh5PMsckY1nFRCytk9/NfMwjXEOEo3RKUPnDoHMUMP/1d3VgL9t
	 09RwlwsIB1FE6DtpkTNtTi3nfCYxIzOGFj2DvlYcv+eyD3R5FcgUvxs/WTz0UtS5JI4Sn
	 ZJwgwO49IyuhputhfRi+8DWcayVUlofhKRuNGBDBKGbowYyLwDRBrSUX4JdzFFcYCChnJ
	 F1Lx/23OL49PFxUbymWFhnX6eXLCe/Hav2aE4ONk1Gc69njo7IPUZkE9KUXvrBx27DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903988;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=tTC1g3AAQpFW6h8iO/fB2YGOgejFHBpwbzQn3FbpTEU=;
	b=5jQKt5nSD/83AWmyqkJnEVPGsHf8YCCnHsf4cX2pprEhEq9Vjo/AkiFWNeG/461Je3I3
	 G9KM4YQ4YBSC4n+BC1pvVDQxpzT0XOHVQ+olafedHz2fXDFDE7zU+fcUqWRJtnAo13TuP
	 qU56Dku0FrhAEVvq7nWtwOiCLtTqCBO6zHmC2attTnDM3m+6T6frFVwDLNanol2gGyi2U
	 K0CG4F5UDPgIc0n368fX54674Qd23YRPxmH4tYPaDyY5gxQWg11OXf/H7H8E32hVPmQIC
	 FmacNrpMSzc3Toq6rM/eAHoivwoMsHZ+rAVfEYAjquxFhBvcBlxyNZ6/0Y2yqEsPhyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=uoCiQi3V;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Mp0MRW1u;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14D3606A329
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E14D3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=uoCiQi3V;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Mp0MRW1u
Date: Thu, 10 Dec 2026 11:59:44 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903986;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tTC1g3AAQpFW6h8iO/fB2YGOgejFHBpwbzQn3FbpTEU=;
	b=uoCiQi3VmnL/us+j4j61JMimKFa331nj6HXJ5x+RK7W5dBRTITscqGdRx4RESUGxeJJ37E
	rcEU8a+vPJyJPFSOJpN/v3xgspdC2Yc/udJkMQmCoaX0XuKtUkanpcYKESH4rlWCvr0jjs
	skbO6akeDVCbfMzLX+O8yxZJnvHxpMQ5v0kLfcMR4ye2JegFBr9ZSn2y9ciZ1yi3Lljis6
	rkD3cnaVKRqLl2KdfIrXPPm0oU27HSZczt0Q19CzLKx4g9kDDAl6bOUmj/DY2cpzeaivh0
	COHKUHLGrLbb6nEo5qU/8GrKkljgiMvVE4KfbSK4twg68FuzQUIudd9osN1jrg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903986;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tTC1g3AAQpFW6h8iO/fB2YGOgejFHBpwbzQn3FbpTEU=;
	b=Mp0MRW1ugkfoCJUxv/jOhNih9Mfkii9/JKZYRw3ar6hC1CeJFsW2dqjbjyPWS1JgYzFg19
	AiZBa7byX9Psf4Dg==
From: "thermal-bot for Maciej Wieczor-Retman" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: events: Fix
 AcpiEvClearGpeDispatchByOwner handler type processing
Cc: "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C36e3df265cf6a5e85d108268c28eb4d7c4e7ab38=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C36e3df265cf6a5e85d108268c28eb4d7c4e7ab38=2E17951943?=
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
Message-ID: <179690398492.2286038.3595887638418835691.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     6ee1202890b74c667aaf3a2ad48db9aef9129c29
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//6ee1202890b74c667aaf3a2ad48db9aef9129c29
Author:        Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:54 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:59 +01:00

ACPICA: events: Fix AcpiEvClearGpeDispatchByOwner handler type processing

GPEs can have different callbacks tied to them - methods, notifies and
handlers. Handlers, usually being functions called from C drivers,
override methods, but they save the pointer to them and restore them
later when handlers are unloaded.

Check and clear the methods hidden under the handler.

Link: https://github.com/acpica/acpica/commit/578d52b5d1f4
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/36e3df265cf6a5e85d108268c28eb4d7c4e7ab38.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/evgpe.c | 103 ++++++++++++++++++++++++++++++++---
 1 file changed, 96 insertions(+), 7 deletions(-)

diff --git a/drivers/acpi/acpica/evgpe.c b/drivers/acpi/acpica/evgpe.c
index 578651c..d45926a 100644
--- a/drivers/acpi/acpica/evgpe.c
+++ b/drivers/acpi/acpica/evgpe.c
@@ -537,6 +537,67 @@ error_exit:
=20
 /***************************************************************************=
****
  *
+ * FUNCTION:    acpi_ev_dispatch_type_hidden_handler
+ *
+ * PARAMETERS:  gpe_event_info  - Struct where GPE dispatch type is stored
+ *              owner_id        - Table owner_id being unloaded that should =
match
+ *                                the gpe_event_info
+ *
+ * RETURN:      Return the dispatch type if it is either explicitly present =
or
+ *              hidden behind the handler saved method_node. The GPE has to =
also
+ *              match the table ID passed through owner_id to this function.
+ *              Return 0 if the above criteria aren't matched.
+ *
+ * DESCRIPTION: Check whether a passed GPE event info is of either DISPATCH,
+ *              NOTIFY or HANDLER type. Then verify it belongs to the table
+ *              ID passed as an argument and that it has a Method Node. Help=
er
+ *              is used for example with cleaning up after table unloading.
+ *
+ ***************************************************************************=
***/
+static u8
+acpi_ev_dispatch_type_hidden_handler(struct acpi_gpe_event_info *gpe_event_i=
nfo,
+				     acpi_owner_id owner_id)
+{
+	u8 gpe_dispatch_type =3D ACPI_GPE_DISPATCH_TYPE(gpe_event_info->flags);
+	struct acpi_gpe_handler_info *handler;
+
+	switch (gpe_dispatch_type) {
+	case ACPI_GPE_DISPATCH_METHOD:
+		if (!(gpe_event_info->dispatch.method_node) ||
+		    (gpe_event_info->dispatch.method_node->owner_id !=3D
+		     owner_id)) {
+			return 0;
+		}
+		break;
+
+	/* Method or Notify can be saved if the handler is present */
+	case ACPI_GPE_DISPATCH_HANDLER:
+	case ACPI_GPE_DISPATCH_RAW_HANDLER:
+		handler =3D gpe_event_info->dispatch.handler;
+		if (!(handler->method_node)) {
+			return 0;
+		}
+
+		switch (ACPI_GPE_DISPATCH_TYPE(handler->original_flags)) {
+		case ACPI_GPE_DISPATCH_METHOD:
+			if (handler->method_node->owner_id !=3D owner_id) {
+				return 0;
+			}
+			break;
+		default:
+			return 0;
+		}
+
+		break;
+
+	default:
+		return 0;
+	}
+	return gpe_dispatch_type;
+}
+
+/***************************************************************************=
****
+ *
  * FUNCTION:    acpi_ev_clear_gpe_dispatch_by_owner
  *
  * PARAMETERS:  owner_id        - Table owner_id being unloaded
@@ -557,6 +618,8 @@ acpi_status acpi_ev_clear_gpe_dispatch_by_owner(acpi_owne=
r_id owner_id)
 	u32 gpe_number;
 	acpi_cpu_flags flags;
 	acpi_status status =3D AE_OK;
+	u32 gpe_dispatch_type;
+	struct acpi_gpe_handler_info *handler;
=20
 	ACPI_FUNCTION_TRACE_U32(ev_clear_gpe_dispatch_by_owner, owner_id);
=20
@@ -584,13 +647,15 @@ acpi_status acpi_ev_clear_gpe_dispatch_by_owner(acpi_ow=
ner_id owner_id)
 				gpe_event_info =3D
 					&gpe_block->event_info[gpe_number];
=20
-				if ((ACPI_GPE_DISPATCH_TYPE(
-					     gpe_event_info->flags) =3D=3D
-				     ACPI_GPE_DISPATCH_METHOD) &&
-				    (gpe_event_info->dispatch.method_node) &&
-				    (gpe_event_info->dispatch.method_node
-					     ->owner_id =3D=3D owner_id)) {
-					/* GPE method belongs to table being unloaded */
+				gpe_dispatch_type =3D
+					acpi_ev_dispatch_type_hidden_handler(
+						gpe_event_info, owner_id);
+				switch (gpe_dispatch_type) {
+				case ACPI_GPE_DISPATCH_METHOD:
+					/*
+					 * GPE method belongs to table being unloaded. Clear
+					 * only the dispatch type, preserve other flags.
+					 */
=20
 					if (gpe_event_info
 						    ->disable_for_dispatch) {
@@ -612,6 +677,30 @@ acpi_status acpi_ev_clear_gpe_dispatch_by_owner(acpi_own=
er_id owner_id)
 							gpe_event_info,
 							ACPI_GPE_DISABLE);
 					}
+					break;
+
+				case ACPI_GPE_DISPATCH_HANDLER:
+				case ACPI_GPE_DISPATCH_RAW_HANDLER:
+
+					handler =3D
+						gpe_event_info->dispatch.handler;
+					gpe_dispatch_type =3D
+						ACPI_GPE_DISPATCH_TYPE(
+							handler->original_flags);
+
+					/* Forget the hidden method so handler removal can't restore it */
+					if (gpe_dispatch_type =3D=3D
+					    ACPI_GPE_DISPATCH_METHOD) {
+						handler->method_node =3D NULL;
+						handler->original_flags &=3D
+							~ACPI_GPE_DISPATCH_MASK; /* -> NONE */
+						handler->originally_enabled =3D
+							FALSE;
+					}
+					break;
+
+				default:
+					break;
 				}
 			}
=20
