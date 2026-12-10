Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904001;
	b=Ez6ZIuaaSiHLP3xntpATZrvDeniVhZGGreFZ+AQzuc10iHPqB5SRgB7YmkG9g00FDrba
	 9nU9R2haircFm06CWEMFFJ37dbaJiEVOSIaeXgtBpoAgpya7YwuJ9Lkqcr/C3Qx4AH7yP
	 +RoHa8EQCHIAWlE/1OVue5H3JScGP/KLCNdxbe27LbOOHYWJ1mILMcKe/jE/vlwMOxKG8
	 yh/0zYI6wvm4rx/8iFkTrSfxMfrOeGuFhQ1VwpVc/d7s+hX3Z9oLj+gNvDfeGLKLRhCi+
	 V4Z9duD46RdW/2cS81aeZLf3jk0XF5SueUHOd1dfcsY6Bhwz3J3ZVRndN5t231cxV7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904001;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=QF45dSeqMpMNX5fNVS/QQL2ye9qb19/iMxU1VEzPMGg=;
	b=C+2guY95gAJ3HbW3F6pHe3U91Mjew4qQO2CL+R51YZRW6hTxltYJ0lHnNnbkBcXvuCSv
	 4izeF6h1b+DZRXe5Yd6GZtu6yYGp2IW5/o8m6EUH3kIwJevzMrJauK0W+hw+AKZS/KLZk
	 6nt40h31UeReQw7yQT1NhjfcYsULXhZQnaZIC8/yhTvQUbVC/npCm3+xjGfeS1ANfG+f1
	 zT3SI27kPvuU7ZSz7Wvjy1nNwyZk71TJmc8H2M8d9gIwFiW8AYxNu7tXv/dA2Hy+Oq39M
	 MRt7HVf/JADLZKO3n+AfIdJqHEk4++sY/qiq/IIx93D1TeKDVoZLPj22BsWREUBeHXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="bTCFfDT/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=M9UaQrmi;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA91606A323
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 12:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEA91606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bTCFfDT/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=M9UaQrmi
Date: Thu, 10 Dec 2026 11:59:57 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903999;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QF45dSeqMpMNX5fNVS/QQL2ye9qb19/iMxU1VEzPMGg=;
	b=bTCFfDT/+4KUNIAN7ZWt5RdaotWXshNfkiOfGueMnhV8VHKadCrUeKkoeTydEUnZ3vK6T4
	8LmOISejQiqhvIoljX+M4uvVZw4FQEDL9YsnkGaHzrG8adohb3egES1PcJ5QAKs656k6Oy
	EquJnLkTLuD8rHtblKUP0LmS9YWlutnlFt1GtDGit6hA+3l233dxUUK4PkPQW20IJQBQn7
	wI1eiSL5qT9TeYb9r44ddlwzEP4jk6qhMlTbtFfQ9Xxf8L/qI3aW6JGgwO/A2DW0QKMSfa
	+iyZANFkUI0XPWOsEH6MLREwG+zUprAePFtk4GQ8T3SewjHaEut75IcWOc31NA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903999;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QF45dSeqMpMNX5fNVS/QQL2ye9qb19/iMxU1VEzPMGg=;
	b=M9UaQrmiQS+QIiYtLaJEdBCyIK3DbcJrceSFUH9AswsD/1UL759UiQMlK+5hkJoFqYQAWW
	nFfQ9AVITsg/ulBg==
From: "thermal-bot for Maciej Wieczor-Retman" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject:
 [thermal: thermal/linux-next] ACPICA: release: Update version to 20260930
Cc: "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C4f02e8d38f5dc68d023630da0cf14f2bae45c7cf=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C4f02e8d38f5dc68d023630da0cf14f2bae45c7cf=2E17951943?=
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
Message-ID: <179690399775.2286038.6124677864191145719.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     8c41dffb8fa290e77cad3fb0b93948bef82e3ad4
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//8c41dffb8fa290e77cad3fb0b93948bef82e3ad4
Author:        Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:46 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:58 +01:00

ACPICA: release: Update version to 20260930

Write most relevant changes that happened since the last release. Move
the release notes to a markdown file for nice formatting compared to the
currently used txt file. Finally update the release number.

Link: https://github.com/acpica/acpica/commit/e85aa3bebaae
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/4f02e8d38f5dc68d023630da0cf14f2bae45c7cf.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 include/acpi/acpixf.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/acpi/acpixf.h b/include/acpi/acpixf.h
index 9557462..051ea76 100644
--- a/include/acpi/acpixf.h
+++ b/include/acpi/acpixf.h
@@ -12,7 +12,7 @@
=20
 /* Current ACPICA subsystem version in YYYYMMDD format */
=20
-#define ACPI_CA_VERSION                 0x20260408
+#define ACPI_CA_VERSION                 0x20260930
=20
 #include <acpi/acconfig.h>
 #include <acpi/actypes.h>
