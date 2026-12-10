Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903975;
	b=sNEeeembsrQpmDbgCn6iqfp8rtJRxF082z+dQqdEU0zlpPfRGOI3ajbSHuJeeNd19V5G
	 pMkrntawWULeK3Cu+8KTstpFKId7NFfRFs1khPLq86qlIJx5NxNMZmIUZtrNYhOR9Sanv
	 i4BU0kznRnWQ7u0QG3Ml8URnkGsFRRa8PxsH0IVRTQ5s+5Jdp/WUpOtiSaz3YvJRXrw6U
	 enawjHL/6KXJ8zBfBZA9ey4jg/HipSY7AQCSs17RbbLpRNUkNkOZppA4yettn7oxtQTkc
	 aJPjwODpwo5rsuUnOH0nLq4Ro3kFBm8IqcN4GLb58FQqSjv0XAUOMHcaYue4MCNsWNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903975;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=qAKE0uZz4MQjntwZCGGwTUjbo37SUGSDcWWlgoc482c=;
	b=q2CBuS0Tc7XNqADzXpidlsTknE4+t7avQ8YKseKtTDMwmyD/COwDHr8c+HX9+Mu4nDaI
	 +mTVGJgn18Z0NOKy3JpRtxa0Ra4I2ioPtfNXKLPJi/PtQ2xGI9RP4oQjm3mBLaGqyidL4
	 GR/ske+XQWoAMpqBAqjodg6DlJcZrnRX9B4hYTPwCXsxnXxMdAN3va5lRfH4NvwGAXXvn
	 W+3yASaAB013ap8pX3Ue+8Gje7yE0yQ9N5mWvtG6pyA6B0VDdXZ9E9knQSl6+wEiJ7GHy
	 QIYONy5ilKrfd12KPYONOLaWMLbpocBHNuE5WyFlka8k7JUvsHdczaar2ojmV5WEChA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TDwm62cQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Nr4bVH1k;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 149C0606A325
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 149C0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TDwm62cQ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Nr4bVH1k
Date: Thu, 10 Dec 2026 11:59:30 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903972;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qAKE0uZz4MQjntwZCGGwTUjbo37SUGSDcWWlgoc482c=;
	b=TDwm62cQ8JVvtmoKNBBFwQxGUcPQCCRHhTtSxv3pSXgFXMHQeB7Syz9Kyt7kRhcFmkMrFI
	9VfoNRq8pPuRX4T513UWmIt7kia/Mjy1gpBse2ITPX6U9w9ykLIa/ZV7Ny54KnLPbYpeKj
	POE/eSE5Oy8eIMry3XblFujknZxoheFJZV1/G/oNruWY8/5dGWYsxg44QZFNs8uZKFJ9PH
	JelstZapveEH+YwRF221naocL3yUq8ivsFswkftv6gjT+5/toDyXCQnoRXZxY3KoWYLoYU
	jl8yOX/P48CG/Ww8Cut9WWIKCTk6RSrca4PP5Xds0DvKwXEj30IoIp3vsNe9Bw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903972;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qAKE0uZz4MQjntwZCGGwTUjbo37SUGSDcWWlgoc482c=;
	b=Nr4bVH1kF7y90wT6EghxOBIdM8+j4tiRA55jPvZf52mPs1Op6EI/SaLoymG1FghEvR+1ei
	7cgUdJSXuNWIVbDA==
From: "thermal-bot for Maciej Wieczor-Retman" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: executer: Fix copying PCC
 source buffer data
Cc: "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Cd9d3034be8d2314ffa9829a22ccd14d8bc52ee00=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Cd9d3034be8d2314ffa9829a22ccd14d8bc52ee00=2E17951943?=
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
Message-ID: <179690397070.2286038.2318067976964624253.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     5d2c24ae82fa3ddf7c0aa15976fd120ac455efce
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//5d2c24ae82fa3ddf7c0aa15976fd120ac455efce
Author:        Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:59 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Thu, 26 Nov 2026 14:41:37 +01:00

ACPICA: executer: Fix copying PCC source buffer data

Paths leading up to AcpiExWriteDataToField() group Integer, Buffer and
String together when handling the operand type. In the operand type
union, the integer's value and buffer's pointer share the same space.

One issue can be that the number stored in integer.value is interpreted
as buffer.pointer - which can happen if ACPI_TYPE_INTEGER is the source
operand type. The following code should result in a memory fault as it
will read the value as the address, and won't use the address of the
variable as it should:

    COMD =3D 0x01

Other problem is if SourceDesc->Buffer.Length is smaller than DataLength
- then more data will be read from the source operand than planned. For
example the following ASL code would result in extra data getting read
from BUF0 to COSP:

    Name (BUF0, Buffer (2) {0x01, 0x02})
    COSP =3D BUF0

