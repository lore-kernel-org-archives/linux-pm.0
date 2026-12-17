Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478127;
	b=Yu2nn5W/hSV5BZdsKeW+fvgbImScoDNJy/MDxP3y47eJ1IVr0oZItcEtrPzKbTEa4AJM
	 x03N+gZMFrSmwEU51kCOUYt9agHt7HJtR+VjGcWracTNVGw4MLleRLP2/dJERXkLxziC9
	 QmNAuctChxDuD+i1WzFfWPtwwuRsOFzm7AtVoKX1ie6Awd6NJX4Xo2eYDHdAIKGBrPtL5
	 YQwujZZ+sC486N1qrwymJ2u5BUOVjGkUQbo85DL2bstbCYWtv+37XKQCS+oNNUHAPWbP8
	 ilHmg6YfFYm9/wQyWhnJ3XIAZJUUm31mZ8gjWYfHsiGh5PeS4Rgij0ZOGAXQY/Bkr+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ps7XzxJwTZijRMsCVfJxjExhN9f1rwKgzGtOYECjj7Q=;
	b=LJD/AbR37Z2a+Fo2mmYC8j3NcsFb2Gl7wYCw02/btdsYMoIBrJsZb11hFQ8PChC+rXfo
	 EgyauziznTY5fGhwYH0p84Zyyw6a9dDuIQR4eGIgQGmyaLeFFwn1mfbpdkHJccU4x2YEn
	 YP9Lpn2RqU2bwVG+nxITmEm1yn9nyEJluC36HrsuzGAK1XoTYS/XvopQBO6esQoFr8mgg
	 jgcRK1hfN/paXNVot7s+06ZqqrdA0FvIxGEJbziA6PhvFrRJWCGrvjyTMlrtRDVZo2wms
	 /QC7dwoA1tba798DPiqoOSCRtUNy6M92dil3/LLdvXYM/iOKF0RXNDy+Z+h8PbNB7+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mHVfZe1m;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00537606A33E
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00537606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mHVfZe1m
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8df6e0c8d9bso193634b3a.2
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 19:28:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478126; x=1798082926; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ps7XzxJwTZijRMsCVfJxjExhN9f1rwKgzGtOYECjj7Q=;
        b=mHVfZe1mRndGCpSbTdfQ3hPB2U9YKQ/84Tkl+7IlfPWzEgopScbf1oRZ63c0PEzyVN
         7E3gneCYQT80Rb+reJa9KOYNcqHALFtMvHuh+ldRo1UpBpBlRQaVciUZyx1c8LhIRRYL
         TuZEy0DtVm0VuTVxOytAG6qa4iRImAeYoqRL4nf5OnTTvVj5pxm7WIHzZ/m3f4HRqk2L
         JCiBCq9K3nUkeSquCYgnHxWbhepLwU9c11EALZQgVG3fAFdz49XEH/+dOB21S5UU/X7H
         +M1cdeM3hwY7LWIHOQZVY1NdkklNB84qmsu8BbVoUtsIpyYFcPShFuE3HTlVn/+bIptQ
         Lrnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478126; x=1798082926;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ps7XzxJwTZijRMsCVfJxjExhN9f1rwKgzGtOYECjj7Q=;
        b=F+3X2JWvJJPjuibsEmX4CkBtVWYuJrf7MW+LqvTr6B6JI+gKCp97upQZmD+iHRgtbD
         ApxGvh40mudwyndBl1jQyXHIix80r4iOszW4/PHxhotEyBlhDwGByIn+TRWSHIDKsx6+
         +lRNEAgAtenDhjQkBiCoYPMVMKwaJljlodlUZT5HOvnNPG5qldAhDBRDoLCcf8d/SLji
         Pj1gEyGj8Nu3Zp5883NDq5fXhhcMPyFjRGUO1b2xE2BzcX1yIvP8y9kKujK3+izpORGU
         l/b2yrlbDiiZbGgo2L1hQrWyf25gyrwa/KDf9AM1v+6o5fNFutuOkAgAd6sBr/DEWrbb
         oBnA==
X-Forwarded-Encrypted: i=1; AL+hErEnZUBsAg7D0QnSSdjzmFE56O+SI4qsp9knH7yf3bXqGzeYPBtx77MRHpqso+OvRTyJqyliDM+/3g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHqr9YbVH7fx2l1p5fv/nQ+4M7DrTyRi37CaKS4ewQDdtH+5Jcb
	lJwtFdnO+hhpKulFHj8dNF+4qWb75sizliGgb8poYcAXQvpdWyNrryxZq8vAo6R9Nyf1RmCaJjo
	DO8XIiHMush7Me1eKtm0Cq4LVag==
