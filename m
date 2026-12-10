Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918470;
	b=URZkMoQS90oa6DiZssrofu0aS4eJcNz5qh0stlYspto8D+UMFdkMNuFouuY7NlPhttJ5
	 K9FCOjOlLo0Qpwrwbrkz/Pl8Fi4h9J65z3s1rx2CnqnrVFKFokxBw2U3lbZTWW7TK9MTM
	 VBKW6LLxUUBY2aBhE4d2DIOig9weYICrqdui9eGz2edq8WgsBU55oYdsjpxcQTnLGDzpZ
	 /Di+pRjdw624hgpEAcMLc/0hhkN450iwLBs69gAYCrGZhyxwnz3WAfRb073fYij7uE3dd
	 0AoCyC96YjjcuyvoUSeT0X76yGhuHi+qo/7MNCV0zPI+qsKUfZaC47vwunUz6kZkyNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918470;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=ugKk9nv8nsWdRGMhnfMI1FlrjK3+E10MvNXc8QAV1LU=;
	b=5qUymEMZ0aYMs7F7r3mOfsP7asz6aBH4xWyr17QbeCMigFSv+XAFgpBZ4/ki+cgo+zSj
	 dvPE11LSYMzgAIVm1M+YJGpM5zX/WZlweayns1R22cc2Ae4+/vYew29xMP8c439jhP8K+
	 Zen8fvJxXkru+hBOUduEQuLVjSSfY8A3W8ysBiUdZj03KtoMTzjtbG/qDpt0tJy4MrRmK
	 ZvlnYI/Uasr6Rih/pIn41+Nj5VSwm4ZSREM1S/PW2NaPqyJ2AnscCBPM47L8fY429rPKD
	 aSXxM9UFmHMiOWNWnbMPS63ILj43Y5Vcy3TPWr6+1CnosWMFu/23LUsZ056mHzX/3eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="jW/84joJ";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=haV7rUnC;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D43A6606A330
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D43A6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=jW/84joJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=haV7rUnC
Date: Thu, 10 Dec 2026 16:01:05 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918468;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ugKk9nv8nsWdRGMhnfMI1FlrjK3+E10MvNXc8QAV1LU=;
	b=jW/84joJj80EM2DoLh0XRImnI1x4Kliv6h2QuvnGuVdDVS7eb7G1eMB01jusQhVQHYpkFJ
	TpbnckTFJRP7503pl/CMxmeWuXSaraypj3CT1Plo0v/eoB8eWfh2EAf+mA4uE4q6/diNAj
	1jAAmpA4+n5tMG2jfCQu9+vgv8j9lxBSfp6Pg5gB3QmM6ZR1ZT8X1sPESUzI3puHlMijeK
	uAeSxcGxSrwNg2poZdkKc6lqODrYNzo+VEBY5RDHctSX22lvqLAMFXSymGtF7lAo3tSeF4
	lICbOFuEuU1qp0SUnVy76jHAyQMy3rITZWzHiLDm6g7oPfanNHwnOYauJekLuQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918468;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ugKk9nv8nsWdRGMhnfMI1FlrjK3+E10MvNXc8QAV1LU=;
	b=haV7rUnCg7XRDXeGgxkfPY0iwghYRRLbc7y/6AS/C8LaqMKvBGUKEmj0KtWKA6dY+frACn
	1wBieXkIg6VJlBCA==
From: "thermal-bot for Daniel Lezcano" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] platform profile: Restrict the core
 prompt to COMPILE_TEST
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
 Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
 "Mario Limonciello (AMD)" <superm1@kernel.org>,
 Mark Pearson <mpearson-lenovo@squebb.ca>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261118160938.3057738-1-daniel.lezcano@oss.qualcomm.com>
References: <20261118160938.3057738-1-daniel.lezcano@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691846565.3153827.13984342968314657785.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     1be80f776a832fd2ae441b81bf0b2724a4587eb2
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//1be80f776a832fd2ae441b81bf0b2724a4587eb2
Author:        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
AuthorDate:    Wed, 18 Nov 2026 17:09:37 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 20:19:11 +01:00

platform profile: Restrict the core prompt to COMPILE_TEST

All platform profile providers select PLATFORM_PROFILE, so users do not
need to enable the core explicitly.

Only show its prompt when COMPILE_TEST is enabled. This avoids exposing
the option in normal configurations while allowing the architecture-independe=
nt
core to be build-tested without a provider.

Suggested-by: Geert Uytterhoeven <geert@linux-m68k.org>
Signed-off-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Link: https://patch.msgid.link/20261118160938.3057738-1-daniel.lezcano@oss.qu=
alcomm.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/platform/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/platform/Kconfig b/drivers/platform/Kconfig
index 7270f24..1cf8790 100644
--- a/drivers/platform/Kconfig
+++ b/drivers/platform/Kconfig
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 config PLATFORM_PROFILE
-	tristate "Platform profile support"
+	tristate "Platform profile support" if COMPILE_TEST
 	help
 	  Provide a common sysfs interface for selecting platform power,
 	  performance and cooling profiles. Platform-specific provider drivers
