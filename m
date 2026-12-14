Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239280;
	b=dYZ0ew8X7FyvcvFNeHEu/wzlUsA9FG2hQuN3hee67eeD0LNuuUa1WMmO1HtS9DyBDrgX
	 wSyGE0I16IcrfdMiefiAgYbC+M49BtrkbrXeL3tMD8Z6JyKFSBkqIJPgR/k22YJW7pxB1
	 yFkjO39e9/uoI2jagwD6YsVZohAXWJt4awnaV+Iseayucf5T9OP8POyQ3QHs0g7lRZiY6
	 B2pG0h1/LNbm0ZWDCMrIShZRKqeyI7a9njOY9XjWHq4t+0841mkkc705zYwQoHqb0bFFd
	 6F9UQH5owCXziLwKCsXF/KkGmhVStIS0907tWelp+OJNVhSA1Q+QcAslbtk+Atift+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=w4SO88jaQEcHph6b4omMI4QubSsjy34jhrmpOYjZJLE=;
	b=0ODYDpMAoB6ap1Mj15lL3Zx/GNdTGe2hNx7bvPXDq/pbQ0B2QpShbXLt9uDoj1CWr5cN
	 uADM6ILWFxAQ75GFyQn6Njx8tcRBfnE+ZHdHHgGYJ2R1bGyJhUo1GEihHPuePFL/QZeYE
	 usrbj0HK6Lbk7NApGcw8dAkAtUhDmo2l5kYCKfYB6+inxChsvIsqr7pltG0MKnrG++1Rs
	 g4yhlAf4kxPEGmJaRjaGdzkyrNLgrWuuddd4ENSg7W/AnvGyZ2LMccRKLTZXsAi962Adp
	 BriQRVsaL35eJeM0PfRbHuVTRqe6qpCi8KTC8SOml/kPAeFGgcOaNouJDwIdLwpmfag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNvNnt27;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1376606FA30;
	Mon, 14 Dec 2026 09:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNvNnt27
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1F911F02821;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239280;
	bh=w4SO88jaQEcHph6b4omMI4QubSsjy34jhrmpOYjZJLE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lNvNnt27NAm7L2B7hJGVqQtazhm7gZZqJbs8ooPKCK2X0oufaCaTHSDEGyrB1AFkP
	 Cuk4T76w7NMCcZNpoMeS8SEyoChkKZ6X7ZswAzkKczzBEt6uQnCqpjca5zzA8rvMh7
	 bvFTKYseS4SCQx48Jmadkpzuw2qKnYNCdI+KCnyLSjAlFU5c7g1bbCah4Uv8YMtzhz
	 wcCowtVtVGh5k4fmtu+WWTVn5LWJfBLlZuMiblXQXgp7CQ3FgoyzAp3IokxEXRdsOl
	 zkUbsKqLsp0sv8nfJfJrW7eJAxYqGqJrLJGWKBYu0OOPHqTA1YnR8+rXcbtr6RXP3d
	 BYidphsIWgEPA==
Date: Mon, 14 Dec 2026 10:07:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: Sebastian Reichel <sre@kernel.org>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH] power: supply: charger-manager: unregister before
 destroying wq
Message-ID: <20261214-polite-bullfinch-of-temperance-a95040@quoll>
References: <20261212093146.2754757-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212093146.2754757-1-haojiang@stu.pku.edu.cn>


On Sat, 12 Dec 2026 17:31:46 +0800, Hao Jiang wrote:
> charger_manager_cleanup() destroys cm_wq and sets it to NULL before
> platform_driver_unregister()
> (drivers/power/supply/charger-manager.c:1775-1778). The platform device is
> still bound at that point, and the extcon notifier of the driver is
> registered with devm_extcon_register_notifier() (charger-manager.c:1006),
> so it is unregistered later, from devres_release_all() during the unbind
> that platform_driver_unregister() triggers. An extcon event that arrives
> in that window runs charger_extcon_work(), which calls
> queue_delayed_work(cm_wq, &cm_monitor_work, 0) (charger-manager.c:932-933)
> with cm_wq already NULL, and __queue_work() dereferences the NULL
> workqueue. The window stays open until the device is unbound and the devm
> notifier is released, so a periodic extcon source such as USB cable state
> changes reaches it.
> 
> The KASAN report below was captured on 7.4-rc6 (292ac9b693fa) with the
> unmodified charger-manager module, and the same report reproduces on
> current mainline (07aa4b02beee).
> 
> Unregister the platform driver before destroying the workqueue.
> platform_driver_unregister() synchronously unbinds the bound device:
> charger_manager_remove() runs, and devres_release_all() unregisters the
> devm extcon notifier, so no new charger_extcon_work() can be queued once
> it returns. destroy_workqueue() afterwards still drains any work that was
> queued earlier. This order also removes a secondary problem:
> charger_manager_remove() calls cancel_work_sync(&setup_polling) and
> cancel_delayed_work_sync(&cm_monitor_work) on an already destroyed
> workqueue with the old order. Only the two existing statements are
> reordered.
> 
> Fixes: d829dc75bafb ("charger-manager: Poll battery health in normal state")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
> ---
> Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
> (07aa4b02beee) with CONFIG_KASAN=y, CONFIG_KASAN_OUTLINE=y,
> CONFIG_DEBUG_SHIRQ=y and a stub platform environment (fake regulator,
> power supplies and extcon provider) for the unmodified driver. A helper
> toggles the extcon cable state while the bound device is being unbound by
> rmmod, and a sleeping devres action keeps the teardown path open. Without
> this patch the report below appears in 3/3 runs on 7.4-rc6 and in 1/1 run
> on mainline. With this patch it does not appear in 2/2 runs, while the
> same helper is seen entering the window. A reproducer is available
> privately on request.
> 
> [    8.723822] BUG: KASAN: null-ptr-deref in __queue_work+0x91/0xaa0
> [    8.723840] Read of size 4 at addr 00000000000001c0 by task kworker/1:2/33
> [    8.723860] Workqueue: events charger_extcon_work [charger_manager]
> [    8.723900]  __queue_work+0x91/0xaa0
> [    8.723923]  queue_delayed_work_on+0x7b/0x90
> [    8.723951]  ? __pfx_charger_extcon_work+0x10/0x10 [charger_manager]
> [    8.724018] BUG: kernel NULL pointer dereference, address: 00000000000001c0
> [    8.747015] RIP: 0010:__queue_work+0x91/0xaa0
> [    8.749513] RBX: 0000000000000000
> 
>  drivers/power/supply/charger-manager.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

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




