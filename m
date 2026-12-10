Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903995;
	b=hj1QT4QWtGCDpOZyTgG2BDYs+iG9r6X5SexqDw3UiPLKyJpMvPJfIVR1iDAf9pH0BEol
	 bhIuGNRPIXiErlAe6493Uot5Fi1SxM6f9Q4nGq18VfKnSpOS/zESk/vpPZri9KuCneVJr
	 mo7ktvWVQYNLU1tl+5SU9HbpPd84Se2jDS5Zi4XfBrqcY1Qhwcy+egJqmTVeElNZaGzyI
	 4q+w66DCoEjwWymR47mce3gbOkTsBPhcb+oM/zLjIuoMmxaMDFRGfdNvx0gmQmd+iW4t3
	 8LetKpdd+PTndfDVnJ2PwA2G5Sv7y5KZYs5iZ81OwkT1v0+z0pqJJFAjvPdhYrm/KDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903995;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=ZGkxQU1AXKStZKspA+XIxCSOxjHBV2Flo3HpApijOCw=;
	b=MEWqss8h8+vfEYedLzPDnG0hkxXugl+hH6VSd5Z7rCnVdlpJrg9UEHMxYl58EFSwaRku
	 V2nyVgfGQZF/OOUIEsUh9xVf8+El1pl+KTtLY8bLfe2Vvr0Nhes6LtoUVxT2DuSmFXZYk
	 r+RJHZlEj+McRjSKqermVqq96seXbas6GqM6qSpNbT2qbGursZaaD8sffly8gnUuEOzTl
	 olCi07wqmnnBZX2SpTJf7dRCwqz3NCF+sQKaEgmy2xasDDVuXUojnZS056R9lJ6h8F3Gx
	 g+jlzu4la38IMM8EsIn9gy/VIIFGzvJdcFiPvu/mkoSytkY4sZThRXDUfQ2M095zBmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=p0SQj6f6;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=c4Vq9edq;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58A1606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B58A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=p0SQj6f6;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=c4Vq9edq
Date: Thu, 10 Dec 2026 11:59:51 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903993;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZGkxQU1AXKStZKspA+XIxCSOxjHBV2Flo3HpApijOCw=;
	b=p0SQj6f60WRURHxDyegTqCxMyNOr4KfbMuA/iirYs+1RNTWl1MJAidSRWGjjTrYgTIG1HQ
	RpEODv3QduITfTcdlTAv5+xQAYHOJy9cYaumJqChwm1zpzGEeLm0K2tp1uZq8TeANMKcxc
	bghEKJB1pLUQ+FIGEkecT3kNO+x/cSVxR+H/aQkwc/dCq7hCIlVBg8AXusTgptkTaTjxBm
	Dpy7iKhSwWWjF4llcQl8XSccFE3DZF7PaRRQ9TaJYvRcCfLrRpce1xmwi604Yw2PhVVU6/
	uQLBj2lyv/MiKLSQONDmBYCXuZTvpf5LYNicakN0kdFd40RTel1QJzx4GOvVjw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903993;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZGkxQU1AXKStZKspA+XIxCSOxjHBV2Flo3HpApijOCw=;
	b=c4Vq9edq4Xpi1pea5SpQT6fCO5vywfhzSahJFyKZ1tKerr0XM6QT+oBPsqwmLNYG4RFE52
	3gGgj7YFpDsEXsBg==
From: "thermal-bot for Iurii Trukhin" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: parser: Fix parse tree memory
 leak on AML execution error unwind
Cc: Iurii Trukhin <yuri@trukhin.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C37d308175937846fedd3d81d786831906e746dbd=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C37d308175937846fedd3d81d786831906e746dbd=2E17951943?=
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
Message-ID: <179690399132.2286038.13455652162803647513.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     507dee7cd671a94d201dedd1637f850d23187725
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//507dee7cd671a94d201dedd1637f850d23187725
Author:        Iurii Trukhin <yuri@trukhin.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:50 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:59 +01:00

ACPICA: parser: Fix parse tree memory leak on AML execution error unwind

AcpiPsCompleteThisOp() checks WalkState->OpInfo->Class when deciding
whether to defer deletion of an AML_CLASS_ARGUMENT parse object to its
parent. During error unwind, however, WalkState->OpInfo can still refer
to the child that failed while Op refers to an enclosing scope.

If that child is an AML_INT_NAMEPATH_OP, the enclosing parse subtrees
are skipped as well. A nested control method has RootOp =3D NULL, so an
unattached top-level If subtree can leak on every failed evaluation.

