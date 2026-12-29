Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.45.100.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798568927;
	b=Ga7umqh/8AKwPQ41MCxMQF8OO3HrdU4GZo2sEMafXrVsdgiFdeokvFSVeonrZU6Hk3Zw
	 af8o8/24qlLC3ABPYi/aQ38zmwwVHIhGFJ3fCW7fWO6a5gHgeYNXcjvbogVKJ4gSVIryX
	 8gFL0KxEh2NUaksmCRkfAV+uIdHy0Ygy9+/vxkxm0tO4IJesVnkXb3YxJSTZRNNl9Jg5h
	 wBRiDv4UWBnOXdh8pFQj8l0b04tflMpHYFbz02Q+Lm8pdtyxY2K/14b3OfBN8lT2NJH/f
	 VvZDp0ZvnshJE6fPHXB7huhXUTR33doRrjDxERarb0DRPE+XYzOeBNWnc1NT5jyUKqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798568927;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XnLDr9fAFeCttZ13OgmdyLHzySbFY6hbA7+GGs0G7+o=;
	b=xgfk7aaiZepvSxI/Tsz9WuomgVM18r4pvGCGGlgHKaNwCLsFbE/N6s1Ya2JqsKQ8YHnq
	 sbOHvCRHIaYZnswkFtyJ3l24UcBgx6aMcNyUS9Z+QwYsdwmWwSxeCHxS94xMvVA79yxF4
	 j8fMqGWLtUQaP2tdbDCk32k7NU2BUh9rix43yk0mbpqcSnVPMEToOEjguKSse14hWq3Hb
	 PutKZBKBRBoQ5NViwA3PIToBjsJUBgQa7OMKxkAvDLq0lpIIyVvpb2HxIOdYM6rOgDQDe
	 ZprRNPrJeWkyUdTwkc9NmkXxu54BzdJHbST3OI/MmjBLdEQB3ueuAaNt7WQpo/C9rNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=geekplace.eu;
	spf=pass smtp.mailfrom=geekplace.eu;
	dkim=pass header.d=geekplace.eu header.i=@geekplace.eu header.a=rsa-sha256 header.s=202612 header.b=BwJqIik1;
	arc=none smtp.remote-ip=5.45.100.158
