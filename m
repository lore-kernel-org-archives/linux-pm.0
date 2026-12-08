Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773613;
	b=gblaWYuzK7RJKJy49VovBdzTGYUg3U6Ed4lG7Ccs2N/cQTlRUZ4BuCwUFAPT9o6fe9c1
	 /ymXEt8frwW4YoP5ZBk70oQwG4MNBT346IRA/oqUSmpIkmO1lGh/INcKpnwtBWitEyo4t
	 ztH9q093JO0E2xqp2qnYnTby5vd3t8QA0v7YWGo8WcQCCr5sU+G6e81VVvlwP7QbGLIax
	 qvKiG6LYKDQIDSVpBpA5pXH3K3SYteNxuo1FIxsxj4iR8qlwbwZVP8NlE9KYeFx0I5hGZ
	 3XKqHP+J46L0gf3afSXwyFHvDrrFPljv7oYtRJgVuEmkTIvjriTOR3MmKoRmXOuoG8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jgNKjwmlOqoANHo3TBFDKED2eM+hIpjuIjBNJahWPhg=;
	b=4OYM59W7MExEC21Ml29747XtRZlGcRZoAEoB5zNrvE/TnAIKOOCtBKg5DS737V/jSb+/
	 9glfZXWjBmjWGejOz40KbLS8QpTEUlKKbLtatyXqNPY/yL53KzGi5Li4AIWyUDNnJ7vA9
	 tXE1SaxHeVtGv2mY61HmU7Fy1iSjRhiMtOd2/Y3k1/jjhEHKq48RjBdNKl+HwiLc3btg1
	 LRkibJmSVtNXaITdIuaMWsDBsfBU9rKnuf8YpxP9eBvrUP1BGGXQ/50Cc58I4xbupk70n
	 E8qiuJ8OPUCyBNU5wCXJ7ycvav1hnHRBU2EXn3FC1viswYHvxaC32HycrI0Yzl5GvPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aPYgOgUS;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E247D606A31D
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 23:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E247D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aPYgOgUS
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so633634eec.0
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 15:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796773612; x=1797378412; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jgNKjwmlOqoANHo3TBFDKED2eM+hIpjuIjBNJahWPhg=;
        b=aPYgOgUS8Q8Hn22kov3OQnQROu48AWXG91WHNB78oEMgwFBFnfZUP9vRcZve5ZQUiT
         VjbXTqYtBUYhJBHcMcbGDkNRajT2XqTQfJfx0xgMnFoypwYQKT6nQkOHIcfhR4MKMcEC
         5VBor1r5QjU8EknTs7H+Z+ALMrrAwzQAscw5y6Fk2n+nS3P5PlDvQFJnHBulXEIu+mJy
         E/lFU6zpBQp6X3BO8vmo4FVVTcL3CY1rkg8r8tpMqxnnUoKKGPd6l8wFrirtDt43PnFN
         PaM5tpFxZBlPi2hePMxgCMfU9/cPlxcCochCtcDVaMidFa/pmKwGrWX2v/qGbI78S8MG
         EmNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773612; x=1797378412;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jgNKjwmlOqoANHo3TBFDKED2eM+hIpjuIjBNJahWPhg=;
        b=0fyBcb57XsqPrMdaceA3D0SB/XIiRvRJ0UrFprQZpxMjR0q86UegTlP58nXSH2Chf4
         5FxZzx1li9xgTJvycr2Z05snwEAdCmdxuSIrIu6oFHQ+dkK5iRG5feV2yY8ltSijKP67
         JUnNXj8FSbaQAmd+1cLLUvWDX7Kx0SQo36g3EQr7z6dJRVZqnZUb+sOLplAxZgvKstAN
         fmwYRu8rcoHgNa1i403klYBvnE5ELiSuCa4+I6ZEXCp1MfbwUi6VPwt4Y5s3GxpoRQY6
         ai58fWU4KgP63K1iInihxwuhaahJbQ0PnOkiE1wX58ootjj8ianKws0aS168qeD2UzBq
         rtRg==
