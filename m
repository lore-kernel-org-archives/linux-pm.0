Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105606;
	b=v64/QgVv3RP5R9VpIUqIvemBdPzZHEaayMQwXq8+EUE0Qct6UuRZTWeJ6o+MEvlyOSzi
	 zs1StNoBWD81kAK/STDwJIbpzMJdNbCN63ZJzTJzMGtlyY3JAc1Yin5odiZAJzEyd5d87
	 8mRwc1/6stmRXstfFQD+RezoaWRSu1trH8ndLGH3NY6EQ08n2dyQqcoCqfyHZxyB/d2ns
	 Y2dkQEa5pd79+r9ij3WUjuOdeXMDkff1tSit4ZoItdQdPD3mk8bERi/MNb6Zg/nkRr2Gg
	 l3t5nQshpgpZtNuKPIbVLdAm7I0ofaD8aLadxR8J9uUxVH8tssZY5lyYqX+9f2mALJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=b/SGPNnGT2b/nDEm+6nqNtARt8HFYMxUlSHazupfrdk=;
	b=Qi+6BXKF4NlhzVEqKlfgHa4a8gGVoXzt+6zkHzx7v26PG7YQPbTTs4NSSepqfCFMztwa
	 zGjPgQca7gPoftmrLL1BICG+XwgpI3HWiLdOBNoixvQDnaEJyrkSEdx3A/GSkf8NrrHE6
	 LCxFbD6rZWrAZeZJi6U/VrTEblEaYt7wK7FN23e51ro6bxChEX/hra8ICdfRW2ZXs8PE9
	 /BWRIqYfVrl0SizYo0637LhZAaLwxyFCe6gCdsujuNeghMOLcFZvO+2FiG811CmRc845L
	 bLJqQuTTAhn8issnqBcCgby2Nqj66F3Dg1mrCcCNX5IJcpe4SUcPEYWSWtX2zF+a9oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="i/OjwDK7";
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F32F606A336
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 06:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F32F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i/OjwDK7
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386ad819860so6463763eec.0
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 22:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796105605; x=1796710405; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/SGPNnGT2b/nDEm+6nqNtARt8HFYMxUlSHazupfrdk=;
        b=i/OjwDK7dqht10hBm1YPoTLrHk1qKfhaVZU+mmvyEvLWsf6un3pQJOyGUw0YVUULQk
         wBFBH0dmrSIdiWup5lLzgZF9ou5lRPKvJR8hrS5PF5QRP8C4krNQSjrrCvMk1XSiD/ws
         rhujqNl4V7v09ik2De3HeBWByHL3/DzIcfpzLLB4baXqXHtmi8HUdvLiSiR4bYpbvB/0
         TUAaUVWPvCMnh6xH22vFDzCoNqTKApgXlNU4QZnfK7JTZnm6Cymt04T81ssSSgEkSvCc
         F5O8QYxuFmDVri3ZojI+HGfqUlB5//k9yEZqIycdPj8SfMHd5B8GRlnTjjKWIRb5lI5A
         Y/OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105605; x=1796710405;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b/SGPNnGT2b/nDEm+6nqNtARt8HFYMxUlSHazupfrdk=;
        b=DZ2uWJSe1ZDEcMk+p0zbE+kLkjyoXk9JJOfUGXfbp5K5PBG9R+ArBMwDAeAFyyh4MA
         IBFTzb2X8yrfP0s16Lwv/awJHAARXGCUli01V20f+JUj/S5ziBz6AkLTTOFUl2Vc1unv
         +PnsYwU7NQ5llu0DnfHRWvrWwPze4/wm2xq5nQilkd1xjEU75R6pbZ3CEY5CoiBX+ggQ
         JHVpcAcH4CYRcvGzidI1e+gVxgf8maLaKkoQA3uLCdjBc2YALFE2Okl+R2k++pADCqr8
         lKgvUjDPmCajhWhYD5Ibj3+l/n2MDvnwaaksg+pqct1m2Wh7xaQXicDlr0Pqz07+SsHn
         vj+A==
X-Gm-Message-State: APuU4Z9cwAmO2gLs7XEabTJiJcqb36z1VfSSfkKm4boZSSeu3YtBo3GH
	N/OUv1sq7ALeqMSNjujAcxjFyKFt1+hTB9zz2VGwltrhYuLE3Fy92JWoRDAJy4TWQyVLLlEDw22
	SK1ZSHTb/AmxrRg==
