Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903993;
	b=prayA/p0+azsrDsCfsUI8D4s3CvI6SomkT9aoQ5Em5BrJh/BHQZCjINxCl0hSFtVIkTQ
	 N2QggpS/7YscS3fF8I4sIINqctGebTpAsMBJnMmpS2yN0CXnnR1j/OfBNIfgT5ZFbjY8d
	 FEvOXqm7uz4M71jeYzY41RbS7deiutQwAUIFwzShaMIZFVJIJ5dWm+34j+EcQ0VtLX/wA
	 EwLjeerJ0Lls2S2xAokC+0J345R+/e1ZdcZ5p8OmrztIw3RLf4PDIvpS4OldePtFn4w7W
	 2qpxPr3oFeWy6G/IRrL3Xk57PN5OZcfACwMJIdMK5yhtq7S4MNH3cYjOqxBjlS/C/7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903993;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=RG5vDPloQDRUfysujdABuBCThMRV/p3dSZ8rBa/rA/0=;
	b=wCy7UfBQ0R/QAJCPIPpbiG46bvDMIuvSw7Brlo6m6VHCpNqxSCvpAuzonIxKQSQRQQaq
	 5pMP699Iddrz09QsZzNLdQlt5DFV6u424tOxBf6gn3cNlUQzT8WJTvGHSupW/YN8aV0B1
	 OdwsVEB8UW9kggdeLU3p8D1L85pSkEXsFnCGGvUOQ4se2r2nED930z0qq0wRe1PYO274H
	 UlwC3QbtXaovdSCPOQ/THP5dRM+2tk0D68O98VbmXNZpGegjKOokXKeGrUp41XfW8zGmJ
	 k/HVn1zIZ/igGRFKNEvHQIk9BEUFB9SvSWukr/Bt3SsYbLdr+yzWv0u+8XUTVvRV0lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PcBGpGxs;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+brc0Ps9;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE67606A32E
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEE67606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PcBGpGxs;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=+brc0Ps9
Date: Thu, 10 Dec 2026 11:59:49 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903991;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RG5vDPloQDRUfysujdABuBCThMRV/p3dSZ8rBa/rA/0=;
	b=PcBGpGxsyPlNtPuJZYCrSn9waOxGR6Bp9BALPf8GoDXidivAv7hhqPhF4Py+05veCoAt5V
	6kpF3gSsAh4TqHRy+jFrgKWXoH49W9Q79Kd/YDpG9EtN2pWe/PXobIKkkbVopAsLZqkvLk
	tiOAsPC4erMN2lF/t2lyYbnmkmziGl+xusuIAJPitbi7TT8ONcbjwxib8aOKI134yFCS47
	Fg1LkAUrvrFnvnqSC4+BO4jdO+EiLlnDe12qHpGLvAVEFZ/ckIJHh9uuPeZhAIFzNHD93c
	qPX6mqqxdO/0koNRzwD73Lus5bf4z1oXR7qE5C5wAmkWV70myu8eqn9y6nsX0A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903991;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RG5vDPloQDRUfysujdABuBCThMRV/p3dSZ8rBa/rA/0=;
	b=+brc0Ps9Y6WVtOV8kAAUVPmRevP0eAye/NBb6VZ/m2cq1VhDwImInroo+8EJkMlJcG75J+
	F8Ww8iWuE4AQYcDA==
From: "thermal-bot for Vidya Sagar" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: IORT: Add Root Complex PASID
 Flags field
Cc: Vidya Sagar <vidyas@nvidia.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Cec91a97b1bcb1fc57c379943ab87a45d6666a8fc=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Cec91a97b1bcb1fc57c379943ab87a45d6666a8fc=2E17951943?=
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
Message-ID: <179690398967.2286038.9088744742958677295.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     12ad37350be82b59c2abce0067ec1c4ea20b7b2f
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//12ad37350be82b59c2abce0067ec1c4ea20b7b2f
Author:        Vidya Sagar <vidyas@nvidia.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:51 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:59 +01:00

ACPICA: IORT: Add Root Complex PASID Flags field

The IORT spec, Issue E.c (ARM DEN 0049E.c, January 2022), bumps the
Root Complex Node to revision 4 and adds two PASID descriptors:

  - PASID Capabilities at byte offset 33 (2 bytes), bits[4:0] of which
    report the Max PASID Width supported by the Root Complex.
  - Flags at byte offset 36 (4 bytes), bit 0 of which reports whether
    the Root Complex itself supports PASID. This is distinct from the
    existing ATS Attribute bit 2 (at offset 24) that only reports
    whether the RC forwards PASID information on translated
    transactions.

ACPI_IORT_ROOT_COMPLEX in source/include/actbl2.h was updated for the
E.c PASID Capabilities descriptor (offset 33) but stops short with a
trailing 'UINT8 Reserved[]' flexible array, so the new Flags field at
offset 36 is unreachable and the existing ACPI_IORT_PASID_*
definitions have no consumer.

Replace the trailing flexible array with a fixed 'UINT8 Reserved[1]'
followed by 'UINT32 Flags' so the struct fully covers RC node
revision 4, and add the ACPI_IORT_RC_PASID_SUPPORTED mask for bit 0
of the new field. With #pragma pack(1) in effect for actbl2.h, this
lands the new field at the spec-mandated absolute offset 36.

Link: https://github.com/acpica/acpica/commit/21e638b5d118
Signed-off-by: Vidya Sagar <vidyas@nvidia.com>
Link: https://github.com/open-acpica/acpica/pull/1246
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/ec91a97b1bcb1fc57c379943ab87a45d6666a8fc.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 include/acpi/actbl2.h | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/include/acpi/actbl2.h b/include/acpi/actbl2.h
index 8e0d515..1dafb2a 100644
--- a/include/acpi/actbl2.h
+++ b/include/acpi/actbl2.h
@@ -750,7 +750,8 @@ struct acpi_iort_root_complex {
 	u32 pci_segment_number;
 	u8 memory_address_limit;	/* Memory address size limit */
 	u16 pasid_capabilities;	/* PASID Capabilities */
-	u8 reserved[];		/* Reserved, must be zero */
+	u8 reserved[1]; /* Reserved, must be zero */
+	u32 flags; /* Flags (IORT E.c, RC node revision >=3D 4) */
 };
=20
 /* Masks for ats_attribute field above */
@@ -762,6 +763,9 @@ struct acpi_iort_root_complex {
 /* Masks for pasid_capabilities field above */
 #define ACPI_IORT_PASID_MAX_WIDTH       (0x1F)	/* Bits 0-4 */
=20
+/* Masks for Flags field above */
+#define ACPI_IORT_RC_PASID_SUPPORTED (1) /* The root complex PASID support */
+
 struct acpi_iort_smmu {
 	u64 base_address;	/* SMMU base address */
 	u64 span;		/* Length of memory range */