Fix the first problem by moving the Buffer and BufferLength assignment
before the PCC buffer code path.

Fix the second problem by copying only as much space as the source
operand has. If it has less than the destination just zero-extend the
extra space as similar Field operations do (AcpiExInsertIntoField() for
example).

Link: https://github.com/acpica/acpica/commit/9ea9025e30bd
Fixes: aa6ec56b574d ("ACPICA: ACPI 6.3: add PCC operation region support for =
AML interpreter")
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/d9d3034be8d2314ffa9829a22ccd14d8bc52ee00.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/exfield.c | 63 +++++++++++++++++++---------------
 1 file changed, 36 insertions(+), 27 deletions(-)

diff --git a/drivers/acpi/acpica/exfield.c b/drivers/acpi/acpica/exfield.c
index 632fc86..2199d05 100644
--- a/drivers/acpi/acpica/exfield.c
+++ b/drivers/acpi/acpica/exfield.c
@@ -291,6 +291,7 @@ acpi_ex_write_data_to_field(union acpi_operand_object *so=
urce_desc,
 	acpi_status status;
 	u32 buffer_length;
 	u32 data_length;
+	u32 copy_length;
 	void *buffer;
=20
 	ACPI_FUNCTION_TRACE_PTR(ex_write_data_to_field, obj_desc);
@@ -338,7 +339,34 @@ acpi_ex_write_data_to_field(union acpi_operand_object *s=
ource_desc,
 		    acpi_ex_write_serial_bus(source_desc, obj_desc,
 					     result_desc);
 		return_ACPI_STATUS(status);
-	} else if ((obj_desc->common.type =3D=3D ACPI_TYPE_LOCAL_REGION_FIELD) &&
+	}
+
+	/* Get a pointer to the data to be written */
+
+	switch (source_desc->common.type) {
+	case ACPI_TYPE_INTEGER:
+
+		buffer =3D &source_desc->integer.value;
+		buffer_length =3D sizeof(source_desc->integer.value);
+		break;
+
+	case ACPI_TYPE_BUFFER:
+
+		buffer =3D source_desc->buffer.pointer;
+		buffer_length =3D source_desc->buffer.length;
+		break;
+
+	case ACPI_TYPE_STRING:
+
+		buffer =3D source_desc->string.pointer;
+		buffer_length =3D source_desc->string.length;
+		break;
+
+	default:
+		return_ACPI_STATUS(AE_AML_OPERAND_TYPE);
+	}
+
+	if ((obj_desc->common.type =3D=3D ACPI_TYPE_LOCAL_REGION_FIELD) &&
 		   (obj_desc->field.region_obj->region.space_id =3D=3D
 		    ACPI_ADR_SPACE_PLATFORM_COMM)) {
 		/*
@@ -369,9 +397,15 @@ acpi_ex_write_data_to_field(union acpi_operand_object *s=
ource_desc,
 			return_ACPI_STATUS(AE_AML_BUFFER_LIMIT);
 		}
=20
+		copy_length =3D ACPI_MIN(data_length, buffer_length);
+
+		memset(obj_desc->field.region_obj->field.internal_pcc_buffer +
+			       obj_desc->field.base_byte_offset,
+		       0, data_length);
+
 		memcpy(obj_desc->field.region_obj->field.internal_pcc_buffer +
 		       obj_desc->field.base_byte_offset,
-		       source_desc->buffer.pointer, data_length);
+		       buffer, copy_length);
=20
 		if (MASTER_SUBSPACE_COMMAND(obj_desc->field.base_byte_offset)) {
=20
@@ -391,31 +425,6 @@ acpi_ex_write_data_to_field(union acpi_operand_object *s=
ource_desc,
 		return (AE_OK);
 	}
=20
-	/* Get a pointer to the data to be written */
-
-	switch (source_desc->common.type) {
-	case ACPI_TYPE_INTEGER:
-
-		buffer =3D &source_desc->integer.value;
-		buffer_length =3D sizeof(source_desc->integer.value);
-		break;
-
-	case ACPI_TYPE_BUFFER:
-
-		buffer =3D source_desc->buffer.pointer;
-		buffer_length =3D source_desc->buffer.length;
-		break;
-
-	case ACPI_TYPE_STRING:
-
-		buffer =3D source_desc->string.pointer;
-		buffer_length =3D source_desc->string.length;
-		break;
-
-	default:
-		return_ACPI_STATUS(AE_AML_OPERAND_TYPE);
-	}
-
 	ACPI_DEBUG_PRINT((ACPI_DB_BFIELD,
 			  "FieldWrite [FROM]: Obj %p (%s:%X), Buf %p, ByteLen %X\n",
 			  source_desc,
