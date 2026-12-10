Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903940;
	b=YCA06VV/Kig6h5hCSSnjnHsRwIYFGVD7+6NHO7+tp6bid4ca6pZj/rfd/yMPVhnMdvbe
	 FpB2euUagY1PsD87/rX80C9Ugl17qgdRYFtNt3KUeilp1ud3ZFk+MkHekA6PPxITKyoXY
	 TWfEb7rmaz/gkbtBZ5JgNFh0cxEXqczgPBSqXPS4mKRlafAzYDGm+6SuyUW1I49I5nciu
	 kmt5d/JgzoYCY3XO8j2OI90NmYaNAoaXutYGEcXFFXlo8O63iwq3rEfGFhp0HJuikmELt
	 SZoZ4EQ1C0yFEtSdbIq5KxKv+KoQQyKyKhK6Raib+AQFiQsJN0Y9JneXYg6W3aGCeFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903940;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=pplcLLkjjKQ04j+ZtDC0uN4UAfyd6Uq0lufwpGToFB8=;
	b=23CbEl8zgnFPn+YPr6IXR7RFYBI1fk58jVTofY9RPyv2bmySa6mfy6qFc1Y7MnSGeJo2
	 eg6hzIwAGarZpxDPVq5C2cwWslEjWOVgWtvzYDU8xkjlEBfFfHl1G6L+p+7qnSCAJc0Mf
	 qci/Wqo1xcBN4HUQmacZFhD674OFTG2r7Zz/BX1eae0w2qsSJ9oD4ysBzdrsEVod/xw4q
	 iDxaVXNgaFziKFcanA3HqL4J9Y2bMbFvRTs0J7ydpkmtfpAamZB5it7sfJV+oSlNdE4Yi
	 +t14BI+7CrQklEMcUNKWO0Y8sxGJc+/0OvYT0fPJeMmWvfM0TILTWqIlYbbaAWTzAHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0mjVzUFr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xngnkAQD;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133B5606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 133B5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0mjVzUFr;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xngnkAQD
Date: Thu, 10 Dec 2026 11:58:56 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903938;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pplcLLkjjKQ04j+ZtDC0uN4UAfyd6Uq0lufwpGToFB8=;
	b=0mjVzUFrb1kgLi1ULQG+kGbaRHDX+WUmbrLEnouq2huBf8cTe5+FoWQ4SA80euVuVsUd4O
	/jsf070ZuVFwL8Uq2ADES6JKxciMSLxpBL7auMVHRwDeTZjsArZsUcybm8UcvQWHx/qL/m
	1lD6vHuJl2uB7Pi/u0HkM9JdOwJB+FYIjtzssQ7BhQ5nQdonuWtKx2ykP9BIxfchR6uYht
	ki9r5qf6OENkcSlB6eXBPYCOew1BzUYwf1TjH6mj0Yo8kTH7gAbaS8nkxmKHXV8kghJPCs
	LSSjIlLdu/kdpqEUIx8dyrnc8PheiXxW6LbeZRnp0bTq+MZgw+nZqSGL998QNQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903938;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pplcLLkjjKQ04j+ZtDC0uN4UAfyd6Uq0lufwpGToFB8=;
	b=xngnkAQDqOR55cP+67ofQM0r27WySoEo3LN7M10jd6C+B36Dj2bYMeTa8mtu2EEQtLBUAw
	8o1FZQLBKMBmh6Cg==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: runtime: Add memory barrier before
 reading last_busy
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Brian Norris <briannorris@chromium.org>, Ulf Hansson <ulfh@kernel.org>,
 daniel.lezcano@kernel.org
In-Reply-To: <14142601.uLZWGnKmhe@rafael.j.wysocki>
References: <14142601.uLZWGnKmhe@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690393688.2286038.933890931959819301.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     747588f60342a50462aa97378419869dc9db89aa
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//747588f60342a50462aa97378419869dc9db89aa
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Tue, 24 Nov 2026 16:31:51 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Tue, 01 Dec 2026 21:48:53 +01:00

PM: runtime: Add memory barrier before reading last_busy

The users of pm_runtime_put_sync_autosuspend() and
pm_runtime_put_autosuspend() can expect that the autosuspend delay of
the device will be respected after calling one of them because they
both invoke pm_runtime_mark_last_busy() upfront.  However, that may not
happen due to a leftover autosuspend timer running when the last_busy
update takes place, in which case rpm_suspend() triggered by the timer
may run in parallel with the lockless last_busy update.

Namely, the last_busy access in pm_runtime_autosuspend_expiration()
called by rpm_suspend() may be reordered before the initial read of the
device's runtime PM usage counter in rpm_suspend(), and if last_busy
gets updated between those two reads, the update will be missed and the
device may be suspended right away.

To prevent that from occurring, add a read memory barrier before the
last_busy read in pm_runtime_autosuspend_expiration() along with a
comment explaining the reason for adding it.

Fixes: b3db492e8335 ("PM: runtime: Mark last busy stamp in pm_runtime_put_aut=
osuspend()")
Fixes: e24e0630b5ba ("PM: runtime: Mark last busy stamp in pm_runtime_put_syn=
c_autosuspend()")
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reported-by: Brian Norris <briannorris@chromium.org>
Closes: https://lore.kernel.org/all/awC0tcqgq2KvCyxO@google.com/
Reviewed-by: Brian Norris <briannorris@chromium.org>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Link: https://patch.msgid.link/14142601.uLZWGnKmhe@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/base/power/runtime.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
index 0b15c71..c295acf 100644
--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -186,6 +186,13 @@ u64 pm_runtime_autosuspend_expiration(struct device *dev)
 	if (autosuspend_delay < 0)
 		return 0;
=20
+	/*
+	 * Prevent last_busy updates occurring before the rpm_drop_usage_count()
+	 * invocations in __pm_runtime_idle() and __pm_runtime_suspend() from
+	 * being missed if the last_busy access below gets reordered before the
+	 * initial usage counter check in rpm_suspend().
+	 */
+	smp_rmb();
 	expires  =3D READ_ONCE(dev->power.last_busy);
 	expires +=3D (u64)autosuspend_delay * NSEC_PER_MSEC;
 	if (expires > ktime_get_mono_fast_ns())
