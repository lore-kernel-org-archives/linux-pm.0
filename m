Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903928;
	b=E9+BtHpEf5jYd2pyRBg2N0rzSFmolIZH6Vt+8ngBlEXfPPhHiXnnzGzvmixDqjMgZcuT
	 weT2xT5OQn632bjpjqT9VH1fUAhYVvovXsT13ZYmAo0RplUJTq40J8XHJ/VYCV/wMer45
	 wHCBnxxHb0GP9EV2sL+wxlxtpf+Ctcg7Q3N/VhIR6zfFDP70XCe4nNkTKtgtBe9D/x5tk
	 DU+Vd312WM4WwfHiAAS4fmNPPgd2vd1YldiSLo4hBjzVod/hVQkvy9TP0uZdiy/4nmh/d
	 xwiEE9Tjosm8GWrqJ3G9KZLuJoZNQEDj9uKTV/38aVwTbNL7jtfaQewymM9HbEPPWlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903928;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Xa8LW3Z7y1O1YfFdDBLf/td5UIrj1aJwU4+VIN4uMYk=;
	b=FN5qU7Ou3TmALVov1VzZhvsS55i1S8xA+qAcq6pLEAlRusYPWEAYiOIDb+EM/Cf+9JIl
	 sMEFOu1belqHpLKvxkwdS833j0y0OxgRRojGQgqG3TVOh5ciSZSVCM/UGg9ouyhMlGRIT
	 3reVtozzZMNW5tWjWnvvsishgYGYlpJRC4k0ICK9HCh6IKrtWfXBPTQanw2+m1vPuU2IJ
	 IOLPOwvWxcEwyNFrNMr9yFdn+SBpfCe3e4jppuzpDJibHjXYWpLYLBhlkmHa3+K1VafOq
	 8RkYf49bd55ngnph3sr+dPqtCKdkc/KIrPfRhzYi6z9EmBDVBI9CHMNnKZaFCFzbGxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=IDslu6Az;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=gyQ7Drjj;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 961FF606A327
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 961FF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=IDslu6Az;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=gyQ7Drjj
Date: Thu, 10 Dec 2026 11:58:44 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903926;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Xa8LW3Z7y1O1YfFdDBLf/td5UIrj1aJwU4+VIN4uMYk=;
	b=IDslu6AzIHk2z9OHNy5jbLstt2FFtpcLFgd52XADLNg+YKVAMAfncOq9dGdLGhQE4D2gg7
	3pNayaJRCFzpVA6c0IrWCMyrhZZArjExUxTWUI/Xi+u5To7XHDsumSIbNKMryjKYfofmv4
	i3TVDnafpdeFz3ZMjlwyOg0YqRO4GJc6iBh+gCmLaaoqUd+KF5bgJWkRW6ztx2+JmmFHJ2
	RFdxLbq6Hv7+U3K/lDag9hQ2CRcylcrksIWS32NrbUH5ihqgMsQFgyWfKKa7qhoYMoVaCB
	EH0/XmYSWpGINoO29OnsenQqXpnFOUqq8jL6UO6Rd9Y4LUkVAi0GeCQqhmpx9Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903926;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Xa8LW3Z7y1O1YfFdDBLf/td5UIrj1aJwU4+VIN4uMYk=;
	b=gyQ7DrjjfqT/uGZinruW4MRLJ0+2cJ69wFRZ+Uq84JEiSmT7rq25+5aQYdn6d4XY1TzS2E
	s/GPx7WDSpokz9CQ==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: runtime: Call rpm_idle() in
 rpm_resume() for active devices
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Ulf Hansson <ulfh@kernel.org>, Brian Norris <briannorris@chromium.org>,
 daniel.lezcano@kernel.org
In-Reply-To: <3453261.aeNJFYEL58@rafael.j.wysocki>
References: <3453261.aeNJFYEL58@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690392462.2286038.7332839730337375729.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     2559eee9a303724049194eedfa8b11d986743d6d
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//2559eee9a303724049194eedfa8b11d986743d6d
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Mon, 30 Nov 2026 16:07:41 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Wed, 02 Dec 2026 21:30:17 +01:00

PM: runtime: Call rpm_idle() in rpm_resume() for active devices

If rpm_resume() actually resumes the device successfully (that is, the
device's runtime resume callback is invoked and does not fail), it calls
rpm_idle() to check whether or not the device really is in use and
possibly start an autosuspend timer for it or advance its last_busy
timestamp.  However, rpm_idle() is not called by rpm_resume() if the
runtime PM status of the device is RPM_ACTIVE to start with, which is
inconsistent and may be confusing.

Most importantly, if no runtime PM references to the given device are
held when rpm_resume() is about to return, skipping the rpm_idle()
invocation means missing an opportunity to suspend the device that is
not otherwise prevented from suspending.  If autosuspend is used by the
device, an autosuspend timer can be expected to be started for it when
rpm_resume() is about to return, but that will not happen if the
device's runtime PM status is RPM_ACTIVE to start with.  The next
opportunity to start an autosuspend timer for the device may not
appear at any time soon.

Address this by rearranging rpm_resume() to call rpm_idle() also if the
device was already active and drop the direct last_busy update carried
out in that case as it is not necessary any more because rpm_idle()
updates last_busy.  Also make the rpm_resume() kerneldoc comment match
the new code flow.

Note that if the device is prevented from suspending when rpm_idle() is
called, the overhead of calling rpm_idle() boils down to checking that
the device in fact cannot be suspended, so it should not be significant.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Reviewed-by: Brian Norris <briannorris@chromium.org>
Link: https://patch.msgid.link/3453261.aeNJFYEL58@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/base/power/runtime.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
index 148a2b5..963b2e3 100644
--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -833,7 +833,8 @@ static int rpm_suspend(struct device *dev, int rpmflags)
  * suspending (deferred_resume) or wait for it to finish.  If the RPM_ASYNC
  * flag is set then queue a resume request; otherwise run the
  * ->runtime_resume() callback directly.  Queue an idle notification for the
- * device if the resume succeeded.
+ * device if the resume succeeded or the device's runtime PM status was
+ * RPM_ACTIVE to start with.
  *
  * This function must be called under dev->power.lock with interrupts disabl=
ed.
  */
@@ -872,14 +873,8 @@ static int rpm_resume(struct device *dev, int rpmflags)
 		pm_runtime_deactivate_timer(dev);
=20
 	if (dev->power.runtime_status =3D=3D RPM_ACTIVE) {
-		/*
-		 * The attempt to resume the device means that it is needed for
-		 * something, so update its last_busy timestamp as in the case
-		 * in which it actually resumes below.
-		 */
-		pm_runtime_mark_last_busy(dev);
 		retval =3D 1;
-		goto out;
+		goto success;
 	}
=20
 	if (dev->power.runtime_status =3D=3D RPM_RESUMING ||
@@ -1009,8 +1004,11 @@ static int rpm_resume(struct device *dev, int rpmflags)
 	}
 	wake_up_all(&dev->power.wait_queue);
=20
-	if (retval >=3D 0)
-		rpm_idle(dev, RPM_ASYNC);
+	if (retval < 0)
+		goto out;
+
+ success:
+	rpm_idle(dev, RPM_ASYNC);
=20
  out:
 	if (parent && !dev->power.irq_safe) {
