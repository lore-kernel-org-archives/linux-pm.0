Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918447;
	b=NTyvFAAxPT5sEwDNIuqk564B6lReg0xzYcdD0aDvMR0h0CTPEKOUtlRVYiHed0a/uopk
	 +2LvWEIXyLLilON0r1Ydv5YMP5J5GCL0dyiK51LcQNMa0FtlI12IIu9VImI0BmHnBJRmU
	 uT9fDc+EGU46kaxH/eG25QasO7LuoTj2kjzDB4pWhtMKA91wCpL+0SxObFJWAVbHkZj6+
	 li6GcorFvO4ic3MLRK4P3wogp9Z0a3SxF/w7si9O50DmHhlU7+8nK4QefwAVj1JSW6HAS
	 6aASyir7NmjBFl+XR0hDC7J1CwZQEp2cCzawCbXSDOQ6/GzOfbdEu41jDOb/i6aFF2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918447;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=CqdIWhH5sf7vGastTwnw200FhPy2knxVCnn1XMZhBIg=;
	b=y7DkLRbDLDkzZfbzp5L+AOfvBxeSWasgiywxNah3qKM5tuRmNSy1ECuDhNr03bD0d+7m
	 7ovDGlkzB/Oq+C0th2Q+wQQJMTrUYwYYQwz1LQGstx+wLl38RSJ5TVfWpQXtDbk/wQetR
	 7uMuK3qLBUxt2XTwJBEZSKDpoZCg/7IK4x3WFBjInJDqw/Y/zVHuJp0NNqL4bX2GzKIL/
	 7DDHc6f/z6wokwYqh/b09ZT+JkicfCVhsgkrQilaCoNEovBrairVh42XVDPsexVhZ5Pnq
	 s5dvqeR0AbmjbOTQqWApo9bBuWlSbDsFYSu7B/fxW7DSgklH+RP95m4Gkf7lkMR6efQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MXMWvWR4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=MPp1HcAK;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09437606A335
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09437606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MXMWvWR4;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=MPp1HcAK
Date: Thu, 10 Dec 2026 16:00:44 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918446;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CqdIWhH5sf7vGastTwnw200FhPy2knxVCnn1XMZhBIg=;
	b=MXMWvWR4AKWLCAjfj3bNCorgh+wWE/rar/X5rz4tc8X3dTvH4KlLNN0MYxA8i0cF2So+vf
	cYqAK0C0Phft6BTOMruNrr8LgWv2tvP1fLdf7e2JF77iQ2KkmQPLzUhLX7Ojzv4TibdR2I
	z/AyZ4RO1DdrdI84QDtwtvi7u2xq0IRF9vMF1KSA6LT142G5xVaGVCUfmx/5tcT5968Vwy
	NZhj5vVwP9JYUsi8agh1s70OwiE3ivw/yXiHOABwQNt8ZvEkhLJsI6tiGTZzDTmjNK0ceg
	TdKpQ/clI3pnX/vY3/8VRdvwO/aWHVXSkYDlnQKxly5mR+tGRF8aVvAzcsJIbg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918446;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CqdIWhH5sf7vGastTwnw200FhPy2knxVCnn1XMZhBIg=;
	b=MPp1HcAKjNW4tMM1FNWiBlBXi+0HlHvKhyt5YEnTLcndH4siX4a5S0PcymhQEQ9FkQ3ZVb
	AZh8el6PDw6/OhBA==
From: "thermal-bot for Maciej Strozek" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: Utilities: Fix for
 AcpiUtVerifyChecksum warning display
Cc: Maciej Strozek <mstrozek@opensource.cirrus.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3Cb81de24dbc969539ad0b7b2b386ed4d26060def7=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3Cb81de24dbc969539ad0b7b2b386ed4d26060def7=2E17951943?=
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
Message-ID: <179691844402.3153827.16890712585357161782.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     66922e1fc5528beaf5e42a3c9791496c16b99f6d
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//66922e1fc5528beaf5e42a3c9791496c16b99f6d
Author:        Maciej Strozek <mstrozek@opensource.cirrus.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:25 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:56 +01:00

ACPICA: Utilities: Fix for AcpiUtVerifyChecksum warning display

Remove redundant subtraction which is done already in
AcpiUtGenerateChecksum.
Looks like it is a leftover from a refactor [1] where
AcpiTbVerifyChecksum used to call AcpiTbChecksum which does not
do the substraction (like the Acpi(Dm\Ut)GenerateChecksum does).
Found by using iasl to generate checksum for SWFT tables.

[1]:
https://github.com/acpica/acpica/commit/8ac4e5116f59d6f9ba2fbeb9ce22ab58237a2=
78f

Link: https://github.com/acpica/acpica/commit/9b2b1dd021a6
Signed-off-by: Maciej Strozek <mstrozek@opensource.cirrus.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/b81de24dbc969539ad0b7b2b386ed4d26060def7.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/acpi/acpica/utcksum.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/acpi/acpica/utcksum.c b/drivers/acpi/acpica/utcksum.c
index 040e345..1be8b5d 100644
--- a/drivers/acpi/acpica/utcksum.c
+++ b/drivers/acpi/acpica/utcksum.c
@@ -58,8 +58,7 @@ acpi_status acpi_ut_verify_checksum(struct acpi_table_heade=
r *table, u32 length)
 		ACPI_BIOS_WARNING((AE_INFO,
 				   "Incorrect checksum in table [%4.4s] - 0x%2.2X, "
 				   "should be 0x%2.2X",
-				   table->signature, table->checksum,
-				   table->checksum - checksum));
+				   table->signature, table->checksum, checksum));
=20
 #if (ACPI_CHECKSUM_ABORT)
 		return (AE_BAD_CHECKSUM);
