Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918435;
	b=LCppDNi9y6I5eT+skW7D+1J/F7gsGlgFSIruAoygQ7UdZoeoypZ3Rukz0Xnh+eT7FU50
	 kRuVKcqiI+A+7p2WYok2ISiDouGmqoyUuldVl2Smtk1gXU/pvEN4FhxotJe3E79UQ5lAb
	 QkYzxUbTjzrFKY5hKsv8XmpptJ2dSNhQ85KiPIO39L0IeTA4Zt7pbacxiFihdH1tyInbs
	 1e2zL2TR0Qs/KweDz9nYz7MCM7GJNMFmqI+tbSNPvhFPveE9QOOPZIlLTs1aHdtSXCA3C
	 CNdD5q1YURNYdnap3Y+yFVKVlFIHhDslwTDgyR2TZv9HgXJSj/D6p6KKTOjD5Vj8g1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918435;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=SZpA2iVYUwfDRzqOIRy+vFE1cV0vmiYBFdTTRJOrSXQ=;
	b=sqfkx9VWw7YV1T0akc7y4b9/04rBXmXPUx1wSBbs6GviK4c1nRgNk0VYjYblQOl8dmTD
	 O3ky5odRkW8eGe58i5QGHFQusvyrxgugIpuek3Y2V7cra8Q1fRhxVmjDVVb5xVbj1NqlF
	 kX0mxpdageBVwXjVGpnVcoK8Ee/9gV/wjzUbndY3Tv/Lgucun9cWiwiryhMovCAcSn5/8
	 Vm5po9BxcHEY0zmReadsOieGHCSvh7+xu3cPbERRBG0XUUa8wJ9NFnXzu57wk+Uw0q+zc
	 bl839liXQPQsqOo2ZOIrzegFYJY0RZx083aeLiExIOJw60yYyW6boQKzSIlTfJxL8nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FM7l9JTj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=TcTRscgN;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11290606A33B
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11290606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FM7l9JTj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=TcTRscgN
Date: Thu, 10 Dec 2026 16:00:31 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918433;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SZpA2iVYUwfDRzqOIRy+vFE1cV0vmiYBFdTTRJOrSXQ=;
	b=FM7l9JTj6/pbyfIeKU7Lx/RfOcJRRHw4jRVnsxiZsaHjxTjCkmNvyCSWfDt6W8ej5FkGkv
	c1X0p63wbO/v9g2Z3PBjBOKrKRyzuLqgcWWU72QivoOqBwAW893OS8OHsLRDKjfKrSRgUx
	WBU8QaqWPlmTd3ZeA73E98249MdPL+o5JtoL26oD/ciOmYWTM1yW/t1JJ8rWNgmRACbTWl
	qbmH30Fvcf6o9ZTikFtQiH9q31Yc9gcC6iWnRRRx5QSqk+iQlut7oQWLIIadb5gUjsHlbC
	2+/ACVWfNzvdyR9eU40VgWfqdDI7SeYJUxdwODhRlLuNlthARp5sXKgHFZfWJg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918433;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SZpA2iVYUwfDRzqOIRy+vFE1cV0vmiYBFdTTRJOrSXQ=;
	b=TcTRscgNvp/8ygmHmDs/Ga7FsrcKRSfdioV8kFeLadu7quf86Hu9BF/CuXwvjaFHRLIbzH
	u+inj1t7m9wGyjBQ==
From: "thermal-bot for ikaros" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: executer: Add bounds checking
 for PCC field write access
Cc: ikaros <void0red@gmail.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C75a5752bc41966592499a5e206b0ea919abf806c=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C75a5752bc41966592499a5e206b0ea919abf806c=2E17951943?=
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
Message-ID: <179691843156.3153827.8976343523322622273.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     1b595fbd3ee3ef2b2261aeac6d5e391490c3558c
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//1b595fbd3ee3ef2b2261aeac6d5e391490c3558c
Author:        ikaros <void0red@gmail.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:32 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:57 +01:00

ACPICA: executer: Add bounds checking for PCC field write access

Add validation in AcpiExWriteDataToField to ensure that PCC field
writes do not exceed the bounds of the InternalPccBuffer. Check for
a NULL buffer pointer and verify that BaseByteOffset + field byte
length does not exceed Region.Length.

Link: https://github.com/acpica/acpica/commit/1cba59bce8e0
Closes: https://github.com/open-acpica/acpica/issues/1175
Signed-off-by: ikaros <void0red@gmail.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/75a5752bc41966592499a5e206b0ea919abf806c.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/exfield.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/acpi/acpica/exfield.c b/drivers/acpi/acpica/exfield.c
index 6e86759..632fc86 100644
--- a/drivers/acpi/acpica/exfield.c
+++ b/drivers/acpi/acpica/exfield.c
@@ -347,10 +347,28 @@ acpi_ex_write_data_to_field(union acpi_operand_object *=
source_desc,
 		 * implementation will use the offsets specified rather than the name
 		 * of the field. This is considered safer because some firmware tools
 		 * are known to obfiscate named objects.
+		 *
+		 * Ensure the field access does not exceed the bounds of the
+		 * internal_pcc_buffer.
 		 */
 		data_length =3D
 		    (acpi_size)ACPI_ROUND_BITS_UP_TO_BYTES(obj_desc->field.
 							   bit_length);
+
+		if (!obj_desc->field.region_obj->field.internal_pcc_buffer) {
+			return_ACPI_STATUS(AE_AML_NO_OPERAND);
+		}
+
+		if (obj_desc->field.base_byte_offset + data_length >
+		    obj_desc->field.region_obj->region.length) {
+			ACPI_ERROR((
+				AE_INFO,
+				"PCC field at offset %u length %u exceeds region size %u",
+				obj_desc->field.base_byte_offset, data_length,
+				obj_desc->field.region_obj->region.length));
+			return_ACPI_STATUS(AE_AML_BUFFER_LIMIT);
+		}
+
 		memcpy(obj_desc->field.region_obj->field.internal_pcc_buffer +
 		       obj_desc->field.base_byte_offset,
 		       source_desc->buffer.pointer, data_length);