Received: from zulu.geekplace.eu (zulu.geekplace.eu [5.45.100.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B9D606A31F;
	Tue, 29 Dec 2026 18:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7B9D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=geekplace.eu header.i=@geekplace.eu header.a=rsa-sha256 header.s=202612 header.b=BwJqIik1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=geekplace.eu;
	s=202612; t=1798568923;
	bh=XnLDr9fAFeCttZ13OgmdyLHzySbFY6hbA7+GGs0G7+o=;
	h=From:Date:Subject:To:Cc:From;
	b=BwJqIik16H6l6gxU0W+VYzSehjZ+G9jEpWy74pYuAEa6uakZSyUtvfc7EJvqxrLU4
	 2q3Hz4osm2em0RBpWWEn0VA5B1OxvE9F+Qh3ztMjYuRf8Qk0pHpZYzcxghtxCWA3sw
	 ECvdsm68m3vIECNAl+nrcMfIhC34WDmBBIjxPAHwVFAYsjyK6CNGYR0EUzWo0FTrvg
	 jjpoWvtPwtrrNmA5MlHNpiIPKeSXpFHW9scjQhuaJjnAEbZN+xI3r7bwckHGlXSjsp
	 8NM90jkEDKkre+tzIzA3kf+zuAT47FWB/2hl6mprh9+QKTsIwkQ4fON0dDjhTHfasr
	 U5uLxKk8mAT8Q==
Received: from neo-pc.sch (unknown [IPv6:2001:4091:a245:800e:34fb:50ff:feac:591b])
	by zulu.geekplace.eu (Postfix) with ESMTPSA id C63C04A059B;
	Tue, 29 Dec 2026 19:28:42 +0100 (CET)
From: Florian Schmaus <flo@geekplace.eu>
Date: Tue, 29 Dec 2026 19:28:32 +0100
Subject: [PATCH] PM: hibernate: Prepare devices added during image
 preallocation
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-hibernate-late-devices-v1-1-5b384d68006e@geekplace.eu>
X-B4-Tracking: v=1; b=H4sIAM/7M2sC/yWMQQqDMBQFryJ/3YAJGmyvUrqIyVO/lLTkqwji3
 Y26GZjFzEaCxBB6FRslLCz8i1n0oyA/uNhDcchOpjRWG/NUA7dI0U1Q3xMhNx6irG260Oi60tZ
 Rjv8JHa/X+P25XeZ2hJ/OG+37AYsLqcp6AAAA
X-Change-ID: 20261229-hibernate-late-devices-668fd815416a
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>
Cc: Mario Limonciello <superm1@kernel.org>, 
 Matthew Leach <matthew.leach@collabora.com>, 
 Oleksii Voronov <alex0plays007@gmail.com>, Hugo Sales <hugo@hsal.es>, 
 linux-pm@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Florian Schmaus <flo@geekplace.eu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5967; i=flo@geekplace.eu;
 h=from:subject:message-id; bh=Z90foZuf6hha0/YinggbmT3OxkjOz3Lp+a7AK4KM1xg=;
 b=owGbwMvMwMWoZLn8xddWhSDG02pJDNnGv28Ja/3OepIY80knZ0rv85dXEm/mSzAG92yyWj5Xf
 fnrorJbnYzrWRgYuRhmiimyTC9lnW+leOdh9pPf62AGsTKBTJEWaWAAAhYGvtzEvFIjHSM9U21D
 PUMgQ8coHiKnx6CRWVxcmlqkm1ZQ5JCXX5JYkpmfV6yXX5CaV5BeoJeWmVaSkZFfVJwKNEIvL7X
 E0tzc1MDU0s3Y0cjQxdnV0MzJ1cTNydHVyMjY0tHc1cLN1MLUyMDUiIGLUwDmGuYY9r8Ck9X5dq
 kt2dg+80nfp08LjXfPUX4wtzBozzmBOSo3hX+vP7fsrNbd5M8JLRf6puZ0bWkU4wp6wn+ZV6n9n
 sjVgud1a2wuf1x3t0xo9ydvxnnszxcvDmPwv70yVlSj88PWt8fXXs+vzxfwcLh89jxL3SLJVp1P
 n6/qXvtbess74JW5iNfJi/UTj1WtODL1yJb/m08G3Jrycslb0QfxQha8y3YsNPN0vKyweUHKdY9
 qI45DEXLTCo8pd3ROYFobrTLvyawFcW8FpXr+1bhrlpVlzk1fWn7jT/2ZtxuZNJ9ZxJWKHWZ7xz
 HnSsOjuRw6po2PSn7JTcldtzfa8HjxZC6jU+a+X819GA4wBVgVFa27DQA=
X-Developer-Key: i=flo@geekplace.eu; a=openpgp;
 fpr=1357B01865B2503C18453D208CAC2A9678548E35

Since commit 41112a787f91 ("PM: hibernate: Freeze kernel threads after
image preallocation"), kernel threads are still running while the image
memory is being preallocated, which can take several seconds. Devices
registered in this window, for example on USB hotplug, are not prepared
and therefore not suspended before the image is created:

  usb usb1-port2: device 1-2 not suspended yet

Hibernation can also hang, because the parent of such a device may wait
for it forever.

Fix this by calling dpm_prepare() again once kernel threads are frozen.
Calling it twice is safe: devices that are already prepared are skipped,
and waiting for probes, blocking them and suspending thermal control can
be repeated.

Prepared devices can also be moved back to dpm_list in this window, for
example by device_link_add(). Make dpm_prepare() put them back on
dpm_prepared_list without preparing them again, and make dpm_complete()
collect them if hibernation is aborted before that. Otherwise, they would
not be suspended or completed, and their runtime PM usage counter would
be leaked.

This does not cover devices added after the second dpm_prepare() call, for
example by a threaded interrupt handler. A parent can still hang on these.
Oleksii Voronov's patch [1] fixes that in the PM core.

Fixes: 41112a787f91 ("PM: hibernate: Freeze kernel threads after image preallocation")
Reported-by: Oleksii Voronov <alex0plays007@gmail.com>
Link: https://lore.kernel.org/all/179789462207.15228.13611865095687990943@gmail.com/ [1]
Signed-off-by: Florian Schmaus <flo@geekplace.eu>
---
This patch complements Oleksii's patch [1] and does not replace it.
Oleksii's patch fixes the hang in the PM core, also for system suspend,
while this patch makes sure that devices added during preallocation are
suspended at all.

Tested in QEMU on master (ec4bfec84a86), hibernating with test_resume. The
USB device was hotplugged during preallocation, the other cases were
provoked with a test module:

                                      master    Oleksii's    this      both
  USB device connected                2/2 hung  2/2 ok (a)   4/4 ok    2/2 ok
  prepared device moved to dpm_list   hung      ok (a)(b)    ok        ok
  same, hibernation aborted           -         ok (b)       ok        ok
  ->prepare() of new device fails     -         -            ok (c)    ok (c)
  s2idle, child added in ->suspend()  hung      ok           hung      ok

  -    not tested
  (a)  the device is not suspended
  (b)  ->complete() is not called and the usage counter is leaked
  (c)  hibernation is aborted with an error, the next attempt succeeds

Powering off and resuming from the image, with a USB device connected
during preallocation, worked as well with this patch.

The "parent usb1 should not be sleeping" warning is still printed with this
patch, because the parent is already prepared when the device is added.

The patch, the changelog and the tests were done with the help of an AI
assistant (Claude Code).
---
 drivers/base/power/main.c | 23 ++++++++++++++++++++++-
 kernel/power/hibernate.c  |  9 +++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/drivers/base/power/main.c b/drivers/base/power/main.c
index 88a31e09e4f3..5a3bb16ab983 100644
--- a/drivers/base/power/main.c
+++ b/drivers/base/power/main.c
@@ -1339,12 +1339,21 @@ static void device_complete(struct device *dev, pm_message_t state)
  */
 void dpm_complete(pm_message_t state)
 {
+	struct device *pos, *tmp;
 	struct list_head list;
 
 	trace_suspend_resume(TPS("dpm_complete"), state.event, true);
 
 	INIT_LIST_HEAD(&list);
 	mutex_lock(&dpm_list_mtx);
+	/*
+	 * device_pm_move_last() may have moved prepared devices back to
+	 * dpm_list. Collect them here, or else they would not be completed.
+	 */
+	list_for_each_entry_safe(pos, tmp, &dpm_list, power.entry) {
+		if (pos->power.is_prepared)
+			list_move_tail(&pos->power.entry, &dpm_prepared_list);
+	}
 	while (!list_empty(&dpm_prepared_list)) {
 		struct device *dev = to_device(dpm_prepared_list.prev);
 
@@ -2305,7 +2314,9 @@ static int device_prepare(struct device *dev, pm_message_t state)
  * dpm_prepare - Prepare all non-sysdev devices for a system PM transition.
  * @state: PM transition of the system being carried out.
  *
- * Execute the ->prepare() callback(s) for all devices.
+ * Execute the ->prepare() callback(s) for all devices that are not prepared yet.
+ * This may be called again before dpm_suspend() to prepare devices that have
+ * been registered since the previous call.
  */
 int dpm_prepare(pm_message_t state)
 {
@@ -2333,6 +2344,16 @@ int dpm_prepare(pm_message_t state)
 	while (!list_empty(&dpm_list) && !error) {
 		struct device *dev = to_device(dpm_list.next);
 
+		/*
+		 * Prepared devices can be back on dpm_list, see
+		 * device_pm_move_last(). Do not prepare them twice, because
+		 * dpm_complete() completes them only once.
+		 */
+		if (dev->power.is_prepared) {
+			list_move_tail(&dev->power.entry, &dpm_prepared_list);
+			continue;
+		}
+
 		get_device(dev);
 
 		mutex_unlock(&dpm_list_mtx);
diff --git a/kernel/power/hibernate.c b/kernel/power/hibernate.c
index ffd94851a7cc..afef339a547d 100644
--- a/kernel/power/hibernate.c
+++ b/kernel/power/hibernate.c
@@ -453,6 +453,15 @@ int hibernation_snapshot(int platform_mode)
 		goto Thaw;
 	}
 
+	/*
+	 * Kernel threads were still running after dpm_prepare() and may have
+	 * registered new devices, for example on USB hotplug. Prepare these
+	 * too, or else they would not be suspended.
+	 */
+	error = dpm_prepare(PMSG_FREEZE);
+	if (error)
+		goto Thaw;
+
 	console_suspend_all();
 	pm_restrict_gfp_mask();
 

---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261229-hibernate-late-devices-668fd815416a

Best regards,
--  
Florian Schmaus <flo@geekplace.eu>

