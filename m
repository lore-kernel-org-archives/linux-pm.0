Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918441;
	b=AigKfbHyJdtstK/dOlVi79pARnr5X4jWY6i21JBXhCKvrJL0lufZwgO3f5BGQ19cjhZL
	 QeI4XPB4OKCFreK5hEVpyhEBsfZOX38vgu/vT2t1kBCBo7UpMFGcA3pJRYpmX+NGxzZch
	 zBJ4B2MuQLi1eoCJXfLwO3xUsiNZcOdMi0FQW58DDFvAS5QviZEFEIVl4txnN0nfo6x1G
	 q8aPwxMNYQTD+cZ0jyksTFU0t2sH16j+W0h9u1rzwWccbhGlQsPjwRMer+n4xUbtggo9m
	 xrJu7dokfzeeDoi6rnKsfF2xVrRpQEP/hErY//zzvD/jrtzQNjLlbWQ5jxLdMx4W68Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918441;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=bERhiE1SNuttb6M1JggGXihNw2GsQsE7QXkvGtk1Ijk=;
	b=yhTM6Rx6Fgl+GAusQoT/+FnMlNNHwzYJ0KJSUfrsY1VAn1UItARTmCiVUIKYZJBGZYIE
	 5J0rMulHakP+fvyEtTcdzvrV9Xwb0CuJ2fFL2Q9SCOpKYuZE1HkMTfgqujj1eFr3QEiQd
	 LoW+KvRQ5863d7StYzwD8IJFhJDaU69einAFr1FKexzs7qYWtZQqAlE9FRqiHeL+ap800
	 zXuVMyZoVOMNfgB2+y9nbgiBW16XS20zgqbFPg51XaImU/hWHYSLNK64g97wpBQCBa3Bw
	 YHmT7PRCPNMACY8cy+bcy2mD9v4QdNKD/hQcv9mqMW1dpFQMzvqPmHLxC9uoYL3+ccg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Z5lLcXV+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NSPg8UlC;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C08606A327
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92C08606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Z5lLcXV+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=NSPg8UlC
Date: Thu, 10 Dec 2026 16:00:37 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918439;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bERhiE1SNuttb6M1JggGXihNw2GsQsE7QXkvGtk1Ijk=;
	b=Z5lLcXV+RBTEx76FsD3OUu0wsn88j1mvN0qkf5nn+Uh4zPHfMgnePHpu7CkBZSbaidIqMX
	aKd0fvOVxlvJzTq6J3evdJpy67zFPtHSSASCNcoY96Ga6bVjAUQ2k4ffHwHstdfRjGVonL
	F3dKcBvIk+r6qP/uIsS795hLHWDLUZ4W5aMNBF8XufieM25f6eutAnK+6ev3+a1KdLLJof
	Thd4dsqNA4hj+iv/+wBCujVOatOF7NmXlZVl7xCQm190q4hZnMcGVU7ffNHHf7y/mtaG18
	ZDe1yL/XOY7i4B5UV5BYaGUGsUr7qZLVl2+lhbvpx0CJ40527YNsdnkdugi+Zg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918439;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bERhiE1SNuttb6M1JggGXihNw2GsQsE7QXkvGtk1Ijk=;
	b=NSPg8UlCc4ZY0DQgbwcq3hpHd1c7R+MnLtkdwFJCKk/dAw8yvtuLiSD3PCyFzGteEqTBL8
	jK//dk9Hn6tzg8Dw==
From: "thermal-bot for ikaros" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: executer: Add bounds checking
 for PCC field read access
Cc: ikaros <void0red@gmail.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Cabf60c5de07dfe3b6736a4a635c36321c36e2724=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Cabf60c5de07dfe3b6736a4a635c36321c36e2724=2E17951943?=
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
Message-ID: <179691843727.3153827.11346000972288745192.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     299330e892787872fdad74a11ca7583b169b74ec
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//299330e892787872fdad74a11ca7583b169b74ec
Author:        ikaros <void0red@gmail.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:29 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:57 +01:00

ACPICA: executer: Add bounds checking for PCC field read access

Add validation in AcpiExReadDataFromField to ensure that PCC field
reads do not exceed the bounds of the InternalPccBuffer. Check for
a NULL buffer pointer and verify that BaseByteOffset + field byte
length does not exceed Region.Length.

Link: https://github.com/acpica/acpica/commit/661d2310fd25
Closes: https://github.com/open-acpica/acpica/issues/1165
Signed-off-by: ikaros <void0red@gmail.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/abf60c5de07dfe3b6736a4a635c36321c36e2724.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/exfield.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/acpica/exfield.c b/drivers/acpi/acpica/exfield.c
index 50317fe..6e86759 100644
--- a/drivers/acpi/acpica/exfield.c
+++ b/drivers/acpi/acpica/exfield.c
@@ -209,12 +209,32 @@ acpi_ex_read_data_from_field(struct acpi_walk_state *wa=
lk_state,
 		ACPI_DEBUG_PRINT((ACPI_DB_BFIELD,
 				  "PCC FieldRead bits %u\n",
 				  obj_desc->field.bit_length));
+		/*
+		 * Ensure the field access does not exceed the bounds of the
+		 * internal_pcc_buffer. The buffer is allocated with the region length,
+		 * so verify that base_byte_offset + field byte length <=3D Region.Length.
+		 */
+		if (!obj_desc->field.region_obj->field.internal_pcc_buffer) {
+			status =3D AE_AML_NO_OPERAND;
+			goto exit;
+		}
=20
+		buffer_length =3D (acpi_size)ACPI_ROUND_BITS_UP_TO_BYTES(
+			obj_desc->field.bit_length);
+		if (obj_desc->field.base_byte_offset + buffer_length >
+		    obj_desc->field.region_obj->region.length) {
+			ACPI_ERROR((
+				AE_INFO,
+				"PCC field at offset %u length %u exceeds region size %u",
+				obj_desc->field.base_byte_offset, buffer_length,
+				obj_desc->field.region_obj->region.length));
+			status =3D AE_AML_BUFFER_LIMIT;
+			goto exit;
+		}
 		memcpy(buffer,
 		       obj_desc->field.region_obj->field.internal_pcc_buffer +
 		       obj_desc->field.base_byte_offset,
-		       (acpi_size)ACPI_ROUND_BITS_UP_TO_BYTES(obj_desc->field.
-							      bit_length));
+		       buffer_length);
=20
 		*ret_buffer_desc =3D buffer_desc;
 		return AE_OK;
