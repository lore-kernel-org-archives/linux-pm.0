Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434808;
	b=kQonglQrE1P35+e4wdbnn0/PVMr8EZi8iMj0A7hM8AH02Xg81ZdE6PKHyj4X/KzmNNaU
	 FrUFuss1XsZmHtG8NKgd9EX6BlEWE3sq4E7fgPtKKcwEmXqyeHxrDsvO/x50bG0Cselk8
	 l9KshMX0OonG8tTAu5+3qMJrLRfZUkxujkDSSF+IhyUP/7gE54dVrgLdrFBgzyx1SjGmO
	 YukbWI0GxZi/IX21JGwQv8eo2LPU9qB6l9CWxaqpNWMRQ2pnuPGb6tRFSiidnom2dla5q
	 qTYNQth9YmIAC/xr4KtQem6lKq7WEjOFMPnOX4QnymqyBLuC2AFUqfPutAqVEl82wjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VNYAp5dpbwAvgGuz3CiDpwrf0IVF5iimIWbG76yrzBk=;
	b=PFugpDd0LzO+TS+KWBRoykyaz7D2CUlvZZ2itUuHGFgIc7DromGM0OninFOp3Jms+nva
	 77ZPqd5wqYD3HjFnXYQ3y3YeMLnqrPEFEx9M2qlA6VcKpCnINpHX4qjckTAzfVy+079bM
	 uuOmRymE7NjI5WVYZAcgd+0uYLlI1GlEN73vJY8hXHSJCIxZJ5l05VPgIhwWpH4l3xaCP
	 VBxW8RLnSUeJE7mapwvHVMVYLSd7K3lhYuI4uyzkDrEPTy+bFKndVflhYHrlxW2fLHMUc
	 SwHQ4elrpYXcl/eJMdJ/xI5KWfKwqkqZO1HCaStIncR2WGNzkd04CuC7krPkkVayxvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNP6VlWe;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B22A606A324
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 15:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B22A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNP6VlWe
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3869f03af6aso160995eec.1
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 07:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797434807; x=1798039607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VNYAp5dpbwAvgGuz3CiDpwrf0IVF5iimIWbG76yrzBk=;
        b=BNP6VlWek870oBy5tExpgonjAiITS2VzTL65P3Lg61g14n7y3H/OBOnmloCJKgT7ZJ
         5pa87REN1gYeIu7SATZMuEvMqEPihhzCK2UwZB5wmmTLq2ryzrxBCIDsMYgZhT/IzZ6m
         6mzh1SEGQsPE8mZciV9g4cFdhLRYwouKWdjgQZT9YhrM6No3a4BZQaEUv3By/Wmh8n9Y
         sBXVje56b2WwP4Hv7crfyKHZzcfTsXMTDn/BfnNnm/iRk5Mb3X3QDPBMzXOZS7I3MOBV
         mAGAm2UWerh8K4Kb2obhv7SW4m83Dv16UNHYjeDV0dTg4EZV/o+yilx0FKvttEn7C+K6
         EPSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434807; x=1798039607;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VNYAp5dpbwAvgGuz3CiDpwrf0IVF5iimIWbG76yrzBk=;
        b=hnphUTEjQU1hE0C8NlVBWyEqWeYbdYFfXl0nB7WoVajtkbSbXmZCMecPe731iv4suR
         q4g66TwftWrNeNjsUFhe0akThODnGDqt0g0iLN9GozY8t4qAX9Bl1xMJKY5opI9rupEN
         9bj6OSHRC7Ww+ZVpBOLniDzyT22xN40jEBFsmj7fDifUbQwe9wwA2msgQ1p1dM49MOEX
         JiFKWlEjNC6OG5uhgWcKt2Efc42AtdUiOYjwv73BVkWQXHggtoGOiYmJzAfyw6fp0Tb6
         Lw854X6SqO8yPLsxsVHFfxtzdSwQ3OymxvfgCw9/yFguQRVvqDzQSHmqvwn4WcKdTEg4
         iaag==
X-Forwarded-Encrypted: i=1; AL+hErFrmqFZqAOCxIMx/dkDc77legcGxKT4Zmb0HmLy0tX7Gan6TFVxzqEyexOUUL6nR77lH3dp8Hleag==@vger.kernel.org
X-Gm-Message-State: AB4q+uHipgfRKH8zwO6p5xM4gXvIasXXIC0pvw55eizG/sq3APYKqGFN
	OCzd0s+4XeNvPcnSYMg9CRmMgdjEENnQBKjBeA2GRT8XgDiSIaflDP0c
X-Gm-Gg: AZFdTZdo+Xnyhxo0pM+w3R7H8ZpEQLwxsmjZpeJ0fSyKvc04FrkBHTBw3NHBtOuo0f3
	YIT2YCrlPv55NZ30Y5Ne4LrZBy0P+ZwIQM6XisTv4CUX6LwCbXXByfNPQAbOShDNXkI8WJzXKsi
	3SYfahEwgbfB09JpCiVoYFkB4mVqOVnqhhqDhN7z0QyOv+4wmWPjCltjdoxVqY2mBQkiAMeH/JQ
	vya9MBqKbISReAXbrDtdUrnQb5hQNd308x/xxgwu2x81kqvz1605zmgrG9ijXY8zcV7wMTJRfcL
	ysAcNGmtgxQL9b7qVeeK7xTWh4SFL6iNCm7OF4X7HUXLyQy6/msNYnXKs05cn5z1R6TXZkTnLgu
	QBVHq9LKFBiCz/1njxB9OKBSZ7OjHGmxF1Hms+WV+UzX0H4dJntkyNjQMdbFxvwr1kek8toDo/N
	ubYVa1zi1gY5FYTn2aXbe7NpZ3mR2sTJBJOex7rFDqtjJ/JBItxgZmcUj9JY7NzdXKMfDS+6+k1
	QBOJaQ2MZVo6Nf4Y4lbn+OYw/UzK6nYn5oAnzeCNuuwJ5tEiXZfb2ZjC9QgVdNH70OqbWG24LhS
	HEomZugiGhAw8vj1opRTrRrO+kK+s3hmGSr3gfWJ3yStLVNO9lrA0btwdOLIyW27CPBa
X-Received: by 2002:a05:7300:ec11:b0:36a:79cd:12df with SMTP id 5a478bee46e88-38a6583457emr420225eec.9.1797434807116;
        Wed, 16 Dec 2026 07:26:47 -0800 (PST)
Received: from fedora.taila337d.ts.net ([191.253.4.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm13711255eec.10.2026.12.16.07.26.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:26:46 -0800 (PST)
From: Mateus Seiboth <mateusseiboth@gmail.com>
To: John Stultz <jstultz@google.com>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] alarmtimer: Do not abort suspend when pm_trace has overwritten the RTC
Date: Wed, 16 Dec 2026 11:26:28 -0400
Message-ID: <20261216152628.3413013-1-mateusseiboth@gmail.com>
X-Mailer: git-send-email 2.56.1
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

With /sys/power/pm_trace enabled, device_suspend() writes a hash of the
device into the CMOS RTC before each suspend callback and sets
pm_trace_rtc_abused. Until PM_POST_SUSPEND, cmos_read_time() then
returns -EIO.

alarmtimer_suspend() ignores the failed rtc_read_time(), but
rtc_timer_start() reads the time again in rtc_timer_enqueue() and
alarmtimer_suspend() returns that -EIO:

  alarmtimer alarmtimer.0.auto: PM: failed to suspend: error -5

So while an alarm is pending, which is always the case on Android, no
suspend can complete with pm_trace enabled, and a resume hang cannot be
traced on such a system.

When the RTC read fails with -EIO and pm_trace_rtc_valid() is false,
suspend without the RTC wakeup alarm and say so once. Other RTC errors
still abort the suspend. Nothing changes with pm_trace disabled or
without CONFIG_PM_TRACE.

Seen on a MacBookAir7,2 and a MacBookPro11,1, where every suspend
failed while pm_trace was enabled. Tested with S3 on QEMU q35 with
rtc-cmos and on the MacBookPro11,1.

Link: https://github.com/mateusseiboth/android_device_pc_x86_64/issues/326
Signed-off-by: Mateus Seiboth <mateusseiboth@gmail.com>
---
 kernel/time/alarmtimer.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index aa80f10b1..e7e8801be 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -21,6 +21,7 @@
 #include <linux/alarmtimer.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/pm-trace.h>
 #include <linux/posix-timers.h>
 #include <linux/workqueue.h>
 #include <linux/freezer.h>
@@ -299,7 +300,17 @@ static int alarmtimer_suspend(struct device *dev)
 
 	/* Setup an rtc timer to fire that far in the future */
 	rtc_timer_cancel(rtc, &wakeup_ctl.timer);
-	rtc_read_time(rtc, &tm);
+	ret = rtc_read_time(rtc, &tm);
+	/*
+	 * With pm_trace enabled, the CMOS RTC holds trace data instead of
+	 * the time and rtc-cmos refuses to read it. No alarm can be set
+	 * against it, so suspend without the wakeup alarm rather than
+	 * failing every suspend.
+	 */
+	if (ret == -EIO && !pm_trace_rtc_valid()) {
+		pr_warn_once("alarmtimer: RTC holds pm_trace data, alarms will not wake the system\n");
+		return 0;
+	}
 	now = rtc_tm_to_ktime(tm);
 
 	/*
-- 
2.56.1