X-Received: from pfblr54.prod.google.com ([2002:a05:6a00:73b6:b0:8b5:a5f3:f5d9])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:908e:b0:89f:b415:5f0f with SMTP id d2e1a72fcca58-8f210f26fb0mr290889b3a.50.1797478126121;
 Wed, 16 Dec 2026 19:28:46 -0800 (PST)
Date: Thu, 17 Dec 2026 03:28:31 +0000
In-Reply-To: <20261217032833.1541166-1-dylanbhatch@google.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217032833.1541166-1-dylanbhatch@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217032833.1541166-4-dylanbhatch@google.com>
Subject: [PATCH v3 3/5] sched, livepatch: Fix transition stall for CPU-bound tasks
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Shuah Khan <shuah@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Thomas Gleixner <tglx@kernel.org>, 
	Clark Williams <clrkwllms@kernel.org>, Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
	Jiri Kosina <jikos@kernel.org>, Ian Rogers <irogers@google.com>, live-patching@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Dylan Hatch <dylanbhatch@google.com>
Content-Type: text/plain; charset="UTF-8"

Commit 676e8cf70cb0 ("sched,livepatch: Untangle cond_resched() and
live-patching") moved klp_sched_try_switch() from cond_resched() into
__schedule() and gated it on READ_ONCE(curr->__state) & TASK_FREEZABLE.
This causes livepatch transitions to stall when CPU-bound kthreads,
PF_USER_WORKER threads (such as vhost-<pid> or io_uring SQPOLL), or user
tasks in long kernel loops spin with cond_resched() for two reasons:

1. Even when __schedule() is entered via preemption or an unfreezable
   sleep (such as PF_NOFREEZE kthreads or PF_USER_WORKER threads
   sleeping in TASK_INTERRUPTIBLE), curr->__state does not have
   TASK_FREEZABLE set, so klp_sched_try_switch() skips the task.
   Livepatch safety in __schedule() is already guaranteed by
   stack_trace_save_tsk_reliable() inside klp_check_stack().
2. A sole runnable task spinning in the kernel never gets
   TIF_NEED_RESCHED set during sched_tick(). In klp_send_signals(),
   wake_up_state(task, TASK_INTERRUPTIBLE) is a no-op for a
   TASK_RUNNING task, and set_notify_signal() sets TIF_NOTIFY_SIGNAL
   without TIF_NEED_RESCHED, so the resulting reschedule IPI returns to
   kernel mode without entering __schedule().

Fix both issues by:
- Removing the TASK_FREEZABLE check from klp_sched_try_switch() and
  gating it inline on TIF_PATCH_PENDING and sched_mode == SM_NONE ||
  sched_mode == SM_PREEMPT. Restricting to SM_NONE and SM_PREEMPT skips
  SM_IDLE (do_idle() already switches idle tasks in O(1) via
  klp_update_patch_state()) and SM_RTLOCK_WAIT (avoiding non-preemptible
  stack walks inside PREEMPT_RT contended sleeping-lock slowpaths),
  while TIF_PATCH_PENDING limits stack walks to unmigrated tasks during
  an active transition. Also gate klp_resched_enable() on
  klp_have_reliable_stack() so architectures without reliable
  stacktraces avoid enabling the static key and bailing out on every
  schedule.
- Calling resched_cpu() on any still-running task's CPU in
  klp_send_signals() so it is forced through __schedule() and switches
  itself in klp_sched_try_switch(). Non-kthread tasks (including
  PF_USER_WORKER threads) set TIF_NOTIFY_SIGNAL and wake via
  wake_up_state() so sleeping workers still break out of interruptible
  waits, while running tasks fall through to resched_cpu() without
  emitting a duplicate kick_process() IPI. Keep resched_cpu() out of
  <linux/sched.h> (matching kernel/rcu/rcu.h) with a private declaration
  in kernel/livepatch/transition.h.
- Skipping exiting tasks (current->exit_state != 0) in
  __klp_sched_try_switch() and calling klp_synchronize_transition()
  after klp_resched_disable() in klp_try_complete_transition() when
  unpatching or replacing, so exiting tasks unhashed by release_task()
  (or any in-flight __klp_sched_try_switch()) cannot traverse
  klp_transition_patch concurrently with klp_complete_transition() or
  klp_reverse_transition().
- Guarding klp_copy_process() and the task == current path of
  klp_try_switch_task() with preempt disable so that under
  CONFIG_PREEMPT_RT (where tasklist_lock is preemptible), preemption
  into __schedule(SM_PREEMPT) -> klp_sched_try_switch() cannot tear
  (TIF_PATCH_PENDING, patch_state) on fork or clobber per-CPU
  klp_stack_entries during a stack walk.

Note that when a CPU-bound task is the sole runnable task on its CPU,
entering __schedule(SM_PREEMPT) from preempt_schedule_irq() leaves an
in-kernel interrupt pt_regs frame on the stack during
klp_sched_try_switch(). Completing the transition in that context
requires arch_stack_walk_reliable() to support unwinding across
in-kernel exception frames (as CONFIG_UNWINDER_ORC=y does on x86_64);
configs and architectures whose reliable unwinder rejects in-kernel
exception frames (x86 with CONFIG_FRAME_POINTER=y, arm64, powerpc, and
s390) still require another runnable task to context-switch the spinning
task out until exception-boundary reliable unwinding (e.g. via SFrame)
is available.

Fixes: 676e8cf70cb0 ("sched,livepatch: Untangle cond_resched() and live-patching")
Suggested-by: Josh Poimboeuf <jpoimboe@kernel.org>
Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 include/linux/livepatch_sched.h |  9 ++--
 kernel/livepatch/transition.c   | 80 +++++++++++++++++++++++++--------
 kernel/livepatch/transition.h   |  7 +++
 kernel/sched/core.c             |  3 +-
 4 files changed, 77 insertions(+), 22 deletions(-)

diff --git a/include/linux/livepatch_sched.h b/include/linux/livepatch_sched.h
index 065c185f27638..2ab45b090e3f0 100644
--- a/include/linux/livepatch_sched.h
+++ b/include/linux/livepatch_sched.h
@@ -11,15 +11,18 @@ void __klp_sched_try_switch(void);
 
 DECLARE_STATIC_KEY_FALSE(klp_sched_try_switch_key);
 
-static __always_inline void klp_sched_try_switch(struct task_struct *curr)
+static __always_inline void klp_sched_try_switch(struct task_struct *curr,
+						 bool try_switch)
 {
 	if (static_branch_unlikely(&klp_sched_try_switch_key) &&
-	    READ_ONCE(curr->__state) & TASK_FREEZABLE)
+	    try_switch &&
+	    unlikely(test_tsk_thread_flag(curr, TIF_PATCH_PENDING)))
 		__klp_sched_try_switch();
 }
 
 #else /* !CONFIG_LIVEPATCH */
