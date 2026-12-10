Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918438;
	b=mqQ5kgFDnx5ekenmfylkPSLnsoHSfGiRn2y20GlZfZ/ZMCDy9jbNTjP2dZf3Qc+Eqnji
	 E9Q4vMLO2aAYOs4a1uAY3vNMh5MX4tWXVRz8PH9I4a+0Wu6ze+65tyRIxD2Pe5yKNprZe
	 6wp3WCQgNJPk9j1Cyg912YK6q3TmEhMCdFbtYTD9F2i/oCF/TpOtCj2GWuSQPjxX7FzOL
	 BIRRPEYBX6Wsg1LMYlSB2iuXp/v8bRV/Mz4gtnIp8ygWw0EdsxdEOKO9Zh5pzSPyLXeyW
	 L2C00Olr63MXu0u69hLThnNA1Yvukth87IGua3Qe69cqElzlMS7EL2zyx6yAAyNOiVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918438;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=XuKWGmd4YSFEXALqZ0N3kkVzQsOcylvYl3HQ3Zg/8UQ=;
	b=3TlYZrFzVNzpDnE6y4WbJHEV3xltQMhK1O7+SS3JuzOsnJNSmnnhCTLk1JX984vuYZP1
	 LY6uzfyupEfj9g7+TscV1odU7e/+1uA6FmAsCRb6qykTXxVB17zuF1bTewfVq43Km1CGC
	 nOwjntVnoVRf4Xy/ivkilub+GsWC9SxDZJvtz3qdVg8QPI9WxCc/shlcq/cYeMfb3KXbW
	 jmWHeazwiV2hyKjOKDuCGGbjp9dqxB0vkUKJ0zG6Z5ugXhdIOz/DMcZh8yrv00GPrVzjC
	 fH/I0wmkCi80dTlKqGNnGbni4P2PWVlGKeLCTwI/cBRtHBvpbrxTyYSR3sjuysgpCew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=e1oEDXu3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=dybEkDXH;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20CD0606A325
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20CD0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=e1oEDXu3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=dybEkDXH
Date: Thu, 10 Dec 2026 16:00:33 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918436;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XuKWGmd4YSFEXALqZ0N3kkVzQsOcylvYl3HQ3Zg/8UQ=;
	b=e1oEDXu3DMH0WLSjKg2i+IPfuvlJmU5DNdR/w23hQs0GOZkXPygMjVRob9mYid/BRHm9wq
	6qCTGJtiJUNcjAGO5K4f1IeDPinHG8BWy1VJfwSO1fHOzwR/hFpYazXh7bxyQEiWCQfoq7
	TUP4ZL+6Izs5aZRdqmbMq6ffPrB9E+ZO6Suq2RyUur8VPvpYYPXJfCTOcHcNpAkuMx5QGJ
	W+FqgTqrhsOqrctF0sSJHVv6IQtrTb1kFJ8FM/9HpcxBM0MBZVFhm5o4nDlMs+wGPymPTs
	wqIzMKxyu5YamaYDiD2WHMIe/jNwsjzPyWRGxCacvbk7Afrasuq0AOHWauLltw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918436;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XuKWGmd4YSFEXALqZ0N3kkVzQsOcylvYl3HQ3Zg/8UQ=;
	b=dybEkDXHxWtot+v6HBi91mO1RfRN+dX8YWwFukCtAi8IZQkZ8LjwqZ6G7TAzhKscBY5WZh
	9LmPwXtf6ju3WmCw==
From: "thermal-bot for ikaros" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: Improve error handling in table
 loading process
Cc: ikaros <void0red@gmail.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C90c95493e67bb2379dd26cb3dfad8e72ee36788a=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C90c95493e67bb2379dd26cb3dfad8e72ee36788a=2E17951943?=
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
Message-ID: <179691843344.3153827.6470944055948853276.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     b167f41729dfcdef067a3a1adabd774b1181e8fd
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//b167f41729dfcdef067a3a1adabd774b1181e8fd
Author:        ikaros <void0red@gmail.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:31 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:57 +01:00

ACPICA: Improve error handling in table loading process

The AML Load operator can install a table that acpi_tb_load_table()
then fails to load. In that case acpi_tb_install_and_load_table()
returns an error but leaves the table descriptor in
acpi_gbl_root_table_list. acpi_ex_load_op() then frees the table
buffer, so the descriptor still points to freed memory. Later users of
the table list access the freed table. For example,
acpi_tb_terminate() does when it uninstalls all tables.

When loading fails, uninstall the table in
acpi_tb_install_and_load_table(). For internally allocated tables this
also frees the table buffer, so acpi_ex_load_op() must stop freeing it.

Link: https://github.com/acpica/acpica/commit/d243755c4750
Closes: https://github.com/open-acpica/acpica/issues/1173
Signed-off-by: ikaros <void0red@gmail.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/90c95493e67bb2379dd26cb3dfad8e72ee36788a.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/exconfig.c |  9 ++++++---
 drivers/acpi/acpica/tbdata.c   |  6 ++++++
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/acpi/acpica/exconfig.c b/drivers/acpi/acpica/exconfig.c
index da39d57..cb2eed5 100644
--- a/drivers/acpi/acpica/exconfig.c
+++ b/drivers/acpi/acpica/exconfig.c
@@ -461,9 +461,12 @@ acpi_ex_load_op(union acpi_operand_object *obj_desc,
 	acpi_ex_enter_interpreter();
 	if (ACPI_FAILURE(status)) {
=20
-		/* Delete allocated table buffer */
-
-		ACPI_FREE(table);
+		/*
+		 * Table buffer is already freed by acpi_tb_uninstall_table
+		 * in acpi_tb_install_and_load_table if installation succeeded,
+		 * or by acpi_tb_uninstall_table in acpi_tb_install_standard_table
+		 * if verification failed after partial setup.
+		 */
 		return_ACPI_STATUS(status);
 	}
=20
diff --git a/drivers/acpi/acpica/tbdata.c b/drivers/acpi/acpica/tbdata.c
index 144f150..8185c6f 100644
--- a/drivers/acpi/acpica/tbdata.c
+++ b/drivers/acpi/acpica/tbdata.c
@@ -1019,6 +1019,12 @@ acpi_tb_install_and_load_table(acpi_physical_address a=
ddress,
 	}
=20
 	status =3D acpi_tb_load_table(i, acpi_gbl_root_node);
+	if (ACPI_FAILURE(status)) {
+		/* Table was installed but not loaded, uninstall to clean up */
+
+		acpi_tb_uninstall_table(&acpi_gbl_root_table_list.tables[i]);
+		goto exit;
+	}
=20
 exit:
 	*table_index =3D i;
