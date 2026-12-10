Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903996;
	b=dnLXCosiHXqDKn2E66D+rp+rOUSlQHswTMtA1Xj4dr1K7+Yjg00skqTD+GNAR61+4KLq
	 A75M8KYBJuf7OBdkDMYeFDgpR7k6O/0noXlxoeDoF+BjQaDA3+abhBydSyK594V9kQ0LO
	 TsrV4G3NxCqnzRGRgByLyQ3KxOotYmrNU6c3V5ifpBqnKzu2IRcfAfQCkr7nJl+7y4LOI
	 y4tFztxDPNXfc4QpomO+qzxRZJct8wrA3iHlxlnqG03t8PjiicdTgQCxoKW1ZtqAxFnHd
	 naXBxvmjuJ+hnR5U3K6B4NXuWWGDn4tHbX69skpPnhPEi75FnAb2R630eVmPaL2WwqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903996;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Sowe6X+MT48/+daZaVOmRYq74hw+eWMK/uUJf5tJ2n8=;
	b=tWz/Zzr6B6JdH9fcOu/3PcQslSPYBLikWd+5oOMjDa5yOayUfoThxqWihiZ20IxnBLvr
	 EAgysqgbgwQmVjOufTgbgcc5ee3HCmm1Vsym2gsr/R1Ff1cOVVJQZ7qpqCmZNURZ+12Dv
	 8eotLwU5XZaZJ/AVKfPaGKYupQvIeNdwWjBGa+8foLT5JlFH/uergS7f7iEQEVAkuR+GR
	 QX4DLDvhDBr9Z9QgoBJrm3YMhG4eJcpPdbF+wKyRM6Hu+yKMoi/eOmtyaFcxAIdwCVBRk
	 BcXWfOS+XpeAm5XNa3UWIa+Ksl3phXJFT/iKL97zLy6UabL0dvYq8bKP2ScVcYIxpjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RtluvG87;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="/clcCgtX";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075B5606A336
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 075B5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RtluvG87;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=/clcCgtX
Date: Thu, 10 Dec 2026 11:59:52 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903994;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Sowe6X+MT48/+daZaVOmRYq74hw+eWMK/uUJf5tJ2n8=;
	b=RtluvG87Za/aw8NfQWJQO2dfpdMMBJ9c3NFmZSWuom8OHEhc+ZCJCJT3DL7jpmSgYQiWuT
	iF827ZGHDh3DsqgCIlDY1BnSHfaxmIDNCSKXZ3UucGC8FtHFDYNqfGSkX7sxqVs+2ZBHOE
	J6ey6H+nx7grtaK5ctvLw2oLT8jgqh2Dlx1tTBpXO0h9+UlJ/gt/vU940bbmjyVDE9+AIW
	yCSda9xsfl9hW9TZCoCkx2nUOFHLg7dfax82Y7wBoig/Hzs27B4utxLK1w7NDaasOdzuCk
	3wZjljfQXGI7DCOt5SnEzZs/k4WNTeErkUxFvP0unWxmQV56SKI1qsMNmXdEzQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903994;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Sowe6X+MT48/+daZaVOmRYq74hw+eWMK/uUJf5tJ2n8=;
	b=/clcCgtXmTBYqJt618VgTn9k8C/FqZcNPXE2rVsq9jP5qP3oedewa6qOvZ9KELid7Zf2Hz
	SAvQJf0xO1KlPRAQ==
From: "thermal-bot for Pawel Chmielewski" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: tables: Fix table buffer leak
 when Load fails verification
Cc: Pawel Chmielewski <pawel.chmielewski@linux.intel.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C9a8c8831757087b3a9b9e0296677a0caf10678aa=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C9a8c8831757087b3a9b9e0296677a0caf10678aa=2E17951943?=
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
Message-ID: <179690399292.2286038.785447969857510380.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     36be53d3badc9a391cc5b729a103874ec0873794
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//36be53d3badc9a391cc5b729a103874ec0873794
Author:        Pawel Chmielewski <pawel.chmielewski@linux.intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:49 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:59 +01:00

