Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903972;
	b=FwYVpevcseSO1QqWB+sqHsciRJwAKTrheg1hCA6MV3f2TbiFwcMAClQb7eka/hosCOY2
	 KeTBOABSO+ZbsRs1QsO/CgICpVs0fBbxCAmCroOpzBR3xsTlmoYHBXCddgOElUySudDNT
	 eIjd5XJtzy4M0rK+XL+yR4z4ANbRgMv8Ov9QJxPFvQiVr3sjffTGITPmoKtp/aOON50Ao
	 rZtBTEHqaEqx4W0aOU5gGhhyDsUw96CSis4wmwkw334gTir2BL6TpdLTGJ/b6ZiuI/hFk
	 rCHJip6anvLq6WaJkYUNTzEqapj39MIH4Q9sDXeCm7v08BqOQQRHvzhAihFsBjajQzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903972;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=F3MvFrvEev4Efx4NXkfXOM2cof7w7EWZkU7mzTEXum0=;
	b=YA+4sKSbw7QEiWeCjQGZ/Ub09apcYwBoH6IYaM0bQFBeD1qCNcifXEQiBQRgySeclg8N
	 bPn5Me3pA4kXwxBrClpM+IKAHJDy/OFMxOMRJPR9IrRBcSEUeVoGYeDLWmK7yb6oG0Q1S
	 xPNnke52FXzsBJOljzY4sxM5juHVKpZ65AkOQlHDjfugYPBpXrTwPAqCFjfgV8A9IiqpH
	 MvUeU2ShtlSPr9OjZUqOfLXy5fims/v7QBchw98yqMra4AmCmdochPnklPs72sK5dYf3L
	 XP73eYtLu+HocYN6QqD6en0eOCG0Y2Zteho/00Vn9rXIkyZXhzqfBLDDO+UX1PVa2rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MlZNqNJ4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qqsGUx0H;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A3F606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71A3F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MlZNqNJ4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qqsGUx0H
Date: Thu, 10 Dec 2026 11:59:29 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903970;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F3MvFrvEev4Efx4NXkfXOM2cof7w7EWZkU7mzTEXum0=;
	b=MlZNqNJ4IwoDF/QtB7HaQP8ygy3qoGnfpxOeBbNK0oi0/N9xj4SZXnhSfjwG04J8YY3oWz
	TmHQx/P611q4MaCWlVXN2Xd7u83OZYUVijrpbQQbmoY6nyLwTljW/XIZcDBiwKL+Ca0t3A
	zrmBc3gE2N6bpGJh5wMdRPwhnL3MIUQMIvb7s8KGFOQLGszvD8WCqpFiAN07UK7vuZUiYz
	qAQyA13iBaKLP5fGjv8r1EsSDH4Q48fw2KAaleNvPOuOkjWeE47+Er12v9BQqfzgWtn0GV
	hfdhf6FQ+XGvErUGdiuysWT/zorEAgPbteJ17oraY/z3Gi8lzFgB1zAtxJODfw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903970;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=F3MvFrvEev4Efx4NXkfXOM2cof7w7EWZkU7mzTEXum0=;
	b=qqsGUx0H0w7I75S1BqD7yEyhXiADljEZfze+zA36W1JXnEw9L3qOIf0+CctGGb5Xrz6rg5
	a7j7vy3RUT9sqTCw==
From: "thermal-bot for Maciej Wieczor-Retman" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: dispatcher: Fix zero size
 non-NULL PCC buffer pointer
Cc: "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C2747c1067c076700bb55a4e9f76a30905ce400ed=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C2747c1067c076700bb55a4e9f76a30905ce400ed=2E17951943?=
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
Message-ID: <179690396917.2286038.7218870912342951531.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     4f3610c40196693b13b6fd5bb99b17d81b8b5223
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//4f3610c40196693b13b6fd5bb99b17d81b8b5223
Author:        Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:19:00 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Thu, 26 Nov 2026 14:41:37 +01:00

ACPICA: dispatcher: Fix zero size non-NULL PCC buffer pointer

Zero sized PCC buffers still get allocated, so they pass the null checks
and can cause writes to unallocated memory.

Skip the allocation if the region length is zero or the
AOPOBJ_DATA_VALID flag is not set as otherwise the disassembler will
emit warnings on every PCC Field().

Link: https://github.com/acpica/acpica/commit/0f58983617c2
Fixes: aa6ec56b574d ("ACPICA: ACPI 6.3: add PCC operation region support for =
AML interpreter")
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/2747c1067c076700bb55a4e9f76a30905ce400ed.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/dsfield.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/acpi/acpica/dsfield.c b/drivers/acpi/acpica/dsfield.c
index 5d0dfe4..d091453 100644
--- a/drivers/acpi/acpica/dsfield.c
+++ b/drivers/acpi/acpica/dsfield.c
@@ -530,6 +530,18 @@ acpi_ds_create_field(union acpi_parse_object *op,
 	if (info.region_node->object->region.space_id =3D=3D
 	    ACPI_ADR_SPACE_PLATFORM_COMM &&
 	    !region_node->object->field.internal_pcc_buffer) {
+		/*
+	   * If AOPOBJ_DATA_VALID flag is not set the region operands is not
+	   * evaluated (e.g. disassembler), nothing to allocate.
+	   * Also avoid a zero-size allocation which may yield a non-NULL pointer
+	   */
+
+		if (!(info.region_node->object->common.flags &
+		      AOPOBJ_DATA_VALID) ||
+		    (!info.region_node->object->region.length)) {
+			return_ACPI_STATUS(AE_OK);
+		}
+
 		region_node->object->field.internal_pcc_buffer =3D
 		    ACPI_ALLOCATE_ZEROED(info.region_node->object->region.
 					 length);
