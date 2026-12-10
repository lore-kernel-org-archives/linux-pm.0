Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903902;
	b=Q+kEbklz//w5kybp7tENfs9PMsWb8/aZ2damKqhoJZovoJNefFXaLf+y3AmAqtRzgXuO
	 FuSpvpstvKFhQcrB1LcS3M/I388Fqw4cmJhhProexf9NNU/eRZMzSC9uL2GEz6ruJt0iO
	 5JMFfAEqU6V8Nf45j+nng10q24xv1BDuGdfWh21xjgY5VS+59KRnOu3iM6DZrkmqBeD9I
	 xURHIdHbKGKN/RUZuY65g4z8kP3yzZ64j3tDYG3Y+BZOkEdhhWmcGLZLE3eNuHIw3yzEF
	 borVHF/C682a3a9noGj3eyC06ZbdxtwJaPDP7eACCmqEECGKNK9MnsB9+J6SW1mLkmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903902;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=kEOR1ZydSzZYZqzII0t3DBx2Ri1Ei3mrAvSelh2AUZw=;
	b=kYJV+8BaGdyV+JnOfN8G6aAFsDLWWA8dm1i1HO8MdLqxtiUTS2DccmtqwaqjJS9EOyNx
	 MXuYo2zZWUVMEpIdKq1ajsXQxRHPhMqQ81jxDaD39agoJUfefl2TOJeqocsL1mBJZxAfD
	 M1om6qkSKNuphuEuqKQ4qQ2Z+JdxVI0LF3VpNgrUM79A46LGg0/6UiqIGVAOFqiIAfkUL
	 zBY/zADsW7V0jvDMEal14lZm2973H8UzKgWhXw2kF9WBZANDR1znR218DmOYT8EcaJaSG
	 dEZoT+hRQRLlBSd16rQIWb3K4Y5zNBMQRH62L67RvG1BBKUrhoPo5tbJflnSGHG0r3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MPjvBc2N;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="shLQ2/FN";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D006C606A6A5
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D006C606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=MPjvBc2N;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=shLQ2/FN
Date: Thu, 10 Dec 2026 11:58:18 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903900;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kEOR1ZydSzZYZqzII0t3DBx2Ri1Ei3mrAvSelh2AUZw=;
	b=MPjvBc2NL/34Yz/Of5KuGN1Hg72ZQ3EVBNbJf9Gzs2HhreiQvNjjTAb8/rNUXwXOXQVTk/
	mcqSe/jIbnA6xfAE4UvhaVTszKb+sm7v2/o9sAcNF5nsU//hXsW2hj+sYBSlRxg3Rzhzzl
	QPBhUUts4GVnu4ya/iJ5U++fv2DdTvyRfMmKBIxeGKUMHiB6gNlQSI3Zg/jv7F4i4re4XI
	f6N5xoqjuHZJtoekDqYMYxEcNRtQoyLPvMzvP2PqhJOdHGsnhpVxxoZZBBObzRPKxk2eJr
	j6dyneELVBbtjinSV2RV4o8gOfzIVo+vae8hd2MvAd1od+RWOABc3OneGqF19Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903900;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kEOR1ZydSzZYZqzII0t3DBx2Ri1Ei3mrAvSelh2AUZw=;
	b=shLQ2/FNDc+IxnN5t4LtwL+rDHys6gNhfzjpK2rrc6zvooZ2/cJmm0mMza9CIoUDGfncob
	8nJnxiTgEGPym9CA==
From: "thermal-bot for Brian Norris" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: runtime: Deprecate *_autosuspend()
 put and guard helpers in pm_runtime.h
Cc: Brian Norris <briannorris@chromium.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To:
 <20261203114105.3.I612b0b90d56da7c77168d567529bace7612a41c7@changeid>
References:
 <20261203114105.3.I612b0b90d56da7c77168d567529bace7612a41c7@changeid>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690389884.2286038.7856715265626007369.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     6113bd5eb8de27b0b565b4cf4de6e252e4e2ea68
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//6113bd5eb8de27b0b565b4cf4de6e252e4e2ea68
Author:        Brian Norris <briannorris@chromium.org>
AuthorDate:    Thu, 03 Dec 2026 11:41:04 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 20:32:34 +01:00

PM: runtime: Deprecate *_autosuspend() put and guard helpers in pm_runtime.h