X-Forwarded-Encrypted: i=1; AL+hErHxLQSTONBqvcLWkm8Xbj5YqG1gxtxGw6JL4wAF3qVAPwXCygRj2qjuNKgrns73VNsOYMc3IzHuIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEibsnm1u1c2fxspUcCQYh7xFFebU9rpz2IdA8+6KaDWyA7MbBZ
	zOBvZptZXWagEe2PGvlO5i48SkZQRif75cnlZvAz6o/v1ls/sJh2YulreHb/VGvpyY84ibgOSz7
	vUDaZiV4gOtPwUQ==
X-Received: from dycpp8.prod.google.com ([2002:a05:7301:dd88:b0:387:4aa3:f8f4])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:8289:b0:389:aca0:ed41 with SMTP id 5a478bee46e88-389bc3771abmr889267eec.27.1796773611770;
 Tue, 08 Dec 2026 15:46:51 -0800 (PST)
Date: Tue,  8 Dec 2026 15:46:35 -0800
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
Message-ID: <20261208234632.1190357-6-wusamuel@google.com>
Subject: [PATCH v2 2/2] PM: suspend: Unify cleanup in enter_state()
From: Samuel Wu <wusamuel@google.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Rajat Jain <rajatja@google.com>
Cc: Samuel Wu <wusamuel@google.com>, kernel-team@android.com, 
	Pavel Machek <pavel@ucw.cz>, "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

events_check_enabled is a flag that frames the window during which
wakeup events are counted as aborting suspend. However, clearing
events_check_enabled correctly is complicated, as early errors in
enter_state() and suspend_prepare() need to clear it at multiple sites,
and suspend_prepare() duplicates the unwind steps in suspend_finish().
This makes future changes error-prone, as new early-exit paths must
remember to both unwind and clear events_check_enabled.

Make suspend_prepare() forward-only and track the last completed stage
in enum suspend_stage. Extend suspend_finish() to purely unwind suspend
from the last completed stage. As a result, enter_state() clears
events_check_enabled in one place.

The resulting call flow is:

events_check_enabled = true
enter_state()
 |- suspend_prepare()
 |   |- CONSOLE_PREPARED
 |   |- FS_FROZEN
 |   `- TASKS_FROZEN
 |- suspend_devices_and_enter()
 |- events_check_enabled = false
 `- suspend_finish()
     |- TASKS_FROZEN
     |- FS_FROZEN
     `- CONSOLE_PREPARED

No functional change intended.

Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 kernel/power/suspend.c | 85 +++++++++++++++++++++++-------------------
 1 file changed, 47 insertions(+), 38 deletions(-)

diff --git a/kernel/power/suspend.c b/kernel/power/suspend.c
index 5ce3373b2923..91bc72a0f75e 100644
--- a/kernel/power/suspend.c
+++ b/kernel/power/suspend.c
@@ -365,45 +365,50 @@ static int suspend_test(int level)
 	return 0;
 }
 
+enum suspend_stage {
+	SUSPEND_STAGE_NONE,
+	SUSPEND_STAGE_CONSOLE_PREPARED,
+	SUSPEND_STAGE_FS_FROZEN,
+	SUSPEND_STAGE_TASKS_FROZEN,
+};
+
 /**
  * suspend_prepare - Prepare for entering system sleep state.
  * @state: Target system sleep state.
+ * @stage: Updated with the last completed stage; caller must pass it to
+ *         suspend_finish() even on error.
  *
  * Common code run for every system sleep state that can be entered (except for
  * hibernation).  Run suspend notifiers, allocate the "suspend" console and
  * freeze processes.
  */
-static int suspend_prepare(suspend_state_t state)
+static int suspend_prepare(suspend_state_t state, enum suspend_stage *stage)
 {
 	int error;
 
-	if (!sleep_state_supported(state)) {
-		events_check_enabled = false;
+	if (!sleep_state_supported(state))
 		return -EPERM;
-	}
 
 	pm_prepare_console();
+	*stage = SUSPEND_STAGE_CONSOLE_PREPARED;
 
 	error = pm_notifier_call_chain_robust(PM_SUSPEND_PREPARE, PM_POST_SUSPEND);
-	if (error) {
-		events_check_enabled = false;
-		goto Restore;
-	}
+	if (error)
+		return error;
 
 	filesystems_freeze(filesystem_freeze_enabled);
+	*stage = SUSPEND_STAGE_FS_FROZEN;
+
 	trace_suspend_resume(TPS("freeze_processes"), 0, true);
 	error = suspend_freeze_processes();
 	trace_suspend_resume(TPS("freeze_processes"), 0, false);
-	if (!error)
-		return 0;
+	if (error) {
+		dpm_save_failed_step(SUSPEND_FREEZE);
+		return error;
+	}
+	*stage = SUSPEND_STAGE_TASKS_FROZEN;
 
-	events_check_enabled = false;
-	dpm_save_failed_step(SUSPEND_FREEZE);
-	filesystems_thaw();
-	pm_notifier_call_chain(PM_POST_SUSPEND);
- Restore:
-	pm_restore_console();
-	return error;
+	return 0;
 }
 
 /* default implementation */
@@ -562,16 +567,28 @@ int suspend_devices_and_enter(suspend_state_t state)
 
 /**
  * suspend_finish - Clean up before finishing the suspend sequence.
+ * @stage: Last completed suspend preparation stage to unwind.
  *
  * Call platform code to clean up, restart processes, and free the console that
  * we've allocated. This routine is not called for hibernation.
  */
-static void suspend_finish(void)
+static void suspend_finish(enum suspend_stage stage)
 {
-	suspend_thaw_processes();
-	filesystems_thaw();
-	pm_notifier_call_chain(PM_POST_SUSPEND);
-	pm_restore_console();
+	switch (stage) {
+	case SUSPEND_STAGE_TASKS_FROZEN:
+		pm_pr_dbg("Finishing wakeup.\n");
+		suspend_thaw_processes();
+		fallthrough;
+	case SUSPEND_STAGE_FS_FROZEN:
+		filesystems_thaw();
+		pm_notifier_call_chain(PM_POST_SUSPEND);
+		fallthrough;
+	case SUSPEND_STAGE_CONSOLE_PREPARED:
+		pm_restore_console();
+		fallthrough;
+	case SUSPEND_STAGE_NONE:
+		break;
+	}
 }
 
 /**
@@ -584,6 +601,7 @@ static void suspend_finish(void)
  */
 static int enter_state(suspend_state_t state)
 {
+	enum suspend_stage stage = SUSPEND_STAGE_NONE;
 	int error;
 
 	trace_suspend_resume(TPS("suspend_enter"), state, true);
@@ -594,15 +612,13 @@ static int enter_state(suspend_state_t state)
 #ifdef CONFIG_PM_DEBUG
 		if (pm_test_level != TEST_NONE && pm_test_level <= TEST_CPUS) {
 			pr_warn("Unsupported test mode for suspend to idle, please choose none/freezer/devices/platform.\n");
-			events_check_enabled = false;
 			error = -EAGAIN;
-			goto Unlock;
+			goto Finish;
 		}
 #endif
 	} else if (!valid_state(state)) {
-		events_check_enabled = false;
 		error = -EINVAL;
-		goto Unlock;
+		goto Finish;
 	}
 
 	if (state == PM_SUSPEND_TO_IDLE)
@@ -612,21 +628,16 @@ static int enter_state(suspend_state_t state)
 		trace_suspend_resume(TPS("sync_filesystems"), 0, true);
 
 		error = pm_sleep_fs_sync();
-		if (error) {
-			events_check_enabled = false;
-			goto Unlock;
-		}
+		if (error)
+			goto Finish;
 
 		trace_suspend_resume(TPS("sync_filesystems"), 0, false);
 	}
 
 	pm_pr_dbg("Preparing system for sleep (%s)\n", mem_sleep_labels[state]);
 	pm_suspend_clear_flags();
-	error = suspend_prepare(state);
-	if (error)
-		goto Unlock;
-
-	if (suspend_test(TEST_FREEZER))
+	error = suspend_prepare(state, &stage);
+	if (error || suspend_test(TEST_FREEZER))
 		goto Finish;
 
 	trace_suspend_resume(TPS("suspend_enter"), state, false);
@@ -635,9 +646,7 @@ static int enter_state(suspend_state_t state)
 
  Finish:
 	events_check_enabled = false;
-	pm_pr_dbg("Finishing wakeup.\n");
-	suspend_finish();
- Unlock:
+	suspend_finish(stage);
 	mutex_unlock(&system_transition_mutex);
 	return error;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