Look up the opcode class of Op directly and only defer argument-object
deletion when Op has a parent. Preserve WalkState->Opcode, which the
parser still uses when skipping failed module-level scopes. Remove the
extra region-error AcpiPsDeleteParseTree() call now that completion owns
that deletion, and return discarded control states through
AcpiUtDeleteGenericState() instead of freeing cached objects directly.

Tested with native iASL and acpiexec using a nested _GPE._L6F method
whose If predicate calls a missing external _STA method. The unpatched
interpreter leaves 64 parse objects after 32 evaluations; the patched
interpreter leaves none. Both retain the expected AE_NOT_FOUND result.
Normal If/Return evaluations continue to return 0 and 42.

Link: https://github.com/acpica/acpica/commit/2627fccee606
Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D221241
Link: https://lore.kernel.org/all/CAOx7e9+Vv8Pdyks=3DAbE5XG0ZyDgtKToKyBLTnt+H=
5RPn6VymVg@mail.gmail.com/
Signed-off-by: Iurii Trukhin <yuri@trukhin.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/37d308175937846fedd3d81d786831906e746dbd.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/psloop.c   |  5 +++--
 drivers/acpi/acpica/psobject.c |  1 -
 drivers/acpi/acpica/psparse.c  | 16 ++++++++++++----
 3 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/acpi/acpica/psloop.c b/drivers/acpi/acpica/psloop.c
index 24a57f9..f67bc2f 100644
--- a/drivers/acpi/acpica/psloop.c
+++ b/drivers/acpi/acpica/psloop.c
@@ -464,8 +464,9 @@ acpi_status acpi_ps_parse_loop(struct acpi_walk_state *wa=
lk_state)
 						walk_state->aml =3D
 						    parser_state->aml;
 					}
-					ACPI_FREE(acpi_ut_pop_generic_state
-						  (&walk_state->control_state));
+					acpi_ut_delete_generic_state(
+						acpi_ut_pop_generic_state(
+							&walk_state->control_state));
 				}
 				op =3D NULL;
 				continue;
diff --git a/drivers/acpi/acpica/psobject.c b/drivers/acpi/acpica/psobject.c
index 629cafa..f1425b9 100644
--- a/drivers/acpi/acpica/psobject.c
+++ b/drivers/acpi/acpica/psobject.c
@@ -559,7 +559,6 @@ acpi_ps_complete_op(struct acpi_walk_state *walk_state,
 								node);
 					acpi_ns_remove_node((*op)->common.node);
 					(*op)->common.node =3D NULL;
-					acpi_ps_delete_parse_tree(*op);
 				}
=20
 				status2 =3D
diff --git a/drivers/acpi/acpica/psparse.c b/drivers/acpi/acpica/psparse.c
index 42ec8ab..aa89bad 100644
--- a/drivers/acpi/acpica/psparse.c
+++ b/drivers/acpi/acpica/psparse.c
@@ -108,6 +108,7 @@ acpi_ps_complete_this_op(struct acpi_walk_state *walk_sta=
te,
 {
 	union acpi_parse_object *prev;
 	union acpi_parse_object *next;
+	const struct acpi_opcode_info *op_info;
 	const struct acpi_opcode_info *parent_info;
 	union acpi_parse_object *replacement_op =3D NULL;
 	acpi_status status =3D AE_OK;
@@ -122,11 +123,18 @@ acpi_ps_complete_this_op(struct acpi_walk_state *walk_s=
tate,
=20
 	acpi_ex_stop_trace_opcode(op, walk_state);
=20
-	/* Delete this op and the subtree below it if asked to */
-
+	/*
+	 * Delete this op and the subtree below it if asked to
+	 *
+	 * Derive op_info from Op instead of using walk_state->op_info. While they =
are
+	 * often synonymous it is different during error unwind (in acpi_ps_complet=
e_op).
+	 * Then the latter can describe a failed child object instead of the enclos=
ing
+	 * operation that we want to handle here.
+	 */
+	op_info =3D acpi_ps_get_opcode_info(op->common.aml_opcode);
 	if (((walk_state->parse_flags & ACPI_PARSE_TREE_MASK) !=3D
-	     ACPI_PARSE_DELETE_TREE)
-	    || (walk_state->op_info->class =3D=3D AML_CLASS_ARGUMENT)) {
+	     ACPI_PARSE_DELETE_TREE) ||
+	    ((op_info->class =3D=3D AML_CLASS_ARGUMENT) && op->common.parent)) {
 		return_ACPI_STATUS(AE_OK);
 	}
=20
