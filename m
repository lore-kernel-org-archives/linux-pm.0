Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924365;
	b=eGkj4sINpBQM2pyh2fIwLHXQ90czbY1Nz1mcFIibhmknYl4NSUZCmg0fqqFqgG1RU34p
	 IzwCNlMiINWDSTngu6Lxj4iAgCfd0R2h/6ZwDOaK6VZCWRckO9VIzy58a2O6oQPdc49ki
	 IAAhRLEpb51Ttfd9t5xjKXMrQjjWT0f4jxHcccFxTZjtxOz4VmZvbp9wNFJZOaxMGBe02
	 ARu9f6qQjXzxettBk9Rjr1+9jmd09Nf2nWdxPM3Klu2PrdI0sf2kzEyYHO+wLFR5yyA7P
	 C8S2c8ctHoRuuK7ScUXSMG4DjsDq1RoKDMSXfOfYUMsux3gFCDJoTNhjzHYkqljS2eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=vytcBBUSVhgqCEr/6b+mzoZBIQNPHtjUzqwdyqGx6dw=;
	b=Hjk7Vf0uvx0kvUu/H0bNRP5Xo8UCdQcAPj3R4Di4dsUNr+ZofrRD6zCJXEFmOOx2TcH3
	 PhmybnxfOO/WGe3isZGqE6ysQfH69ebH84fGirnlL/l1iyw3d6T+eazpZAum2fBJeHDFR
	 rTEKCpRAIfVGosO0B9LnZI5+Ecj7RVVWl9/mmwvPK8JZpzCghmzTbyAl1nz302PTlTz0U
	 2zk8SSFxFPkNXX9IjZZPRjfVyttAF7efqLTIc1hDltHeH4irEIu78PtV8LJxTGGsKSmFz
	 XvTqhZLyCZUXuwoWfC+XFXobrvhuQH63JiF9TGkaRUWVVbonbzMyEAUJ33Q2nu2TRNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="CpPMP/YE";
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7056606A31C
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 03:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7056606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CpPMP/YE
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38355b03cb8so8521994eec.0
        for <linux-pm@vger.kernel.org>; Sat, 28 Nov 2026 19:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795924364; x=1796529164; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vytcBBUSVhgqCEr/6b+mzoZBIQNPHtjUzqwdyqGx6dw=;
        b=CpPMP/YEe8VyXIfLEX9Yr/MB/SSTE9FYlVCB7y4oIxPA0hNdP+Pwz/OUUWgIEoDL32
         A2ig3wfzWgRJmB+NbvSBNdiePG/yy7DCxbQUsS6UejzuP12vbPOnwB3Y638rh4dtTfYe
         YFD4+B+NkoId3rptKfyFhNF4OQCAzx3m9bSgandG9McFXGWJLDNlff+23I27oSodnPb1
         a4dNa4FT/BQ8p9JL+rO0bUZn3tUfYbXP1P5W5rUUJ9oSn2HlGHhIGibgFHV9kyGyOK5E
         qYy60zRraWvAOTYgovutrKl/bLDrPuKD3Dz9FT/3N+LgFoiMAF49zB2gH1VOS9NpP0Tq
         jMCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924364; x=1796529164;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vytcBBUSVhgqCEr/6b+mzoZBIQNPHtjUzqwdyqGx6dw=;
        b=f4pXMvnJ1PTyTKRGVG3qodDX8wePbVQLwoWko2NL6JSBQn9pRbSedGUM98rvgHdn3g
         hWM/eWvaHx8FIS4KkP4gkwQmVdUcOf+uMSUdam+IZzM4xqE+a6ret2q9yas+lv+Y/v4i
         Mv7oGMKf3sDDqebRI5lPNeQg93QsZB+qzZvsKuyb8jYy4UzEE9uHZ3fR7Z+ZMOoEbfxr
         /4FAvKjBcjc57/ETO19JfMjfOuMi+n9y5hJ/CwI+/4gxVaPeynAe4N3h5gQgwcZo1bj9
         3ZZ/46JV/6ey7XJ2N20Li0ox6qvWmScJ74cKq6CWzJNtd5lQSkH2TDoTAGLtgbj7LQA7
         si5Q==
X-Forwarded-Encrypted: i=1; AL+hErFunQMR9W68I2P9J2xG7thOeeXbAJ4RzceAXwD2CV9WqLSzJJh8oSRjDO2u4qhMBG6QDcJoJKK9uA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+S6lsRfobFPXQTjEzADsnEg1YUBCQJriZysGsn+o0b0538A9SS
	WRaURdviEC6K0ELSsOKw8pr+lNQS9o2OgMJswvx6An/2Eg8oO/2ZYmpdAXyX1nIlif2f/MuQMwa
	fnL8HAF1xbLPUWA==
X-Received: from dyp12.prod.google.com ([2002:a05:693c:65cc:b0:381:fb4c:34e1])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:f02:b0:378:7434:a526 with SMTP id 5a478bee46e88-3856f8519d9mr28586509eec.14.1795924363585;
 Sat, 28 Nov 2026 19:52:43 -0800 (PST)
Date: Sat, 28 Nov 2026 19:52:20 -0800
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261129035220.1079109-2-wusamuel@google.com>
Subject: [PATCH] PM: suspend: Clear events_check_enabled on early error
From: Samuel Wu <wusamuel@google.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
	Rajat Jain <rajatja@google.com>
Cc: Samuel Wu <wusamuel@google.com>, kernel-team@android.com, 
	Pavel Machek <pavel@ucw.cz>, "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On an early error in enter_state(), such as during filesystem sync,
prepare notifiers, or freezer, events_check_enabled is not cleared and
is left on outside a suspend window. This means wakeup sources' wakeup
counts are erroneously incremented outside a suspend window.

Clear events_check_enabled at the Unlock label to handle early errors.
Keep clearing events_check_enabled at the Finish label so that
wakeup_count is not incremented during a normal resume path.

Fixes: 95b982b45122 ("PM / s2idle: Clear the events_check_enabled flag")
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 kernel/power/suspend.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/power/suspend.c b/kernel/power/suspend.c
index 32c055df02da..d91593f9a3cf 100644
--- a/kernel/power/suspend.c
+++ b/kernel/power/suspend.c
@@ -626,6 +626,7 @@ static int enter_state(suspend_state_t state)
 	pm_pr_dbg("Finishing wakeup.\n");
 	suspend_finish();
  Unlock:
+	events_check_enabled = false;
 	mutex_unlock(&system_transition_mutex);
 	return error;
 }
-- 
2.56.1.839.g22a8290db9-goog

