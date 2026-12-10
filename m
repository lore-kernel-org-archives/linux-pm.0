Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903999;
	b=q4tWapJAdUn+lH1DtVUM5qHXDT2IdOs0I+oJE1OQa0+FzB4CIwQol/NdZIxyQV/yaPs1
	 3gBWO6XchMsA9riA/xRoIUxumE4Vi1+aRMcJqa3Kt0w+sN7UK27oXR5MRxD9rd0rahzIf
	 5o/0WyW9QPPjZuj2Mbxce61OfQSWpWofkzz8KrbzUND+eTEbO1iArv9zLiYLAqI1jdzqs
	 9PwJRdWM/I/3cu7Rhi1lmi2PNB95deDrW8EQsnnZ7L/iuRVNACRP1BrCtoINJrRfOdoHM
	 bfvZuqdd326JNO6c1AbyAy2j7zWmXfxDDxq/v3JdgBBTk/7FfXKO85bP/lLEN9nFhdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903999;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=kiAEkVlQnpZ3blGGe2Enn8LdjCugjim9Heh0ws3HRX4=;
	b=02HZIa3V0rWrEFJHa2o7nNoZwvhJis+DxxCZhTZbVqnoiDxJHbLrwtpfPPHOXrVr2eEB
	 7byhbIefFrCAIVz/P6BTff4EcvXm8CKCgqos+EH8DGgmO7PflRO2rrhWOOYRPVRcE/Ovo
	 e4B4C6pV0r3iRqwA9/SeAdhegGYYoZsEMkRu5AsQUHLKLEf1ipPvZqNHVp7H4InRew2e4
	 5v1O3H7vVJTX23ER2a7wb3TYmVFn2/asvCDSJZResz45r17iruMf0emDq0wUHMkjf9ZCL
	 8otVv7Bo6u+Yo3nSL8LpKKh1z/5AxCymn97u9f2ThsUoc4FXQYRkwJdLvWTAI6mHI7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=E2rYR78N;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=SpHamn4o;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 292CB606A32F
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 292CB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=E2rYR78N;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=SpHamn4o
Date: Thu, 10 Dec 2026 11:59:56 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903997;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kiAEkVlQnpZ3blGGe2Enn8LdjCugjim9Heh0ws3HRX4=;
	b=E2rYR78NhK2CeAynZFnGJKA6GmWGjx6Zr4lpEn5RkKe7csW6zewVD7S4TWqabVr65hp0k5
	egE7+dwKvjabjYUg+054WK6DjceXo/X2BUvXnpIh90dQKtJ0tKt2RD1SmcGbWCWT7dX7gO
	OTogbcObdUhqOx1briaFgK3XoehjvMZZYFQXGdYW9nerJLxcsNuAvTXwZNgpZx9OCJ80WF
	9ZUTABLkFIuh3krc8ARrfAnNZTxqskVkhD8ovpnyr2QRCIMhS2xyK0YWqzVtF00poNhtXs
	32AK54qLt5lOO2MBkOBGIIkp/NmV8pInGWqm6AtJIQ1PZzk9geTez3KYdCfXow==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903997;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kiAEkVlQnpZ3blGGe2Enn8LdjCugjim9Heh0ws3HRX4=;
	b=SpHamn4o7EI03p1+IAJY+B33QeFrEgfEnEZPv/Sfprp8PxaI5AGoS59xYJBv9xkPaEMYmG
	gMDAPDTFYAFfupAw==
From: "thermal-bot for Andre Przywara" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: actbl2: MPAM: adapt to MPAM
 ACPI spec v3.1
Cc: Andre Przywara <andre.przywara@arm.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C28fcfb138c8630dd69e738306a79afb3dae29410=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C28fcfb138c8630dd69e738306a79afb3dae29410=2E17951943?=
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
Message-ID: <179690399621.2286038.3528351421150467175.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     1bb132fe974c6ce999c2d5db7c95c0f82856f2a1
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//1bb132fe974c6ce999c2d5db7c95c0f82856f2a1
Author:        Andre Przywara <andre.przywara@arm.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:47 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:59 +01:00

ACPICA: actbl2: MPAM: adapt to MPAM ACPI spec v3.1

The latest edition of the "ACPI for MPAM Platform Design Document" (ARM
DEN0065C [1]) re-purposes the current Reserved2 field in the MPAM ACPI
table to hold an offset value for the MPAM Firmware backed interface.
Also the MSC structure gets abstracted a bit, which renames the Reserved
field to type, although it stays at 0, for the time being.

Rename and describe the new fields in the table struct definition.

[1] https://support.arm.com/documentation/den0065/latest

Link: https://github.com/acpica/acpica/commit/4f4a36a99c1d
Signed-off-by: Andre Przywara <andre.przywara@arm.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/28fcfb138c8630dd69e738306a79afb3dae29410.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/arm64/mpam.c | 6 +++---
 include/acpi/actbl2.h     | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/acpi/arm64/mpam.c b/drivers/acpi/arm64/mpam.c
index c57bd36..671ba50 100644
--- a/drivers/acpi/arm64/mpam.c
+++ b/drivers/acpi/arm64/mpam.c
@@ -331,14 +331,14 @@ static int __init acpi_mpam_parse(void)
 		table_offset +=3D tbl_msc->length;
=20
 		/*
-		 * If any of the reserved fields are set, make no attempt to
-		 * parse the MSC structure. This MSC will still be counted by
+		 * If the reserved1 field is set, make no attempt to parse the
+		 * MSC structure. This MSC will still be counted by
 		 * acpi_mpam_count_msc(), meaning the MPAM driver can't probe
 		 * against all MSC, and will never be enabled. There is no way
 		 * to enable it safely, because we cannot determine safe
 		 * system-wide partid and pmg ranges in this situation.
 		 */
-		if (tbl_msc->reserved || tbl_msc->reserved1 || tbl_msc->reserved2) {
+		if (tbl_msc->reserved1) {
 			pr_err_once("Unrecognised MSC, MPAM not usable\n");
 			pr_debug("MSC.%u: reserved field set\n", tbl_msc->identifier);
 			continue;
diff --git a/include/acpi/actbl2.h b/include/acpi/actbl2.h
index 9af7c51..8e0d515 100644
--- a/include/acpi/actbl2.h
+++ b/include/acpi/actbl2.h
@@ -2004,7 +2004,7 @@ struct acpi_mpam_resource_node {
 struct acpi_mpam_msc_node {
 	u16 length;
 	u8 interface_type;
-	u8 reserved;
+	u8 type;
 	u32 identifier;
 	u64 base_address;
 	u32 mmio_size;
@@ -2014,7 +2014,7 @@ struct acpi_mpam_msc_node {
 	u32 overflow_interrupt_affinity;
 	u32 error_interrupt;
 	u32 error_interrupt_flags;
-	u32 reserved2;
+	u32 mpam_fb_offset;
 	u32 error_interrupt_affinity;
 	u32 max_nrdy_usec;
 	u64 hardware_id_linked_device;
