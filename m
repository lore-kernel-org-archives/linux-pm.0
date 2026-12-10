Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918439;
	b=MUa84+W4Wxne5EnpqmJlA7bskD8T/Dr8Z3REncxIQVWxG/+3RiPsl3sp6d7sbBi16cJ0
	 sOLOcDuXofSRLKwPSibJ/k62z1WjzlJpZmVMxF8/d+GgqtSgPnNJvvHin3HpI1i5TlxxZ
	 ylvj4yxgZZlVGzyXzoq/Xmua/mbr/x8UNvP1GMlfEXDfyWa/mJLc1PGgJ7FmCtgkQw4hw
	 37qHHXUqsgoVNjewZQOii6vcgVYdJautSJl4GKFmdvGar2paRc+oneUXRaf5cIAwFP1HT
	 a6S1e/3zjElzvkwFEwox4iFbj/sKBo5BnUQRVquNXUgm3b9v8RMItcltmk4sOh2CZ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918439;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=5bPIdyd8x42mRol/GNNyfDdI6vTZljKAuizzIsmoOdE=;
	b=J0vLvCowcHoIrNIV8VwJrfK2WcIcC3pULIWYwpJj4liVL+xD7/cOa9rkiQTaJVb4GFNQ
	 v+dPGkFuvBeR0icqzr9sX7Von8bcBBb32f+bNonWSn+ztuWk6Zcs0mPEutruqRrrmbUGn
	 zaO6g+zI0tWFBOosc28FSeNqBpi0HbvNhaom5si+3v4hT8tWDyHv4MeigyTEU8upymHwv
	 ld0euS9VM55zjt/pjQhJ6Bq77zFi/iIs/77vE6JvJ7XXgUb8rgiFx6eJafcXByGH5rGU1
	 mpPka6hta6DfBLW0IEVWfRHCLaAP65i4GQqG997JIVzY+0RzHeygcgM9kc0qA4ndE8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=M3k3LR+3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=KOvYBCd9;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2523606A327
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2523606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=M3k3LR+3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=KOvYBCd9
Date: Thu, 10 Dec 2026 16:00:35 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918437;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5bPIdyd8x42mRol/GNNyfDdI6vTZljKAuizzIsmoOdE=;
	b=M3k3LR+3ogJHfmnDrK1UPgLyGOltFXVbRJJfbh0QtO1sWwurkTOCUZN6vxskD+ut1LBBPE
	Cnsgvoeuvi/NIGBKqyKzPtFO9yhmgpeDfi97hjZIKxQyooA+ufN6CoSzd0LW1bAfo00t3O
	VpFqH4AWGSGl/QW7wUsfYqSvem3o/YAQaheRmBiYFoZ3brMsmvZG/7TQf4h1bEuDGYgc7k
	jLsNC8NiEcfaVpIXbT6ggTztACQM4iO/lLy+YSdCdR/Kwhrmz+qPnWotO4r1sXTnUXlsyc
	hQ06UN0F1EBkJFVciKwjxBngVC1UcceYKlLUz1l4wqGIfZyrMoidoH2EFEntXg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918437;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5bPIdyd8x42mRol/GNNyfDdI6vTZljKAuizzIsmoOdE=;
	b=KOvYBCd9qDJcb49puRgJ8/WemO10WaFEHIvdIeLpmznFIbYiGidYK3vaO9mEvHUl9/Xcmu
	qsbFGCaeLdjcz0AQ==
From: "thermal-bot for ikaros" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: Validate 4-char field names
 before namespace lookup
Cc: ikaros <void0red@gmail.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Cc7ee9e92a0f5f776da4deb838e7699a66371ed5e=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Cc7ee9e92a0f5f776da4deb838e7699a66371ed5e=2E17951943?=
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
Message-ID: <179691843559.3153827.532480773726664647.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     8ff360e1b539438758063b93aae632b587592c4c
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//8ff360e1b539438758063b93aae632b587592c4c
Author:        ikaros <void0red@gmail.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:30 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:57 +01:00

ACPICA: Validate 4-char field names before namespace lookup

acpi_ds_get_field_names() and acpi_ds_init_field_objects() pass the
4-byte name of a named field (arg->named.name) to acpi_ns_lookup()
without checking it first. acpi_ns_lookup() treats its argument as an
AML name string. If malformed AML makes the first byte of the field name
AML_DUAL_NAME_PREFIX (0x2E) or AML_MULTI_NAME_PREFIX (0x2F),
acpi_ns_lookup() reads more name segments past the 4-byte name. That is
past the end of the parse object, which is a heap out-of-bounds read.

Before calling acpi_ns_lookup(), check that the field name is a valid
ACPI name segment. Return AE_BAD_CHARACTER if it is not.

Link: https://github.com/acpica/acpica/commit/cd05b72db519
Closes: https://github.com/open-acpica/acpica/issues/1171
Signed-off-by: ikaros <void0red@gmail.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/c7ee9e92a0f5f776da4deb838e7699a66371ed5e.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/dsfield.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/acpi/acpica/dsfield.c b/drivers/acpi/acpica/dsfield.c
index f7e503b..5d0dfe4 100644
--- a/drivers/acpi/acpica/dsfield.c
+++ b/drivers/acpi/acpica/dsfield.c
@@ -374,6 +374,12 @@ acpi_ds_get_field_names(struct acpi_create_field_info *i=
nfo,
=20
 		case AML_INT_NAMEDFIELD_OP:
=20
+			/* Validate the 4-char name to prevent OOB read in acpi_ns_lookup */
+
+			if (!acpi_ut_valid_nameseg((char *)&arg->named.name)) {
+				return_ACPI_STATUS(AE_BAD_CHARACTER);
+			}
+
 			/* Lookup the name, it should already exist */
=20
 			status =3D acpi_ns_lookup(walk_state->scope_info,
@@ -630,6 +636,12 @@ acpi_ds_init_field_objects(union acpi_parse_object *op,
 		 * in the field names in order to enter them into the namespace.
 		 */
 		if (arg->common.aml_opcode =3D=3D AML_INT_NAMEDFIELD_OP) {
+			/* Validate the 4-char name to prevent OOB read in acpi_ns_lookup */
+
+			if (!acpi_ut_valid_nameseg((char *)&arg->named.name)) {
+				return_ACPI_STATUS(AE_BAD_CHARACTER);
+			}
+
 			status =3D acpi_ns_lookup(walk_state->scope_info,
 						(char *)&arg->named.name, type,
 						ACPI_IMODE_LOAD_PASS1, flags,
