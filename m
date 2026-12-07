Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604899;
	b=oaDucb2xWB89kiEPu6urKCiRUe43ChYKoNW7YpgZCLhA9mxiGD+cujUROaRrrdA4PZyU
	 +QXe1R7KH4zjZySlKWMi/42nzFDozWbTzxp7YAkEoKsCMbLYB3lQYT4Tt/g6T5CKt+nob
	 6dPt/qWMABg6lMrCPRC63bcHpgV2x6f+M/k5EgXwOGpccuBrfesk4g+G6TRiqhIJJJnGk
	 sWl2eOXu675mUHA6/OMWZ19elozCH2mvcom3h1/bI63IlIbg3isP7krpdm+EA0kpD48mm
	 f/NkGmQE/6oGPZ0xCrz/xAT9jivgw2I0CQCJ6pBINf/0y/4XYHY7cpq6JR6X818Zo+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3ZfONt578wY1/Ffl5lYO4YZYCU+kFCS/Q8o5fdJ4S/0=;
	b=OKH0sbINNnGCMxqQHCzdPbmz7NJ5Gr+mCsS1bswcBp0utUA3aDqnIVjdqh+zlgBtRYhm
	 BhjkbMjZnnJ11N1cUgu0zNDYU/R+w7dAp3mjOCszrqPb5IOhAhINDcfpjH7dUXrEEFpFd
	 ylCsVSDXqdlw/agmJ797HR4EebJ7hGA/rTNuqscgBEWlueZKlEQmCH67l+FNdZzCnqOCK
	 spuguzIKu8zdSPn7D1ped/OOSWeeG+WNZMZ15Sj7OGADp8GbXxO6Rz5FsFxAEMFU0ynog
	 kw5URB6CSwOl99T4sgERO0pZGIcIHbSfUTUSjhp+6TEi42/2HWJUCbYhMCPoS6aMkQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCbgWhfK;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890E7606A31F
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 00:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 890E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCbgWhfK
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so129906b3a.1
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 16:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796604898; x=1797209698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ZfONt578wY1/Ffl5lYO4YZYCU+kFCS/Q8o5fdJ4S/0=;
        b=PCbgWhfKLxwTOSxxDMcDFwIYRGJSKOcZqGnHddpPUS91f90MhBcJZGalhzUR63AKWy
         100WTjbvawz7P3GDM8XuMpv6L3hatNGYGN4k1UVYio6BNZTIe9qth2MsV6kQ4OWzzgZ8
         EMJf95urY86BxX96K21SMR6+7/azb7xLuj6H9P/wdRqY7l3t6x6UBPz5cBUXMvwC+t71
         AVnDUoE6VKKDTWbWmfpdIzvNuDA5FRnTKk+mFUH0cV3hASGjdm0vYeSKh3T5HCsFVdQr
         SOpAFfTu4zgqTeK5Wt3vQGG16RvEdLHddzyYcOdW0XR53ih4DwY3RB2v383QFr0ZO9Yk
         9tmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796604898; x=1797209698;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ZfONt578wY1/Ffl5lYO4YZYCU+kFCS/Q8o5fdJ4S/0=;
        b=S8peSzuVfql4dF9QZaXtoocyKgzh9BOSaAmdq114h0fPFvO67C0D8NKP3/5HCAn3Y3
         LjPFyReD2zKNTo1dMtx8808Knpze8RO97neHeELkcrZ5xfNPVO7CXTzuU8eDj0HfIlYz
         slNF7Tas+/E8xf3mzY0g3SzSBBV+KLdlgXVpvC6x/ueOP3lbJ8i9nCOK4eh1Ir+gO9yo
         1omY5jniwnR/YUNkM77jAB3LyMURfMKO1nof5Irlyv2MKiH6XGxFTOoibgBGz3NbAS8l
         9OGIFjFZCgOpLSajazzL9MGsShvWo866sq4sG3wXcN/ABHqe6EW1mjASNKWFSfmgiivI
         dmJA==
X-Forwarded-Encrypted: i=1; AL+hErFPYZtjqQ605rYUF94/Oj4rreiEDU1Gg1FsfDfqwW1RX4yLq6xErCEX92rNmGqSjGSLastTWNG5kQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8YNOjqKFNDZRdPLmCPvs8x2tRyA3ofVUHfSSOm+rw/GqZ8o/Es
	nw+w/gNRvdKOGYKEGtIoQHNVxYA5PNEjSzaoE1DU6I+P3yf9A7akN9Os
X-Gm-Gg: AZFdTZd9BfJ3JCunm79aritcd+zg0okGn4fEeG4yo/4En9T3mxD+6ehochT0jMCtgn5
	60l5SYOgfSwfhJn7MlJMFsj7gt/fkxvznVTBatL2Xg0kyJb7WR6mI4CRAGmzHEn8e3q4SotsfIp
	cbYGIy6KKCar+s/JlYBWcm75EVcgR4/9gSotU1eyLblFz0krPu1TnqLgMiNJuteh0H7L4zMq922
	nu/m5EXC3ZhK4JU6EWdHvDB8wJCbFLKLlMJ/Cg7Dw6WHx29QX5Uw3s/XudeibHSTZYiQebAWcFU
	8lDuZZtnFDutaaVMPrx9YSZjT6w9kOZtmDbMoJEJWWFxpesOyejpF92gQa2lnhHoOsR7tWhP1n5
	NSGhI27QSf+pZeq1iL5t7T4oWYIjujfloVFawwP18MLrv7SNjsb2qP+9QvnVWMvMf9s3G4WCEmq
	w9V4lzE26/YjsSN5FbJGCQ9k0RLOGkOQelANaWogqIhLwCvC6CtKEnI9cduPVU5LYlT50hwq9Wt
	qpupVQLH3/oiLF86b4oOK3die5kvGC70C4UXNqfrdY09AhWhHjqVqeAWsTupdDU19l6ZR2p/u8u
	yWvEm7p5o3r8QF7uhikjFx/TNHG3GEfyMnkt1dIQ3e7i3hvdNpwf6YzDNmtoc4rt68seMw==
