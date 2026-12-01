Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105604;
	b=ySKeW3IZCZ05RUl8yS79maD9732XuS7ICOAiu0Kc6g1Qtzv7OdoRzgNcpn0ojq0MURnr
	 rvFt/L9Jxuh1VoPvbchRIeC5Dl4S0b7SKZU+o7cvb6NXUsl9uYyHr737zAK8yMun88sUW
	 guOogdvtH2ySxLCKOJ1GSV2wZ8kZp/E8SZfO0EXP2/DkKmEwwV4RFTnpW/a9nyTYB+XNC
	 9e21EETNxqiVYFoV7Bh7KP7NXwsoJByjZUFyv5L5vcF8p+wMXkXaXwSuIQ9zCSmlLFJZ7
	 a5tosd9KU76qctFkASt4xq2PmZEyfLpJfPATozKtYuz7QcXVi/IFgwkPweyQ1CrI9Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=tCFbexf/rxKJRkyGRKgEGLYwC04NAhggcAGjY9asFpU=;
	b=laC172QPLcBsGsiQ2TuifiDZmkLopkzCURgZhSrm2DCrFqe5KZWOOGNfXyyWnDic7/GA
	 vTWx9N+Kk0VDLiwz9+zdGWtIbYXHSCzwuZpXb46B9c575iBUlvqlJpqLAsPXQtk0mF1Ya
	 tDCM31OneDnwIyoyBP7+rhr9HSXWCBFV4PR8N5lJgHhKeHyxG4QUlAr7JSk5vSx6ly6OQ
	 DzxUN+vEv8qtCay+YQTGKksc6UB1ClFO//eWywHd3p2jwasWl5g8CuZXyiGCqyozhYzNn
	 OjkExx0seSeOzzG14in907iOJ31YUIAJDTZ2nVqc7Ih2vByvZbsZFlEMlUKvNGNZwYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FVgPVsW4;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7840606A33B
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 06:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7840606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FVgPVsW4
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-384c78aa0dbso13952511eec.0
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 22:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796105603; x=1796710403; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tCFbexf/rxKJRkyGRKgEGLYwC04NAhggcAGjY9asFpU=;
        b=FVgPVsW4X3Tnb0vO9vQ+SRs8UmhEwwLKa+Kg2dlPsCjt4/UpbGebwwJumKTUyBG0AU
         aZ4Iwgd7Qi80rsGl+6GqdjV46MyOVjGPklaVnm+fH18Gtt/4uek0cmCXfuL2r6SIjJsT
         Uhfw4/eQaqS3QSfFUr5sZrcV5V92bx+0O0XMn7Y71FPCp1xUTKDOEEUlUsT9sXH/STYy
         +ZtZg57uR+ZV6xUduPC1UedSHSJ6B6jkV8zC8PXSL4OF/6UdefCjshVg3GIgAYbNVIpu
         1h5Rjn+ON4VMvycEoYOqUwXIxX7unaVjaUOuuczSd5slwFhFFoLd9lGgwfyI06TwU/ok
         025Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105603; x=1796710403;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tCFbexf/rxKJRkyGRKgEGLYwC04NAhggcAGjY9asFpU=;
        b=FU0hhiE3b7U7wU0EzDJoGQlG4YmGV5GvGz6jRCpmfRf7nUlYsWjy9PsSFwq63UKIhu
         H2llKitkQBp3MvfOFRfegXkYYqxEFGGcrtUIMrveXgDJP0t9vQfonkSNgkBwQFvzAuld
         M7N4VwYoX/4aeLNRoh4RjVBDRpmxi5Ipm6ALq5pnHUMfdBEGRWvpkgPqdApvPRSJxhga
         WdvxEJFg5tUB4ljTxud0nMnwSb41PgoHnCta9TV5uJpcHQDpGk+7he6igCyypR6xbOA5
         fqgP9tE6VhECTSfOsRNaMQmP4E0Nok7CflOmZopRgt75PfJOjENq14dunurkwDZ3S4Uj
         39yQ==
X-Gm-Message-State: APuU4Z9s/qBVBcwR5MhvAjvLBvz0E07/WgN9KgM5A7XnnoAQwYvNfRe7
	J3cCK3fwrCEH84FAvDt9iW8ETPUITBE61gu7ZYabsswUHu9Mlmhi8sY0D1J6jhHRGgwQEJ4JwAr
	IcvLyhbnkGssTkQ==
