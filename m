Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760205;
	b=xvNTYEV2wL6lR118uys6hvBXz9RCvyMQEoURFqdNDe/btZmZkmk8u6TgYeH0Q7nOu7Kv
	 MTQmGlhLKvTlJJUboP7TnFCf9mxzOYfLghDkVIZ10oQZIMF1ijp1k9vJSexX8ZVMlhjZq
	 vGzkoN+p0lhUhD12m6Qb5b1R8TaVhVmNmJDsrbgiAQAEKFBYdnGsuOvRLcaIZwWJ+Gyiq
	 s6QgZWTdPeerVlU43lEAZ1NxigVBcJ+aBDqpkn+4JaIPo5c9Bu4sv5iMrU72nwecfyUpo
	 ZgIsu2/eZm796lKyFqmW2jjsGp1nCP4eXQw48JXBhpLvbB5JmWPyX64fu+iLweBm6eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760205;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EeeRaNyb/ntpp7xvza3oKCqSme59vwr9p473QsjNhfE=;
	b=1bvjN82JdwbHw74vO5f/nu7RznKuzg7NfpC0utzL7MbVIZhPJ/Hi26hKTlVyQ2LDixwI
	 zJLyJ6jgGQkbR4I0SUunfmgVNi25FhAWF1zdOM1P5ogGGW3SfaqopXrjd3tjQYU8aBVIv
	 fG8EyKsSqSrVwRWx0vr1cbgukhwnfliJkQOjz4TmCSG1V225lCMaRiu9QlolkILBSdEM3
	 73JmBF6m/uv50RUVE8LHtc+122Cy/CT+xCTVobiDj6A8xtwBfvecfgTmkLWYYUBcALjSb
	 xBYzVvPf7k82dHRZoCwBMfZh0niOoqUmYSik+xPPC38ca5VZvWvWXT6JGRvmxstv1lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GPCxynAP;
	arc=none smtp.remote-ip=95.215.58.147
