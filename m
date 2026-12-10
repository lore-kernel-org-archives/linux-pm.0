Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903901;
	b=5CqkhC9hDGdDHfQgZ99Sa949mE1ijMyFd+/dobbKFPRanSi56NhAkLxgKoAR+U8pMrTv
	 wdUg3GgMqOf47tZAaO/Xt2x1IrderuwKhjaiU0FbYEii+FowB7zxQ2kqWFCNhWUNQM8KJ
	 Z3+9L70fyJCUcXGIwxz9h78D2/7wi6DEYNipjkMQnSrcQvW0qGScDuxcsAh7EFiKHF1gz
	 zrmXL0UuCU8AqNOMPbd9/jqeQvmORAnlwRLnRys8XdSULkrXrSiMZCmxJ6jfkiEPgJ/SA
	 F+c8buyh6B6w0zMdrwjQDuuYNqUJ7JzyRNtB7MSz8iESD+Z0lThnMSUl55HvSvyDa4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903901;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=uvD2wAT0MoJNyeYIMUoJU3UXjbfWQv3U/d+FofETTXg=;
	b=KB7gXem2lUMNgEsnr6HKTBAmvcAYY1jXaCa/mVX4AwiaKLTdllVuHI21oP6F5nzMLuYO
	 JKKiV4zqw5ex5MVVW4BJVuyGFJwwzmUw71s7K1Y30FQZ+nygCL+UiO7FNT7qI6Go4/bea
	 LzisSNHhE1f25NGemtjepbFnfIuHiZC8b6ejAjVUq0daKCo3VKwFvOdUCxxENUFwXtvfT
	 Nv/dq8tqMFCPqx/9VOcw4C1Zz5VQ+gn4xr3HfZy3M41+gLC8eGE+ajvL9ZNuQBbNpvp8p
	 Jh23Y8OZDwUA6DgTinK62k7os8WCFnRdBuNJzLCIFpcqyozySfTyvu1rov2/Fkoafrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="H4ozqN/K";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=U0hz6AaP;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACC6606A335
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ACC6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=H4ozqN/K;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=U0hz6AaP
Date: Thu, 10 Dec 2026 11:58:17 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903899;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uvD2wAT0MoJNyeYIMUoJU3UXjbfWQv3U/d+FofETTXg=;
	b=H4ozqN/KK7EtbIHK7lgUbqnySFpgKP0gFTzKF9HdlrenMU4iZ1iJmhFZGklnibgbOCrxkr
	HvWtmkxmhn35LVBgjhS1QyHGXRFkD3cIoQsytnHYhsxb1G4d8b9Xe0APeql6qsVhWFI9D1
	WZwpWn3shfPIqjZRSxnjRPqwi1aQSm/xtK4kDqMFTOvh662cZL1xV5Z0iRyYj9uxIXapz4
	yGl5IiEZrU5SPsMKosghrfr+haM2VnJtpxPiLPDdf311/ociNiaolvvKUkMPI3mO1gcD7O
	EU2hQO8Gv96VbZAE1FtkKuFNZfTJ3w6DVuDEmo0OEWM0dv1UDkMx4Nhrjv3Mww==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903899;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uvD2wAT0MoJNyeYIMUoJU3UXjbfWQv3U/d+FofETTXg=;
	b=U0hz6AaPKwPoplS+HHGNCgrC61CwGh5Y3yMow6/8NRBLBawq/tS4mp0bXah2HNPExh5qZG
	2NHC0DArcKPSGXBg==
From: "thermal-bot for Brian Norris" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: runtime: Update autosuspend helper
 recommendations in docs
Cc: Brian Norris <briannorris@chromium.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To:
 <20261203114105.4.Ide792abd8f6ea7c2a29ea4d3ed23ad58d50218ad@changeid>
References:
 <20261203114105.4.Ide792abd8f6ea7c2a29ea4d3ed23ad58d50218ad@changeid>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690389723.2286038.14193562020800135874.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     35a80f7e36d160202029ce91306b288415a9134f
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//35a80f7e36d160202029ce91306b288415a9134f
Author:        Brian Norris <briannorris@chromium.org>
AuthorDate:    Thu, 03 Dec 2026 11:41:05 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 20:32:34 +01:00

PM: runtime: Update autosuspend helper recommendations in docs

Now that pm_runtime_put(), pm_runtime_put_sync(), and the
PM_RUNTIME_ACQUIRE*() guard macros update power.last_busy and respect
the autosuspend delay automatically, their autosuspend-suffixed variants
are largely obsolete.

Update the Autosuspend section of Documentation/power/runtime_pm.rst to
list the deprecated suffixed put/guard variants alongside their
preferred non-suffixed counterparts, while keeping the remaining
exceptions where pm_runtime_suspend() and pm_schedule_suspend() still
ignore the autosuspend delay. Also switch the Section 9 pseudocode
example and the PCI probe guidance in Documentation/power/pci.rst from
pm_runtime_put_autosuspend() to pm_runtime_put().

Signed-off-by: Brian Norris <briannorris@chromium.org>
Link: https://patch.msgid.link/20261203114105.4.Ide792abd8f6ea7c2a29ea4d3ed23=
ad58d50218ad@changeid
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 Documentation/power/pci.rst        |  4 +--
 Documentation/power/runtime_pm.rst | 44 +++++++++++++++++++----------
 2 files changed, 32 insertions(+), 16 deletions(-)

diff --git a/Documentation/power/pci.rst b/Documentation/power/pci.rst
index 38e614d..a22b835 100644
--- a/Documentation/power/pci.rst
+++ b/Documentation/power/pci.rst
@@ -1069,8 +1069,8 @@ to decrement the device's runtime PM usage counter in i=
ts probe callback
 function.  If it doesn't do that, the counter will always be different from
 zero for the device and it will never be runtime-suspended.  The simplest
 way to do that is by calling pm_runtime_put_noidle(), but if the driver
-wants to schedule an autosuspend right away, for example, it may call
-pm_runtime_put_autosuspend() instead for this purpose.  Generally, it
+wants to schedule an (auto)suspend right away, for example, it may call
+pm_runtime_put() instead for this purpose.  Generally, it
 just needs to call a function that decrements the devices usage counter
 from its probe routine to make runtime PM work for the device.
=20
diff --git a/Documentation/power/runtime_pm.rst b/Documentation/power/runtime=
_pm.rst
index d29d45b..88fdb0f 100644
--- a/Documentation/power/runtime_pm.rst
+++ b/Documentation/power/runtime_pm.rst
@@ -628,19 +628,35 @@ registration the length should be controlled by user sp=
ace, using the
 /sys/devices/.../power/autosuspend_delay_ms attribute.
=20
 In order to use autosuspend, subsystems or drivers must call
-pm_runtime_use_autosuspend() (preferably before registering the device), and
-thereafter they should use the various \*_autosuspend() helper functions
-instead of the non-autosuspend counterparts::
-
-	Instead of: pm_runtime_suspend    use: pm_runtime_autosuspend;
-	Instead of: pm_schedule_suspend   use: pm_request_autosuspend;
-	Instead of: pm_runtime_put        use: pm_runtime_put_autosuspend;
-	Instead of: pm_runtime_put_sync   use: pm_runtime_put_sync_autosuspend.
-
-Drivers may also continue to use the non-autosuspend helper functions; they
-will behave normally, which means sometimes taking the autosuspend delay into
-account (see pm_runtime_idle()). The autosuspend variants of the functions a=
lso
-call pm_runtime_mark_last_busy().
+pm_runtime_use_autosuspend() (preferably before registering the device).
+
+Historically, the runtime PM documentation has also recommended using
+autosuspend-suffixed versions of many helper functions.  These are largely
+obsolete, as they behave nearly identically to their non-suffixed counterpar=
ts.
+Avoid using them in new code:
+
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
+Preferred                                Deprecated
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
+pm_runtime_put()                         pm_runtime_put_autosuspend()
+pm_runtime_put_sync()                    pm_runtime_put_sync_autosuspend()
+PM_RUNTIME_ACQUIRE()                     PM_RUNTIME_ACQUIRE_AUTOSUSPEND()
+PM_RUNTIME_ACQUIRE_IF_ENABLED()          PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOS=
USPEND()
+``pm_runtime_active`` guard              ``pm_runtime_active_auto`` guard
+``pm_runtime_active_try`` guard          ``pm_runtime_active_auto_try`` guard
+``pm_runtime_active_try_enabled`` guard  ``pm_runtime_active_auto_try_enable=
d`` guard
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
+
+There are a few exceptions still, where, for example, pm_runtime_suspend()
+ignores the autosuspend delay, so prefer pm_runtime_autosuspend() when using
+autosuspend:
+
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
+Non-autosuspend                          Autosuspend
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
+pm_runtime_suspend()                     pm_runtime_autosuspend()
+pm_schedule_suspend()                    pm_request_autosuspend()
+=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D
=20
 Under some circumstances a driver or subsystem may want to prevent a device
 from autosuspending immediately, even though the usage counter is zero and t=
he
@@ -675,7 +691,7 @@ Here is a schematic pseudo-code example:
 	{
 		lock(&foo->private_lock);
 		if (--foo->num_pending_requests =3D=3D 0)
-			pm_runtime_put_autosuspend(&foo->dev);
+			pm_runtime_put(&foo->dev);
 		else
 			foo_process_next_request(foo);
 		unlock(&foo->private_lock);