Now that rpm_idle() and __pm_runtime_idle() update power.last_busy
before suspending or dropping the usage count [1], pm_runtime_put(),
pm_runtime_put_sync(), and the PM_RUNTIME_ACQUIRE*() macros
automatically update power.last_busy and respect any configured
autosuspend delay.

This makes pm_runtime_put_autosuspend(),
pm_runtime_put_sync_autosuspend(), and the
PM_RUNTIME_ACQUIRE*_AUTOSUSPEND() variants largely redundant with their
no-suffix counterparts, differing mainly in that they bypass
->runtime_idle() and that pm_runtime_put() returns void rather than int.

Separately, I'm working on removing their remaining differences [2][3].

Regardless, at this point, the differences are hardly noticeable, and
therefore it makes little sense to have runtime PM users make a choice
between them -- we should simply recommend the simpler-named choice
(e.g., pm_runtime_put(), rather than pm_runtime_put_autosuspend()), and
prepare to remove the suffixed versions.

Update the comments in include/linux/pm_runtime.h to reflect these
recommendations and reduce mentions of the deprecated *_autosuspend()
variants.

For kerneldoc, I turn the deprecated functions into non-kerneldoc (/*
instead of /**), so we can stop bothering with the full documentation
format, and they stop appearing in the rendered HTML.

[1] commit 26236a3e8803 ("PM: runtime: Update last_busy before calling rpm_su=
spend() in rpm_idle()")
    commit f25af755f2fe ("PM: runtime: Avoid suspends without respecting auto=
suspend delay")
    commit 236d545edb01 ("PM: runtime: Update last_busy in all rpm_idle() pat=
hs")

[2] .runtime_idle() should go away eventually, per discussions here and
    elsewhere:

    https://lore.kernel.org/all/avXs826ikSctpUnA@google.com/

[3] Much of this series has landed:

    [PATCH 00/13] PM: runtime: Convert pm_runtime_put_autosuspend() and frien=
ds to a void function
    https://lore.kernel.org/all/20261006231900.3230373-1-briannorris@chromium=
.org/

Signed-off-by: Brian Norris <briannorris@chromium.org>
Link: https://patch.msgid.link/20261203114105.3.I612b0b90d56da7c77168d567529b=
ace7612a41c7@changeid
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 include/linux/pm_runtime.h | 83 ++++++++++++++-----------------------
 1 file changed, 32 insertions(+), 51 deletions(-)

diff --git a/include/linux/pm_runtime.h b/include/linux/pm_runtime.h
index 7e27700..abf148b 100644
--- a/include/linux/pm_runtime.h
+++ b/include/linux/pm_runtime.h
@@ -584,32 +584,18 @@ static inline int pm_runtime_resume_and_get(struct devi=
ce *dev)
  * counter. If the counter reaches zero and the device has no active child
  * dependencies, asynchronously request the PM core to idle or suspend the
  * device (respecting its autosuspend delay if autosuspend is enabled).
+ *
+ * This handles both autosuspend and non-autosuspend devices and is preferred
+ * over pm_runtime_put_autosuspend() for new code.
  */
 static inline void pm_runtime_put(struct device *dev)
 {
 	__pm_runtime_idle(dev, RPM_GET_PUT | RPM_ASYNC);
 }
=20
-/**
- * pm_runtime_put_autosuspend - Update the last access time, drop usage coun=
ter
- * and request autosuspend.
- * @dev: Target device.
- *
- * Update the last access time of @dev and decrement its runtime PM usage
- * counter. If the counter drops to zero, asynchronously request the PM core=
 to
- * suspend the device once its autosuspend delay has elapsed.
- *
- * Return:
- * * %1: Success. Usage counter dropped to zero, but device was already susp=
ended.
- * * %0: Success.
- * * %-EINVAL: Runtime PM error.
- * * %-EACCES: Runtime PM disabled.
- * * %-EAGAIN: Runtime PM usage counter became non-zero or Runtime PM status
- *   change ongoing.
- * * %-EBUSY: Runtime PM child_count non-zero.
- * * %-EPERM: Device PM QoS resume latency 0.
- * * %-EINPROGRESS: Suspend already in progress.
- * * %-ENOSYS: %CONFIG_PM not enabled.
+/*
+ * Deprecated for new code. Prefer pm_runtime_put(), as it is functionally
+ * equivalent.
  */
 static inline int pm_runtime_put_autosuspend(struct device *dev)
 {
@@ -630,6 +616,10 @@ DEFINE_GUARD(pm_runtime_active_auto, struct device *,
  * The difference between the "_try" and "_try_enabled" variants is that the
  * former do not produce an error when runtime PM is disabled for the given
  * device.
+ *
+ * Prefer pm_runtime_active* guards over pm_runtime_active_auto*. The latter
+ * are functionally equivalent to their non-auto counterparts and will be
+ * removed eventually.
  */
 DEFINE_GUARD_COND(pm_runtime_active, _try,
 		  pm_runtime_get_active(_T, RPM_TRANSPARENT), _RET =3D=3D 0)
@@ -640,7 +630,20 @@ DEFINE_GUARD_COND(pm_runtime_active_auto, _try,
 DEFINE_GUARD_COND(pm_runtime_active_auto, _try_enabled,
 		  pm_runtime_resume_and_get(_T), _RET =3D=3D 0)
=20
-/* ACQUIRE() wrapper macros for the guards defined above. */
+/*
+ * ACQUIRE() wrapper macros for the guards defined above.
+ *
+ * Prefer:
+ *   PM_RUNTIME_ACQUIRE()
+ *   PM_RUNTIME_ACQUIRE_IF_ENABLED()
+ *
+ * over:
+ *   PM_RUNTIME_ACQUIRE_AUTOSUSPEND()
+ *   PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND()
+ *
+ * The AUTOSUSPEND variants are functionally equivalent to their
+ * non-AUTOSUSPEND counterparts and will be removed eventually.
+ */
=20
 #define PM_RUNTIME_ACQUIRE(_dev, _var)			\
 	ACQUIRE(pm_runtime_active_try, _var)(_dev)
@@ -675,6 +678,9 @@ DEFINE_GUARD_COND(pm_runtime_active_auto, _try_enabled,
  * If @dev uses autosuspend and respecting its autosuspend delay is not
  * desirable, consider using pm_runtime_put_sync_suspend() instead.
  *
+ * pm_runtime_put_sync() handles both autosuspend and non-autosuspend devices
+ * and is preferred over pm_runtime_put_sync_autosuspend() for new code.
+ *
  * The runtime PM usage counter of @dev remains decremented in all cases, ev=
en
  * if it returns an error code.
  *
@@ -703,9 +709,8 @@ static inline int pm_runtime_put_sync(struct device *dev)
  * Decrement the runtime PM usage counter of @dev. If the counter drops to z=
ero,
  * suspend the device synchronously.
  *
- * This API differs from pm_runtime_put_sync() and
- * pm_runtime_put_sync_autosuspend() in that it ignores any outstanding
- * autosuspend delays.
+ * This API differs from pm_runtime_put_sync() in that it ignores any
+ * outstanding autosuspend delays.
  *
  * The runtime PM usage counter of @dev remains decremented in all cases, ev=
en
  * if it returns an error code.
@@ -728,33 +733,9 @@ static inline int pm_runtime_put_sync_suspend(struct dev=
ice *dev)
 	return __pm_runtime_suspend(dev, RPM_GET_PUT);
 }
=20
-/**
- * pm_runtime_put_sync_autosuspend - Update the last access time of a device,
- * drop device usage counter and autosuspend if 0.
- * @dev: Target device.
- *
- * Update the last access time of @dev and decrement its runtime PM usage
- * counter. If the counter drops to zero, synchronously suspend the device (=
or
- * schedule autosuspend if the delay has not elapsed).
- *
- * Prefer this API over pm_runtime_put_sync() for devices that use autosuspe=
nd.
- *
- * The runtime PM usage counter of @dev remains decremented in all cases, ev=
en
- * if it returns an error code.
- *
- * Return:
- * * %1: Success. Usage counter dropped to zero, but device was already susp=
ended.
- * * %0: Success.
- * * %-EINVAL: Runtime PM error.
- * * %-EACCES: Runtime PM disabled.
- * * %-EAGAIN: Runtime PM usage counter became non-zero or Runtime PM status
- *   change ongoing.
- * * %-EBUSY: Runtime PM child_count non-zero.
- * * %-EPERM: Device PM QoS resume latency 0.
- * * %-EINPROGRESS: Suspend already in progress.
- * * %-ENOSYS: %CONFIG_PM not enabled.
- * * Other values and conditions for the above values are possible as return=
ed
- *   by Runtime PM suspend callbacks.
+/*
+ * Deprecated for new code. Prefer pm_runtime_put_sync(), as it is functiona=
lly
+ * equivalent.
  */
 static inline int pm_runtime_put_sync_autosuspend(struct device *dev)
 {
