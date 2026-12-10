Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918449;
	b=fdUeo2vILQk/GDtWCyV2VYMb66eASdqOCKhAeyUqxb6xbb5I0EjA2x2LiZGLj1Nf2tiT
	 VOY87zYpWBikU60JPv4CvuGBWzKfLMy2eTc4358z0z8E4p2vWtC4MtSa+9joQ6a9jZ4YZ
	 WU0E2suAuFSe4xrMSqQWaPhGgp8wukFdxLFmpXRMcjz+9axJAgZsodT4q6plv1R84BGQ1
	 IN/Jf0eJf3L74ISQPKTyB6AtvimKF+wPsyb8OwwXLYzOJgZxej2SZy8B6zRhmlzDj2JAM
	 5R5ModOMo60bM0OHKdC4Dc9WeZyzgINSAWDY3/GIQOrUyxE4QSFuYbl0GoJj7QnzNXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918449;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=jVfS8iB+Ml80eVn4QnmaPgF6kVc6BAQ4CZZKA3Ext/4=;
	b=UueKi1FxIIIpSjxiVPqnvz0G69N+XYWMUx4uLtF2bxPAj9gLuTW738hfak03Ip6OiG6K
	 hoIUVAZvwT8v4LvOAL8/42jcFnSKyRjkGA+PqluFUvSTPNDq8S0VG4LXIiupk/ympn0u3
	 Sv9VzMkbCag+2IEYbJhpbgMaFBeZbRSWXgBhmnz/6Z8MMK9n5cRUwnNQlXiJ+aFPje0CT
	 CCZhuz7p82/QHfHDpQblCKsedYSHVisno7oQhkMmxzjDBhP7UcTTMGGv71itSaRUGSuZT
	 NGHV4cLpTfJBO4XiMgxRpBeI3h5pwiRpL6uFFxOrGly5ttnxXR2g1Z+AEgQgy4HOBxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rR1rQ4yq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=iWEi6trA;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5EC5606A32E
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5EC5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rR1rQ4yq;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=iWEi6trA
Date: Thu, 10 Dec 2026 16:00:45 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918447;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jVfS8iB+Ml80eVn4QnmaPgF6kVc6BAQ4CZZKA3Ext/4=;
	b=rR1rQ4yqTmctP85ZP5NbgctMRp7r5v/BNQp4kYN3U7pyBU5Tf1W/Pb3b0kbrkcGimy/U7E
	dE1/TsmUBijU6UWfOYQ/TMHdk0XQlvM32bxBRKtNz1FMGhq15I7bEbdZ3PTsCkbcx2Tyd/
	d/t3q+G0vgukD8EhPu86WwN54xWk4eUfNvY2QRx6n8GnyxggkY+0w9d+qYW1IXsZkl6IQk
	zdX9nV+eiy5Qkiau8SZ0Rhd/IkEJ4PtLUR6ukDmWAll/KDJNWO8YIlSdGgtoo8ISwum/jQ
	cpZkNq70KmZvj1BO4yCDjo3B9yEdL8CrEKvGuQ8WwlFBp34mEqddzw+t4XYv6g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918447;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jVfS8iB+Ml80eVn4QnmaPgF6kVc6BAQ4CZZKA3Ext/4=;
	b=iWEi6trAgEbHprmCzjfJygORsND06yE/owyWPCtcQkWAweeZydAKStDazCvIT3nUO+zZt4
	1DQaxsXgSYoNfyDQ==
From: "thermal-bot for Himanshu Chauhan" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] ACPICA: Introduce a new HEST
 notification type for RISC-V SSE events
Cc: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
 "Maciej Wieczor-Retman" <maciej.wieczor-retman@intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C59c5e18dfae7a62a7864040083e21b739fd30bb3=2E1795194?=
 =?utf-8?q?329=2Egit=2Emaciej=2Ewieczor-retman=40intel=2Ecom=3E?=
References: =?utf-8?q?=3C59c5e18dfae7a62a7864040083e21b739fd30bb3=2E17951943?=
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
Message-ID: <179691844559.3153827.12914021913941137052.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     bb611c61e21a82a1f71e90e37a32bbd83c2576e0
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//bb611c61e21a82a1f71e90e37a32bbd83c2576e0
Author:        Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
AuthorDate:    Fri, 20 Nov 2026 18:18:24 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 15:28:56 +01:00

ACPICA: Introduce a new HEST notification type for RISC-V SSE events

The GHES entry's notification structure contains the notification
to be used for a given error source. For error sources delivering
events over SSE, it should contain the new SSE notification type.

Link: https://github.com/acpica/acpica/commit/f73f39352c11
Signed-off-by: Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
Signed-off-by: Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>
Link: https://patch.msgid.link/59c5e18dfae7a62a7864040083e21b739fd30bb3.17951=
94329.git.maciej.wieczor-retman@intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 include/acpi/actbl1.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/acpi/actbl1.h b/include/acpi/actbl1.h
index d824838..73ebc08 100644
--- a/include/acpi/actbl1.h
+++ b/include/acpi/actbl1.h
@@ -1798,7 +1798,8 @@ enum acpi_hest_notify_types {
 	ACPI_HEST_NOTIFY_SEI =3D 9,	/* ACPI 6.1 */
 	ACPI_HEST_NOTIFY_GSIV =3D 10,	/* ACPI 6.1 */
 	ACPI_HEST_NOTIFY_SOFTWARE_DELEGATED =3D 11,	/* ACPI 6.2 */
-	ACPI_HEST_NOTIFY_RESERVED =3D 12	/* 12 and greater are reserved */
+	ACPI_HEST_NOTIFY_SSE =3D 12, /* RISC-V SSE */
+	ACPI_HEST_NOTIFY_RESERVED =3D 13 /* 13 and greater are reserved */
 };
=20
 /* Values for config_write_enable bitfield above */
