Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773611;
	b=YKEY7f5uGCZ8ZR8+m0WhPaiWPpunWdQ5okgLbl0zePuw1jHGnCrIAKYzAsx/lUD7dcn3
	 2gyzWiq2jyVzgyH7PmvEgIrmCExk8gLESxp85A4AzkD5nKb04lZOF82q2NG8UGD/gkIKS
	 MzAuVHh7+nHmpjgPMhcpPT8An9wIxA208ugFTj33K26820IMZ5GjYDXuR2fOV/JcFH5HS
	 MlEZ0GVHSdxG+kMHDFmfRlTl0FoSnSGxJtTo8ylzC9ybfCj3IGtL8w0zMlHa6eSe+l1Xh
	 z+JCE8dRXquMsh8fwLwJv6KJX9ksjjQuuzUf+onYZR+l3ibrzQlUGfQO8PitV7QYgbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=UXlytYzfsSWFyFm2opORuQdSZp6DWtGkyeHS1beAzew=;
	b=fPnoWNFgE0GYZNroi1k47IRMcHPoVOnM1mupzmN4hnCOxktvLmVGEiuv3vNzLQXHbhMQ
	 yDAViC6rO483vTDljv/tJDNTeJ/cmeZcESrPKrFy68P/yVFwOMlob3ZtQWAgcZacv16Js
	 TYZmqjBH1Ri6JoHP6gZL1plQY4oPz5syB00o+9sKdQOX0J8ScN+0q/PJcWQE+lgmvHJFQ
	 DN+Q5PzhWCs9usAABNQBb9XCOfso+Wk1woji3JrG9rl8lryeo8L0K4ZJXj9DPcVtsLT9g
	 2f7SdMwgfUfYkytgTNT0MZWPbS5kocRCAolWzdIuMzH073BIQfj9Ujf2U50ialscF7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZZcXYVPr;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28BA606A31D
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 23:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B28BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZZcXYVPr
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso661280eec.1
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 15:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773610; x=1797378410; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UXlytYzfsSWFyFm2opORuQdSZp6DWtGkyeHS1beAzew=;
        b=ZZcXYVPrd6MGVDxXPd+6JeKs5+J+JAwGLH0J8wEp9ICB6yFV2pQL22LJ7XEggyy0Tm
         wRCZcXz1JlT0hjmvXQhlG082dMeMJ7SUH+ZGvhRj2wImc/mtbLoaHpqfWnM7QSRcFa6L
         2pxXvcRjIHLfUKr+4BmPVX0BRV8vRvjDXckCtHzVV6tnlToMAHzsHfvobdzY2c+8nk0A
         zME/0dyS+ReagxKEeAfWUnR/YoCom2H5En+IQRP2QbUeZs6AoYVpH1dLYctuALge4ksX
         kiQL6PhBU/zovwlA3a5CKFw5xNAmNg6ZWohhvnVdm5O1N2HtcC4tVPBsXn/xjDqObKaT
         3DnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773610; x=1797378410;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UXlytYzfsSWFyFm2opORuQdSZp6DWtGkyeHS1beAzew=;
        b=aidtYWYdcI86qRarPhygbqqZp2DZFmcYKGQTkqr6iLWTggMts9gTc3BZ0+ScQj+O8i
         hiOWHF+IGM4pu/KKG2xTTTLaTAl3A6D2Cu3gk/7H2FJgml5xqduqamLupc/MuLMTtxVt
         MwWpm2k0VnHAGNknXiVlOu5qNM6UQdounL/bKKP767lGvhNsnd2wqBcVJ2ahoIsAqFKM
         vhDTaX94GhDX41q+ADEoN9g86S5JN9OBcSXbSksSAa4BvVfTI+WDabsMywzeeuUWw2ra
         k/wHWhNpPHCNdiCkuZODAoBhy6M174Te7gnT/mMD1CwklryljegzgEMDHtERzHTxqdrv
         vzeA==
X-Forwarded-Encrypted: i=1; AL+hErGW8dAiZtoJ9fBa8d2w/3725DCHlJAPo+7rZM2+KE0aAbdpe7HAAkkDYYh2DOpUOpcbAc+HjIat/A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/JX6qFYfElejCg13rxOV/zUapm+hLq6ian9BgoOtBBDsK8Up2D
	I1wDJ2P7R9k7V+UBCP1NpG9FvBSFum/uesfrxuygvAujVd560hnkw15ASZkV/fs5cpm9hlCrJpm
	B9NunwMqxyRbktw==