-static inline void klp_sched_try_switch(struct task_struct *curr) {}
+static inline void klp_sched_try_switch(struct task_struct *curr,
+					bool try_switch) {}
 #endif /* CONFIG_LIVEPATCH */
 
 #endif /* _LINUX_LIVEPATCH_SCHED_H_ */
diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index 0ce6f89ae565f..2616afe650a3c 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -107,7 +107,7 @@ void klp_resched_resume(void)
 {
 	lockdep_assert_held(&klp_mutex);
 
-	if (klp_transition_patch)
+	if (klp_transition_patch && klp_have_reliable_stack())
 		klp_resched_enable();
 }
 
@@ -372,10 +372,15 @@ static bool klp_try_switch_task(struct task_struct *task)
 	 * functions.  If all goes well, switch the task to the target patch
 	 * state.
 	 */
-	if (task == current)
-		ret = klp_check_and_switch_task(current, &old_name);
-	else
+	if (task == current) {
+		scoped_guard(preempt) {
+			if (task->patch_state == klp_target_state)
+				return true;
+			ret = klp_check_and_switch_task(current, &old_name);
+		}
+	} else {
 		ret = task_call_func(task, klp_check_and_switch_task, &old_name);
+	}
 
 	switch (ret) {
 	case 0:		/* success */
@@ -415,6 +420,15 @@ void __klp_sched_try_switch(void)
 	 */
 	lockdep_assert_preemption_disabled();
 
+	/*
+	 * Tasks past exit_notify() (exit_state != 0) may already be unhashed
+	 * from tasklist while still executing do_exit() / do_task_dead().
+	 * Skip them so they cannot traverse klp_transition_patch concurrently
+	 * with klp_complete_transition() or klp_reverse_transition().
+	 */
+	if (unlikely(READ_ONCE(current->exit_state)))
+		return;
+
 	if (likely(!klp_patch_pending(current)))
 		return;
 
@@ -431,8 +445,9 @@ void __klp_sched_try_switch(void)
 }
 
 /*
- * Sends a fake signal to all non-kthread tasks with TIF_PATCH_PENDING set.
- * Kthreads with TIF_PATCH_PENDING set are woken up.
+ * Sends a fake signal to all non-kthread tasks with TIF_PATCH_PENDING set,
+ * wakes up kthreads sleeping interruptibly, and forces still-running tasks
+ * through __schedule() via resched_cpu().
  */
 static void klp_send_signals(void)
 {
@@ -448,22 +463,38 @@ static void klp_send_signals(void)
 
 		/*
 		 * There is a small race here. We could see TIF_PATCH_PENDING
-		 * set and decide to wake up a kthread or send a fake signal.
-		 * Meanwhile the task could migrate itself and the action
-		 * would be meaningless. It is not serious though.
+		 * set and decide to wake up a kthread, send a fake signal, or
+		 * reschedule a running task. Meanwhile the task could migrate
+		 * itself and the action would be meaningless. It is not
+		 * serious though.
 		 */
 		if (task->flags & PF_KTHREAD) {
 			/*
-			 * Wake up a kthread which sleeps interruptedly and
+			 * Wake up a kthread which sleeps interruptibly and
 			 * still has not been migrated.
 			 */
-			wake_up_state(task, TASK_INTERRUPTIBLE);
+			if (wake_up_state(task, TASK_INTERRUPTIBLE))
+				continue;
 		} else {
 			/*
 			 * Send fake signal to all non-kthread tasks which are
-			 * still not migrated.
+			 * still not migrated.  Avoid set_notify_signal()'s
+			 * kick_process() since resched_cpu() below sends the
+			 * reschedule IPI if the task is currently running.
 			 */
-			set_notify_signal(task);
+			set_tsk_thread_flag(task, TIF_NOTIFY_SIGNAL);
+			if (wake_up_state(task, TASK_INTERRUPTIBLE))
+				continue;
+		}
+
+		/*
+		 * If the task is currently running (e.g. CPU-bound in the
+		 * kernel), force its CPU through __schedule() so it can switch
+		 * itself in klp_sched_try_switch().
+		 */
+		scoped_guard(preempt) {
+			if (task_curr(task))
+				resched_cpu(task_cpu(task));
 		}
 	}
 	read_unlock(&tasklist_lock);