X-Received: by 2002:a05:6a00:a256:b0:8b5:b676:4a90 with SMTP id d2e1a72fcca58-8de2a98ee7emr7218130b3a.2.1796604897659;
        Sun, 06 Dec 2026 16:54:57 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de1348d14bsm4711137b3a.45.2026.12.06.16.54.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:54:56 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Hans de Goede <hansg@kernel.org>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>,
	Sebastian Reichel <sre@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] devm-helpers: Disable work instead of cancelling it on detach
Date: Mon,  7 Dec 2026 08:54:17 +0800
Message-ID: <20261207005417.2257231-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

devm_work_autocancel() and devm_delayed_work_autocancel() cancel the
work when the driver is detached, but nothing stops it from being
queued again afterwards. devres releases in reverse order, so whatever
was set up before the helper, an IRQ or a registered power supply, is
still live at that point. If it queues the work in that window, the
work runs after the driver's devm memory is freed. The comment at the
top of this header describes the same window for work cancelled in
remove(); the helpers leave it open when the source comes first.

Use disable_work_sync() and disable_delayed_work_sync() instead. They
wait like the cancel variants, and afterwards the work cannot be queued
until it is initialised again, which the next probe does through
INIT_WORK(). Update the kernel-doc to say so.

In-tree drivers that set up such a source before the helper:
- qcom_spmi-regulator: the OCP IRQ handler queues ocp_work;
- adc-battery-helper (used by ug3105_battery and intel_dc_ti_battery)
  and generic-adc-battery: external_power_changed() queues the work,
  and the power supply is registered before the helper.

Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
Sending this as RFC because it changes what the helpers do for every
user. A queue attempt after detach is now dropped instead of run. I went
through the 66 in-tree users and found none that queues and expects the
work to run after its own autocancel action; their flushes are all in
probe, remove(), suspend, resume or shutdown. The other way to fix this
is per driver, by setting the helper up before the source. That works
for qcom_spmi-regulator and generic-adc-battery, and I can send those
instead if you prefer. It does not work for adc-battery-helper: its
documented usage asks for adc_battery_helper_init() after the power
supply is registered, and the init reads psy->battery_info.

The four drivers above were found by reading the users. I looked at IRQ
handlers and power supply external_power_changed() callbacks as
sources; other notifiers and timers I did not check across all users.

Tested: a local KUnit test, not included here. A device-managed timer
that queues the work is set up before devm_work_autocancel() and keeps
queueing while the device is unregistered. Without this patch the work
runs after the devm memory is freed and KASAN reports slab-use-after-free
in every run; with it there is no report. Ran on UML and on ARM32 QEMU
(ast2600-evb), both with KASAN. The same test passes with the source
set up after the helper, and when unbinding and binding again (the
second probe can queue the work as before). Built all 66 users with
allmodconfig, x86_64 and ARM, W=1: no new warnings. Not tested on the
affected hardware. I can post the KUnit test if it is useful.

This change was prepared with the help of an AI coding assistant
(Claude); I reviewed it and stand behind it.
 include/linux/devm-helpers.h | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/include/linux/devm-helpers.h b/include/linux/devm-helpers.h
index 708ca9131..16071e3e2 100644
--- a/include/linux/devm-helpers.h
+++ b/include/linux/devm-helpers.h
@@ -28,7 +28,7 @@
 
 static inline void devm_delayed_work_drop(void *res)
 {
-	cancel_delayed_work_sync(res);
+	disable_delayed_work_sync(res);
 }
 
 /**
@@ -37,9 +37,10 @@ static inline void devm_delayed_work_drop(void *res)
  * @w:		Work item to be queued
  * @worker:	Worker function
  *
- * Initialize delayed work which is automatically cancelled when driver is
- * detached. A few drivers need delayed work which must be cancelled before
- * driver is detached to avoid accessing removed resources.
+ * Initialize delayed work which is automatically cancelled and disabled when
+ * driver is detached, so that sources released later, such as an IRQ requested
+ * earlier, cannot queue it again. A few drivers need delayed work which must be
+ * cancelled before driver is detached to avoid accessing removed resources.
  * devm_delayed_work_autocancel() can be used to omit the explicit
  * cancellation when driver is detached.
  */
@@ -53,18 +54,19 @@ static inline int devm_delayed_work_autocancel(struct device *dev,
 
 static inline void devm_work_drop(void *res)
 {
-	cancel_work_sync(res);
+	disable_work_sync(res);
 }
 
 /**
  * devm_work_autocancel - Resource-managed work allocation
  * @dev:	Device which lifetime work is bound to
- * @w:		Work to be added (and automatically cancelled)
+ * @w:		Work to be added (and automatically cancelled and disabled)
  * @worker:	Worker function
  *
- * Initialize work which is automatically cancelled when driver is detached.
- * A few drivers need to queue work which must be cancelled before driver
- * is detached to avoid accessing removed resources.
+ * Initialize work which is automatically cancelled and disabled when driver is
+ * detached, so that sources released later, such as an IRQ requested earlier,
+ * cannot queue it again. A few drivers need to queue work which must be
+ * cancelled before driver is detached to avoid accessing removed resources.
  * devm_work_autocancel() can be used to omit the explicit
  * cancellation when driver is detached.
  */
-- 
2.53.0

