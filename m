Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918457;
	b=nPoJJV3B88tx52+6HYzpFznKTFFfKdOai9T+0Y78Miziuk5p0WrXOGOGPpRnj2kIEBAb
	 FbzdRrdu0tGNa7AS0yeO5Xd/KKFHCHtV3uyDokjnzXsZ5dVa6NPlSp8c7kTwgOgk/s73t
	 TIuUTfT2a78j8OGSfoIjv2nVW/ZHd0FLV7aslOjv8Y08pAxPW+2VkrzzuDL3Nf23gLJQ5
	 VY458NBm97IGfsrlUd3KWb7ojKAKTZaMSYPi9/7nEoU2XXztBplbNwWdHldIv8szwZzGK
	 EmvElWoIOYRTplfiwjiFfcXS8j7L7uDbceHgCa/9YUHPNrp59OxjfwQ0XiSoQRxD1uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918457;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=fL3n+/tVmBrCRTO+2bYFrGMbVRTgi9ejL0PGTrMPooQ=;
	b=5Qtg24SZSscRk+8wPFuviBF0Mqd/UOhHr29D8YYOHXfbL7B+kKF8D809g61keT1tD4ZG
	 DTHpKKpAqmSXd7YxvFQjGpXK5ay5yo8eHi2ARYIu1C363d2shN5YC/ksphiy2+i8Jj3p+
	 x4knLSB7Wp6XjR1QzEtpMQ6+4SEpWKeDTF6qBbCf/RpgxgYnRUcO2sNOVXiEsZhqsSLZD
	 h+wtwZi5/4x9hUOhKURgzUvAishimXER4GfKnJt8/1/ByNl3oCynJaq774vMTGzQboAsO
	 63QeOCyRehwR2e5FoD16hcHyP4W9prUb3VdK3g+U3v92f3/d/lPCO/TfUVUN9LuB1rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HUAPhSSu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=slsLFHqV;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58E4606A32E
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B58E4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HUAPhSSu;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=slsLFHqV
Date: Thu, 10 Dec 2026 16:00:53 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918455;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fL3n+/tVmBrCRTO+2bYFrGMbVRTgi9ejL0PGTrMPooQ=;
	b=HUAPhSSuY6LpBx5SJMIQgwJEFNpR9qbBkjyym5+ry81sP360KICy6qOoCIIkM1MeqSSKvz
	kSW6y3zuMtibxfI8ii3swONZPwO2AykeHOyy5GivYxkiEwk33JUxyZ+3R9TuXaaN3prnAn
	iWxgXPLHTOaaG8xbU52QhmeiciO0Le23/rFvvou6G9hFx4uveqEg4O+fmxUljSVMpx01Ph
	uK6WoDmcar0A2jW1A9Nra7Z17x5mXV45pC4gxECUUNCaEw8XA00OpGdw29Grcv90B8zy8k
	VXqlVSjPK9OXXtyzL8Va8pGBs1H2czUZ8UGgkbrZC+YkT1wg1rcpfnmUsyt+Rg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918455;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fL3n+/tVmBrCRTO+2bYFrGMbVRTgi9ejL0PGTrMPooQ=;
	b=slsLFHqV9S6Wio+X/1xVQTnB4p3lKYV8w4hbyuPR9XT5W9WOjfGGByE5XXnf5cO3YirFdz
	9tpqvlyI2TEp4gAQ==
From: "thermal-bot for Haowen Tu" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: hibernate: Restore PM notifiers on
 snapshot open failure
Cc: Haowen Tu <tuhaowen@uniontech.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To:
 <7E32B0BA837D5BD3+20261123014431.1413620-1-tuhaowen@uniontech.com>
References: <7E32B0BA837D5BD3+20261123014431.1413620-1-tuhaowen@uniontech.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691845316.3153827.13978527905466354122.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     8726d8213d975ac4a3a48044ea328b92893054e9
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//8726d8213d975ac4a3a48044ea328b92893054e9
Author:        Haowen Tu <tuhaowen@uniontech.com>
AuthorDate:    Mon, 23 Nov 2026 09:44:31 +08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 14:10:18 +01:00

PM: hibernate: Restore PM notifiers on snapshot open failure

Opening /dev/snapshot for writing calls the PM_RESTORE_PREPARE
notifiers before allocating the basic memory bitmaps. If the allocation
fails, snapshot_open() returns an error without sending PM_POST_RESTORE.
The release callback is not called after a failed open, so it cannot undo
the preparation either.

In particular, the firmware loader enables firmware caching during
PM_RESTORE_PREPARE and relies on PM_POST_RESTORE to reset the cache state
and schedule the cached firmware for release. An allocation failure can
therefore leave firmware caching enabled after the restore attempt has
already failed.

The robust notifier call only rolls back failures within the notifier
chain. It does not cover a subsequent failure to allocate the bitmaps.
Send PM_POST_RESTORE for that failure, after a successful prepare call,
so that the notifiers can undo their preparation without being called
twice when the prepare notification itself fails.

Fixes: 70d932985757 ("notifier: Fix broken error handling pattern")
Signed-off-by: Haowen Tu <tuhaowen@uniontech.com>
[ rjw: Added empty line after the new conditional ]
Link: https://patch.msgid.link/7E32B0BA837D5BD3+20261123014431.1413620-1-tuha=
owen@uniontech.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 kernel/power/user.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/power/user.c b/kernel/power/user.c
index d5e2b8d..264c048 100644
--- a/kernel/power/user.c
+++ b/kernel/power/user.c
@@ -87,6 +87,9 @@ static int snapshot_open(struct inode *inode, struct file *=
filp)
 		error =3D pm_notifier_call_chain_robust(PM_RESTORE_PREPARE, PM_POST_RESTOR=
E);
 		if (!error) {
 			error =3D create_basic_memory_bitmaps();
+			if (error)
+				pm_notifier_call_chain(PM_POST_RESTORE);
+
 			data->free_bitmaps =3D !error;
 		}
 	}
