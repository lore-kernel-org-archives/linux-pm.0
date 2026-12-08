Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725461;
	b=VTsuRlr0N3bnv2vRhm16lOSVU01F+v0X+yiZBOr1VS13CHJqD04XRQICW97COmGEJbfe
	 xyVmc0lrmsX/Y3v0hsbFy3HcWYggmNzllV3gRo7wHaHVoO9Cagt/kVbk2K7dcGsxSkxJO
	 k8IPu83NFNcSxvCg4fY4fByQEB5sxk+dKUya5nH7HFTs+qeh0nLJNm8NomLHldcMp2bf0
	 KdMyHCbif5A2U9drOJJT65IyHNgeY2YIQk1VVXTxgaAor+5w4PKY7zzdMMW3bPGA7XqJj
	 pqf3r4hY4CqoXHtt+vpkcZmGve8JNeVFdDoREyc6151YKaYttuRrFGyzmozvpQOKFAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TMWD39F2DYl7Wp5rJetPXLjDSYaCm7deFn8nGJHDSJU=;
	b=TlFJq+OvgOaiF3SpCa1DC+8Wz2voaTXkZY+GaB4ry7WXGJK02aNieOwxkTvmLo4k5lPI
	 Ja20kjvtONmzHq6PEkGNN2rbiyogxy8uhmFUuYTfjsU+UPYsFc7Yi8iL3qqMfz2gObeCF
	 ck+HCJUP25eOOqGzzEwjSuHFz++9S76JFmwl7zd3rRHGK6ok52ukItIIx4SjBf55fofi1
	 D7TeHOMOCyRSEDhoSPgtHUMgnVaPIC7joDPrFKKnqKRv3BOc8TLZf3OqKEKA7zmXbqEl/
	 zz4t4proKEYOf+d1zK+0b/5VG5+zdt2xxwxyEBVAqtjA9MCmv8RxeAHm9VPNnJYTVNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k7j1jJ/W";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76540606A32D
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 10:24:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76540606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7j1jJ/W
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1869817f8f.2
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 02:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725460; x=1797330260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TMWD39F2DYl7Wp5rJetPXLjDSYaCm7deFn8nGJHDSJU=;
        b=k7j1jJ/Wr/c85hE6/wCNlRh8XKLr7gyIEdmkOlwhX9VYmJK939d32CZFKlp5H9TftI
         leDeghz/iYr131+G5SOh5mEsKLpseHuCM5Rhjg0CP1tWqjnwM25uv1zEjuqCOBF40lap
         Ypn9roQV02IprYYoLCphpXUtBH6gXK/lxyegmG7McnUV543Xtharn7f8O9ZLRjsdNztA
         WaIMXSwTpbU/IXpJnRPYGrGgyIncH6KDf6W8SB7W/E41LAuZBwEFFY2f8UJrFYIKBi/R
         F5yFJQRnD5SsxnRBqOiilw7ASrzp2sQlhthCSeV57CljH2bCQwFsx8tX0sNeoCrBYgk4
         afBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725460; x=1797330260;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TMWD39F2DYl7Wp5rJetPXLjDSYaCm7deFn8nGJHDSJU=;
        b=Vz0cuKUqsTaGkEfds9GM4nc0i+QPNylFXb4itwvRwRPp1ajJv8fCjjBf/79M7WBC3r
         /17U4viNEakyx8FTzzYsiB19avBhVFkA3UoInWN1GKOfUBl4gWwiC8EeaFo4S4AGeWg+
         jOIs15Kp1y7UPRo4f8E5kn0bCa9sbU9HKLy4mfsyN+fAEuKiq0Jpu5DFwlfMffHaQJrf
         7XB4fmx+S+T6bMOai5tcrP80wYsIv4RJ6SGP2y/UT1aaiijHK+OmE8o4yTD7oD2D39R7
         UvZWS4ENy5q+q2VS/qHYY81NVgZSOrgWUZ3ml3UyVxulaMAG1u70F4UaeTwUHyUDG4di
         UQ4g==
