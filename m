Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478126;
	b=n2CqxIntCryi1PfK0RQovarA1suhqM5bxqP1NCqGvR8cFB2V2A4011OGiqYcuma8LLsU
	 ZSFgg8HT761C7Qt5piwiLfIv8Ix8b8+ptoLdiKsVmg9XMaRKEPcJh5ZZrJPTtvD3yNelB
	 F5owk0TnWRTrKNYKGsr0utrH/973uajBwjwmNPnXXBoUJTuCHd1eLz+sRS6x6NmtmwDh+
	 7z6iJrRnxgWF0KZVSVlUUASLyGbtciYbHw+tNEx/ut/1CVBpxL8yDFGeWhj5EvylR2CVE
	 hrOFlaV6oPXDPle/X1qpnavdLf0upNpfCee6L4X9uRlgVaY9DjWmi4mCASieJK+/PHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6ngyWVcGfrn1FoDT8bDzqoY5EkMKNERru6aoCC10S94=;
	b=lryt6Zda8Ym/inu866w8XqZCqsUGArhJ42CU1iNO7+jkYV/3FlD2cWQPToqMC4i/lYmn
	 R531OQuKkseQnM9wqSvMLWKBjelWrODwIAShnHFAQRo1syV9k/Q9ypK9bPxXTSiapQS4d
	 dV8Rfm9FHeljxGlTNNBTK/JQ0QKCHHpn3z/zJBrkektJ4W++nta+feMUzNg72PMv0KZGT
	 oR3wJw2B+/nPt3Mr57a47VW7Atmbss8uNhYJ/hU53ipInh6mEc3HMBkiNJLoSYpO72g47
	 cCJgCbJAGVolJTsx9xO0zV1bAZ7+DQIyC2VR00DnQWE5LzSJ+GgndalBJy1VtPvOOtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oZVsAWS7;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91DBE606A32D
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91DBE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oZVsAWS7
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e1a621de0aso241802b3a.1
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 19:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478125; x=1798082925; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ngyWVcGfrn1FoDT8bDzqoY5EkMKNERru6aoCC10S94=;
        b=oZVsAWS78pKoTMk4lsDTPZaCO+TxUp4FYP71Cv+iwAMu2XVpqYb2MeU3SDewbhi/PQ
         eTT0S5lHBffkLxbKw7VregFkEk29BNCNUoOb3mnpGlwumwyfoE7JoLKJKUQ5ONqqog3h
         pwcgBaV+jCP/JTqf/4In/7vhbSDfG54Cr3M788wutToc6A5aEFYaj7nHASqnGQYawqU1
         FeIPVESzOb4mkaa6iwrecul0AuwVJOM1Wghtu+7O7vMd2gDKWjJ5g0lHhFMr4f17rKT8
         2NO8K30X/3nkRyZIgDnWNWbCV/o1U5wbjs25IzQIxHqerZrsR81h2GXVhLam8wI28wZ7
         PtrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478125; x=1798082925;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ngyWVcGfrn1FoDT8bDzqoY5EkMKNERru6aoCC10S94=;
        b=pL1M36Y5UJ48DvbnEMVzvhUrP9ZtCK9G2i10yHkpbHWi+aOUd1Qyh3IBhn+ehKybr0
         AG01WxwDWoSqPW84niY4KHlJqZtrF+dYqIMa9lrVpCJZMMWQ+cMXoYodVYY0lXca6Au6
         xru8+lEiAFY3Dm/v4UkHwxlEPoxhVodviWv3LqxM+CKjCnPKSdPsbCpkld+L0IsSw5Hh
         7ytTn19wqbxw/Np0w4DoQApIRy8FFgjxHCdIbRi/H2KiV1YXJqUDOZVoMOdvaaudWre1
         SGJxH6geCzdrQ9ZrctVtOjytnOu8Kkw7Wch1D7i4WtpRgQNeSnQmnUAjImDBdFyrhVhL
         ZyZw==
X-Forwarded-Encrypted: i=1; AL+hErGL+r5M94CY/o7eSupWax8G/NbV7kbyjnMmNs9kpLpaEV8fZj29Bx4gYkdSxOUwBXB71soWQ7KLlA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+x238PzqRkSz89kF2KenQlJzng9Prvf+JiKxF7w/w743r3d46
	TlGAD2xpH5fHNPPuSEDM6T32kfiJTSBCMUqXCehg2eE5KZ8hHl4yMFeIuAj6B9GIDWorWabzXHT
	MnTGKfzgTfOOurfWxB2clGkW0LQ==