X-Received: from dybmf45.prod.google.com ([2002:a05:7301:92d:b0:386:c9b4:86cd])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:dc3:b0:386:ce5a:41aa with SMTP id 5a478bee46e88-386ce5a47f9mr18527341eec.13.1796105605131;
 Mon, 30 Nov 2026 22:13:25 -0800 (PST)
Date: Mon, 30 Nov 2026 22:13:07 -0800
In-Reply-To: <20261201061304.2825419-6-wusamuel@google.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201061304.2825419-6-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261201061304.2825419-9-wusamuel@google.com>
Subject: [PATCH 3/4] alarmtimer: Reject imminent-alarm suspend in PM_SUSPEND_PREPARE
From: Samuel Wu <wusamuel@google.com>
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-pm@vger.kernel.org, rafael@kernel.org, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The imminent alarm check is in the device suspend stage, which occurs after
freezing tasks, preparing devices, and suspend devices. For a suspend
attempt aborted by an imminent alarm, the kernel goes through a relatively
expensive operation of processing several suspend stages and then unwinding
those same operations.

Register a PM notifier to check for imminent alarm earlier in the suspend
sequence, at the PM_SUSPEND_PREPARE stage of suspend. This earlier imminent
alarm check reduces redundant work such as freeze, prepare, and thaw.

This significantly drops imminent-alarm suspend abort time:
- ~220 ms to ~20 ms on Pixel 9 (v7.3)
- ~90 ms to ~0.1 ms on Pixel Watch (v6.12)

Suggested-by: Rafael J. Wysocki <rafael@kernel.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 kernel/time/alarmtimer.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index 175548ab66ed..e582c1c3127a 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -24,6 +24,7 @@
 #include <linux/posix-timers.h>
 #include <linux/workqueue.h>
 #include <linux/freezer.h>
+#include <linux/suspend.h>
 #include <linux/compat.h>
 #include <linux/module.h>
 #include <linux/time_namespace.h>
@@ -61,6 +62,7 @@ static DEFINE_SPINLOCK(freezer_delta_lock);
 /* rtc timer and device for setting alarm wakeups at suspend */
 static struct rtc_timer		rtctimer;
 static struct rtc_device	*rtcdev;
+static struct device		*alarmtimer_dev;
 
 /**
  * alarmtimer_get_rtcdev - Return selected rtcdevice
@@ -100,6 +102,7 @@ static int alarmtimer_rtc_add_device(struct device *dev)
 	WRITE_ONCE(rtcdev, rtc);
 	/* Hold a reference so it doesn't go away */
 	get_device(dev);
+	WRITE_ONCE(alarmtimer_dev, &pdev->dev);
 
 	return 0;
 }
@@ -326,7 +329,34 @@ static int alarmtimer_resume(struct device *dev)
 	return 0;
 }
 
+static int alarmtimer_pm_notify(struct notifier_block *nb,
+				unsigned long mode, void *unused)
+{
+	struct device *dev;
+	ktime_t delta;
+
+	if (mode != PM_SUSPEND_PREPARE)
+		return NOTIFY_DONE;
+
+	dev = READ_ONCE(alarmtimer_dev);
+	if (!dev)
+		return NOTIFY_DONE;
+
+	delta = alarmtimer_get_next_delta(NULL, NULL);
+	if (alarmtimer_wakeup_if_soon(dev, delta))
+		return notifier_from_errno(-EBUSY);
+
+	return NOTIFY_DONE;
+}
+
+static void __init alarmtimer_pm_notifier_setup(void)
+{
+	pm_notifier(alarmtimer_pm_notify, 0);
+}
+
 #else
+static inline void alarmtimer_pm_notifier_setup(void) { }
+
 static int alarmtimer_suspend(struct device *dev)
 {
 	return 0;
@@ -904,6 +934,8 @@ static int __init alarmtimer_init(void)
 	if (error)
 		goto out_if;
 
+	alarmtimer_pm_notifier_setup();
+
 	return 0;
 out_if:
 	alarmtimer_rtc_interface_remove();
-- 
2.56.1.911.g883d8bcb20-goog

