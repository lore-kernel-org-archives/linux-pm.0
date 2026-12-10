Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918492;
	b=yEaM93mh9TNeO5xtRyguAZZuAj6ibXEO27mVY7SzcG2Tw4YPCGBGNSf1G9Vb0735ZspN
	 0Na7BvwWJF5Xv2ReOhxZ45CcuGpUQXqgvKAT5+PegflxRpy4zineOerrvLCSFTTQSomXY
	 EYLtunVCTrgVzyjNyMT3sS+kB7QjZt+Hz28nkU7mp7WAhuBYsGtiN5WX9FxxnYPJuc0qP
	 MhTIvje0aUmd5iCP2xi/jtVWvxNr7hgaajlwiF4o7LnOy92466TDcAPTq9xA/R1Tc9Klq
	 T3wXdML6LvBc/bHLjbNk4OGdOybh1c681yJZJtZxPBOvBGyKyMfJuzrZXUcYUs7mc1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918492;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=cvdlQ+r9Yznh+pja0yjIlnR8r2iBW3ES8sZb4N+AE7Y=;
	b=MfBULNfb0h9OGLJWzWSuHugnpCnsx0PiCzsAkZuYHnU56PTWYQMdWllVUtIyhlfc1Fze
	 Im2RdQL/pmbM+kx/jXFQmhHWCiAcJNakZB8a1af4jlg5x8+4nl9HsVMoN+SqnfILnk8DK
	 SeWaiEzD8fnW9cEbzFq3XhE7vO+1u0IevYlK4VKci64LcjmTCNOTi4pkBflarqn+GUQLH
	 qzGU/WMuH/RBSTSg8xUrg0HW0QaE5tDe/QRRb9SCOmxZZfNaovS0BDLiMStHo3kxBM2Tz
	 xiyUbmg8nQ6MO7h1U5M3F5twMekcXOO4AkMWALZWxisJaAYZG1aJNickzqrkDe+rSpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gE9MFqhA;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kiwnYvuH;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7B8606A329
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D7B8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=gE9MFqhA;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=kiwnYvuH
Date: Thu, 10 Dec 2026 16:01:28 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918490;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cvdlQ+r9Yznh+pja0yjIlnR8r2iBW3ES8sZb4N+AE7Y=;
	b=gE9MFqhAUJjb7fGsTQXRw3+oHLmtGuHzcEq88VcL9rJVXnEwUjJ3UwsWDjvql7NUfjnNRx
	Qit1WtawG2wkNR1zQ8WzHx4/ooeEdqx4+OFTsMxWCqecfp64eym6RYlooZqStCOZN7D8dF
	HfCCAJ0gCfi82fy+X+uTbgrnG8QJVlk/4Lp503t0h8l3/cqiRq35lco+rSAPhXjLoyIFfo
	/Nx1R5YYsH1rWw6qYP2ZuLljRe5poLN0lbKKRFe2x5Fis5fL7GfV2IIOKtQLbRgBLYZZAC
	VkPAxockMEinGJu3+ysNUI7TyW4ZlXu0tB0SWW1E4xKfS0FXvih0vsyfVWNvYA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918490;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cvdlQ+r9Yznh+pja0yjIlnR8r2iBW3ES8sZb4N+AE7Y=;
	b=kiwnYvuHi6CZ6mRiU6IxJToxOvP/eKUfx4rnehQA9BDd37Nmmam2PQwWQuOc067cEXL+PD
	slMX5fZ5A0jqRnBw==
From: "thermal-bot for Safocl Stollmannovic" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject:
 [thermal: thermal/linux-next] PM: suspend: fix duplicate extern declarations
Cc: Safocl Stollmannovic <safocl88@gmail.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261114165612.368785-15-safocl88@gmail.com>
References: <20261114165612.368785-15-safocl88@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691848850.3153827.13041405877360102907.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     a931906cc543891e41dc73c361ca50e1073538cb
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//a931906cc543891e41dc73c361ca50e1073538cb
Author:        Safocl Stollmannovic <safocl88@gmail.com>
AuthorDate:    Sat, 14 Nov 2026 20:55:54 +04:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 18:24:29 +01:00

PM: suspend: fix duplicate extern declarations

Compiling a kernel module with a C++ compiler results in a "duplicate
extern specifier" error.

This occurs because the code contains `extern asmlinkage`, and
`asmlinkage` expands to `extern C` when processed by a C++ compiler.

Since the code already contains sections that respond to a C++
compiler, I believe it is a perfectly valid approach to gradually move
toward a state where kernel modules can be compiled by a C++ compiler
without any issues.

The `extern` specifier must be removed.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D222257
Signed-off-by: Safocl Stollmannovic <safocl88@gmail.com>
Link: https://patch.msgid.link/20261114165612.368785-15-safocl88@gmail.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 include/linux/suspend.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/suspend.h b/include/linux/suspend.h
index a381502..b97af34 100644
--- a/include/linux/suspend.h
+++ b/include/linux/suspend.h
@@ -385,8 +385,8 @@ extern int swsusp_page_is_forbidden(struct page *);
 extern void swsusp_set_page_free(struct page *);
 extern void swsusp_unset_page_free(struct page *);
 extern unsigned long get_safe_page(gfp_t gfp_mask);
-extern asmlinkage int swsusp_arch_suspend(void);
-extern asmlinkage int swsusp_arch_resume(void);
+asmlinkage int swsusp_arch_suspend(void);
+asmlinkage int swsusp_arch_resume(void);
=20
 extern u32 swsusp_hardware_signature;
 extern void hibernation_set_ops(const struct platform_hibernation_ops *ops);
