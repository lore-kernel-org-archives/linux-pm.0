Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239281;
	b=hkn6TF/2AR536lt33QqWiVKnlnFLcLcxSFCv2CrQ2NRJhbH2EvpeejCUbA7U23EqeOOC
	 7Ki+BelDrchUz3tNTZCEZ+aTXtRtU2Lvn1CMFEIwwEsy/56M9RIrywFFL6UA8RdcQyjOE
	 3XmeqhGPKWo0FfB6coHiIwGY4XxKou01RRBvXgqODsQVnTAFTomq0rKnNTGFp+gGrAtMI
	 r5kIZQF1AY9CiVJEf8hMsWd682nfMrvIyrqyuPQ1C+jrMqqSLv2+sPuf8EkvQ6VrRPb07
	 oPXO+je4lWcsO+2lUrCc08qhSZig6KHJAuVOSVaYdUl4uh0N8xwu2iciEGMJDxrJwjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239281;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=f8oi0fC0htlZTk4tTxwXrBwDOOwLwmsVD9qmnvfZpvQ=;
	b=UJZF7PFbu9cVX+hDqTDDCbe1Hbq8HQl+P7n0YFqp29UnbqDJGsSE4Sw+29TnR3uerATs
	 xQ99viHujSh2CO728AvVUDFxkt0gXHLGrYys9Jvok/Z9gQvtNfzBgZH/AZFopafDMNbnR
	 vbZ58WboBrfInAQUnGJz7C+VBRTZbvMoGpiI1Ud5Ap6wKXsWC91S7ll19I/DG+HFfJ9YO
	 BcRKYNmPBHquQK9UForNS0H+uXh26CBt6JEpECY2f8lwYp5WpIqgwc2wqTQW71Wkir+Ec
	 Pwsx4VETU5ZfwpGpRCHDfEMpa3udgyathunOYg7wbHtRn8qZL3SyA7kHPAYL1EvrVvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wx3K49SC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD826070DAB;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wx3K49SC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F237C1F02821;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239281;
	bh=f8oi0fC0htlZTk4tTxwXrBwDOOwLwmsVD9qmnvfZpvQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wx3K49SCiNukRb9kkisBoUHCwmC+Ny+uXuWEr+4McRfnccpn3b5HZ0Cr5gTGS27Oi
	 eYcAJo8+093p+Vh+DyrTaoJJ4hNFUf7dfn/gLa6df8CE3+IvJroKknY64fWL0N2twe
	 BlpPGPSoAAuwReMtDqHSeonA/xYmgerYeFr2b2gkyHBq1YOQqS/3bWhM/bJnvHI0PX
	 HTUGufei/qp/UyIhezVSYuRB5FMywtQVkVAX4jJBT3LOTHNsWDP9OPYqfCq3bmI4Ic
	 nQSgZfhxn++e72dEFyeLDZUnfnw9mV+raAn4xd1QMaAqAILul0eoF7ACT5cwIaZeFM
	 7iiaX9Vo3st5g==
Date: Mon, 14 Dec 2026 10:07:58 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, linux-kernel@vger.kernel.org, 
	Sebastian Reichel <sre@kernel.org>, linux-pm@vger.kernel.org
Subject: Re: [PATCH] power: supply: ds2760: disable work before destroying
 its wq
Message-ID: <20261214-chirpy-beluga-of-purring-dfcabf@quoll>
References: <20261212092826.2752938-1-haojiang@stu.pku.edu.cn>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212092826.2752938-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:28:26 +0800, Hao Jiang wrote:
> w1_ds2760_remove_slave() cancels di->monitor_work and destroys
> di->monitor_wqueue (drivers/power/supply/ds2760_battery.c:727-728) while the
> power supply registered by devm_power_supply_register() (ds2760_battery.c:695)
> is still registered.  It is unregistered later from devres_release_all(),
> after device_unregister(&sl->dev) (drivers/w1/w1.c:807-808).  Until
> power_supply_unregister() sets psy->removing (power_supply_core.c:1959),
> power_supply_external_power_changed() can still call
> ds2760_battery_external_power_changed(), which runs
> mod_delayed_work(di->monitor_wqueue, &di->monitor_work, HZ/10)
> (ds2760_battery.c:487).  destroy_workqueue() frees the workqueue through RCU,
> so the delayed timer armed inside that window fires on a freed workqueue and
> __queue_work() dereferences it.  The callback has to arrive between
> destroy_workqueue() and psy->removing = true, so the window is short.
> 
> The KASAN report below was captured on 7.4-rc6 (292ac9b693fa) with the
> unmodified ds2760_battery module, and the same report reproduces on current
> mainline (07aa4b02beee).
> 
> Replace cancel_delayed_work_sync() with disable_delayed_work_sync() before
> destroy_workqueue().  disable_delayed_work_sync() disables, cancels and
> drains the work item: once the disable count is set, later mod_delayed_work()
> calls from ds2760_battery_external_power_changed() are dropped by the
> workqueue core, including one that races with the removal.  The monitor work
> is only queued from that callback, from the tail of ds2760_battery_work() and
> from the PM notifier, which is unregistered just above, so no path can queue
> it after the disable.  destroy_workqueue() stays where it is and cannot be
> reached by a work item any more.  disable_delayed_work_sync() is already
> declared in include/linux/workqueue.h and exported by kernel/workqueue.c, so
> the change is self-contained.
> 
> Fixes: fe0e3153acfe ("[BATTERY] 1-Wire ds2760 chip battery driver")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
> (07aa4b02beee) with CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y and
> kasan_multi_shot=1.  A stub w1 master registers a ds2760 slave, and a helper
> calls power_supply_external_power_changed() for it while the slave is being
> removed; a sleeping release action on the slave device's devres list keeps
> the teardown window open.  Without this patch the report below appears in
> 3/3 runs on 7.4-rc6 and in 1/1 run on mainline.  With this patch it does not
> appear, and the helper is seen entering the window before it closes.
> A reproducer is available privately on request.
> 
> [    8.268846] workqueue: cannot queue ds2760_battery_work [ds2760_battery] on wq ds2760-battery.0
> [   10.706725] BUG: KASAN: slab-use-after-free in __queue_work+0x91/0xaa0
> [   10.706748] Read of size 4 at addr ffff88800be8f1c0 by task swapper/1/0
> [   10.706973]  __queue_work+0x91/0xaa0
> [   10.707071]  ? __pfx_delayed_work_timer_fn+0x10/0x10
> [   10.707085]  call_timer_fn+0x120/0x3a0
> [   10.707179]  __run_timers+0x30f/0x560
> [   10.707981] Allocated by task 73:
> [   10.708036]  __alloc_workqueue+0x78/0xb40
> [   10.708061]  w1_ds2760_add_slave+0x43d/0x5c0 [ds2760_battery]
> [   10.708218] Freed by task 0:
> [   10.708270]  kfree+0x31f/0x500
> [   10.708281]  rcu_core+0x3f8/0xdc0
> 
>  drivers/power/supply/ds2760_battery.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




