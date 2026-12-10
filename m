Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903981;
	b=M1CBayLJ2LSkhS6l2cw0Zc3Fy5jmMrpvKBE9A6e4wcPyhgqDcpoU6R4osbesBKxsqFbP
	 6ded5/SvTL0fVxKInexuIlOs6gMQ9VEZaqRPmYmZeYOdOrNOAYv4dPJM1/wazW+sIRgJU
	 t3uNEpL90n19pRTNRHu6e1tA5Bw30gTsWxSDR0vL/tNtD7lzelm0SmWP189NwUUBvhOPs
	 HmjBTYdAar69GEYwRm8BNEGVr+EzSrMDryZOw62HUkYD8pOEa/k58lMMAYc6f16wS0ewg
	 ji2iVkbHcCMZ1Mjg6hygBJOElYYIOFZQ+HlmAvkgGBt1QjIgt6lQMzbAxYE/wAeB5pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903981;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Rr8EXeKhSoITK2A5MzwajHztVy3G76HeEWRumGmbkoQ=;
	b=asoBpyhQr52ZUWNhN20IvL0ca/v9FopEuiiAUkkXDmmuIYwZM/xKV0G3nxNlGAVLwdri
	 IiubAgMd9JSZ+dBepwUxUOS0kkxhSfkLDq4mZMzV7pZLyWN4/BV4zVgQHtyZ+wcL8MWby
	 SzPDEcqRbWMUwvqf4rz+A8f90HA9djg1+fLNeBVI0JLvjlJxfShtWspqFA57MtAfFflEU
	 1gmwIK793aba5FvbQR25Xk9AysgaybC4PpPjxDuJWNmwwFR9GkxXdC1OvPCwQVWxsPfTx
	 jFjV73ZsfpqG4wK0IvyplmR6u/XRZrbYwtrKqyu7U6s84KxMpnQ2nfYLBWnxmqaze3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=r6BrGODj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=od97fVSg;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B049606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B049606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=r6BrGODj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=od97fVSg
Date: Thu, 10 Dec 2026 11:59:37 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903978;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Rr8EXeKhSoITK2A5MzwajHztVy3G76HeEWRumGmbkoQ=;
	b=r6BrGODjnrKi4vJbky3MEenERTfvxr4GYkfqGMNGY5xonvtTeFFhiI6XRKIfYXJHQXhXxr
	t+WkbJgMXtgatsSl9xZ5T4cqPgMzJCNE35w7JE+vhIXu2PL6cOXAELKH0zv8TPRp+lUECP
	DGz/5e8fw/GbuNTacR8wxtL0RafCpOeNgbH2yUQQOow1nKXB4K+5tiTJc7GlN7Rh/pjBGO
	FoL/TJAIV7kmcY3IPmhKxJ0VZAOsO50ycfIOJaLrp1T6CXKKN/oYH91bLgjjH8k0KlsCoP
	5zNXiAR52ywHCjAowGDMwZqospCZy9vcNNjjOc0zQHtqO9a8HAXGvG7alr6r3Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903978;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Rr8EXeKhSoITK2A5MzwajHztVy3G76HeEWRumGmbkoQ=;
	b=od97fVSgs7T2GYgk/6iDq6DoA+Bz+Hxn9JrRntk20gzka6MnT8lN5ciRBXu/m9R0ox6wF9
	h5bltFvX1yu1BxDQ==
From: "thermal-bot for Maciej Wieczor-Retman" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: events: Fix GPE cleanup return
 after changing program state
Cc: "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Cd6f41b8bc2c8cd92f93af27bce2634d07270bc8b=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Cd6f41b8bc2c8cd92f93af27bce2634d07270bc8b=2E17951943?=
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
Message-ID: <179690397713.2286038.11081409688161938851.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     2b7deca9c3ec01fc109c2545635cbdd72d0e9109
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//2b7deca9c3ec01fc109c2545635cbdd72d0e9109
Author:        Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:55 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Thu, 26 Nov 2026 14:40:26 +01:00

ACPICA: events: Fix GPE cleanup return after changing program state

