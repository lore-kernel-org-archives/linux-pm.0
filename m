Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903979;
	b=JGRbY9M20NEY2JMBUn63sd1+Fi0n7hBJLHA7U73E0Jn8C8ZQQHXDqgJfD8ul1gTNh5zy
	 HCneXGdACe6HPiDC+jPOGniop0HD3jLhCUCfVbe1HaptEIXhyISrlLnGBJh9Hs9uDGvcB
	 fCEWwnh96X5ma8tDtTc2q/ufvCs5duY9inX3LykRIp7/umdA+/AknFcvjZuTQMIEBDDXb
	 hAyV4qfVjgCaHh1S6m9VIwf8szpGuFwmVFEcgONC7Gjn5G4bemjPPwoQMysQc9QKNw3d7
	 tB+ItOIq8mNulroa76MxRtk+DrYnBDFaaARhRn6tDHA7+/AkdgHKz2xeALyFP3hs3vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903979;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=87PKtbkTIILhqQVLK0Rgo3sP9xHwLT1jdr5+FNHxASo=;
	b=5jINLiFfSHI1EXkDukQQWQSVHORG+Wilv7DCHNXVD7QYqdO6wN/YI+zMM0VaZ4GMAhx2
	 D6aZRZ5Nx+1Ltiw2ldEzhWdSZVae5eS/4mJIXWHolF/uMWS7t/S9DOYTUrfT5zp24mxZl
	 JwiQqP9HRAbufmmdwA5EtI8d/wQFkl6qEWjztzwtMGvqK55FdNb0H4muZwtjJSiK2T8y0
	 eGqE2vISjQJKJ041ho8UMBTiGvT5i8wv87Dwc5Y1eV0CHdUOXp5finJ1KvHTEFyvRgnQ6
	 V92Lt17A9cuwUub5QJvRabIG57WUnCD5Kc8YpeQUW46DVRj7u/GzfTtttZuGJTo+dfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PEN8GPJU;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NtYpGppG;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4103A606A681
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4103A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=PEN8GPJU;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NtYpGppG
Date: Thu, 10 Dec 2026 11:59:33 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903975;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=87PKtbkTIILhqQVLK0Rgo3sP9xHwLT1jdr5+FNHxASo=;
	b=PEN8GPJUn//3iZu74oO+y4jGGlo/mkhfHTK+PTl22Cpdce0zYF0jS0ONQtsHYJgvRkcnBL
	0+ZbEsLsXWLm/GCaMNMZ509iR9SiN5sQt4BlLjV9kIM8VBMlay4LaUNE0BWBGP6TmPLWJy
	yWAnQQcxhD0sDrs6sJXzy3deitDfgJ4vMY2DBHIqAAIlpio/iRV1DqqEjpt0Rcd/WTxEUj
	Inbe91tnqnguSyYNFAJ9gwiBN3L60lKREjJMIoUFnCDAp6NmJppymPNmTyNhrHUWep5/AL
	c6b16uuSQbyYJSEPR+oaU+DiEbGPBUpJgMBtk5cSMUstGvikft1Nh6JECy1/pw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903975;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=87PKtbkTIILhqQVLK0Rgo3sP9xHwLT1jdr5+FNHxASo=;
	b=NtYpGppGnt+3yGd0VuafEkKEnGcZraZS02H4J+Ye+QCJxTJmLs6qJuYMo0lIfuYXcGjczl
	6MeuSRJfshxwJaDg==
From: "thermal-bot for Maciej Wieczor-Retman" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: tables: Fix wrong table unload
 and notify call order
Cc: "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C9a12259c1955e0d1bbf864ba179366dee0e40eb3=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C9a12259c1955e0d1bbf864ba179366dee0e40eb3=2E17951943?=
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
Message-ID: <179690397399.2286038.2659733167373524431.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     64524550adc4fef88ca0ec9855734dfbf0bfafad
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//64524550adc4fef88ca0ec9855734dfbf0bfafad
Author:        Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:57 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Thu, 26 Nov 2026 14:41:37 +01:00

ACPICA: tables: Fix wrong table unload and notify call order

Newly added cleanup - AcpiEvClearGpeDispatchByOwner() - was ordered in
such a manner that if the clear gpe dispatch call failed it would leave
GPEs still enabled but the host would get notified that the table is
unloaded already.

Simply reorder the code blocks so that notifying the host happens last,
after the GPE dispatch cleanup.

Link: https://github.com/acpica/acpica/commit/b97317a4ef0c
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/9a12259c1955e0d1bbf864ba179366dee0e40eb3.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/tbdata.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/acpi/acpica/tbdata.c b/drivers/acpi/acpica/tbdata.c
index c756d34..1cf0a46 100644
--- a/drivers/acpi/acpica/tbdata.c
+++ b/drivers/acpi/acpica/tbdata.c
@@ -1068,13 +1068,6 @@ acpi_status acpi_tb_unload_table(u32 table_index)
 		return_ACPI_STATUS(AE_NOT_EXIST);
 	}
=20
-	/* Invoke table handler */
-
-	status =3D acpi_get_table_by_index(table_index, &table);
-	if (ACPI_SUCCESS(status)) {
-		acpi_tb_notify_table(ACPI_TABLE_EVENT_UNLOAD, table);
-	}
-
 #if (!ACPI_REDUCED_HARDWARE)
 	/*
 	 * Clear GPE dispatch for methods owned by the table being unloaded.
@@ -1088,6 +1081,13 @@ acpi_status acpi_tb_unload_table(u32 table_index)
 	}
 #endif /* !ACPI_REDUCED_HARDWARE */
=20
+	/* Invoke table handler */
+
+	status =3D acpi_get_table_by_index(table_index, &table);
+	if (ACPI_SUCCESS(status)) {
+		acpi_tb_notify_table(ACPI_TABLE_EVENT_UNLOAD, table);
+	}
+
 	/* Delete the portion of the namespace owned by this table */
=20
 	status =3D acpi_tb_delete_namespace_by_owner(table_index);
