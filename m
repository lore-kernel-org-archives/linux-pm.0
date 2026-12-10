Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903904;
	b=myz4Wft6lP2732srQktyvmiyMmnh9FStqaU6rYLclaLa42CMRtAEZc97Z1YyjPzP8Qbu
	 X3jarZmt7TTjWvn6vblYqXb7nJVxrRnEfbtvTM8vr5Ok5rrGgep6K8M4fZX1dZKgMRVSU
	 8rJA1S/pcXO+6UciC9QGojk+h9LcN00qegnMHXM2Ad1f+FIwQI0mSVZ3l9ERBdpynL6Nl
	 sfQyGumtDvwb3iZO1odpJBoQhW+esL/5dabi0uR+3CYF76yOeWgfCkquzV3KMZGOI4etO
	 Zf7xY/lt+gipdlFTjZN2SkcNmIj0x8rnZkT6xqHMyELZaZdFMlJaS6iIvDrQhGcl57g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903904;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=vEvE6+LV0YlZqSvIbzWSOHPkLIdEdH060+FHIqSgRn8=;
	b=S73zhMQrFoUpMClfGEo9grv1Ulaa6CZAOQ+6P38Dw1UDMPbWrS7bEmuNxG80bT/uyDf5
	 clIFNobVB98A6yIRzeFE+adAz8Sq68vAJ3fBCRPDZQ2Hr+AytkWRUrsBenVUgyIyj+jJ6
	 FOdLt5+lGY9nN/4LVPh4TQtJjjk+zxBXLAw2bvi8wi9c7df3wdtgFEYrhBlqTJbDhNPg0
	 6I8IrOoReTYAttrTMkaF91c/Po9/1X1N4ZWJ2sA0XD5eJCHthRANsdq29nglPTTtupoIv
	 phW3v/f9A7r6tuJp5Kq1O3/VrAE4f/DLhONOKhsq9but2SmKGedxcrs2F8NR6OUvEFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=u1wHFHy5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=W3cHlrQP;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9F4606A681
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9F4606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=u1wHFHy5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=W3cHlrQP
Date: Thu, 10 Dec 2026 11:58:20 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903902;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vEvE6+LV0YlZqSvIbzWSOHPkLIdEdH060+FHIqSgRn8=;
	b=u1wHFHy5AtoHbuwOxqFLUOqJh6ONWCZF0Gal72TkD0tudVGtCl7EmV4vtRsW5z5uL2+pkl
	BaRLugrMw5sUKeX3Ifn9rjB4UOr+FljmIyKmA5nrOb3UI8JjezfKMBpfn0cyCdw6oaySSg
	Ru8rCJjVbB7o24P3yAs/p42iKyV0Sw7l4yUZntwYnpY4wfgXXCsAnjz6hqkd5iuSYb4B1Q
	cim9QDRzS7Bm6HpiRalOzmP9PdfThwnaaCv/t3+fS/gvMucsA7mp1kqajITChyQGFqk40P
	XUQ5xc6N/A1pp7a/9E6KkutZdbTk/W17GVfCSllD1OdOmwYW5yXXJtms3rqTdw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903902;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vEvE6+LV0YlZqSvIbzWSOHPkLIdEdH060+FHIqSgRn8=;
	b=W3cHlrQP26m4meBQJ+fE4dZMsSjTG2G4aGgaSeSBiL4BoWO1FRiaFnBba4UZ8nhmXsrtOK
	UYuGr2SYkDlLbEDw==
From: "thermal-bot for Brian Norris" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: runtime: Document automatic
 last_busy updates for idle/put helpers
Cc: Brian Norris <briannorris@chromium.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To:
 <20261203114105.2.I784485714a0b997df1c2f7bc62008d17be89126c@changeid>
References:
 <20261203114105.2.I784485714a0b997df1c2f7bc62008d17be89126c@changeid>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690390042.2286038.6386999059775095236.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     666b1e195efa0084222150ab27717042a1f31bf2
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//666b1e195efa0084222150ab27717042a1f31bf2
Author:        Brian Norris <briannorris@chromium.org>
AuthorDate:    Thu, 03 Dec 2026 11:41:03 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 20:32:34 +01:00

PM: runtime: Document automatic last_busy updates for idle/put helpers

Now that rpm_idle() and __pm_runtime_idle() automatically update
power.last_busy before suspending or dropping the usage count [1],
update the kernel-doc comments for pm_runtime_idle(), pm_request_idle(),
and pm_runtime_put() to reflect this.

Also clarify in pm_runtime_autosuspend() that it respects the
autosuspend delay unlike pm_runtime_suspend(), since this remains as a
rare case where *_autosuspend() suffixes represent important
differences.

Factor these updates into Documentation/power/runtime_pm.rst, where
there are fewer cases where pm_runtime_mark_last_busy() is needed.