If a GPE dispatch method or notify is currently getting executed or is
set to polling etc. its table can't be freed. However the original
commit ("ACPICA: Events: Clear GPE dispatch by owner during table
unload") that tried to fix this problem would check this condition while
some GPE methods already got disabled.

First parse all the GPE blocks and look if at least one element is
blocked from being freed. If so abort the cleanup operation.

Link: https://github.com/acpica/acpica/commit/97f12aaf72cc
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
[ rjw: Fixed indentation ]
Link: https://patch.msgid.link/d6f41b8bc2c8cd92f93af27bce2634d07270bc8b.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/evgpe.c | 69 +++++++++++++++++++++++++-----------
 1 file changed, 49 insertions(+), 20 deletions(-)

diff --git a/drivers/acpi/acpica/evgpe.c b/drivers/acpi/acpica/evgpe.c
index d45926a..f2d603f 100644
--- a/drivers/acpi/acpica/evgpe.c
+++ b/drivers/acpi/acpica/evgpe.c
@@ -640,6 +640,43 @@ acpi_status acpi_ev_clear_gpe_dispatch_by_owner(acpi_own=
er_id owner_id)
 	while (gpe_xrupt_info) {
 		gpe_block =3D gpe_xrupt_info->gpe_block_list_head;
 		while (gpe_block) {
+			/*
+			 * Walk all GPEs in this block to make sure none are blocked from
+			 * getting cleared with disable_for_dispatch
+			 */
+
+			for (gpe_number =3D 0; gpe_number < gpe_block->gpe_count;
+			     gpe_number++) {
+				gpe_event_info =3D
+					&gpe_block->event_info[gpe_number];
+				gpe_dispatch_type =3D
+					acpi_ev_dispatch_type_hidden_handler(
+						gpe_event_info, owner_id);
+				if ((gpe_dispatch_type =3D=3D
+					     ACPI_GPE_DISPATCH_METHOD ||
+				     gpe_dispatch_type =3D=3D
+					     ACPI_GPE_DISPATCH_NOTIFY) &&
+				    gpe_event_info->disable_for_dispatch) {
+					/* At least one handler is polling or executing, cannot clear */
+					status =3D AE_ABORT_METHOD;
+					acpi_os_release_lock(acpi_gbl_gpe_lock,
+							     flags);
+					(void)acpi_ut_release_mutex(
+						ACPI_MTX_EVENTS);
+					return_ACPI_STATUS(status);
+				}
+			}
+
+			gpe_block =3D gpe_block->next;
+		}
+
+		gpe_xrupt_info =3D gpe_xrupt_info->next;
+	}
+
+	gpe_xrupt_info =3D acpi_gbl_gpe_xrupt_list_head;
+	while (gpe_xrupt_info) {
+		gpe_block =3D gpe_xrupt_info->gpe_block_list_head;
+		while (gpe_block) {
 			/* Walk all GPEs in this block */
=20
 			for (gpe_number =3D 0; gpe_number < gpe_block->gpe_count;
@@ -656,27 +693,19 @@ acpi_status acpi_ev_clear_gpe_dispatch_by_owner(acpi_ow=
ner_id owner_id)
 					 * GPE method belongs to table being unloaded. Clear
 					 * only the dispatch type, preserve other flags.
 					 */
+					gpe_event_info->flags &=3D
+						~ACPI_GPE_DISPATCH_MASK;
+					gpe_event_info->dispatch
+						.method_node =3D NULL;
=20
-					if (gpe_event_info
-						    ->disable_for_dispatch) {
-						/* Handler is executing, cannot clear */
-						status =3D AE_ABORT_METHOD;
-					} else {
-						/* Clear only the dispatch type, preserve other flags */
-						gpe_event_info->flags &=3D
-							~ACPI_GPE_DISPATCH_MASK;
-						gpe_event_info->dispatch
-							.method_node =3D NULL;
-
-						/*
-						 * Hardware-disable the GPE so a late interrupt
-						 * cannot fire and land in the "no handler" default
-						 * branch with disable_for_dispatch stuck at TRUE.
-						 */
-						(void)acpi_hw_low_set_gpe(
-							gpe_event_info,
-							ACPI_GPE_DISABLE);
-					}
+					/*
+					 * Hardware-disable the GPE so a late interrupt
+					 * cannot fire and land in the "no handler" default
+					 * branch with disable_for_dispatch stuck at TRUE.
+					 */
+					(void)acpi_hw_low_set_gpe(
+						gpe_event_info,
+						ACPI_GPE_DISABLE);
 					break;
=20
 				case ACPI_GPE_DISPATCH_HANDLER:
