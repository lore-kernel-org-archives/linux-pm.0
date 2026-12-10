Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918477;
	b=fpSI3itC2qiCxJeUbXnLbDJxGEiHKR1enTtR8zOGlfCewC/Axr7blYmFYuhBLTyFebJ8
	 bEoIXxJKIETHrQ5lATqyhWLhUXIoJwI/QxqwTcPcvKScYr8hkjmdy8Swo0bOTE/NjJw8e
	 6tR8YYVkV1y1RB6mF5mfYgu1lFzLEAKNMz+QixxRU/zWOkPM2/8fH8mA0c/MCpd66wtP8
	 49eL0OpINrsi68x3CxdCSgJXMzSL0XbD+Sgj39hRiAxrTN0OtR5c14NqNydc4EaXgaTxD
	 4+M49jF5/I2emS2RIeVo+rlOf11P32EOiIAT0/zrwdKbiyAztRwDSdItWXDWkRSTZfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918477;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=oTsm3Z+YTbRN5cjDXWNgp4X59R8GhtocFlibslt8pz4=;
	b=bxogH4r+hOf++Azk3DYtMfxV438WjbCUnwWRy+Qhca/HwAKWAqbiaGZiQjQ9WPw50fZ7
	 teKHYROwWB9pJLlhLpI/Q+ccmP2XQrADRN83G5LpX06AWF6i6rwty+qyt6xPrgwjVgM0m
	 ISBtuAQIIQ6bUtV1YDcicpHu38WI+7+HG7VUlI/kVct0UOE9T+z3/QZ1M0alXeF83rl6Y
	 6LHGgHCQPjJssFzT9ER2DADshhayDY+AjrLbDm59+wAv6Vt7CbLEJLHx4XYBOrH7SULIa
	 cvSGWgNvf85/rFJz84f8LTFOHYEwr1LgiZrnL67Sz3zZ5ouLYh3n+uvzk9P3r2goc9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cCAqsfI9;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uBRSE1ut;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A69606A335;
	Thu, 10 Dec 2026 16:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A69606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=cCAqsfI9;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=uBRSE1ut
Date: Thu, 10 Dec 2026 16:01:14 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918476;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oTsm3Z+YTbRN5cjDXWNgp4X59R8GhtocFlibslt8pz4=;
	b=cCAqsfI9gWC8X7J775MmRMAE4CeuuO3ZXrcCeVdPq2T6wMkfEE6GB/l9GWPcNJeagB9PD7
	ZnSlTesL8ECKn8tWPuA1X91jIsj+c+CXYV2KycvnqdqfJQ3z8l1gLYt5WOlbiHWJDs0XzC
	ey2lPxzkrm+ktmhLp+Fs06KEAllPmo7INrWF7TUcXSal2ZaQzRjMmESrzo7O10Eas8ErBU
	WJAhJ0+HNZN0iNrpavsqQQ1fofA0sfxGcQf9Gsv27Iq1Xll5AUb4Z31lmqDBskRijNcKpd
	zv4ZCL7l3G+Wg5DH4P1YwFSdMGQMF6B/6oaCjDVgftpyAQJGluUMDFo8PV+3fg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918476;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=oTsm3Z+YTbRN5cjDXWNgp4X59R8GhtocFlibslt8pz4=;
	b=uBRSE1utwlkJzM9aIdF+DAlwuiODDLLjfVas51+zKbP0qdyfWf9f92CDE3uYWIhwxW2vNd
	Y7XFd1rferKqSYBQ==
From: "thermal-bot for Wondertan" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpuidle: Do not reinstall the idle
 handler while paused
Cc: stable@vger.kernel.org, Wondertan <hlibwondertan@gmail.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261117-cpuidle-pause-fix-v1-1-b2789fce4c16@gmail.com>
References: <20261117-cpuidle-pause-fix-v1-1-b2789fce4c16@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691847423.3153827.17660630969974869296.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     e70bfb144a97be841d78d145b2a41b505a309c83
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//e70bfb144a97be841d78d145b2a41b505a309c83
Author:        Wondertan <hlibwondertan@gmail.com>
AuthorDate:    Tue, 17 Nov 2026 23:00:03 +04:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 19:09:36 +01:00

cpuidle: Do not reinstall the idle handler while paused

The PM core pauses cpuidle before taking secondary CPUs offline during
system-wide transitions and resumes it after bringing them back online
(pm_sleep_disable_secondary_cpus()/pm_sleep_enable_secondary_cpus()), so
that CPUs do not enter cpuidle-managed idle states in that window.

However, with acpi_idle, acpi_soft_cpu_online() calls
acpi_processor_hotplug() for every CPU brought back online, and that
function brackets its update with cpuidle_pause_and_lock() and
cpuidle_resume_and_unlock().  The latter reinstalls the idle handler
unconditionally, so cpuidle is effectively resumed as soon as the first
secondary CPU is back online.  The remaining CPUs are then brought up,
and cache_aps_init() runs stop_machine(), with idle CPUs entering deep
ACPI C-states.  cpuidle_register_device() and cpuidle_switch_governor()
can undo the pause in the same way.

