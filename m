Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903972;
	b=NmY7BMXukB00bF4YmJYVoSWjMMJQoz6J1gBGD/qw8hYGEEJeoHjpdxUaDFPsgxQk1oGy
	 RJY1/0443INyVRIuA/y78rw1lS4fc+IsO6CciNa5YNiqy3quZMJ688ldf6thzBCGhvD1d
	 AHXz7qmwaSr3LVA1U9/I/cRR0QcoEmTn8sXGyEYhRQ1/CiZNGLw+f1pVYsUMtiGqDVcJc
	 oH0Egq+FrmgJSvkTfHwUdMnZnyEQRbwDjsY/Oi14D9SNco4RLJubxm3/HgERgMvTzoYbx
	 f9/taeyDuZzv9/4F3UE80AOm5yeJyE2PqdV/ABuhOr22qop+cm2NJNbVGkF4BHM+3kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903972;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=VxHbH/4/2XFF5UAs/knUs8rCK0XW2CsLNT0kZtJvPPU=;
	b=rpuRgWHKGfRmj/OzcmeGNFhpUrsuLL79uURsLtLGFt+S2Zab6yCBfasVoVKKCeXCW0Sm
	 TqaYsz68LurGCV1aWRsEgOaJSYISUVUQrkKMZp4x+jz7txV4XiyTVhxpWAXl2OMVmTk8t
	 GSCgbecWvev9tBXidtuv6h2AoTK79PGBaUF9//TtBCY1S5OremSKJuYWSmVdD+0OYl0LO
	 fhQwhhBI/cEduLdXDB+xgbY8PkGh+nD0pUw1tygifFtX0Mw64uWVw5kI2tDgGry+vgomm
	 mt8kggAawtM1pAc+lbYCBZV5C7uqj7exV+aXI9KbTEu7OCCWhxFBN7QSWKMrZj81YXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JzHfKxQt;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6SMA+kLb;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B8E606A33A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0B8E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JzHfKxQt;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=6SMA+kLb
Date: Thu, 10 Dec 2026 11:59:27 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903969;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VxHbH/4/2XFF5UAs/knUs8rCK0XW2CsLNT0kZtJvPPU=;
	b=JzHfKxQtdaWqdl//+COYbZ2dWfVWo+QO0WDQjrfH3KXvtW0/2d6EZ4T6wRA1+Ei4ysVeVH
	3Sbw73lkY9GBXXNYWSvHv+kDVuJoVnVRjjVXowdhoC3DwqloZSxWYYZomrVi6J2ADb5RKn
	6akIb9+vcrUzEQHuqpoSB+w75pdyL/BTWp9LYRVeeUbKxIMtWzScmBhVUOWpaaOkqbt8h3
	H5DXuFiW0/HYdBCpjf/dAvbRs8f24gj6pUeXrN8GuHbw9oSM8j2HB5WGjLrFiQbpkt6Kgi
	M8m49MnkrLs+bN+QXO0YMzR6lv2wr7g5hmqw7Y2ojRs030eHGpBUBjg3naUvQw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903969;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VxHbH/4/2XFF5UAs/knUs8rCK0XW2CsLNT0kZtJvPPU=;
	b=6SMA+kLbMgq9I/Kc1RBRwce04zMQQ7zRyJkkAeh0NNAd+T+3vtDa1V4H4p7sO/1QULqWpN
	zHFBTzIRK/mqrODA==
From: "thermal-bot for Maciej Wieczor-Retman" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: utilities: Clear NextObject so
 the outer loop doesn't read it
Cc: "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C1c2723e61e00079e653cb072076c8fa0d0ad2db0=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C1c2723e61e00079e653cb072076c8fa0d0ad2db0=2E17951943?=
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
Message-ID: <179690396765.2286038.13225810209174021756.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     c155b2ccca7532260f3aa0b67cf1b1f10c5746b8
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//c155b2ccca7532260f3aa0b67cf1b1f10c5746b8
Author:        Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:19:01 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Thu, 26 Nov 2026 14:41:37 +01:00

ACPICA: utilities: Clear NextObject so the outer loop doesn't read it

If the inner 'while (PrevObject)' loop exits after NextObject was
already set to the PrevObject->Notify.Next[i], then at the end of the
outer loop, 'if (NextObject)' check will save that discarded object.

Set the unwanted NextObject to NULL before breaking the inner loop so it
doesn't get saved for the next iteration of the outer loop.

Link: https://github.com/acpica/acpica/commit/942f4fcfb1ce
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/1c2723e61e00079e653cb072076c8fa0d0ad2db0.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/utdelete.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/acpi/acpica/utdelete.c b/drivers/acpi/acpica/utdelete.c
index 57a0de6..7645c14 100644
--- a/drivers/acpi/acpica/utdelete.c
+++ b/drivers/acpi/acpica/utdelete.c
@@ -519,6 +519,7 @@ acpi_ut_update_object_reference(union acpi_operand_object=
 *object, u16 action)
 				while (prev_object) {
 					if (prev_object->common.type !=3D
 					    ACPI_TYPE_LOCAL_NOTIFY) {
+						next_object =3D NULL;
 						break;
 					}
 					next_object =3D
