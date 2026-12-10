Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918425;
	b=kTe2b0wwV25SsomNCZFht4GNIfDb7iOBMVDZmuXOHVzYeJ0h9/0FG9CVb1XLL7DxS28d
	 4r7f2vp3v1KK8Fc6AZHjGjFQ3nw8ieum9ufHKO6vzwE7ZFUTK0AwMwQTTXV2X+17B+p2D
	 UTb4vvZ9jspx2Wv+PQRLjkxzGqBEbnieGGwgNEl1tRTgQRnDLERbdHymf8em3fuTtWPS1
	 LlXlFgjQt/9EDM0/Wm2w4fnLq6EF+dt/v+OCtDnz5krCORjAHEiXxnvP9bBX5NyPFw55c
	 HmjCZ0xqfkgPxSVPBToGVSkUoaqi09N2MUO6f9sKR1RdJx73LBkw6fnf/VhUg1FtaVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918425;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=hwBs1hK4tzFwsFhf9/O+LL5acuxTtnD1pSqW+HKvHxo=;
	b=D2Eb8/ymK1aSHbwgJhNk1PvdzWGswbZCleAdJr04A5HFBO2F77xGLIyphaNCVRNnYhhb
	 aUGhej4X3DzOSXxl4u/fGwKTpYD+2ntDMT3OI2F5DVo/asi4J1m4ijuWiVRRhDJM4eLvW
	 9OgVAcbSMpMIMLBnT4Tx4v8/HIHrOastoe1I03I81t98Qz+TCx5viN4Skdsci7P3JOKy8
	 C9yfKLZ8pCDqQWgMJnXcEeIbz1fv5JDVfUA4Iout376v9WFXo5zRT/1nvRTwwSXSJWp//
	 03bFtcPS0pufqF6t35r/NrKgAV0Mvi3bE6NQ86/Gu8AdOgvLND1wjx1IEG95bTJnnGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EupxawBi;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NdIOJ807;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC26606A6B6
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC26606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EupxawBi;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NdIOJ807
Date: Thu, 10 Dec 2026 16:00:20 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918423;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hwBs1hK4tzFwsFhf9/O+LL5acuxTtnD1pSqW+HKvHxo=;
	b=EupxawBiK/cUBkVvF1ZTNG4cEheR8tpVVXonPCqbzljZDVHsLIL6gC48zkYd93L8nHSee5
	e+zMqcprPvYyuiC/IjMeyTut0kCLhytIZifOy764vkDvDUO69+9inKphciOi5CLY6ANgAZ
	wmvmLb1TnayaO/aeOeO5gbgfXZmB2wzQ2qw3SUQHOHdHce2OGh7zkxapC364l3RKHbI4nN
	EHVRTM9S0PcBR7MMxzJGpofodJ77Ax+zb6hQguMtNQ8rknDdM9zRrEE8pO5IT5MAq7DERR
	ldpQYfW4KBqjreR5q6R6UUdz4KOKg3mGmjB9taY7QaX2/lxiZkuC3JUMLMyifg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918423;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hwBs1hK4tzFwsFhf9/O+LL5acuxTtnD1pSqW+HKvHxo=;
	b=NdIOJ807pxQ0qt9it5kQIRfgzFtF5YaVpuEaSgDXbJBC1wtaP0xAwDsN73IuPZ5dlpynm0
	fyEeXECrWT3+5bAQ==
From: "thermal-bot for Rong Zhang" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject:
 [thermal: thermal/linux-next] ACPICA: parser: Set AML length for bytelist
Cc: Rong Zhang <i@rong.moe>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Cd32f3fdc439e5aa8153a14f5ea979465b3ee87c4=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Cd32f3fdc439e5aa8153a14f5ea979465b3ee87c4=2E17951943?=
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
Message-ID: <179691842085.3153827.13312341280706706044.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     202961dba0c0650314f9893c2af748b4fdf77cda
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//202961dba0c0650314f9893c2af748b4fdf77cda
Author:        Rong Zhang <i@rong.moe>
AuthorDate:    Fri, 20 Nov 2026 18:18:37 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:57 +01:00

ACPICA: parser: Set AML length for bytelist

The sanity check introduced in [1] leads to failures for
resource templates. AcpiDmIsResourceTemplate compares the Length
variable to BufferLength - the problem being that Length was never
set. This causes the decompiler to decompile valid resource
templates as plain buffers.

Fix it by setting the AML length properly.

[1] https://github.com/open-acpica/acpica/commit/3ce09021b677

Link: https://github.com/acpica/acpica/commit/bb546a65fa3e
Signed-off-by: Rong Zhang <i@rong.moe>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/d32f3fdc439e5aa8153a14f5ea979465b3ee87c4.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/psargs.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/acpi/acpica/psargs.c b/drivers/acpi/acpica/psargs.c
index 4643c83..b0f5a11 100644
--- a/drivers/acpi/acpica/psargs.c
+++ b/drivers/acpi/acpica/psargs.c
@@ -760,6 +760,8 @@ static union acpi_parse_object *acpi_ps_get_next_field(st=
ruct acpi_parse_state
=20
 				ASL_CV_CAPTURE_COMMENTS_ONLY(parser_state);
 				arg->named.value.size =3D buffer_length;
+				arg->named.length =3D (u32)ACPI_PTR_DIFF(
+					pkg_end, parser_state->aml);
 				arg->named.data =3D parser_state->aml;
 			}
=20
@@ -933,9 +935,9 @@ acpi_ps_get_next_arg(struct acpi_walk_state *walk_state,
=20
 			/* Fill in bytelist data */
=20
-			arg->common.value.size =3D (u32)
-			    ACPI_PTR_DIFF(parser_state->pkg_end,
-					  parser_state->aml);
+			arg->common.value.size =3D arg->named.length =3D
+				(u32)ACPI_PTR_DIFF(parser_state->pkg_end,
+						   parser_state->aml);
 			arg->named.data =3D parser_state->aml;
=20
 			/* Skip to End of byte data */