X-Forwarded-Encrypted: i=1; AL+hErFB6ho5vNB4MmCRLWvthjtejC7X1OTn/WJIrnj43QLxHVtXVy9OAXeBbCeezjHXFuVTLBebkVNs8A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEz6CofPS46Wh1d0cbvh+0cioXwTeu8vDCClR1La72tyQatL8Rt
	cbCp7WOU9emtuBwLrCBHevnX70fdWnFcztLeT1I3ZcWicI4PiJTIxj7s
X-Gm-Gg: AZFdTZc6PHndA0+KDZ2tadNrWTEqE3XecR1d3d1+4a/Cj5zfGCNRqQLWuMIH8kTYkIJ
	DzmKt/ufy+iUTgBtV5o/6P3Oi7hc4IjAJqIWZytN/jHHd0Jr2miEgHaHdG9UY1gWVScZp+CTmE+
	Fdc0EdllkEpEOgwrEGByr1sZz7Ngc9bl+BmA0lUTRMrQtC9oDB2q4D0lOZt2X+919f+OcDLPCwZ
	2O8J3Efkf/WEETZrpi4QDnDGfHvqEQZsDXLH+cJV3zJjfGUmSkFa+kpCzOAEaY0iM3psl4KVTPI
	TIklLGkcZu1zf4CDFAyTlAdye29xM27AjmMkL9qQgl7CAaNZPrHQbFu7rYMuBfO5raYqbcdU/0Y
	i122KsrlQ8S5pYscFDyXUhQerpxtHYLDdSaXPhUEOGytviSAAWvlQBJmFgHbvNfHayGuKLaq0Kj
	Mmk8u4YXeaVxs+UfT/bLeyKLLtaQLwiqvYGsmr952rYeDtZP0QElnmNj3DXZca7+Iid82rNKYCf
	MQVFPj/mmpRFsfUcf7oFePBh+bKesPAgtH1eW4q0Sj7Uo329GLWH4udl2lUVNJRuEaZUX5DOfeg
	PSImaofC1BFJ9igz1F/sfbxoHwu559rKpOr45mOGjAH98Ghnnzidatdb/pQ=
X-Received: by 2002:a05:6000:29c9:b0:492:ea10:b073 with SMTP id ffacd0b85a97d-4d1e8dbcdd9mr15760275f8f.18.1796725459649;
        Tue, 08 Dec 2026 02:24:19 -0800 (PST)
Received: from gandalf.magpie-herring.ts.net ([87.74.73.69])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435daf3sm30008901f8f.49.2026.12.08.02.24.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:19 -0800 (PST)
From: Zak Brighton Knight <zakbrightonknight@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	linux-pm@vger.kernel.org,
	Ahmad Fatoum <a.fatoum@pengutronix.de>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	Zak Brighton Knight <zakbrightonknight@gmail.com>
Subject: [PATCH v3] reboot: don't rely on the poweroff/reboot helper before init has started
Date: Tue,  8 Dec 2026 10:24:04 +0000
Message-ID: <20261208102404.3158615-1-zakbrightonknight@gmail.com>
X-Mailer: git-send-email 2.56.0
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

__hw_protection_trigger() asks userspace to power off through
orderly_poweroff(true). The kernel forces the power-off only if
running poweroff_cmd fails, and run_cmd() waits for the exec only.

Before init has started that exec can succeed and do nothing. Usermode
helpers work once the initramfs is unpacked, so a built-in driver that
triggers during device initcalls runs the initramfs /sbin/poweroff.
On a systemd initramfs that is systemctl, which exits 0 without doing
anything. The default CONFIG_THERMAL_EMERGENCY_POWEROFF_DELAY_MS=0
arms no backup timer and only the first request is acted on, so the
machine runs without critical temperature protection until the next
boot. A ThinkPad T520 booted while still hot hit this 0.29 s into boot
and ran on for 90 minutes.

Skip the helper for a request made before system_state reaches
SYSTEM_RUNNING when the kernel can force the action itself. The
request only queues work, so record at request time that it was early.
The work then syncs and powers off or restarts even if it only runs
after SYSTEM_RUNNING. orderly_poweroff(false) has no fallback so it
runs the helper as before.

