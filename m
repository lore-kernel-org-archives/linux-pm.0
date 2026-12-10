Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903937;
	b=wpTw41a53WUV0a/548rrH6HVlB2y3RxB30DTxmpj/IUlh8wDhkyT3xiTjDNdZ9VO/vdk
	 8Z2soDHos9VkO/2ri/HJbGo1fgtTfY5SLb52btUmnGUFs3ZuJV515zwoj0VSG1r2l1ogS
	 LUEFIrzh49KZE8oxVNevH77llU80RTdv+dvzPAK5XzM/MyJ+Ca7EmFhfMYNhc+IATOpEO
	 YqCT0HtMui/RQpCRTBodt9wSt4VwAv5FobD536j6yZjfs7Ais4TTlanxcAGAIUF8NlpAu
	 +7Pc2bglzKm48tCv0c8xpVg93BLU5J83y8eNcgfI7cwVTRBkFmHHZkEUyiJma9NkO6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903937;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=nvNIVAAMtSYDVRwr6D1VS2FNZfeEn3uCNEgRzxphqpI=;
	b=uhxcvEbR2E7rlppvnd/tF9Tk5mQdnEHgAvNIIWQUo/oL4Mu55c/vLC/FZINq6RWwZKM2
	 NV46ncJ0CKJjdqVmd7Tw4PyGVu9WfgxiDDqP51jYCi/cQU4f5iE/JoXNv1Q8R/H5ul/c0
	 A0vzxVoBCEYVDONJcDk+vBuWnbi2TC06l+GuCO1okCedNlwm1c2ifCXX8GGROkFYyEJVk
	 W65KeB0S2w6su4m7hm73aZqNMMU3/sDUZBNWe7vhujZewj9OG+io8rri8o59u6DreUKO8
	 //feBb6FWqBz2w4AHOJ0KrOITUV6v18Wr2tJGEGAXEbi3rWyfa7azcL+M3nhIV45oGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ge3mjzEI;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=aRlWpFGe;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CD9606A327
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5CD9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ge3mjzEI;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=aRlWpFGe
Date: Thu, 10 Dec 2026 11:58:53 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903935;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nvNIVAAMtSYDVRwr6D1VS2FNZfeEn3uCNEgRzxphqpI=;
	b=ge3mjzEIPWzYFW9gnG5IN5392Tyg8LK6+UXIQnzCq925Uc1Ev1pPgHTC3qgaBtt4RMTi7d
	+XH/Iz1hChkEkMFwicuClITjZXOyayZQ9hH2F/She6zdqMFO4hOk2m31KSx3fhsIm8kqK5
	IV26By5bvJmMYDM16kBK71IlNJNJSiKbzgnzxFtCck8KMl+LYTE1joLN5zQCadPeyTJeHJ
	TdNsy1zjy7fFb63IsqbmVX225C20jARZBQZgaT7q8sts+MCGx2kH0ZDx4FtOOJ4G9nq14T
	DZlcavxKhTuA9Y9KDVu4TzbfgnmJfuJYBFtn1NlH+tTxTFGr7mrIX5N8qYg/PQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903935;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nvNIVAAMtSYDVRwr6D1VS2FNZfeEn3uCNEgRzxphqpI=;
	b=aRlWpFGeqqRC58BcyI+xqSaVSVTbmSxExBNhdQtdg+IR8YzoBKnE0dRwscmGnCs2BWxLq7
	gk9RxGzYoOTb9iBQ==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: runtime: Update last_busy in all
 rpm_idle() paths
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Ulf Hansson <ulfh@kernel.org>, Brian Norris <briannorris@chromium.org>,
 daniel.lezcano@kernel.org
In-Reply-To: <2373315.iZASKD2KPV@rafael.j.wysocki>
References: <2373315.iZASKD2KPV@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690393380.2286038.11655826833946522092.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     236d545edb010930b8b6cc5ff6c535643044dda6
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//236d545edb010930b8b6cc5ff6c535643044dda6
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Tue, 24 Nov 2026 16:37:51 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Tue, 01 Dec 2026 21:49:23 +01:00

PM: runtime: Update last_busy in all rpm_idle() paths

The changelog of commit 26236a3e8803 ("PM: runtime: Update last_busy
before calling rpm_suspend() in rpm_idle()") stated that rpm_idle() only
needed to update last_busy when it was about to call rpm_suspend(), but
that is incorrect.  There are still cases in which a device may be
autosuspended earlier than expected.

Namely, when rpm_idle() returns without calling rpm_suspend(), for example
because the callback has returned a transient error, while an autosuspend
timer is running, the timer may suspend the device without respecting the
autosuspend delay.  Moreover, an autosuspend timer may fire while the
callback is running in rpm_idle() and it will not see the new last_busy
value in that case.

To address these cases, add one more pm_runtime_mark_last_busy() call to
rpm_idle(), before the first retval check, and add a comment next to it
to explain the rationale for updating last_busy at that point.

Fixes: 26236a3e8803 ("PM: runtime: Update last_busy before calling rpm_suspen=
d() in rpm_idle()")
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Reviewed-by: Brian Norris <briannorris@chromium.org>
Link: https://patch.msgid.link/2373315.iZASKD2KPV@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/base/power/runtime.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
index a71afae..bdcf1f1 100644
--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -538,6 +538,13 @@ static int rpm_idle(struct device *dev, int rpmflags)
 	else if (dev->power.idle_notification)
 		retval =3D -EINPROGRESS;
=20
+	/*
+	 * Since an autosuspend timer may be running and the new last_busy value
+	 * needs to be seen by it, update last_busy before returning an error or
+	 * dropping the spinlock and allowing the timer function to grab it.
+	 */
+	pm_runtime_mark_last_busy(dev);
+
 	if (retval)
 		goto out;
=20
