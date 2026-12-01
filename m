Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105610;
	b=ZhwHQ6ug6S9xmHA6djd/NjmeedzMXyiOMAOV8yoCLc9gFlfrw2rzbL9f5mXxsk7GrVxb
	 Ba/BoX4ypO7v0vl3gZS5hh1gu4VzxCHiSJOm+/oABNsjTSgxIWfdg4T53wRr7lQm3GrFs
	 F5hX2qZ76qjlFJaoM9O9PvbRA8lDToOi8/l54eBfYykGu4JLjGlISu95B1hH4f+GFCYJ8
	 QUIO6Rkm7koJfGhr1Dvfny3IxDDGdMv4bx+gOHEKZMVW/oTYLTvwhvQ89sWS0iHlC5M2e
	 4SK5ebR5gNO3a0i2RHw+0C9+0ZevYB42EQgwGkhJBEzBmRWPBRLxmzLSuwIJLx4XreA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=LaJkxk1KrOax0c8bNvsQM0hpOObEtpd0U2QjPLBQ1xE=;
	b=lVmB8kZx0D31qcBL+uoZNd+U9f2twldIySS+WdYcZ0HtDf8vu4TLfIYg6lu+N3DLUt8F
	 7qQUH88uvgudDsWLuj0+n8uLQ2qpVdJaXUy54Hv+mRuiHCdpies+xXd8+D7nYL/1k9+pH
	 cDZt6ozDjn51ISbHFVzWOMGl8lUttPNN3PYBB1TloZFfcdjmevFGtFrXcJYojNhRAgKWg
	 971fSsaFaJyUbeddjX7Op7gKcAeBF2ZHB22ifrSmFzXU1b02TqT/tX3cM7nlrPQuuJwIK
	 eDKdf05lPHLZa8BEsQzxGGJaQSwd70hROu0rP8i8XRBTww4TfToGvNY8RpuGtMOVi1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N6Z05klb;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D05606A334
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 06:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18D05606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N6Z05klb
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-382af5cfc58so2868062eec.0
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 22:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796105608; x=1796710408; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LaJkxk1KrOax0c8bNvsQM0hpOObEtpd0U2QjPLBQ1xE=;
        b=N6Z05klb06Q+wKrjOQeUIk3XvzrCqQPgLdnVnM0YMilZIbwyY7gt4OaY6cDl6g/IIs
         dvIj73vwwnhOvVd9MShlfeRgXVN6T5JeiGz/z/DgxeEVKdcoE4V8Wfer4PHg+5mPeTyP
         jSrFdAa5wsDfV5RuWtGrpmWspgKlRfe62z759S06ujEb2fvzs4RpbXTJcTwwEmKwAOn0
         g/LrOhDOQje/YVdaLdHrt4SCEBTUfSm1JXaGRp957I8pDmWgg7tr07ZFwszFkx/rboF9
         UXPTB2qm1SIHLojRuqwseW1wzwKZJ/m6/DhDXYaBZJL/1lwpb1AysnPOot5aVj3aSMsv
         XYxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105608; x=1796710408;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LaJkxk1KrOax0c8bNvsQM0hpOObEtpd0U2QjPLBQ1xE=;
        b=FBtuGdp8udzrikluuwqda3Xias29jjzfWiPOP0uTHazqP8Eb1M84q3Hp+Cll5OiRvV
         HVivBKHiSdCyN7UOj4gYP9XluRYEMZFjyEq/CPg89iYiPHPwDNiNorgP1JRlyeOHSE24
         A3A7nZWGxiADMeLCxes/jTBWf25FvWPeFRWHwwnF2/pr4BZhKRo4yEiL5ZDvPfXQgVh7
         3w91TstN5Mm8joCWx36i64FSozjhwe8YawOwt00pU9OQoQkpYTmiIdmlbG2P4TOoHSWx
         1fRzXpdHJLqqmGxaHWMpmHxEqnaGnXSkVn+9MXz+6lTkBwTVgskHxoobjbSqfZ0f6mQz
         O93w==
X-Gm-Message-State: APuU4Z99dYByc6hw4+uTei3U0pZokV2FuHhnJv3nD70VD6b1F/fMNbii
	o4rBp7G+CuGhfkfmaK2wz9OtiHycHDmIkt5F15d6FjbE0+0x1zVr9Ko4hOw7IGscsFq5xa/wz5x
	GCkfHzlms+OgO9A==
X-Received: from dyhd8.prod.google.com ([2002:a05:7300:8288:b0:386:d33:70e9])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:ce11:b0:385:774:fb23 with SMTP id 5a478bee46e88-3856e63b5cdmr37250826eec.6.1796105607684;
 Mon, 30 Nov 2026 22:13:27 -0800 (PST)
Date: Mon, 30 Nov 2026 22:13:08 -0800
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
Message-ID: <20261201061304.2825419-10-wusamuel@google.com>
Subject: [PATCH 4/4] alarmtimer: Hold wakeup source on resume for imminent alarms
From: Samuel Wu <wusamuel@google.com>
To: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>
Cc: linux-pm@vger.kernel.org, rafael@kernel.org, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The RTC can wake a device from suspend up to 1s before the alarm is due to
fire, because of the RTC's 1s granularity. This means during the resume
path of suspend, an alarm can be due within the next second.

So to prevent even starting a doomed suspend attempt, check for imminent
alarms and hold a wakeup source to appropriately gate future suspend
attempts. This also saves an unnecessary filesystem sync.

Failed suspend attempts due to alarmtimer are significantly reduced on a
Pixel 9 (v7.3) running Android, and QEMU x86_64 (v7.4) with kernel
autosleep.

Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 kernel/time/alarmtimer.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/time/alarmtimer.c b/kernel/time/alarmtimer.c
index e582c1c3127a..c9712d84f3f5 100644
--- a/kernel/time/alarmtimer.c
+++ b/kernel/time/alarmtimer.c
@@ -324,8 +324,10 @@ static int alarmtimer_resume(struct device *dev)
 	struct rtc_device *rtc;
 
 	rtc = alarmtimer_get_rtcdev();
-	if (rtc)
+	if (rtc) {
 		rtc_timer_cancel(rtc, &rtctimer);
+		alarmtimer_wakeup_if_soon(dev, alarmtimer_get_next_delta(NULL, NULL));
+	}
 	return 0;
 }
 
-- 
2.56.1.911.g883d8bcb20-goog