ACPICA: tables: Fix table buffer leak when Load fails verification

Commit "Improve error handling in table loading process to ensure proper
cleanup on failure" removed the ACPI_FREE of the table buffer from the
error path of AcpiExLoadOp, assuming lower layers always release it.
That holds only when the table was installed and AcpiTbLoadTable failed.

If AcpiTbVerifyTempTable fails in AcpiTbInstallStandardTable (e.g.
AE_ALREADY_EXISTS when the table is already loaded), the error path
calls AcpiTbReleaseTempTable, which is a no-op for
ACPI_TABLE_ORIGIN_INTERNAL_VIRTUAL. The buffer allocated by the Load
operator leaks on every failed Load.

Make AcpiTbInstallAndLoadTable always consume an INTERNAL_VIRTUAL
table and free it when AcpiTbInstallStandardTable fails. Document
this in the function header and fix the comment in AcpiExLoadOp.
Verified with acpiexec by executing Load twice on the same SSDT buffer.

Link: https://github.com/acpica/acpica/commit/bc6a09d20be6
Signed-off-by: Pawel Chmielewski <pawel.chmielewski@linux.intel.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/9a8c8831757087b3a9b9e0296677a0caf10678aa.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/exconfig.c |  8 ++------
 drivers/acpi/acpica/tbdata.c   | 12 +++++++++++-
 2 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/acpi/acpica/exconfig.c b/drivers/acpi/acpica/exconfig.c
index cb2eed5..2354755 100644
--- a/drivers/acpi/acpica/exconfig.c
+++ b/drivers/acpi/acpica/exconfig.c
@@ -461,12 +461,8 @@ acpi_ex_load_op(union acpi_operand_object *obj_desc,
 	acpi_ex_enter_interpreter();
 	if (ACPI_FAILURE(status)) {
=20
-		/*
-		 * Table buffer is already freed by acpi_tb_uninstall_table
-		 * in acpi_tb_install_and_load_table if installation succeeded,
-		 * or by acpi_tb_uninstall_table in acpi_tb_install_standard_table
-		 * if verification failed after partial setup.
-		 */
+		/* Table buffer is already freed by acpi_tb_install_and_load_table */
+
 		return_ACPI_STATUS(status);
 	}
=20
diff --git a/drivers/acpi/acpica/tbdata.c b/drivers/acpi/acpica/tbdata.c
index 8185c6f..c756d34 100644
--- a/drivers/acpi/acpica/tbdata.c
+++ b/drivers/acpi/acpica/tbdata.c
@@ -995,7 +995,9 @@ acpi_tb_load_table(u32 table_index, struct acpi_namespace=
_node *parent_node)
  *
  * RETURN:      Status
  *
- * DESCRIPTION: Install and load an ACPI table
+ * DESCRIPTION: Install and load an ACPI table. An internally allocated
+ *              table (ACPI_TABLE_ORIGIN_INTERNAL_VIRTUAL) is always consume=
d,
+ *              on failure it is freed here.
  *
  ***************************************************************************=
***/
=20
@@ -1015,6 +1017,14 @@ acpi_tb_install_and_load_table(acpi_physical_address a=
ddress,
 	status =3D acpi_tb_install_standard_table(address, flags, table, TRUE,
 						override, &i);
 	if (ACPI_FAILURE(status)) {
+		/*
+		 * Table was not installed (e.g. it is a duplicate or failed
+		 * verification), so nobody else will free an internal buffer
+		 */
+		if ((flags & ACPI_TABLE_ORIGIN_MASK) =3D=3D
+		    ACPI_TABLE_ORIGIN_INTERNAL_VIRTUAL) {
+			ACPI_FREE(table);
+		}
 		goto exit;
 	}
=20
