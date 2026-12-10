Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918435;
	b=k6tIOrp8dMWBHmE4oaMOc31jPxNppMKOAIKx6FnKleo7/rPh+4kL770brUZGLGHD+La+
	 wfDkmkWqSSyT35/Xlo/wdasQmGDXV43NPnLe2BqYC3+HFLwSy3ewwISSPd1/+QsyJ0h6J
	 Kr3NfIoL2mGoFjnFyhpNEbZTJKXJUFLQeEy7ilHBv1napeLu5xNv8dTOz9/z84HUxMAag
	 H4bMa8y7iPeRTjxKY57/fC2TueGgRnCEaUVuyXTS1pRXLX1YB9r2ou5rSd0WsaiU12wDB
	 bkA1vHHyjER7rxRyHFZ4PIopx3mIwA9QmiafTuJB3eJxMbXy5UlaHFAgtugfnXCtlJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918435;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Xnr8Dta6BmRQ61RzPITyTO0FuPfsEGlt0jAchgw34Nk=;
	b=H57BAyJq88NxmpkI08YRp8H+vjYsUFANPHGmtxyvUdEYQl4R945ZtotSEAIzLcI+rYGb
	 mVIvm9e12+miPlh3JeOlQNmVMydpZofuOt4VghssSoQaGFyTQCP4MFsf+ahPPeGtqAKiF
	 HODGQwAXZOcoh6b/xHc39dLRLZE3FXGclZGxbeTUku/LuGv5hwCH6On35JJVw3AEJk734
	 R67MDYGjRhAvRyzbY36otbCP1DSwD4C5ZeRkww0u21EzmneDR17c8vnGb48eglt4ymx4c
	 HWmkjYWQ283GSNza2v4XnIClKUSu3SBca3SOkppT1Nz4NCwI6vX+Cnvqfo+gSn2K+WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JPbCtjCf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lgENCrSB;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA5C606A335
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA5C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JPbCtjCf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=lgENCrSB
Date: Thu, 10 Dec 2026 16:00:27 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918430;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Xnr8Dta6BmRQ61RzPITyTO0FuPfsEGlt0jAchgw34Nk=;
	b=JPbCtjCfqgDzrnK861fRt4LMIgM26c+wgFRpKtRfvuXx/f0ZRcyfIjGcL5OjEMUKcpdH4S
	9obsyJV11UMEqCO72XbCiNUdeoWmrz1uJIIKKMAEItWf4Nq7wTtlGL0rbtE81h3x1ucOpc
	Uwc1W3R2maeT1j3je7ze4AKHOeomdgoHxQ2+JauzIm72mIDrTledY7R2+TQfx2vR11oHZQ
	LGeteJQSOzcX3Edk4r4wSpBrw+/RGXb4lmXqdO+nsftLbkNddDkYZb4D7QhUQ0qv4FpuqK
	Udo5NM8Y/WPoT39dX/W3tDMLvmUp5cUAuwLI/J/PdQdJgnnmgqYd4BLCCaNImg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918430;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Xnr8Dta6BmRQ61RzPITyTO0FuPfsEGlt0jAchgw34Nk=;
	b=lgENCrSBCem/WWKRuM9RPlGQPtyriiiPQsKJl8YIIIyDFlo0Qua8lQE1qjbBwy/6vN25PT
	gHTj0xLICV6xdkDw==
From: "thermal-bot for ikaros" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: Fix object reference update to
 skip non-local notify types
Cc: ikaros <void0red@gmail.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Cacd59dc3f22a2bcb19980f5919d070583c4e9251=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Cacd59dc3f22a2bcb19980f5919d070583c4e9251=2E17951943?=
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
Message-ID: <179691842751.3153827.9333660565031972430.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     3b1db8ca2a338d4745a88525638ca635c884b028
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//3b1db8ca2a338d4745a88525638ca635c884b028
Author:        ikaros <void0red@gmail.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:34 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:57 +01:00

ACPICA: Fix object reference update to skip non-local notify types

Link: https://github.com/acpica/acpica/commit/53d7ddc850a8
Closes: https://github.com/open-acpica/acpica/issues/1181
Signed-off-by: ikaros <void0red@gmail.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/acd59dc3f22a2bcb19980f5919d070583c4e9251.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/utdelete.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/acpi/acpica/utdelete.c b/drivers/acpi/acpica/utdelete.c
index e818009..57a0de6 100644
--- a/drivers/acpi/acpica/utdelete.c
+++ b/drivers/acpi/acpica/utdelete.c
@@ -517,6 +517,10 @@ acpi_ut_update_object_reference(union acpi_operand_objec=
t *object, u16 action)
 				prev_object =3D
 				    object->common_notify.notify_list[i];
 				while (prev_object) {
+					if (prev_object->common.type !=3D
+					    ACPI_TYPE_LOCAL_NOTIFY) {
+						break;
+					}
 					next_object =3D
 					    prev_object->notify.next[i];
 					acpi_ut_update_ref_count(prev_object,
