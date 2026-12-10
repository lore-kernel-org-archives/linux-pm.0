Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918434;
	b=snB/8saik/NHIB6FTrYhKSFvUhNrjFbtqKJcDM4E7vn9xMGy7WoYngjO70PmoHTzuPH8
	 ziG/aCNk7GSeVmosHH3fYSFeb8EvNefqrjKvPsBxcYl5AH8nxvl3CCuyigRDBN+HXcpkX
	 BaWZKuUFSAiBAkzWHbG0H7U92eJF+63Cd+1X9XrhkCVZdeqUw3CBnNGYKmmOT4rRV3r37
	 t8CPkxfQo9uecjA8xeLADi0pCHLG4dgImmjnB1W3PQiUf2UntuAJcU8bNeNrSgA/l4XKI
	 ASVg2D3zXqd4K9Yb+x12P5ykWeY1FcX3zRmeXcOhQMuhPf987LO/FnkJvqg19vywjFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918434;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=xkKuVyvjr4vG4Zie2oLuR3I+NKqshb4EWESpUlWoBD8=;
	b=qUwRye06oyEkWqs4RTzbd4TJWU8X5dG6sZgeFrJelG+wKVZt5q5AaC879GNCQsWmygMA
	 zmiwZ78tlbs3cf5dJbil/botoxF8P8kBCIwH4+uJllL5YOtEZbqzwOeOxyUxbxIw89w3A
	 IfG4Db2TuKnDJopSy66qbiS2ietCQ0hBdnA0duiSL0IHVaVyw6xgxup3/8EZTVxSLcYLC
	 3gRL5x6Tc+XjglqtYfpCtO4gq3xzQhoCYwyHANYBDPMy0Kk9J4APyEh7mKrb5HS5VYnwT
	 gsI0mToiaj6ROBF+fQUl5vJfH5t2vlQm0HliYdAMcxL7u2283HFMHo4vi34xF0WQeLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fSTfyIca;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qwbVQB5Q;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 668FF606A329
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 668FF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fSTfyIca;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qwbVQB5Q
Date: Thu, 10 Dec 2026 16:00:29 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918431;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xkKuVyvjr4vG4Zie2oLuR3I+NKqshb4EWESpUlWoBD8=;
	b=fSTfyIcayKuJV/Heue/nuiyIWP9OGozkHEn5VLDWzYdIfld6saRwYd/TXBN9614wkEhoMk
	xpSNJW16ZfUxPy0wK//7Ol71lZmEyKBl2j6wh35uN70p3R9W1iFwThVfgnSeBvZSd04sPY
	JQ/Wg+uDXJ370FUxzngw3SL6dxmb6T7wZ+jH/YwyATnVG3BU8CE+6RyLeqb8ybDNTdaCZK
	SqHiVhLkwJMO7Vh/KnBnbg1qsbfH3ExZxUc4K9sN+auvoQh634PTznqke9R9O+ffi+Zv96
	xfYKfjVyTNWasAJSXG0pdL/p7SncyoHQcyYGr1KbnpCSrquPFrubqiamdtet8g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918431;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xkKuVyvjr4vG4Zie2oLuR3I+NKqshb4EWESpUlWoBD8=;
	b=qwbVQB5Q6HaOkJXbsMKXEL13b1UkdFcyPQRhnAalbExrBrqd84GyHvduFym5k9nqNfEpx5
	F+32UjSVXm0rRPAg==
From: "thermal-bot for ikaros" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: tables: Fix
 heap-buffer-overflow in AcpiTbFindTable
Cc: ikaros <void0red@gmail.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C890d6f3dee8413a1fd05d287a0a165e65459be90=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C890d6f3dee8413a1fd05d287a0a165e65459be90=2E17951943?=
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
Message-ID: <179691842960.3153827.5570305469919676920.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     439c28dcfd5743194a3895d704ba4979a487d926
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//439c28dcfd5743194a3895d704ba4979a487d926
Author:        ikaros <void0red@gmail.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:33 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:57 +01:00

ACPICA: tables: Fix heap-buffer-overflow in AcpiTbFindTable

The OEM ID and OEM Table ID string operands passed to AcpiTbFindTable
can be shorter than ACPI_OEM_ID_SIZE (6) and ACPI_OEM_TABLE_ID_SIZE (8).
The unconditional memcpy reads past the string allocation when the input
is too short. Validate string length before memcpy and copy only what
is available, relying on the prior memset to zero-pad the remainder.

Link: https://github.com/acpica/acpica/commit/dfb5b18ef458
Closes: https://github.com/open-acpica/acpica/issues/1179
Signed-off-by: ikaros <void0red@gmail.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/890d6f3dee8413a1fd05d287a0a165e65459be90.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/tbfind.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/acpica/tbfind.c b/drivers/acpi/acpica/tbfind.c
index 60a772c..f36a9b3 100644
--- a/drivers/acpi/acpica/tbfind.c
+++ b/drivers/acpi/acpica/tbfind.c
@@ -57,8 +57,20 @@ acpi_tb_find_table(char *signature,
=20
 	memset(&header, 0, sizeof(struct acpi_table_header));
 	ACPI_COPY_NAMESEG(header.signature, signature);
-	memcpy(header.oem_id, oem_id, ACPI_OEM_ID_SIZE);
-	memcpy(header.oem_table_id, oem_table_id, ACPI_OEM_TABLE_ID_SIZE);
+	if (strlen(oem_id) >=3D ACPI_OEM_ID_SIZE) {
+		memcpy(header.oem_id, oem_id, ACPI_OEM_ID_SIZE);
+	} else {
+		memcpy(header.oem_id, oem_id, strlen(oem_id));
+		/* Remainder is already zeroed by memset above */
+	}
+
+	if (strlen(oem_table_id) >=3D ACPI_OEM_TABLE_ID_SIZE) {
+		memcpy(header.oem_table_id, oem_table_id,
+		       ACPI_OEM_TABLE_ID_SIZE);
+	} else {
+		memcpy(header.oem_table_id, oem_table_id, strlen(oem_table_id));
+		/* Remainder is already zeroed by memset above */
+	}
=20
 	/* Search for the table */
=20
