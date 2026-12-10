Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918490;
	b=wsQaULkJeP4K7g7+jT6roIcVqXTVv3UbYsVfJ66lSxaBynN6iT299kuJitTPhC5cTvn8
	 c7+b5CtuMGGguURzTyEEK9C9E+BHeOPvxqrrb91OODERQlzlZCRLfQeSKvA/xGEAqWvFX
	 J5nUY2aevtXW1Mqsjc5P7fWwsG6iuqwEtkS0gQofizdKMxGe7/QueWCHPCy2IlK8/8D/S
	 Wi/72amCJmqId1fvTeiQl44IUEFk7jLMj5Iz9A6cswBWa06H3sf49xw8G3fLzKpa5LM8y
	 nsxQgBjarPaOIEp5tJxVJcNzhpTqV4pMXVVzT5v0IfZrApZfSOGQwsL2nmfJw79IBFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918490;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Y5opfR+YSb/Uv/OvgGx/ukzI70OqZLZBOW97xMsUI6Q=;
	b=DqhswLTKPvesVocYeXLpukqIBeh+Sh+tqjdDD58Mr5bDNjr0V3xIU+8yV7li5qZeTezL
	 Gq9Yx71crHzcoETKlGsjZbhmVowesEXg370ygNkyiXfCdR/aJ+c3KdXe+djL0eK7aymVw
	 IgbsxdQ6DRaOijOp9in94sKNuGBMKiD7QXArOgyKFBWIbpwPGsqLA+EeJNXaryaZ0FEOe
	 52xxuz0IGrZCbra8s0ZwIbzsqkbIRDAjipP5IBq1MjUezxNlEo5aOpktcj1fLJ1UtUVMT
	 DiPuf5mAN2oHXckyJh4mKwieuXCqIUR5a1caJ8OokR72lJ2iSV2/IBrG/SXLPqpor+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=V0p3schw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2y8i44eY;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E013D606A33E
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E013D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=V0p3schw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=2y8i44eY
Date: Thu, 10 Dec 2026 16:01:26 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918488;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Y5opfR+YSb/Uv/OvgGx/ukzI70OqZLZBOW97xMsUI6Q=;
	b=V0p3schwzjwKYIyPWyPs+fzzhJVLS6qezZxd/GhaK+QAog5yItY+i2r8ezAInP+FDAGFzA
	Cgxjoy7t7aOz7bLRAF2YXB/o7akYrcmEZYy56rMalMnq4H9HAZ62N9r/mYgOuDX1iTiX6j
	v34mG2X5MqHIY/LL5NPtzEXWLsNedoHhjPB9Eb5bQ0yaMv//LNKplKA0FUxFvmQ+3y+TQh
	ibtKeygmqhNab6UtLey97p/AKTgvbHXbTqYJMjW17ewsjlDBJy1o2W0pyNR5mjLInNvqR2
	YWKUViTyMXoAtaPDOc/VkdOfmBNM7dt0JnWlLv654ve70pQOtHWostHgZu/O5A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918488;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Y5opfR+YSb/Uv/OvgGx/ukzI70OqZLZBOW97xMsUI6Q=;
	b=2y8i44eY5v35EfcNv74JNeI9fG9ziSXvjQc4j0uc5TBZ1S+A3CDxnQ33IQx1GOzw37lH9e
	ymnznJS1x/RaRvDA==
From: "thermal-bot for Avi Weiss" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject:
 [thermal: thermal/linux-next] PM: hibernate: Fix partial snapshot reads
Cc: Avi Weiss <thnkslprpt@gmail.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261115172951.35889-2-thnkslprpt@gmail.com>
References: <20261115172951.35889-2-thnkslprpt@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691848672.3153827.4536220696965794289.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     60d21c604cf1c192ac3e6fe17af3f865c947046b
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//60d21c604cf1c192ac3e6fe17af3f865c947046b
Author:        Avi Weiss <thnkslprpt@gmail.com>
AuthorDate:    Sun, 15 Nov 2026 19:29:52 +02:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 18:26:35 +01:00

PM: hibernate: Fix partial snapshot reads

After a partial read, snapshot_read() passes the remaining page
length to simple_read_from_buffer(). The helper interprets this
length as the total buffer size and subtracts the offset again,
causing premature EOF while image data remains unread.

Pass PAGE_SIZE so the helper accounts for the offset only once.

Fixes: d3c1b24c50e8 ("PM / Hibernate: Snapshot cleanup")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Link: https://patch.msgid.link/20261115172951.35889-2-thnkslprpt@gmail.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 kernel/power/user.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/power/user.c b/kernel/power/user.c
index 6e4f40e..d5e2b8d 100644
--- a/kernel/power/user.c
+++ b/kernel/power/user.c
@@ -154,7 +154,7 @@ static ssize_t snapshot_read(struct file *filp, char __us=
er *buf,
 		if (res <=3D 0)
 			goto Unlock;
 	} else {
-		res =3D PAGE_SIZE - pg_offp;
+		res =3D PAGE_SIZE;
 	}
=20
 	res =3D simple_read_from_buffer(buf, count, &pg_offp,