X-Received: from dlgp4-n2.prod.google.com ([2002:a05:7022:b144:20b0:1a7:58c6:c957])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:5f01:b0:1b5:25e:958d with SMTP id a92af1059eb24-1b5fe760ae3mr541309c88.5.1796773609376;
 Tue, 08 Dec 2026 15:46:49 -0800 (PST)
Date: Tue,  8 Dec 2026 15:46:34 -0800
In-Reply-To: <20261208234632.1190357-4-wusamuel@google.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208234632.1190357-4-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208234632.1190357-5-wusamuel@google.com>
Subject: [PATCH v2 1/2] PM: suspend: Clear events_check_enabled on early
 errors in enter_state()
From: Samuel Wu <wusamuel@google.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Rajat Jain <rajatja@google.com>
Cc: Samuel Wu <wusamuel@google.com>, kernel-team@android.com, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, Pavel Machek <pavel@ucw.cz>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

enter_state() only clears events_check_enabled at Finish, so early
errors before Finish leave it set and can cause significant bookkeeping
errors with wakeup sources' wakeup_count. Additionally, this can cause
the subsequent suspend attempt to unintentionally abort.

Move system_transition_mutex ahead of the pm_test_level and
valid_state() checks so all early errors in enter_state() execute under
the lock, and clear events_check_enabled before returning or unwinding
in suspend_prepare() and enter_state(). Leaving Unlock untouched avoids
clearing the flag after userspace thaws during a normal resume.

Fixes: 95b982b45122 ("PM / s2idle: Clear the events_check_enabled flag")
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 kernel/power/suspend.c | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/kernel/power/suspend.c b/kernel/power/suspend.c
index 32c055df02da..5ce3373b2923 100644
--- a/kernel/power/suspend.c
+++ b/kernel/power/suspend.c
@@ -377,14 +377,18 @@ static int suspend_prepare(suspend_state_t state)
 {
 	int error;
 
-	if (!sleep_state_supported(state))
+	if (!sleep_state_supported(state)) {
+		events_check_enabled = false;
 		return -EPERM;
+	}
 
 	pm_prepare_console();
 
 	error = pm_notifier_call_chain_robust(PM_SUSPEND_PREPARE, PM_POST_SUSPEND);
-	if (error)
+	if (error) {
+		events_check_enabled = false;
 		goto Restore;
+	}
 
 	filesystems_freeze(filesystem_freeze_enabled);
 	trace_suspend_resume(TPS("freeze_processes"), 0, true);
@@ -393,6 +397,7 @@ static int suspend_prepare(suspend_state_t state)
 	if (!error)
 		return 0;
 
+	events_check_enabled = false;
 	dpm_save_failed_step(SUSPEND_FREEZE);
 	filesystems_thaw();
 	pm_notifier_call_chain(PM_POST_SUSPEND);
@@ -582,18 +587,23 @@ static int enter_state(suspend_state_t state)
 	int error;
 
 	trace_suspend_resume(TPS("suspend_enter"), state, true);
+	if (!mutex_trylock(&system_transition_mutex))
+		return -EBUSY;
+
 	if (state == PM_SUSPEND_TO_IDLE) {
 #ifdef CONFIG_PM_DEBUG
 		if (pm_test_level != TEST_NONE && pm_test_level <= TEST_CPUS) {
 			pr_warn("Unsupported test mode for suspend to idle, please choose none/freezer/devices/platform.\n");
-			return -EAGAIN;
+			events_check_enabled = false;
+			error = -EAGAIN;
+			goto Unlock;
 		}
 #endif
 	} else if (!valid_state(state)) {
-		return -EINVAL;
+		events_check_enabled = false;
+		error = -EINVAL;
+		goto Unlock;
 	}
-	if (!mutex_trylock(&system_transition_mutex))
-		return -EBUSY;
 
 	if (state == PM_SUSPEND_TO_IDLE)
 		s2idle_begin();
@@ -602,8 +612,10 @@ static int enter_state(suspend_state_t state)
 		trace_suspend_resume(TPS("sync_filesystems"), 0, true);
 
 		error = pm_sleep_fs_sync();
-		if (error)
+		if (error) {
+			events_check_enabled = false;
 			goto Unlock;
+		}
 
 		trace_suspend_resume(TPS("sync_filesystems"), 0, false);
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

