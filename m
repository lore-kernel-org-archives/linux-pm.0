Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239283;
	b=P+GPxMmiMix9EqHcbDPeSjmfwxrOnh5SPBEMIG58rnmHGj9OSwZTSGcHDUuk4rC0ZJ7A
	 0zSwh4O0u6yz0vho4a+oVmKKt4R3Oa9T9klD4kLUBMwGzyvq/OconeHRObDtkr8ogsJYB
	 UskvR5wxf8gh9zksA/ZS4T4Z25eKJktqGbkIf6j5Kzb6imFeBHKbblAd8KRDuo8OTMpKg
	 Jt6qiM8L/vGSjBUDmGF8bAka3X5q54yTtK0+L8RLe6HoKaBlTGjlby465YCdtAB4uyoru
	 02/f3Nb81WiGfwvcP6Z/4z5G+aJY8umiryyoRuqYD6Ud1fwCel4JznGBSCjf6w108bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239283;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tiL1s6nAHOtpq/Tl67DR/sQyruPWhjZmbA0SPz68SG4=;
	b=qHPWFIbNTwPJXZN6aE9/uiks0OkAopofcryB8wf9kO1iMJUCakxh0AmqZIyTZdOkhgtH
	 QOGr9+UCWmmAZh21AjjSHNWXx7WuXBVcg8zoaKzZ9GBeZnuwjpT6lVA6VQJNjjLa+LZgt
	 xmd3i7NV0xZE95Zlj+ihL/W0b0wdiCf210dSw3ANTRIjKD57vf8x+eINylwIMPY/IS5ER
	 qxynImHzbvCrUJSaNTQaVSkcbPrWUJzyr1aM0FmkydepBmmee+yd8B7kj/HhwEyc9Th3G
	 94MZ81PEV2VL9dHpJ1PXFwK+Z4G1m2wORtHBsw9r5eLhmGV0QX9eDgM+1+TyHJmL9Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=napr3eWk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69376072398;
	Mon, 14 Dec 2026 09:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=napr3eWk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2870B1F02828;
	Mon, 14 Dec 2026 09:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239282;
	bh=tiL1s6nAHOtpq/Tl67DR/sQyruPWhjZmbA0SPz68SG4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=napr3eWk8gAaDWBwIDnUphGir/ghqX84/7JzFvA99mr8uP1twBjuTaHViQAluk+2y
	 E0L5A+czr3p47bWDvsbbfnkJaL35al3FSOFiacqgTs1jomcTsa6kU0g6AGtteZmiG0
	 EYc9/92g1sIEKRlDZRxbziU+rathCua6VPTFcPXHR4IDqecFo4nT9POvbQKYos80R2
	 B2lfrIcn0ZVrcTzna3NQch+gqwzmyArTn7jyWQwGr0/suVmRAkbFBJ2yV8ocTbo8Hm
	 r/xjyyy42q6pqKlW0jp+H2I31fFu9VNWhSDUdrMsPEz3c15R6CMRjs3dUUTvgRI5H+
	 5zej/TP6RNS2g==
Date: Mon, 14 Dec 2026 10:07:59 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: sre@kernel.org, linux-kernel@vger.kernel.org, 
	andy.shevchenko@gmail.com, linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org, 
	matthias.bgg@gmail.com, linux-mediatek@lists.infradead.org, 
	angelogioacchino.delregno@collabora.com, stable@vger.kernel.org, chiaen_wu@richtek.com
Subject: Re: [PATCH] power: supply: mt6370-charger: Init attach_lock before
 registering psy
Message-ID: <20261214-russet-oriole-from-saturn-64ced2@quoll>
References: <20261212074113.3138834-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261212074113.3138834-1-yuanfuxie@stu.pku.edu.cn>


On Sat, 12 Dec 2026 15:41:12 +0800, Yuanfu Xie wrote:
> mt6370_chg_probe() calls mt6370_chg_init_psy(), which registers the
> power supply device, before devm_mutex_init() initializes
> priv->attach_lock. Once devm_power_supply_register() returns, the psy
> device is visible in /sys/class/power_supply/ and psy->use_cnt > 0, so
> a read of the "online" attribute reaches mt6370_chg_get_online(), which
> executes mutex_lock(&priv->attach_lock) on a mutex that is still all
> zeroes from the devm_kzalloc_obj() allocation. With CONFIG_DEBUG_MUTEXES
> this triggers DEBUG_LOCKS_WARN_ON(lock->magic != lock) in
> __mutex_lock(). On a kernel without the debug options the read is
> silently unlocked, and a write to "online" (root-writable) in the same
> window calls queue_work(priv->wq, ...) while priv->wq is still NULL.
> 
> The warning below is from a Linux 7.4.0-rc6 QEMU guest with
> CONFIG_DEBUG_MUTEXES=y, CONFIG_PROVE_LOCKING=y and KASAN, with the
> driver built unchanged as a module and the device created by a stub
> platform device; a helper module held the window open for 1 s by
> pausing the return of devm_power_supply_register() while an
> unprivileged read of the "online" attribute landed inside it:
> 
>  DEBUG_LOCKS_WARN_ON(lock->magic != lock)
>  WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0xa5d/0x1510, CPU#1: cat/87
>  Call Trace:
>   <TASK>
>   mt6370_chg_get_property+0xbc/0x500 [mt6370_charger]
>   ? __power_supply_get_property.part.0+0x87/0x260
>   power_supply_get_property+0x78/0xc0
>   power_supply_format_property+0x165/0x570
>   dev_attr_show+0x3b/0x90
>   sysfs_kf_seq_show+0x129/0x1b0
>   seq_read_iter+0x2a3/0x7d0
>   </TASK>
> 
> Move the psy registration after the attach_lock, workqueue and delayed
> work initialization so that the lock and the workqueue are ready before
> the device becomes visible. Registering the psy last would also make
> devres unregister it first on the failure and unbind paths, while
> devm_work_autocancel() cancels bc12_work later, and bc12_work calls
> power_supply_changed(priv->psy). Add a devm action after the psy
> registration that cancels bc12_work, so the work is quiesced before the
> psy is unregistered. The moved block only depends on priv, and on the
> failure exits between the old and the new position the psy has not been
> registered yet, so no other error path changes.
> 
> Fixes: 233cb8a47d65 ("power: supply: mt6370: Add MediaTek MT6370 charger driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/power/supply/mt6370-charger.c | 19 +++++++++++++++----
>  1 file changed, 15 insertions(+), 4 deletions(-)
> 
> Tested on a Linux 7.4-rc6 kernel with CONFIG_DEBUG_MUTEXES=y,
> CONFIG_PROVE_LOCKING=y and KASAN, with the driver built unchanged as a
> module and the device created by a stub platform device. Reading the
> "online" attribute inside the window after devm_power_supply_register()
> returned produced the warning shown above in 4/4 runs without this
> patch; with this patch applied, the same run produced no warning 1/1.
> These runs used a kprobe_widen helper module to hold the window open
> for 1 s; the natural window is the few instructions between
> devm_power_supply_register() returning and devm_mutex_init(), and the
> unwidened case was not demonstrated. On torvalds/master this patch was
> only applied with git am and checked with checkpatch.pl --strict.
> 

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




