Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918429;
	b=golytWh1/B6zsPPu8UFsiuLEyMElz+vwlUyAeZv66/HzlxQIsxL1iee+DjP5cwn0TlYw
	 kbJmQJI+dhOU3wfb/J8pAHzqpJ7rcfxCfSOcOgW1yp6wUhimuUzgeQw1luB2K1CIVqW12
	 pSUGOt+UWYhpFwe0lme8rYL9PQwzIRjF9hOMK+wFLzCt2Ex+46tWiMhb0I8wcWP1lz608
	 3CtQkVfFkGpeQCVvTILTmOEWTIUu4ST48qHBJ6ab2tzBPWjZh8X5C3Ku9JGBndAI8tfif
	 a3muv/+bejZ8BQWnsmV+Ar8UdP0/pyjRbF0dsRKMXzrOYGXmAEca89Pj/JxkfzSIllA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918429;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=rw5WoPNwZGjDltzAc52+nJ9CfxZSnf22VKrRis42pO4=;
	b=nIlCoOzH9TM/EhudNooSwuOdrEIQZ8efT/lhTT7ZlpM3pTOTeklDMSXWGVp4LVPCl/hF
	 DvjrbgszdZ4z8eLM5R2jGVxcblk/ORg9/8lt8pxqMTjoDLgZigqBeRxUH89Hn7RpjCdv0
	 ZTaQIXVclTkYbVDuZTBfU4JWlZDxnAuUOsaXTBX7Ey22mRhmJ91Azj0gF0H6mRV7kNFq+
	 1/9zJ8HOTL+up3fYMG/vB1HFCux0tDaakm2UqjShNTtinwum1uSjA36RyI4EOI1uqw+eF
	 ekSYI+qD6C1owOQwVDH48PiIVjp/MYhuilrRqcgnDKW2gBioRAiBEPoyzb1rBgGAgKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="UwhZr9E/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=T4PbXq1R;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A37606A685
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A37606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=UwhZr9E/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=T4PbXq1R
Date: Thu, 10 Dec 2026 16:00:25 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918427;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rw5WoPNwZGjDltzAc52+nJ9CfxZSnf22VKrRis42pO4=;
	b=UwhZr9E/WaV21dx6iV9lYMj9IFjOhNHhgYVDP/4uDpjwLlXjPxI4SBFL8nF30UbAGxf3oi
	p2iv64e0Io/q5qJnobLvDd6d9zWnCZsZFnmDjeDldGBh1+SZsxeklTYL5MW1gfCEy7JGG/
	MnDLqwxNkgWjIjtCzBUZ25wnpwfW5CM7KWO3sJWmRTFV8lJiOYNtjZzyzCdNFJKz1jnoYW
	2t5hJwwQNdJGOcAcW12PLFpFTSgB30yk859ybhwLGKk7FdYRTGBKBLPunLYHtAS6DSq+Tk
	+mV6bmJgLATE372DJR+6iWQR1UJ+RhJa15fIpU5KMlMazlymHYP5nqEODM2v0A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918427;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rw5WoPNwZGjDltzAc52+nJ9CfxZSnf22VKrRis42pO4=;
	b=T4PbXq1RUNeX8FIqOhX/74KlZkAL3iOZ3gZgqgwR5Q/wvRKx3CYn7m+NfT92UB3lj7/2vR
	IUo90l1lSCbKukAg==
From: "thermal-bot for ikaros" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: namespace: Recognize alias node
 types in detach
Cc: ikaros <void0red@gmail.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Ca3d0315945d71c93ae9dca5c77faec95519e30c8=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Ca3d0315945d71c93ae9dca5c77faec95519e30c8=2E17951943?=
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
Message-ID: <179691842532.3153827.12524917341593212671.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     4c432e3b406458fb527d79c1dcf1f6a1168265fb
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//4c432e3b406458fb527d79c1dcf1f6a1168265fb
Author:        ikaros <void0red@gmail.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:35 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:57 +01:00

ACPICA: namespace: Recognize alias node types in detach

Link: https://github.com/acpica/acpica/commit/1ee856f62d40
Closes: https://github.com/open-acpica/acpica/issues/1183
Signed-off-by: ikaros <void0red@gmail.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/a3d0315945d71c93ae9dca5c77faec95519e30c8.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/nsobject.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/acpi/acpica/nsobject.c b/drivers/acpi/acpica/nsobject.c
index a4ccace..49d9d91 100644
--- a/drivers/acpi/acpica/nsobject.c
+++ b/drivers/acpi/acpica/nsobject.c
@@ -174,7 +174,9 @@ void acpi_ns_detach_object(struct acpi_namespace_node *no=
de)
 	obj_desc =3D node->object;
=20
 	/* Alias nodes point directly to other namespace nodes; skip teardown */
-	if (node->flags & ANOBJ_IS_ALIAS) {
+	if ((node->type =3D=3D ACPI_TYPE_LOCAL_ALIAS) ||
+	    (node->type =3D=3D ACPI_TYPE_LOCAL_METHOD_ALIAS) ||
+	    (node->flags & ANOBJ_IS_ALIAS)) {
 		node->object =3D NULL;
 		return_VOID;
 	}