Received: from mta1.migadu.com (out-147.mta1.migadu.com [95.215.58.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B019B606A334
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 20:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B019B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GPCxynAP
X-Envelope-To: linux-pm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=07VJneDTi7CqMz5imlVnQrGeZDa6iWkLd4TBJdufzAQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796760201; v=1; x=1797365001;
 b=GPCxynAP6eJf7BeN3nQgO+fsM50n0M/jdj5Za4aXY+Jmt3sVzfGzGaM43uuREhAoNhbP1wkw
 3BaeHQ0seZPZQNAX5CzXTIiMuUR+pFQJCszIeh18RaafYnE5FrTvc844j4jdWaDvbFbz/9vPeoT
 yTUER81p5G2+CANyk9BlEP50=
X-Envelope-To: linux-pm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e93fba80d6fd912a;
	Tue, 08 Dec 2026 20:03:21 +0000
X-Mizu-Trace-ID: e93fba80d6fd912a
X-Migadu-Flow: FLOW_OUT
Date: Tue, 08 Dec 2026 20:03:18 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Zak Brighton Knight <zakbrightonknight@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org
CC: "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, linux-pm@vger.kernel.org,
 Ahmad Fatoum <a.fatoum@pengutronix.de>,
 Matti Vaittinen <mazziesaccount@gmail.com>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v3=5D_reboot=3A_don=27t_rely_on_the_po?=
 =?US-ASCII?Q?weroff/reboot_helper_before_init_has_started?=
In-Reply-To: <20261208102404.3158615-1-zakbrightonknight@gmail.com>
References: <20261208102404.3158615-1-zakbrightonknight@gmail.com>
Message-ID: <203DACA0-CC4B-4B9E-8541-1DB84470EE56@linux.dev>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 8 December 2026 10:24:04 GMT, Zak Brighton Knight
<zakbrightonknight@gmail.com> wrote:
>__hw_protection_trigger() asks userspace to power off through
>orderly_poweroff(true). The kernel forces the power-off only if
>running poweroff_cmd fails, and run_cmd() waits for the exec only.
>
>Before init has started that exec can succeed and do nothing. Usermode
>helpers work once the initramfs is unpacked, so a built-in driver that
>triggers during device initcalls runs the initramfs /sbin/poweroff.
>On a systemd initramfs that is systemctl, which exits 0 without doing
>anything. The default CONFIG_THERMAL_EMERGENCY_POWEROFF_DELAY_MS=0
>arms no backup timer and only the first request is acted on, so the
>machine runs without critical temperature protection until the next
>boot. A ThinkPad T520 booted while still hot hit this 0.29 s into boot
>and ran on for 90 minutes.
>
>Skip the helper for a request made before system_state reaches
>SYSTEM_RUNNING when the kernel can force the action itself. The
>request only queues work, so record at request time that it was early.
>The work then syncs and powers off or restarts even if it only runs
>after SYSTEM_RUNNING. orderly_poweroff(false) has no fallback so it
>runs the helper as before.
>
>SYSTEM_RUNNING is set before do_sysctl_args() and before init is
>exec'd. From there until init can handle the request the helper can
>still do nothing. A non-zero CONFIG_THERMAL_EMERGENCY_POWEROFF_DELAY_MS
>covers that window.
>
>Fixes: 10a0a8d4e3f6 ("Add common orderly_poweroff()")
>Suggested-by: Andrew Morton <akpm@linux-foundation.org>
>Signed-off-by: Zak Brighton Knight <zakbrightonknight@gmail.com>
>---
>Changes in v3:
>- Fold in the fix Andrew sent for an early request whose work only
>  runs after SYSTEM_RUNNING. His review bot found that hole in v2 and
>  suggested the fix.
>- Commit message updated for that, and a bit shorter.
>
>v2: https://lore.kernel.org/all/20261117223050.1433943-1-zakbrightonknight@gmail.com/
>v1: https://lore.kernel.org/all/20261107143129.875202-1-zakbrightonknight@gmail.com/
>
>An AI coding assistant (Claude by Anthropic) helped find the cause,
>build the reproducer and draft this patch.
>
>Tested in QEMU only, not on the T520. An early trip powers off or
>restarts within 25 ms. With a test-only hack that holds the work back
>3 s, v2 lost the request and v3 still forces the action. A trip after
>init and an early orderly_poweroff(false) still run the helper. I can
>send the reproducer.
>
>Firmware that reports a bogus critical temperature only in early boot
>will now power the machine off at boot.
>
> kernel/reboot.c | 30 +++++++++++++++++++++++++-----
> 1 file changed, 25 insertions(+), 5 deletions(-)
>
>diff --git a/kernel/reboot.c b/kernel/reboot.c
>index 9a84401adde5..152aeded461b 100644
>--- a/kernel/reboot.c
>+++ b/kernel/reboot.c
>@@ -869,11 +869,19 @@ static int run_cmd(const char *cmd)
> 	return ret;
> }
> 
>+static atomic_t reboot_early = ATOMIC_INIT(0);
>+
> static int __orderly_reboot(void)
> {
>-	int ret;
>+	bool early = atomic_xchg(&reboot_early, 0);
>+	int ret = -EBUSY;
> 
>-	ret = run_cmd(reboot_cmd);
>+	/*
>+	 * Before init has started the command can exec from the initramfs
>+	 * and do nothing. Don't rely on it then.
>+	 */
>+	if (!early && system_state >= SYSTEM_RUNNING)
>+		ret = run_cmd(reboot_cmd);
> 
> 	if (ret) {
> 		pr_warn("Failed to start orderly reboot: forcing the issue\n");

ret is -EBUSY here because you deliberately skipped the helper, not
because run_cmd failed. So the log will say failed to start on every
early thermal trip, when nothing failed, you just never tried it.
Same for the poweroff side. Can you make the warn match what
happened, e.g. only warn like that when run_cmd actually ran and
failed, and say something else for the early case, or something?


>@@ -884,11 +892,18 @@ static int __orderly_reboot(void)
> 	return ret;
> }
> 
>+static atomic_t poweroff_early = ATOMIC_INIT(0);
>+
> static int __orderly_poweroff(bool force)
> {
>-	int ret;
>+	bool early = atomic_xchg(&poweroff_early, 0);
>+	int ret = -EBUSY;
> 
>-	ret = run_cmd(poweroff_cmd);
>+	force |= early;
>+
>+	/* As in __orderly_reboot(), but only if we can force the poweroff. */
>+	if (!force || (!early && system_state >= SYSTEM_RUNNING))
>+		ret = run_cmd(poweroff_cmd);

Well, this one took me a minute. If someone drops the !early bit,
thinking force |= early already covers it, they bring back the v2
hole, because once the work runs after SYSTEM_RUNNING the
system_state check alone would run the helper again. The comment
says as in reboot but it doesnt say that. Can you spell it out,
e.g. early stays sticky even if the work only runs after
SYSTEM_RUNNING, or split it so the intent is obvious, say,

	/* early stays sticky even if the work only runs after
	 * SYSTEM_RUNNING, dont drop the !early check */
	if (!early && (!force || system_state >= SYSTEM_RUNNING))
		ret = run_cmd(poweroff_cmd);

> 
> 	if (ret && force) {
> 		pr_warn("Failed to start orderly shutdown: forcing the issue\n");
>@@ -923,8 +938,11 @@ static DECLARE_WORK(poweroff_work, poweroff_work_func);
>  */
> void orderly_poweroff(bool force)
> {
>-	if (force) /* do not override the pending "true" */
>+	if (force) { /* do not override the pending "true" */
> 		poweroff_force = true;
>+		if (system_state < SYSTEM_RUNNING)
>+			atomic_set(&poweroff_early, 1);
>+	}
> 	schedule_work(&poweroff_work);
> }
> EXPORT_SYMBOL_GPL(orderly_poweroff);
>@@ -944,6 +962,8 @@ static DECLARE_WORK(reboot_work, reboot_work_func);
>  */
> void orderly_reboot(void)
> {
>+	if (system_state < SYSTEM_RUNNING)
>+		atomic_set(&reboot_early, 1);
> 	schedule_work(&reboot_work);
> }
> EXPORT_SYMBOL_GPL(orderly_reboot);
>
>base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
>

--- Thanks!
