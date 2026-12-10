Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903939;
	b=FF3DBv22KwNp5VrdIjVxywsRf3GqLo9/mg7R3mO7/l9Ovig57UeNxVSKORG5OOZ8wttj
	 /EjVveTVElKdkEYQjp5YwV8v6D0PoUYPLb5pB89wGyhI7q8GKcI8gITYSrOOPJtzNLRb3
	 cS0cQqZH8FkuZ9wLYZ/l4DUgybb77VOQOcigiclB7IkQJFSbdLEb/emIFOMrvGXi/fTfE
	 eTKfgB/Ag+udaXV5XHI+mjj/FZbcBo7dWTQRUtSbBF5yXZsAaOhYz4LsS6ecKve+qBilM
	 l2EE/9U7k1+fQ1lYQBzsy6vbVp1eiA7tdpQVHUK/2pqr75oqApOZFwDdpbjFKrJQV2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903939;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=JJjcwgpLU87GfAVcaLVDBZnf07w2sFZnC+MOfMFvong=;
	b=406+yezDdHP1b2i0b49puRS8VDqrjhME0NzSL5zXWlqot6ILoaSkv5590RZyUDEh8eaC
	 yw4ZTjRya25kcss/aw08524joxUZKyoRhAtrdMBAY8Bs+JjdRYcvWbVl44gcMvI5aa6iY
	 kTZNEh7+jNQw/JjvtNcRkciwmJN5Zcufp7xoqvxiIqzO1wAyi250zRX+cRPKOcikuFjye
	 Cb1q1ZXCqM/L4iJQOcCny4FemKcuRiLcvXds/yCS+A3xMkP5dSNQOb0X3M21vdgyNXDVY
	 Ggy0pA3Zdi27jYlF4qZuVv7ftZjlHdxz/E1LN/ch22OtDH/2LYwbQJDe1m7pmCfmTeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=tDgS6Mp+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="5AsM3/O1";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F430606A325
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F430606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=tDgS6Mp+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=5AsM3/O1
Date: Thu, 10 Dec 2026 11:58:55 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903937;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JJjcwgpLU87GfAVcaLVDBZnf07w2sFZnC+MOfMFvong=;
	b=tDgS6Mp+LQQJmsljDFcKmxUdfeUYqmpRWL9VmtWEmJrjbD3eOXiKXbXcSl7gXUV96SW3Fi
	eR1fcUgFcidl/hN5rkBGBUOjHfEUZhG1tkYWJHiG2+SV9RLBx9NgtHTWxXTkHsOVR64KGT
	F2aPe0OtP9dCg+Nt/rvwIcQcyWqlEvuYNO/yae4Gm4J/FtEKoCe4/85zCVhEQ/pkTKXk3k
	ExF6HE/9KkOADBnUWbeaWJRPJe94mk1WlRTrrofSt3hOz6Y6vVzCxDvUfhoI96zqw+TKu1
	RjdTCj7kvZfW02sWluRU1/uJHaCT68MmGfNkz0SGoW8Q/FplIncWz56B61YhYA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903937;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JJjcwgpLU87GfAVcaLVDBZnf07w2sFZnC+MOfMFvong=;
	b=5AsM3/O1AtX/pRU6DimAfH1xvKvnh3E2qjySdQtn0YdAa2k1QHKKHhekbhM4weDHYKGZnt
	IrvDBWyxwWcycoAA==
From: "thermal-bot for Rafael J. Wysocki" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: runtime: Avoid suspends without
 respecting autosuspend delay
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 Ulf Hansson <ulfh@kernel.org>, Brian Norris <briannorris@chromium.org>,
 daniel.lezcano@kernel.org
In-Reply-To: <3450859.44csPzL39Z@rafael.j.wysocki>
References: <3450859.44csPzL39Z@rafael.j.wysocki>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690393532.2286038.3381295792551285559.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     f25af755f2fec73811d416be7a06f8fc7365e971
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//f25af755f2fec73811d416be7a06f8fc7365e971
Author:        Rafael J. Wysocki <rafael.j.wysocki@intel.com>
AuthorDate:    Tue, 24 Nov 2026 16:35:08 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Tue, 01 Dec 2026 21:49:11 +01:00

PM: runtime: Avoid suspends without respecting autosuspend delay

