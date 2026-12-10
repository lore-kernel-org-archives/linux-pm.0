Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903978;
	b=HOxpBoAnHbF88ccFW/9wS+IW7Qmk0+Rm281ZEG5ODd8o+fnGClmLwk7pxNZkh68MEHfu
	 7PZDjeX39kEuua96S9n6miLIUWdiYrOqYWsn2s6KBlw3L2NDNwJlLyDqblIPq5LmWXByA
	 zkdkskzjBYAS+WZ4q4X2/dQB343f+ObIbTHgZqXwEvmCHGI+6QiHbi14h1nVbhZJoYMWV
	 s2p8Zc+kO9OG1hIGWp0uurqaLvfYVAsktufRFubn5lxMEcixvni2ozTzoh8b69pu/8mFn
	 +BDoeh59XEWH1pJx68Esq4nc7c1dtPSQ3AtpBX0/TPNmox/4Iew6/RPelUxfgi9DrHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903978;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=CXM1vi5wC6GcrWkB7xKX0R6ecnBKC2XLDd3wOVyWxkU=;
	b=sX31V53ZDkPw+5gqt0orxeAZwZ7E4tw0DVwOypeS6PWtvDwASrZ9M2BrijimX1KWZqMo
	 OLT1fSjrwWCRhe6RbX+1dDpiVHw+Tq/XDCJdDALQ0XDq67nKpkVUtpWRzK/CTgidJ8khL
	 p4E+nkh1Ln/4eZC1bKGAOtOn1W27RssUp8VeKYKYDs1ytW/OSRB8c5JpLK0FEYjpNB75W
	 OF8mdTxBUV/k2eNqrwEvhbQposhbopCoZT6F6CST0xvz8GsS/6+vdyMB5B543YoQnTXAB
	 UUu8yxQ8n7643kPr5DkRxrC2G8slt69xFbO2AUPYhB39t9LDaEChVjsDBfCZg5RLFVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2LVuuh3d;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="9r/Fh4ev";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 405CE606A680
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 405CE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=2LVuuh3d;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=9r/Fh4ev
Date: Thu, 10 Dec 2026 11:59:32 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903974;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CXM1vi5wC6GcrWkB7xKX0R6ecnBKC2XLDd3wOVyWxkU=;
	b=2LVuuh3dfOqnLOPoOskJaQIswCPosEegMxoOZK9JHIifzPD/e3a8wslKnYNSW7uINpZTba
	T//tIREL448qPn2x3cu7DedwnF3mbkm50n5qoW5gtX8H3qU4Y+i/5oUQIPOPhsUnmD9kWv
	lQAulX3Yh1jldd48wzUYI6slZb0de28OB9vKAbL0iDMRY4XKt8wOWo6xUQ6zTSEssoCg9R
	svOgS7HQJOzs6iYw6RucG9dpWnGNKbXdjfi3geaXpOeFw2qpXcwYdeEL137145uxqSZj8p
	dbDXWLCp+3Ej/wKQjlG+sBg1AhrfvDyVODuVzGfve9jDat1ZZCXc7ky9C/IDew==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903974;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CXM1vi5wC6GcrWkB7xKX0R6ecnBKC2XLDd3wOVyWxkU=;
	b=9r/Fh4evkhHywfLS9Q3E+rT0g3nxiqNuKf3rli/wSZ8VQyRFHWiyFwG7zaipo01hBTcJhj
	DrIVYWkqhwCQ7yAg==
From: "thermal-bot for Maciej Wieczor-Retman" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: tables: Fix global table read
 missing mutex
Cc: "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C975f81fd5d85c44c41e289d2a7ce29497d98bdf1=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C975f81fd5d85c44c41e289d2a7ce29497d98bdf1=2E17951943?=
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
Message-ID: <179690397235.2286038.10885638016395260049.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     8bb664f2a645ab0b2dcf35cce49bed37ef38d1b5
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//8bb664f2a645ab0b2dcf35cce49bed37ef38d1b5
Author:        Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:58 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Thu, 26 Nov 2026 14:41:37 +01:00

ACPICA: tables: Fix global table read missing mutex

Reading AcpiGbl_RootTableList.Tables[].OwnerId without holding an
appropriate mutex can lead to races if anything modified the table after
the read.

Use a helper specifically dedicated to reading the OwnerId.

Link: https://github.com/acpica/acpica/commit/ef7cf3f3def2
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/975f81fd5d85c44c41e289d2a7ce29497d98bdf1.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/tbdata.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/acpica/tbdata.c b/drivers/acpi/acpica/tbdata.c
index 1cf0a46..94ac355 100644
--- a/drivers/acpi/acpica/tbdata.c
+++ b/drivers/acpi/acpica/tbdata.c
@@ -1059,6 +1059,7 @@ acpi_status acpi_tb_unload_table(u32 table_index)
 {
 	acpi_status status =3D AE_OK;
 	struct acpi_table_header *table;
+	acpi_owner_id ACPI_UNUSED_VAR owner_id;
=20
 	ACPI_FUNCTION_TRACE(tb_unload_table);
=20
@@ -1074,8 +1075,8 @@ acpi_status acpi_tb_unload_table(u32 table_index)
 	 * If any matching GPE is currently dispatching, AE_ABORT_METHOD is
 	 * returned and the unload cannot proceed.
 	 */
-	status =3D acpi_ev_clear_gpe_dispatch_by_owner(
-		acpi_gbl_root_table_list.tables[table_index].owner_id);
+	acpi_tb_get_owner_id(table_index, &owner_id);
+	status =3D acpi_ev_clear_gpe_dispatch_by_owner(owner_id);
 	if (ACPI_FAILURE(status)) {
 		return_ACPI_STATUS(status);
 	}