X-Received: from pjyj18.prod.google.com ([2002:a17:90a:e612:b0:3b4:1a46:d2f4])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1dd1:b0:3b9:6a1f:a051 with SMTP id 98e67ed59e1d1-3b9701fa5f0mr300504a91.19.1797478124766;
 Wed, 16 Dec 2026 19:28:44 -0800 (PST)
Date: Thu, 17 Dec 2026 03:28:30 +0000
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
Message-ID: <20261217032833.1541166-3-dylanbhatch@google.com>
Subject: [PATCH v3 2/5] livepatch: Synchronize klp_sched_try_switch() with
 module load/unload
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

__klp_sched_try_switch() runs without klp_mutex and traverses
klp_transition_patch->obj_list, obj->func_list, and the global non-RCU
klp_ops list via klp_check_stack() -> klp_check_stack_func() ->
klp_find_ops().

Concurrently, klp_module_coming() and klp_module_going() mutate klp_ops
and patched object state under klp_mutex alone while a transition is
active:
- klp_patch_func() links a newly allocated struct klp_ops onto klp_ops
  before initializing and populating ops->func_stack, exposing a NULL
  func_stack.next to lockless klp_find_ops() readers.
- __klp_unpatch_object() unlinks and frees each function's klp_ops (and
  sleeps in unregister_ftrace_function()) while obj->patched remains
  true, causing concurrent or reentrant klp_check_stack_func() calls to
  observe klp_find_ops() == NULL or traverse freed klp_ops entries.
- klp_free_object_loaded() clears func->old_func while lockless readers
  may still be inspecting the object.

Fix these races by:
- Initializing ops->func_stack and linking func->stack_node before
  adding ops onto klp_ops in klp_patch_func().
- Adding klp_resched_pause() and klp_resched_resume() helpers that
  disable klp_sched_try_switch_key and run klp_synchronize_transition()
  under klp_mutex, and invoking them lazily in klp_module_coming() and
  klp_cleanup_module_patches_limited() whenever a loading or unloading
  module matches a patched object during an active transition.
- Ordering prior patch, object, and klp_ops updates with smp_wmb() in
  klp_resched_enable() (pairing with smp_rmb() in
  __klp_sched_try_switch()) so lockless readers on weakly-ordered
  architectures built with !CONFIG_JUMP_LABEL cannot observe
  klp_sched_try_switch_key enabled before the mutations are visible.

This closes both the pre-existing cross-CPU race and same-task
reentrancy when __klp_sched_try_switch() is enabled for non-freezable
schedules and preemptions.

Fixes: e3ff7c609f39 ("livepatch,sched: Add livepatch task switching to cond_resched()")
Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 kernel/livepatch/core.c       | 15 +++++++++++
 kernel/livepatch/patch.c      |  3 +--
 kernel/livepatch/transition.c | 48 +++++++++++++++++++++++++++++++----
 kernel/livepatch/transition.h |  2 ++
 4 files changed, 61 insertions(+), 7 deletions(-)

diff --git a/kernel/livepatch/core.c b/kernel/livepatch/core.c
index 517fe427ff92d..5e62bfe50c1a2 100644
--- a/kernel/livepatch/core.c
+++ b/kernel/livepatch/core.c
@@ -1252,6 +1252,7 @@ static void klp_cleanup_module_patches_limited(struct module *mod,
 {
 	struct klp_patch *patch;
 	struct klp_object *obj;
+	bool paused = false;
 
 	klp_for_each_patch(patch) {
 		if (patch == limit)
@@ -1261,6 +1262,9 @@ static void klp_cleanup_module_patches_limited(struct module *mod,
 			if (!klp_is_module(obj) || strcmp(obj->name, mod->name))
 				continue;
 
+			if (!paused)
+				paused = klp_resched_pause();
+
 			if (patch != klp_transition_patch)
 				klp_pre_unpatch_callback(obj);
 
@@ -1274,6 +1278,9 @@ static void klp_cleanup_module_patches_limited(struct module *mod,
 			break;
 		}
 	}
+
+	if (paused)
+		klp_resched_resume();
 }
 
 int klp_module_coming(struct module *mod)
@@ -1281,6 +1288,7 @@ int klp_module_coming(struct module *mod)
 	int ret;
 	struct klp_patch *patch;
 	struct klp_object *obj;
+	bool paused = false;
 
 	if (WARN_ON(mod->state != MODULE_STATE_COMING))
 		return -EINVAL;
@@ -1303,6 +1311,9 @@ int klp_module_coming(struct module *mod)
 			if (!klp_is_module(obj) || strcmp(obj->name, mod->name))
 				continue;
 
+			if (!paused)
+				paused = klp_resched_pause();
+
 			obj->mod = mod;
 
 			ret = klp_init_object_loaded(patch, obj);
@@ -1338,6 +1349,8 @@ int klp_module_coming(struct module *mod)
 		}
 	}
 