On a Framework Laptop 16 (AMD Ryzen AI 9 HX 370, BIOS 04.01), whose
_CST exposes C2/C3 with the SystemIO entry method, this intermittently
hangs hibernation after the image has been created: a CPU idling in
io_idle() does not respond to an IPI and another CPU soft-locks waiting
for it, either in smp_call_function_many_cond() (text poking from
sched_cpu_activate() while an SMT sibling is onlined) or in
multi_cpu_stop() (the MTRR rendezvous in cache_aps_init()).  The image is
never written and the next boot reports "PM: Image not found (code -22)":

  watchdog: BUG: soft lockup - CPU#12 stuck for 22s! [cpuhp/12:89]
  RIP: 0010:smp_call_function_many_cond+0x147/0x520
   on_each_cpu_cond_mask+0x24/0x40
   smp_text_poke_batch_finish+0xe2/0x380
   arch_jump_label_transform_apply+0x1a/0x30
   static_key_slow_inc_cpuslocked+0x4f/0xa0
   sched_cpu_activate+0x13c/0x150
  ...
   thaw_secondary_cpus.cold+0x5e/0xd2
   hibernation_snapshot+0x231/0x530
  NMI backtrace for cpu 0 skipped: idling at io_idle+0x3/0x30

  watchdog: BUG: soft lockup - CPU#3 stuck for 22s! [migration/3:37]
  Stopper: multi_cpu_stop+0x0/0x140 <- __stop_cpus.constprop.0+0x6d/0xb0
  (23 CPUs in multi_cpu_stop)
  NMI backtrace for cpu 2 skipped: idling at io_idle+0x3/0x30

Online CPUs can only be in io_idle() via cpuidle, so cpuidle was not
paused at that point.  Tracing power:cpu_idle across the transition on
6.18.59 confirms it: while CPUs 1-23 were being brought online (between
the first and the last CPU_ON "end" events, about 35 ms), idle CPUs
entered C2 263 times and C3 305 times on all 24 CPUs, the first C3 entry
coming 0.6 ms after CPU1 was onlined.  The failure rate was about one in
four hibernations, higher on battery; disabling C2/C3 via sysfs around
hibernation made it go away.

Fix this by recording that cpuidle has been paused by cpuidle_pause()
and not reinstalling the idle handler until cpuidle_resume() is called.
All callers of cpuidle_install_idle_handler() hold cpuidle_lock, which
also protects the new flag.

With this change on top of 6.18.62 and 7.3.4, the same trace across a
real hibernation and resume with C2/C3 enabled shows no C2/C3 entries
in that window (only C1), hibernation completes, and C2/C3 are used
again once the transition is over.

The root cause analysis, the fix, the tracing used to verify it and
this changelog were produced with an AI coding assistant (Claude Code,
model claude-opus-5-5), working from pstore dumps, ftrace captures and
the kernel sources.  All builds and tests were run on the affected
machine as described above.

Fixes: 8651f97bd951 ("PM / cpuidle: System resume hang fix with cpuidle")
Cc: stable@vger.kernel.org
Signed-off-by: Wondertan <hlibwondertan@gmail.com>
Link: https://patch.msgid.link/20261117-cpuidle-pause-fix-v1-1-b2789fce4c16@g=
mail.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/cpuidle/cpuidle.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/cpuidle/cpuidle.c b/drivers/cpuidle/cpuidle.c
index 9af7044..2d588ab 100644
--- a/drivers/cpuidle/cpuidle.c
+++ b/drivers/cpuidle/cpuidle.c
@@ -39,6 +39,7 @@ LIST_HEAD(cpuidle_detected_devices);
 static int enabled_devices;
 static int off __read_mostly;
 static int initialized __read_mostly;
+static bool paused;	/* Protected by cpuidle_lock */
=20
 int cpuidle_disabled(void)
 {
@@ -481,7 +482,12 @@ __cpuidle u64 cpuidle_poll_time(struct cpuidle_driver *d=
rv,
  */
 void cpuidle_install_idle_handler(void)
 {
-	if (enabled_devices) {
+	/*
+	 * Do not reinstall the idle handler while cpuidle is paused for a
+	 * system transition, even if a nested cpuidle_resume_and_unlock()
+	 * (e.g. from the ACPI processor CPU online callback) asks for it.
+	 */
+	if (enabled_devices && !paused) {
 		/* Make sure all changes finished before we switch to new idle */
 		smp_wmb();
 		initialized =3D 1;
@@ -531,6 +537,7 @@ EXPORT_SYMBOL_GPL(cpuidle_resume_and_unlock);
 void cpuidle_pause(void)
 {
 	mutex_lock(&cpuidle_lock);
+	paused =3D true;
 	cpuidle_uninstall_idle_handler();
 	mutex_unlock(&cpuidle_lock);
 }
@@ -539,6 +546,7 @@ void cpuidle_pause(void)
 void cpuidle_resume(void)
 {
 	mutex_lock(&cpuidle_lock);
+	paused =3D false;
 	cpuidle_install_idle_handler();
 	mutex_unlock(&cpuidle_lock);
 }