X-Received: from dyba2.prod.google.com ([2002:a05:693c:63c2:b0:386:9a0b:1f64])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:10c4:b0:386:d310:4c1c with SMTP id 5a478bee46e88-386d3104c52mr24144148eec.21.1796105602477;
 Mon, 30 Nov 2026 22:13:22 -0800 (PST)
Date: Mon, 30 Nov 2026 22:13:06 -0800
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
Message-ID: <20261201061304.2825419-8-wusamuel@google.com>
Subject: [PATCH 2/4] alarmtimer: Extract alarmtimer_get_next_delta() helper
From: Samuel Wu <wusamuel@google.com>
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-pm@vger.kernel.org, rafael@kernel.org, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add a small helper, alarmtimer_get_next_delta(), that does the lookup of
the soonest alarm, and returns the delta time to it. Additionally, use
KTIME_MAX instead of 0 as the sentinel value which means "no alarm queued",
so expiries of 0 delta can be handled.

Behaviorally, this means that a delta of exactly 0 returned with no RTC
alarm set. Now, it returns -EBUSY.

Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 kernel/time/alarmtimer.c | 67 ++++++++++++++++++++++++++--------------
 1 file changed, 44 insertions(+), 23 deletions(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index 686fa12c0cfe..175548ab66ed 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -214,6 +214,41 @@ static bool alarmtimer_wakeup_if_soon(struct device *dev, ktime_t delta)
 	return true;
 }
 
+/*
+ * Return the delta to the soonest queued alarm, or KTIME_MAX if none is queued.
+ * expires and type are written only when returning a value < KTIME_MAX.
+ */
+static ktime_t alarmtimer_get_next_delta(ktime_t *expires, int *type)
+{
+	ktime_t min = KTIME_MAX;
+	int i;
+
+	for (i = 0; i < ALARM_NUMTYPE; i++) {
+		struct alarm_base *base = &alarm_bases[i];
+		struct timerqueue_node *next;
+		ktime_t next_expires;
+		ktime_t delta;
+
+		scoped_guard(spinlock_irqsave, &base->lock) {
+			next = timerqueue_getnext(&base->timerqueue);
+			if (next)
+				next_expires = next->expires;
+		}
+		if (!next)
+			continue;
+		delta = ktime_sub(next_expires, base->get_ktime());
+		if (delta < min) {
+			min = delta;
+			if (expires)
+				*expires = next_expires;
+			if (type)
+				*type = i;
+		}
+	}
+
+	return min;
+}
+
 /**
  * alarmtimer_suspend - Suspend time callback
  * @dev: unused
@@ -225,13 +260,13 @@ static bool alarmtimer_wakeup_if_soon(struct device *dev, ktime_t delta)
  */
 static int alarmtimer_suspend(struct device *dev)
 {
-	ktime_t min, now, expires;
+	ktime_t min, now, expires, delta, next_expires;
+	int ret, type, next_type;
 	struct rtc_device *rtc;
 	struct rtc_time tm;
-	int i, ret, type;
 
 	scoped_guard(spinlock_irqsave, &freezer_delta_lock) {
-		min = freezer_delta;
+		min = freezer_delta ?: KTIME_MAX;
 		expires = freezer_expires;
 		type = freezer_alarmtype;
 		freezer_delta = 0;
@@ -243,27 +278,13 @@ static int alarmtimer_suspend(struct device *dev)
 		return 0;
 
 	/* Find the soonest timer to expire */
-	for (i = 0; i < ALARM_NUMTYPE; i++) {
-		struct alarm_base *base = &alarm_bases[i];
-		struct timerqueue_node *next;
-		ktime_t next_expires;
-		ktime_t delta;
-
-		scoped_guard(spinlock_irqsave, &base->lock) {
-			next = timerqueue_getnext(&base->timerqueue);
-			if (next)
-				next_expires = next->expires;
-		}
-		if (!next)
-			continue;
-		delta = ktime_sub(next_expires, base->get_ktime());
-		if (!min || (delta < min)) {
-			expires = next_expires;
-			min = delta;
-			type = i;
-		}
+	delta = alarmtimer_get_next_delta(&next_expires, &next_type);
+	if (delta < min) {
+		min = delta;
+		expires = next_expires;
+		type = next_type;
 	}
-	if (min == 0)
+	if (min == KTIME_MAX)
 		return 0;
 
 	if (alarmtimer_wakeup_if_soon(dev, min))
-- 
2.56.1.911.g883d8bcb20-goog

