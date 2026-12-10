Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918445;
	b=iZX9SPYX1liWm7wyj045oQ5sJvd375mBXxy6EJ5SRCJA5383HHIEn1WjOWV5CNK4/riQ
	 7LKtewYNsljYX7luRfrKxK+dEpTpvLgEs+pQxsBGi3x/nOojHoMhzzo7eYFF6w+HFRoqQ
	 cwDzy+ngnadIyyZfhRKicSHb6TNjduB1i8kwkmI/df9XMUapDhpg+7UeThBFWyW6OE562
	 REQxord/QkldwR7JoVHKxbuHWje4TQzEGLzC8C0IKYAb/D9UliCkA6chhn3Mo/A7k2Nkp
	 Y8oGyqGzErDJnFqyVM/JKKIPw6EiGvMognFCj+YFwWHvyjCT7tJndH3kElDZr9Gtwug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918445;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=V54/F0H7ZlgdzCnQ8mea2GjJBbOHL+kndbcaHEO90PY=;
	b=25D/DDVUyWGIo4FDXFRVE71sbzNwRADQQC644/38HJRKBOPiKTDgEZKboQfErjGKO0PP
	 C+fDEbUVhHKWQFnxaoJdsmBExAs9O4ooGPjHynwz8RwkLzDADLruxHsmxye24fsycUHlO
	 ASCBBenahSJxvP4ZDt4mUYHwF18BXZSXl+4wB8cGI5IJ/017l2sWt+CtzWde531vvlNop
	 8tftNX18gIBjMi7SrCxXS1UXqNA3FBdNRWUitjl/VXONj/qr0Sskh9tRJpp7qOzByp2d8
	 /1jn2WRFudmjEVNPrcspuMXk1QOVRP0n+FCnhlkq1CAJWDrWhw1EWCYtCX0oiZQiAnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Pqq4u81J;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DVOoLj3J;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4A4606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D4A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Pqq4u81J;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=DVOoLj3J
Date: Thu, 10 Dec 2026 16:00:40 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918442;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=V54/F0H7ZlgdzCnQ8mea2GjJBbOHL+kndbcaHEO90PY=;
	b=Pqq4u81JCa61/iMcqeIC2McRELIRrP8XWd5CNQnAXvv+9v5f+8rJYa0vWICsDM0SNN4yMi
	EUKoY2M4hO400KNQ0ZlUlTjLkWUDCV78hB3a5bvZVEcwMxHbCwIKgOem1FP3kFI4s4fI7e
	uWmJ+R71NbCItldshaJnjkG2birAaq56lq4TGn8QBfO7x+jeshLM3tunqL+fhVhbIOsXTh
	jkCjKoQbV3CAqCPT1NwbdPX2UBkhdiM0KRmEJE8DXT1fL1lqH/WcAlK3dgziK2ZLRgG0eh
	dWcgPwsKFAMgIZSSpZBbjU412/FeItXR+sSOaN7TWrteF02jsuBPBfqEGam5GA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918442;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=V54/F0H7ZlgdzCnQ8mea2GjJBbOHL+kndbcaHEO90PY=;
	b=DVOoLj3JnUS28lSL3e1TPIfGLNC5O1Vp8egXcjJcM/CruPdyA/y6t8ZcFRM5TEq77dzW2k
	CxI18dAfkUnXnrCw==
From: "thermal-bot for Dave Jiang" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: CEDT: RDPAS: Fix incorrect
 field positions for RDPAS
Cc: Dave Jiang <dave.jiang@intel.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C24493c0a326677bef5c42fc8ed0f09397b13ddbc=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C24493c0a326677bef5c42fc8ed0f09397b13ddbc=2E17951943?=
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
Message-ID: <179691844043.3153827.10707540733774618510.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     bf42bb0d3d5b4212b6ba00262a7918f856955846
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//bf42bb0d3d5b4212b6ba00262a7918f856955846
Author:        Dave Jiang <dave.jiang@intel.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:27 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:56 +01:00

ACPICA: CEDT: RDPAS: Fix incorrect field positions for RDPAS

The 'Address' and 'Protocol' fields for RDPAS are reversed.
Correct them by swapping the positions.

Link: https://github.com/acpica/acpica/commit/041416c33eab
Signed-off-by: Dave Jiang <dave.jiang@intel.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/24493c0a326677bef5c42fc8ed0f09397b13ddbc.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 include/acpi/actbl1.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/acpi/actbl1.h b/include/acpi/actbl1.h
index 5b4207a..3fa9cd4 100644
--- a/include/acpi/actbl1.h
+++ b/include/acpi/actbl1.h
@@ -588,8 +588,8 @@ struct acpi_cedt_rdpas {
 	struct acpi_cedt_header header;
 	u16 segment;
 	u16 bdf;
-	u8 protocol;
 	u64 address;
+	u8 protocol;
 	u8 reserved[3];
 };
=20
