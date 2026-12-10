Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918458;
	b=cfSk61G2uRVgF70ONIQ6bmLrd38W8+ZXoEkRSpGw2h7PvNnfVA2gXFe8lVfwzQ55Nd9h
	 4rL8AuLjiDzX3FO0nBlPSspP+xMKluxd9vrRhjDCgC/Ik9aBdWRe17vTAlFHD+/nZuHt2
	 fec5PgTPc864uXz3gXgLi7rrsTbxlG82s17sh9cOGxaOPbOCs3cpxnc6WHKZSQSANEA2Q
	 ZzUa7zxchpZX6STs7APIc8xqeK0eQ8+mDChnjyoxNipErD6kcm+1tDV+uw/Y8vBqOE9Pi
	 HvP2ItCuGOR3/Z3EkKdBENbGBFiWWD8R+yQNKpE/Rg9us0FpefjlznDUcl3egYfV1Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918458;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=CKOVt6/aT2tfL8lJvaaqomHviQQ2bNGot5vuMVioINI=;
	b=GrrhYuTe3Z2NDe3X6UbYW2tThPn9jUk1JoG+qySI48aW0g8tvsSw0ls2NV+MWxLI0t0Y
	 I1qEDAjxDdH1iKKDrNE+W6Ir+qRtP3ryHHYUO+1PmmhRUBfyWjoblP9fxHwEqS49b1wCR
	 wFLs0mg4d2WdGkCpWiuxgIuPKHKNB51qdsDvhh872pwHy//YhyKPgcf+Kh/YX7d9WWuY6
	 U/uk/+BuDnHncYYMgx0aOJngx+AQoP2ItjUHz9XwrtBKVSS/J2fpOwRF0cYV5dhkk7hFf
	 ToP06TYa/8Ui8q/fYFfkz/qcmDM8Useh9219yI8DLMoSZalosa9tmnrR+nE4TvBCI+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=mpNPlfnA;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=QnKdp8vb;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F0D7606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F0D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=mpNPlfnA;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=QnKdp8vb
Date: Thu, 10 Dec 2026 16:00:55 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918457;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CKOVt6/aT2tfL8lJvaaqomHviQQ2bNGot5vuMVioINI=;
	b=mpNPlfnAyKGGwJ889b4mFjxCLFn4ZBNwKvfnR1lFEcoE5gKqaDvqngiVPCYbyRJXvugFOu
	FNmNdyCXpam14mbr6hSHJuurtH9iD4jPRXzXng6WXxKFbXu1fT1xKJcsBLO1VMA/03p893
	lo3ZT/cSrLa4jYYI8pwKzFcczDsVtw8I+Y2n+3nqGX0flxuVXMASYxr/JLykxOfYiwOpcT
	2RZVPOigbUi6z7mQ8tD3b+Aq6Y2r1+Y5NNlatsPSzz8oDduHuL6tCYamHK5VDQEDJUWvBn
	k7R5bjRRHOAGSOlSQMEo4YUZJSGEo9vZ24IMyVni3825OC7Uqk8vYh2juXh+9A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918457;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CKOVt6/aT2tfL8lJvaaqomHviQQ2bNGot5vuMVioINI=;
	b=QnKdp8vbzu/GYfWKxv6GdGzlcLz9po1fSgpmPkXQ2uI9rif56gsFlFD293I0E6gY4A0ybW
	jZNe7NGR0/qDFlDg==
From: "thermal-bot for Sumeet Pawnikar" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/debugfs: Fix truncated cooling
 state transition labels
Cc: Sumeet Pawnikar <sumeet4linux@gmail.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261120181620.12648-1-sumeet4linux@gmail.com>
References: <20261120181620.12648-1-sumeet4linux@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691845531.3153827.1097107494727794255.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     2d4e237821a91fc66d0122bc0bf5ce9bdae7a38b
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//2d4e237821a91fc66d0122bc0bf5ce9bdae7a38b
Author:        Sumeet Pawnikar <sumeet4linux@gmail.com>
AuthorDate:    Fri, 20 Nov 2026 23:46:20 +05:30
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 25 Nov 2026 14:07:07 +01:00

thermal/debugfs: Fix truncated cooling state transition labels

cdev_tt_seq_show() can truncate cooling device transition labels
in the trans_table debugfs output. The largest packed label,
"65535->65535" needs 13 bytes including the terminator. A W=3D1
build exposes this problem as a format-truncation error.

The buffer was sized for an assumed maximum cooling state of 1024,
but the transition identifier reserves 16 bits for each state and
does not enforce that assumption. The signed identifier was also
shifted directly, which can sign-extend the upper state when bit
number 31 is set.

Decode the packed identifier through a u32 and size the buffer
from the largest representable transition string. This prevents
truncation and prints both state fields as unsigned values.

Issue reproduced and verified with a W=3D1 build.

Fixes: 755113d76786 ("thermal/debugfs: Add thermal cooling device debugfs inf=
ormation")
Signed-off-by: Sumeet Pawnikar <sumeet4linux@gmail.com>
[ rjw: Subject tweak, changed ordering of local var definitions ]
Link: https://patch.msgid.link/20261120181620.12648-1-sumeet4linux@gmail.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/thermal_debugfs.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/thermal/thermal_debugfs.c b/drivers/thermal/thermal_debu=
gfs.c
index da02d8f..0f7614e 100644
--- a/drivers/thermal/thermal_debugfs.c
+++ b/drivers/thermal/thermal_debugfs.c
@@ -322,14 +322,11 @@ static int cdev_tt_seq_show(struct seq_file *s, void *v)
 		seq_puts(s, "Transition\tOccurrences\n");
=20
 	list_for_each_entry(entry, &transitions[i], node) {
-		/*
-		 * Assuming maximum cdev states is 1024, the longer
-		 * string for a transition would be "1024->1024\0"
-		 */
-		char buffer[11];
+		char buffer[sizeof("65535->65535")];
+		u32 transition =3D entry->id;
=20
-		snprintf(buffer, ARRAY_SIZE(buffer), "%d->%d",
-			 entry->id >> 16, entry->id & 0xFFFF);
+		snprintf(buffer, sizeof(buffer), "%u->%u",
+			 transition >> 16, transition & 0xffff);
=20
 		seq_printf(s, "%-10s\t%-10llu\n", buffer, entry->count);
 	}
