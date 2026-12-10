Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918412;
	b=r8BHwoxbH0zkHWZJaC5tWtzvBIFF7X5PR9k2Iui94sf0oqjj/qNT8VykRb5l6b7j2JGj
	 gOiXRqpYrjkeHlsaZv2FNSZ1vGxYgHj3T+zSn3O4dT5YCLfJYuAQFd+w1+U4eaj33bWfL
	 UyefwlMOec1uCTQ9h0DDevDhJryqOUWLpkWA+NZaPmmLSYWtQRZnfhV6E8yfk/GXeLSjz
	 xNmacIgYgPHXTaT5eU5NXNb5Dwa3AnYwJXRpAJ3237s4hAIHc6Vlz38R5SGFHHwDMiTg/
	 XPTUneabEEKhqRdh+heyjertavc73fKFfT5nbGm+Vq0sjyJQQp8uI4xym2jjbRwaDUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918412;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Rw4uKj5SMfB5cH7wfFij3M75879H12BBvKFMQ3dALDs=;
	b=aE4iKcDahwL3Ag6hE+lusHFnjLbVov/+/DOkL7IkUeN7NqoFO2Sztz6LXW0IW/owtONC
	 F2eBFFCvMjS5P7jCEpq4ZhYDF3agu6I6W2OILmQCMbY79Wb4xHT0UL5QqeIk8gJ04oA6g
	 fDAEB2rOt8RXtZqEDaBkpuGYDvCgvQ1Y2S5/ZalLr+eReR5i/ITygIUNGq5wEqk414RoC
	 wtuF6O6I5rwerzG+h5V+43sP9arEm9dJgXBnaEaM/sLEB1gHwbW6iIcV8/r/NGMcJxJfO
	 UAhVUWFx6xywDyLUd+regDswXUyxN+yx+T0eTuxB2ZoBMD4uoojI+l7DOu2gSvA+bsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RQ9hNbXF;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UlvwKtQq;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA705606A33A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA705606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=RQ9hNbXF;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=UlvwKtQq
Date: Thu, 10 Dec 2026 16:00:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918409;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Rw4uKj5SMfB5cH7wfFij3M75879H12BBvKFMQ3dALDs=;
	b=RQ9hNbXFqqT6LOdJyyQrJzSJvIlbon4+bydSvYQhfzSNSgss6UEsHQus00I4ZzhgVvq9iP
	ia2jllZhxaX8WkXOtN5k7esWw7AJ8mS7mFTvldIU2Xvgyd16TIVef5t8PuDu8nQ5SH2KT7
	rGX1NXY7AZINDD6uYT0TdKV9q9ptQja9mzLF2klyAWzroM9pF8iWAFij7eMiY/8SEXMmTw
	lWXsJe/pu7vpZenb5NKcHjqJL488MCcazVPomzT48B2hsUR9w5E99loQ0BQ0UGig9RMpOR
	I3hcIqgcx/beDg9e/w2WCaA8BQ7s+186jYvIVTvyQiWSgNfE55541U1pgPHdIw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918409;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Rw4uKj5SMfB5cH7wfFij3M75879H12BBvKFMQ3dALDs=;
	b=UlvwKtQqUTDBp8LC6BosBzNEehqjb24vbcxVc3jvTO/HaLB5eWr29nIE2wSWFi3zEvl3kp
	E55bTjQbzguVIRCw==
From: "thermal-bot for Pawel Chmielewski" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: iASL: Complete KEYP support
Cc: Pawel Chmielewski <pawel.chmielewski@intel.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C1dab489b46ff26fe5464571906682ac15ffdd571=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C1dab489b46ff26fe5464571906682ac15ffdd571=2E17951943?=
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
Message-ID: <179691840753.3153827.17271812878038284384.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     246cddf813a4ff8bd11a726de14453ddd92ea3e1
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//246cddf813a4ff8bd11a726de14453ddd92ea3e1
Author:        Pawel Chmielewski <pawel.chmielewski@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:44 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:58 +01:00

ACPICA: iASL: Complete KEYP support

Add the iASL disassembler, table compiler, and template support for the
KEYP (Key Programming Interface for Root Complex Integrity and Data
Encryption) table.

Add the KEYP entry to the supported-tables list and introduce an
ACPI_DMT_KEYP opcode so the subtable Type field decodes to a name.

Link: https://github.com/acpica/acpica/commit/39bcadc69364
Link: https://github.com/open-acpica/acpica/pull/1204
Signed-off-by: Pawel Chmielewski <pawel.chmielewski@intel.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/1dab489b46ff26fe5464571906682ac15ffdd571.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 include/acpi/actbl2.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/acpi/actbl2.h b/include/acpi/actbl2.h
index 3f6e093..9af7c51 100644
--- a/include/acpi/actbl2.h
+++ b/include/acpi/actbl2.h
@@ -1177,6 +1177,7 @@ struct acpi_keyp_common_header {
=20
 enum acpi_keyp_type {
 	ACPI_KEYP_TYPE_CONFIG_UNIT =3D 0,
+	ACPI_KEYP_TYPE_RESERVED =3D 1,
 };
=20
 /* Root Port Information Structure */
@@ -1206,6 +1207,10 @@ enum acpi_keyp_protocol_type {
 	ACPI_KEYP_PROTO_TYPE_RESERVED
 };
=20
+/* Only version 1 of the KCU Structure is currently defined in the spec */
+
+#define ACPI_KEYP_CONFIG_UNIT_VERSION 1
+
 #define ACPI_KEYP_F_TVM_USABLE      (1)
=20
 /***************************************************************************=
****
