Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903936;
	b=HNzBHHEVn12abgEE9+7SpQbn2zpRKEFpvHpqMYPy7NCKb2E1+Y2Or3A9sy7/AYAb0Xss
	 F7LtrXaFSd+Vdm+mNxcQvjmeYQc/QPt9OgkKTVyDfR+J6MFq9i6m0LGiZ3tvURPM3mbe0
	 iYjxMebmp2TlddcMzGDcC3dvQ+Y2ZOU4BZjgxhSggMloZqLZBVnSMN/OypA4SnLuA20ky
	 hgsbmTVMI5KYPLLyygCMfW50wCbsh+B516vY8HLDMDVz3SeZd1MaermSONaAkSXX8bbU8
	 7I2wfRtaEpwgut1/v9C01GxQW5n7HEiFBFmxjt/A239gUP217ifOlU2KYiQXdQIaEAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903936;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=J52vVI9SxAdp+ycMm+rKqiYZOX+Wa/t7GCnITIVtQJU=;
	b=3BvrbRINrzxCWSK7qjF8XB6NNJGuU4BAtZwS3CDWj2v2T0q1ht+WsHJIIgDqiOcTJ9pw
	 k5wxiy8EOHSdDcfZKRfpUA+Hr615WBvy4tQX5dLjpmmXl0qEdgWTyEAyZpZulM190sGbG
	 I6tTKcMkejIYtWbTa6Uz2h14kiw0ExugwWBJQqpdJuPe3PvcESkKwaP5OFGldGwz1UTu7
	 ICTM8lWNvSqgYr1EbnWZYw7PnZ8Bv0D3ffQql0pZV8HaW6tka1Djs/yZA6Upxa5ubaStl
	 xy3i4DW0rfoaMzPB1yKAfPGr9DyjGJmSOyEVdZrmJG8XWUWDiXaM9ug1m+0fBbJkUag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=lSObdWAs;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Z1dODEDO;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FDAA606A323
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FDAA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=lSObdWAs;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Z1dODEDO
Date: Thu, 10 Dec 2026 11:58:52 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903934;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=J52vVI9SxAdp+ycMm+rKqiYZOX+Wa/t7GCnITIVtQJU=;
	b=lSObdWAsL3UMSY3zjCPowXvU25agg6YcWe/riOJhE03J9psPRvsA1efRt2M9DZNwUeVBtV
	gIQTjNOC5TkTcBjuIakkokUJn/PElVGfYkbrh7qWS6TAshDQjaiIYUo5ypbnSlA+vNPWSg
	KZPhcLXkhtbvV+0NylvucY1mNGWlsNPhdOVNj/TdBqh2GApkcalrbNhAYe1205epmBByAe
	RzYMjXJYmYqFsHVrKHtn5hG6GFFu3Y/fHOp18jL+wnlKQuopg8JkBf0IIiuQz+q3HiSwXq
	1+aSKBZ6nDaIi9hSu7xrvQy/U8r8jHTMwnL2jRPgrC3LyqMbnNC0KwxbZgnA7A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903934;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=J52vVI9SxAdp+ycMm+rKqiYZOX+Wa/t7GCnITIVtQJU=;
	b=Z1dODEDOao5kJbMkheRVss9iM+GG5Gziwx5PIbL0bztprrI0mZ8gL/RuHXiAMNIEcjjwsN
	IHQny4tYIUMwq2Bw==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: runtime: Update stale
 pm_runtime_put_sync() kerneldoc comment
Cc: Brian Norris <briannorris@chromium.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Ulf Hansson <ulfh@kernel.org>, daniel.lezcano@kernel.org
In-Reply-To: <23323169.EfDdHjke4D@rafael.j.wysocki>
References: <23323169.EfDdHjke4D@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690393225.2286038.6526445720281321710.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     67d00d98e9b400ad86b29d548044af7bd5135a38
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//67d00d98e9b400ad86b29d548044af7bd5135a38
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Tue, 24 Nov 2026 16:39:01 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Tue, 01 Dec 2026 21:49:33 +01:00

PM: runtime: Update stale pm_runtime_put_sync() kerneldoc comment

The pm_runtime_put_sync() kerneldoc comment still claims that it does not
update the last access time which is not correct any more.  Also the
suggestion to use pm_runtime_put_sync_autosuspend() or instead of
pm_runtime_put_sync() for devices with autosuspend enabled is outdated.

Make that kerneldoc comment more up to date.

Fixes: 26236a3e8803 ("PM: runtime: Update last_busy before calling rpm_suspen=
d() in rpm_idle()")
Reported-by: Brian Norris <briannorris@chromium.org>
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Reviewed-by: Brian Norris <briannorris@chromium.org>
Link: https://patch.msgid.link/23323169.EfDdHjke4D@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 include/linux/pm_runtime.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/pm_runtime.h b/include/linux/pm_runtime.h
index fcc7dd7..db28b46 100644
--- a/include/linux/pm_runtime.h
+++ b/include/linux/pm_runtime.h
@@ -668,9 +668,9 @@ DEFINE_GUARD_COND(pm_runtime_active_auto, _try_enabled,
  * Decrement the runtime PM usage counter of @dev. If the counter drops to z=
ero,
  * synchronously evaluate and trigger idle/suspend handling.
  *
- * Note that this does not update the last access time, but it does respect
- * existing autosuspend timers. If @dev uses autosuspend, consider using
- * pm_runtime_put_sync_autosuspend() or pm_runtime_put_sync_suspend() instea=
d.
+ * This updates the last access time and respects existing autosuspend timer=
s.
+ * If @dev uses autosuspend and respecting its autosuspend delay is not
+ * desirable, consider using pm_runtime_put_sync_suspend() instead.
  *
  * The runtime PM usage counter of @dev remains decremented in all cases, ev=
en
  * if it returns an error code.