Commit 26236a3e8803 ("PM: runtime: Update last_busy before calling
rpm_suspend() in rpm_idle()") overlooked some cases in which the given
device may be suspended without respecting its autosuspend delay right
after the last runtime PM reference to it has been dropped.  They are all
scenarios in which a leftover autosuspend timer is running when the last
runtime PM reference to the given device is dropped, and dropping that
reference allows the timer to suspend the device right away.

For example, pm_runtime_put() may be called while an autosuspend timer
is running.  Then, dropping the device's runtime PM usage counter to 0
in __pm_runtime_idle() allows rpm_suspend() triggered by the timer to
suspend the device right away before __pm_runtime_idle() is able to
grab its PM spinlock.

Analogous situations may occur when child_count of a device's parent
is dropped in rpm_suspend() and __pm_runtime_set_status(), and in the
callers of pm_runtime_release_supplier().

Prevent them all from occurring by adding last_busy updates in a few
places where rpm_idle() calls follow dropping runtime PM references to
devices.

It is not necessary to add memory barriers to enforce the requisite
ordering of updates which is naturally enforced by the existing code in
all of those cases.  However, add comments explaining the rationale for
updating last_busy and the pairing of memory barriers, and accordingly
update the memory barrier comment in pm_runtime_autosuspend_expiration().

Fixes: 26236a3e8803 ("PM: runtime: Update last_busy before calling rpm_suspen=
d() in rpm_idle()")
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Reviewed-by: Brian Norris <briannorris@chromium.org>
Link: https://patch.msgid.link/3450859.44csPzL39Z@rafael.j.wysocki
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/base/power/runtime.c | 53 +++++++++++++++++++++++++++++++----
 1 file changed, 47 insertions(+), 6 deletions(-)

diff --git a/drivers/base/power/runtime.c b/drivers/base/power/runtime.c
index c295acf..a71afae 100644
--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -187,10 +187,13 @@ u64 pm_runtime_autosuspend_expiration(struct device *de=
v)
 		return 0;
=20
 	/*
-	 * Prevent last_busy updates occurring before the rpm_drop_usage_count()
-	 * invocations in __pm_runtime_idle() and __pm_runtime_suspend() from
-	 * being missed if the last_busy access below gets reordered before the
-	 * initial usage counter check in rpm_suspend().
+	 * If the last_busy access below gets reordered before the initial usage
+	 * counter check in rpm_suspend(), last_busy updates made before any of
+	 * the following may be missed:
+	 * - rpm_drop_usage_count() in __pm_runtime_idle() and
+	 *   __pm_runtime_suspend(),
+	 * - the usage count update in pm_runtime_release_supplier(),
+	 * - the child_count update in rpm_release_parent().
 	 */
 	smp_rmb();
 	expires  =3D READ_ONCE(dev->power.last_busy);
@@ -334,6 +337,16 @@ void pm_runtime_release_supplier(struct device_link *lin=
k)
 	struct device *supplier =3D link->supplier;
=20
 	/*
+	 * Since rpm_suspend() may run as a whole right after the loop below,
+	 * prevent it from suspending the supplier without respecting its
+	 * autosuspend delay.  The last_busy update cannot be reordered with
+	 * the usage counter update in pm_runtime_put_noidle(), which is fully
+	 * ordered and pairs with the read memory barrier in
+	 * pm_runtime_autosuspend_expiration().
+	 */
+	pm_runtime_mark_last_busy(supplier);
+
+	/*
 	 * The additional power.usage_count check is a safety net in case
 	 * the rpm_active refcount becomes saturated, in which case
 	 * refcount_dec_not_one() would return true forever, but it is not
@@ -574,6 +587,25 @@ static int rpm_idle(struct device *dev, int rpmflags)
 	return rpm_suspend(dev, rpmflags | RPM_AUTO);
 }
=20
+static void rpm_release_parent(struct device *parent)
+{
+	/*
+	 * Since rpm_suspend() may run as a whole for parent right after its
+	 * child_count update below, prevent it from suspending parent without
+	 * respecting its autosuspend delay.
+	 */
+	if (!parent->power.ignore_children)
+		pm_runtime_mark_last_busy(parent);
+
+	/*
+	 * A successful atomic_add_unless() call is a memory barrier which is
+	 * sufficient to enforce the requisite ordering with respect to the
+	 * last_busy update above and it pairs with the read memory barrier in
+	 * pm_runtime_autosuspend_expiration().
+	 */
+	atomic_add_unless(&parent->power.child_count, -1, 0);
+}
+
 /**
  * rpm_suspend - Carry out runtime suspend of given device.
  * @dev: Device to suspend.
@@ -719,7 +751,7 @@ static int rpm_suspend(struct device *dev, int rpmflags)
=20
 	if (dev->parent) {
 		parent =3D dev->parent;
-		atomic_add_unless(&parent->power.child_count, -1, 0);
+		rpm_release_parent(parent);
 	}
 	wake_up_all(&dev->power.wait_queue);
=20
@@ -1139,6 +1171,15 @@ int __pm_runtime_idle(struct device *dev, int rpmflags)
 	int retval;
=20
 	if (rpmflags & RPM_GET_PUT) {
+		/*
+		 * Since rpm_suspend() may run as a whole right after the usage
+		 * counter decrementation below, prevent it from suspending the
+		 * device without respecting its autosuspend delay.  The
+		 * requisite ordering is enforced by rpm_drop_usage_count(),
+		 * which is an implicit memory barrier and pairs with the
+		 * explicit one in pm_runtime_autosuspend_expiration().
+		 */
+		pm_runtime_mark_last_busy(dev);
 		retval =3D rpm_drop_usage_count(dev);
 		if (retval < 0) {
 			return retval;
@@ -1383,7 +1424,7 @@ int __pm_runtime_set_status(struct device *dev, unsigne=
d int status)
 		goto out_set;
=20
 	if (status =3D=3D RPM_SUSPENDED) {
-		atomic_add_unless(&parent->power.child_count, -1, 0);
+		rpm_release_parent(parent);
 		notify_parent =3D !parent->power.ignore_children;
 	} else {
 		spin_lock_nested(&parent->power.lock, SINGLE_DEPTH_NESTING);