SYSTEM_RUNNING is set before do_sysctl_args() and before init is
exec'd. From there until init can handle the request the helper can
still do nothing. A non-zero CONFIG_THERMAL_EMERGENCY_POWEROFF_DELAY_MS
covers that window.

Fixes: 10a0a8d4e3f6 ("Add common orderly_poweroff()")
Suggested-by: Andrew Morton <akpm@linux-foundation.org>
Signed-off-by: Zak Brighton Knight <zakbrightonknight@gmail.com>
---
Changes in v3:
- Fold in the fix Andrew sent for an early request whose work only
  runs after SYSTEM_RUNNING. His review bot found that hole in v2 and
  suggested the fix.
- Commit message updated for that, and a bit shorter.

v2: https://lore.kernel.org/all/20261117223050.1433943-1-zakbrightonknight@gmail.com/
v1: https://lore.kernel.org/all/20261107143129.875202-1-zakbrightonknight@gmail.com/

An AI coding assistant (Claude by Anthropic) helped find the cause,
build the reproducer and draft this patch.

Tested in QEMU only, not on the T520. An early trip powers off or
restarts within 25 ms. With a test-only hack that holds the work back
3 s, v2 lost the request and v3 still forces the action. A trip after
init and an early orderly_poweroff(false) still run the helper. I can
send the reproducer.

Firmware that reports a bogus critical temperature only in early boot
will now power the machine off at boot.

 kernel/reboot.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/kernel/reboot.c b/kernel/reboot.c
index 9a84401adde5..152aeded461b 100644
--- a/kernel/reboot.c
+++ b/kernel/reboot.c
@@ -869,11 +869,19 @@ static int run_cmd(const char *cmd)
 	return ret;
 }
 
+static atomic_t reboot_early = ATOMIC_INIT(0);
+
 static int __orderly_reboot(void)
 {
-	int ret;
+	bool early = atomic_xchg(&reboot_early, 0);
+	int ret = -EBUSY;
 
-	ret = run_cmd(reboot_cmd);
+	/*
+	 * Before init has started the command can exec from the initramfs
+	 * and do nothing. Don't rely on it then.
+	 */
+	if (!early && system_state >= SYSTEM_RUNNING)
+		ret = run_cmd(reboot_cmd);
 
 	if (ret) {
 		pr_warn("Failed to start orderly reboot: forcing the issue\n");
@@ -884,11 +892,18 @@ static int __orderly_reboot(void)
 	return ret;
 }
 
+static atomic_t poweroff_early = ATOMIC_INIT(0);
+
 static int __orderly_poweroff(bool force)
 {
-	int ret;
+	bool early = atomic_xchg(&poweroff_early, 0);
+	int ret = -EBUSY;
 
-	ret = run_cmd(poweroff_cmd);
+	force |= early;
+
+	/* As in __orderly_reboot(), but only if we can force the poweroff. */
+	if (!force || (!early && system_state >= SYSTEM_RUNNING))
+		ret = run_cmd(poweroff_cmd);
 
 	if (ret && force) {
 		pr_warn("Failed to start orderly shutdown: forcing the issue\n");
@@ -923,8 +938,11 @@ static DECLARE_WORK(poweroff_work, poweroff_work_func);
  */
 void orderly_poweroff(bool force)
 {
-	if (force) /* do not override the pending "true" */
+	if (force) { /* do not override the pending "true" */
 		poweroff_force = true;
+		if (system_state < SYSTEM_RUNNING)
+			atomic_set(&poweroff_early, 1);
+	}
 	schedule_work(&poweroff_work);
 }
 EXPORT_SYMBOL_GPL(orderly_poweroff);
@@ -944,6 +962,8 @@ static DECLARE_WORK(reboot_work, reboot_work_func);
  */
 void orderly_reboot(void)
 {
+	if (system_state < SYSTEM_RUNNING)
+		atomic_set(&reboot_early, 1);
 	schedule_work(&reboot_work);
 }
 EXPORT_SYMBOL_GPL(orderly_reboot);

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.0