@@ -538,6 +569,16 @@ void klp_try_complete_transition(void)
 
 	/* Done!  Now cleanup the data structures. */
 	klp_resched_disable();
+	/*
+	 * Ensure any in-flight __klp_sched_try_switch() invocations that
+	 * entered before klp_resched_disable() have exited klp_check_stack()
+	 * before klp_complete_transition() unpatches or frees transition data.
+	 * Non-replace patching completions do no unpatching before
+	 * klp_complete_transition()'s own barrier.
+	 */
+	if (klp_target_state == KLP_TRANSITION_UNPATCHED ||
+	    klp_transition_patch->replace)
+		klp_synchronize_transition();
 	patch = klp_transition_patch;
 	klp_complete_transition();
 
@@ -589,7 +630,8 @@ void klp_start_transition(void)
 			set_tsk_thread_flag(task, TIF_PATCH_PENDING);
 	}
 
-	klp_resched_enable();
+	if (klp_have_reliable_stack())
+		klp_resched_enable();
 
 	klp_signals_cnt = 0;
 }
@@ -725,17 +767,19 @@ void klp_reverse_transition(void)
 /* Called from copy_process() during fork */
 void klp_copy_process(struct task_struct *child)
 {
-
 	/*
 	 * The parent process may have gone through a KLP transition since
 	 * the thread flag was copied in setup_thread_stack earlier. Bring
 	 * the task flag up to date with the parent here.
 	 *
 	 * The operation is serialized against all klp_*_transition()
-	 * operations by the tasklist_lock. The only exceptions are
-	 * klp_update_patch_state(current) and __klp_sched_try_switch(), but we
-	 * cannot race with them because we are current.
+	 * operations by the tasklist_lock. Disable preemption explicitly
+	 * because under CONFIG_PREEMPT_RT tasklist_lock is preemptible and
+	 * __schedule(SM_PREEMPT) -> klp_sched_try_switch() could otherwise
+	 * switch current between copying TIF_PATCH_PENDING and patch_state.
 	 */
+	guard(preempt)();
+
 	if (test_tsk_thread_flag(current, TIF_PATCH_PENDING))
 		set_tsk_thread_flag(child, TIF_PATCH_PENDING);
 	else
diff --git a/kernel/livepatch/transition.h b/kernel/livepatch/transition.h
index 0ba9aac34b27e..4a0730578b517 100644
--- a/kernel/livepatch/transition.h
+++ b/kernel/livepatch/transition.h
@@ -15,4 +15,11 @@ void klp_force_transition(void);
 bool klp_resched_pause(void);
 void klp_resched_resume(void);
 
+/*
+ * resched_cpu() is intentionally not in <linux/sched.h>, but livepatch needs
+ * it to force CPU-bound tasks through __schedule() so they can transition in
+ * klp_sched_try_switch().
+ */
+void resched_cpu(int cpu);
+
 #endif /* _LIVEPATCH_TRANSITION_H */
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 514c4b5290244..58582bfe7201c 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -7269,7 +7269,8 @@ static void __sched notrace __schedule(int sched_mode)
 
 	schedule_debug(prev, preempt);
 
-	klp_sched_try_switch(prev);
+	klp_sched_try_switch(prev,
+			     sched_mode == SM_NONE || sched_mode == SM_PREEMPT);
 
 	local_irq_disable();
 	rcu_note_context_switch(preempt);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