+	if (paused)
+		klp_resched_resume();
 	mutex_unlock(&klp_mutex);
 
 	return 0;
@@ -1352,6 +1365,8 @@ int klp_module_coming(struct module *mod)
 	mod->klp_alive = false;
 	obj->mod = NULL;
 	klp_cleanup_module_patches_limited(mod, patch);
+	if (paused)
+		klp_resched_resume();
 	mutex_unlock(&klp_mutex);
 
 	return ret;
diff --git a/kernel/livepatch/patch.c b/kernel/livepatch/patch.c
index 3f54a017bbf69..3e9b988934f08 100644
--- a/kernel/livepatch/patch.c
+++ b/kernel/livepatch/patch.c
@@ -191,10 +191,9 @@ static int klp_patch_func(struct klp_func *func)
 				  FTRACE_OPS_FL_IPMODIFY |
 				  FTRACE_OPS_FL_PERMANENT;
 
-		list_add(&ops->node, &klp_ops);
-
 		INIT_LIST_HEAD(&ops->func_stack);
 		list_add_rcu(&func->stack_node, &ops->func_stack);
+		list_add(&ops->node, &klp_ops);
 
 		ret = ftrace_set_filter_ip(&ops->fops, ftrace_loc, 0, 0);
 		if (ret) {
diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index 22b2a81df3bd9..0ce6f89ae565f 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -34,7 +34,18 @@ static unsigned int klp_signals_cnt;
 
 DEFINE_STATIC_KEY_FALSE(klp_sched_try_switch_key);
 
-#define klp_resched_enable() static_branch_enable(&klp_sched_try_switch_key)
+static void klp_resched_enable(void)
+{
+	/*
+	 * Ensure prior updates to patch/object/func metadata and klp_ops are
+	 * visible before lockless readers observe klp_sched_try_switch_key
+	 * enabled (under !CONFIG_JUMP_LABEL, static_branch_enable() is an
+	 * unordered atomic_set()). Pairs with smp_rmb() in
+	 * __klp_sched_try_switch().
+	 */
+	smp_wmb();
+	static_branch_enable(&klp_sched_try_switch_key);
+}
 #define klp_resched_disable() static_branch_disable(&klp_sched_try_switch_key)
 
 /*
@@ -74,6 +85,32 @@ static void klp_synchronize_transition(void)
 	schedule_on_each_cpu(klp_sync);
 }
 
+/*
+ * Pause lockless __klp_sched_try_switch() readers while mutating klp_ops or
+ * patched object state under klp_mutex during an active transition.
+ *
+ * Returns true if switching was active and has been paused.
+ */
+bool klp_resched_pause(void)
+{
+	lockdep_assert_held(&klp_mutex);
+
+	if (!static_key_enabled(&klp_sched_try_switch_key))
+		return false;
+
+	klp_resched_disable();
+	klp_synchronize_transition();
+	return true;
+}
+
+void klp_resched_resume(void)
+{
+	lockdep_assert_held(&klp_mutex);
+
+	if (klp_transition_patch)
+		klp_resched_enable();
+}
+
 /*
  * The transition to the target patch state is complete.  Clean up the data
  * structures.
@@ -382,10 +419,11 @@ void __klp_sched_try_switch(void)
 		return;
 
 	/*
-	 * Enforce the order of the TIF_PATCH_PENDING read above and the
-	 * klp_target_state read in klp_try_switch_task().  The corresponding
-	 * write barriers are in klp_init_transition() and
-	 * klp_reverse_transition().
+	 * Enforce the order of the klp_sched_try_switch_key and
+	 * TIF_PATCH_PENDING reads above and the klp_target_state,
+	 * klp_transition_patch, and klp_ops reads in klp_try_switch_task().
+	 * The corresponding write barriers are in klp_init_transition(),
+	 * klp_reverse_transition(), and klp_resched_enable().
 	 */
 	smp_rmb();
 
diff --git a/kernel/livepatch/transition.h b/kernel/livepatch/transition.h
index 322db16233de1..0ba9aac34b27e 100644
--- a/kernel/livepatch/transition.h
+++ b/kernel/livepatch/transition.h
@@ -12,5 +12,7 @@ void klp_start_transition(void);
 void klp_try_complete_transition(void);
 void klp_reverse_transition(void);
 void klp_force_transition(void);
+bool klp_resched_pause(void);
+void klp_resched_resume(void);
 
 #endif /* _LIVEPATCH_TRANSITION_H */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

