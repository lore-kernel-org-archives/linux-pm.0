Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105601;
	b=NXiTJqpNgxdKRdZh5drSddME41yzOsZ24qHkPaAeAGlDUuCKMmfc85zHl2h15H/L7SQs
	 KDVu6WEUNLcyTxlSuMC/GJ4R43lM0UlrODRx5KcphFwfACapP98VJm+RhrNyctparygsr
	 LJpccKhF+6tJpY9ElJCMT8BAZnHUPaRsvfzmp0g0M/7KDQJFH170visGfafRIDs0/hk0k
	 NzWeEeG5ScgU2ej2uOAly395iqmlsme9ZeIhBbzT9J7CDyNoPHsWtqCKGZYDvrucfgd3w
	 Zei3YVu2eCQ8pOslpgQPDTO9Kw4jtWJxR2POqMyCE8uNaaQ54S4hIyD8xbgYjsQvLVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=uZbwlY4XhOr6J76H6EyP6id0swA83vv4qaY6c9UyOjs=;
	b=0c0lYsT79NqCPgcc0QOBqWQ/nFY76uCEJRY6DC/2lPjquXV6Xd+Ed40sr3JSxliuXDNP
	 URNP+1ZdJjciGf2ItK/3nZM0b764VA+MVeuhyuc7001qKAXI1Y2R6YvW0kaHTUqSETA6e
	 6jpcZaev3rKtF616ScjX0XH2r+/jzu8dAbssskNMmywtnLTR1wfvf6/vLOUdL3niFUaxb
	 kk1lU6ahIt/qUGErVYd9mywj3dWKGx5VsVMLwOujATpYv6J+Vu/Y0BTPqpwmFuraKQJmp
	 0t0hivEeuL/4lEIJBwbcJooHuZDcR13n5z5LZr7wQv4ziklhVYzbOBpdDyHW8kYbu1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JCSTuG6x;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0726B606A327
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 06:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0726B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JCSTuG6x
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so8833836eec.0
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 22:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796105600; x=1796710400; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uZbwlY4XhOr6J76H6EyP6id0swA83vv4qaY6c9UyOjs=;
        b=JCSTuG6xnz9n5Io3+zXPCO1XWQfnvzKX3F1s4nnn7dwBpvz++yYOFrdrfjxhF9OHZh
         RzWWnfJNkIS3ZdXYz2KkaLzDftD8nnGVfOKat55whFXLShnAMoC4VS+Q/o3qippTmoN3
         Muuc5GI2MHMS7Gu/XzOLkvgkxtmHeEBQviMuCPpAejT9FkwR72PGsy0xfihabSCwsVrG
         1R19/WygCFkX8AItW89E8Gz57pQENBqF4ygmC7KjPv02IO648sBnR7c2/FdkR9bDy5he
         WfzVIbGk/ZZISC7wBNWCkLRyA/k9Z+VoWdJ3HHjwmbG4yMXC7tZ5Gq5zWpvrwAilMRpq
         1XeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105600; x=1796710400;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZbwlY4XhOr6J76H6EyP6id0swA83vv4qaY6c9UyOjs=;
        b=wgmQBFytC2lR9cfYtVY74eYmXKAsBBsUU5PjXi9i2y+4mXqAnGDm6IpZ9slYuDdRcS
         MdJqolvYlKykbQzirLb1HgS4nAVFplreGE1sShjit6mUOayx5UYZ8U4ujuwJ4uX9mU/v
         +aXBtXrJoqtNhePE6rXR4lcS3vyv+cswrE/wT8ENancB/OvRZJbZ8qYp9+ENWEMDOyjL
         /Djm2DwTFzSo9shvlWK/Q/OdhrSbVwmsBRUbEJW1Jk4fp04LW0j4MFhJ4AddLYrhyZFt
         xvTlaVnexrrwuqgMJbupLY8CR14cFH1PQHlp9mn1eNIMwz9CZ2tPiJKCf8by43Yjle55
         2jWg==
X-Gm-Message-State: APuU4Z/Jor8f/xX01JnW6+UsmWSr6QMeBJeEpMh0K0E+eqZZj7mKwmry
	5d/tGekr5PrrNoeFHlzvW6UeQ0jLasB7EkMn0BKJpIW55BfDQxVREhfonxKLo5j9zpAt+yF+vtQ
	vyCg4vJ9kbZ/opQ==
X-Received: from dybtv15.prod.google.com ([2002:a05:7300:f48f:b0:386:ad03:ac2c])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:787:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-386c6f9b68cmr20234531eec.16.1796105599380;
 Mon, 30 Nov 2026 22:13:19 -0800 (PST)
Date: Mon, 30 Nov 2026 22:13:05 -0800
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
Message-ID: <20261201061304.2825419-7-wusamuel@google.com>
Subject: [PATCH 1/4] alarmtimer: Bound wakeup source timeout on suspend abort
From: Samuel Wu <wusamuel@google.com>
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-pm@vger.kernel.org, rafael@kernel.org, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When an alarm is due within 2 seconds during suspend, alarmtimer_suspend()
returns -EBUSY and holds a wakeup source for a fixed 2 seconds. This fixed
2 seconds is suboptimal, as the system is kept awake long after a
soon-to-fire alarm fires, and a far off alarm (e.g. close to 2s) has no
wakeup margin to process the alarm.

Add a helper function, alarmtimer_wakeup_if_soon(), to hold the wakeup
source for 100ms after the next alarm is due. This gives callers some
margin to process the alarm, while minimizing unnecessary time holding a
wakeup source.

100ms is chosen as the margin because it covers ktime_to_ms() truncation,
jiffy timer rounding, while leaving ample headroom for userspace delivery
(this was ~1-2ms on a low-powered wearable device) and for userspace to
acquire a wakeup source.

Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 kernel/time/alarmtimer.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index da6b3024406c..686fa12c0cfe 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -197,6 +197,23 @@ ktime_t alarm_expires_remaining(const struct alarm *alarm)
 EXPORT_SYMBOL_GPL(alarm_expires_remaining);
 
 #ifdef CONFIG_RTC_CLASS
+#define ALARMTIMER_MIN_SUSPEND_DELTA_NS	(2 * NSEC_PER_SEC)
+#define ALARMTIMER_WAKEUP_MARGIN_MS	100U
+
+static bool alarmtimer_wakeup_if_soon(struct device *dev, ktime_t delta)
+{
+	unsigned int timeout_ms = ALARMTIMER_WAKEUP_MARGIN_MS;
+
+	if (ktime_to_ns(delta) >= ALARMTIMER_MIN_SUSPEND_DELTA_NS)
+		return false;
+
+	if (delta > 0)
+		timeout_ms += ktime_to_ms(delta);
+
+	pm_wakeup_event(dev, timeout_ms);
+	return true;
+}
+
 /**
  * alarmtimer_suspend - Suspend time callback
  * @dev: unused
@@ -249,10 +266,8 @@ static int alarmtimer_suspend(struct device *dev)
 	if (min == 0)
 		return 0;
 
-	if (ktime_to_ns(min) < 2 * NSEC_PER_SEC) {
-		pm_wakeup_event(dev, 2 * MSEC_PER_SEC);
+	if (alarmtimer_wakeup_if_soon(dev, min))
 		return -EBUSY;
-	}
 
 	trace_alarmtimer_suspend(expires, type);
 
-- 
2.56.1.911.g883d8bcb20-goog