[1] commit 26236a3e8803 ("PM: runtime: Update last_busy before calling rpm_su=
spend() in rpm_idle()")
    commit f25af755f2fe ("PM: runtime: Avoid suspends without respecting auto=
suspend delay")
    commit 236d545edb01 ("PM: runtime: Update last_busy in all rpm_idle() pat=
hs")

Signed-off-by: Brian Norris <briannorris@chromium.org>
Link: https://patch.msgid.link/20261203114105.2.I784485714a0b997df1c2f7bc6200=
8d17be89126c@changeid
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 Documentation/power/runtime_pm.rst | 11 +++--------
 include/linux/pm_runtime.h         | 21 ++++++++++++---------
 2 files changed, 15 insertions(+), 17 deletions(-)

diff --git a/Documentation/power/runtime_pm.rst b/Documentation/power/runtime=
_pm.rst
index 5694565..d29d45b 100644
--- a/Documentation/power/runtime_pm.rst
+++ b/Documentation/power/runtime_pm.rst
@@ -405,8 +405,9 @@ probe. This can happen with systems such as the network d=
evice layer.
 It may be desirable to suspend the device once ->probe() has finished.
 Therefore the driver core uses the asynchronous pm_request_idle() to submit a
 request to execute the subsystem-level idle callback for the device at that
-time.  A driver that makes use of the runtime autosuspend feature may want to
-update the last busy mark before returning from ->probe().
+time.  Because pm_request_idle() updates the last busy mark automatically,
+drivers using autosuspend do not need to update it before returning from
+->probe().
=20
 Moreover, the driver core prevents runtime PM callbacks from racing with the=
 bus
 notifier callback in __device_release_driver(), which is necessary because t=
he
@@ -1097,12 +1098,6 @@ accordingly.
 		pm_runtime_use_autosuspend(dev);
=20
 		/*
-		 * Update last busy timestamp so the driver core's post-probe
-		 * pm_request_idle() respects the autosuspend delay.
-		 */
-		pm_runtime_mark_last_busy(dev);
-
-		/*
 		 * devm_pm_runtime_enable() ensures that pm_runtime_disable()
 		 * and pm_runtime_dont_use_autosuspend() are called upon driver
 		 * unbind.
diff --git a/include/linux/pm_runtime.h b/include/linux/pm_runtime.h
index db28b46..7e27700 100644
--- a/include/linux/pm_runtime.h
+++ b/include/linux/pm_runtime.h
@@ -355,9 +355,8 @@ static inline int pm_runtime_force_resume(struct device *=
dev) { return -ENXIO; }
  * pm_runtime_idle - Conditionally initiate autosuspend of a device or suspe=
nd it.
  * @dev: Target device.
  *
- * Invoke the "idle check" callback of @dev and, depending on its return val=
ue,
- * initiate autosuspend of @dev or suspend it (depending on whether or not
- * autosuspend has been enabled for it).
+ * Update the last access time of @dev, invoke its "idle check" callback, and
+ * if successful, initiate autosuspend of @dev (if enabled) or suspend it.
  *
  * Return:
  * * %0: Success.
@@ -406,7 +405,8 @@ static inline int pm_runtime_suspend(struct device *dev)
  *
  * First update the last access time, then initiate autosuspend of @dev or
  * suspend it (depending on whether or not autosuspend is enabled for it)
- * without engaging its "idle check" callback.
+ * without engaging its "idle check" callback. Unlike pm_runtime_suspend(),
+ * this respects any configured autosuspend delay.
  *
  * Return:
  * * %1: Success; device was already suspended.
@@ -445,8 +445,10 @@ static inline int pm_runtime_resume(struct device *dev)
  * pm_request_idle - Request an asynchronous idle check for a device.
  * @dev: Target device.
  *
- * Asynchronously request the PM core to evaluate whether @dev can be idled
- * or suspended, invoking its ->runtime_idle() callback if provided.
+ * Update the last access time of @dev and asynchronously request the PM core
+ * to evaluate whether @dev can be idled or suspended, invoking its
+ * ->runtime_idle() callback if provided (and respecting any configured
+ * autosuspend delay if autosuspend is enabled).
  *
  * Return:
  * * %0: Success.
@@ -578,9 +580,10 @@ static inline int pm_runtime_resume_and_get(struct devic=
e *dev)
  * pm_runtime_put - Drop device usage counter and request asynchronous idle =
check.
  * @dev: Target device.
  *
- * Decrement the runtime PM usage counter of @dev. If the counter reaches ze=
ro
- * and the device has no active child dependencies, asynchronously request t=
he
- * PM core to idle or suspend the device.
+ * Update the last access time of @dev and decrement its runtime PM usage
+ * counter. If the counter reaches zero and the device has no active child
+ * dependencies, asynchronously request the PM core to idle or suspend the
+ * device (respecting its autosuspend delay if autosuspend is enabled).
  */
 static inline void pm_runtime_put(struct device *dev)
 {
