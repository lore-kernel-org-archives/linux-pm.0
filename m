Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898546;
	b=27eXBFDFQwaAxo3hM4++e7OtS1Iof0+Tv/zCnXt+a/+/SeRJ29j3x2xotaH1RZ6yA+dB
	 a2pIMtQB+9zpsJBB6MSHOqvNVMWXyH2nH8gThR2+YP5q3bG5PDXhIW/ZWC8gOt+4315kn
	 sFjdZq52e9QUki0vU8H4n8LR8K5mwsUr24IEUtNnXhL/WwKUOzWYR4e8AlohZCrsOiFof
	 p8afrUTOtAgALkgjtdYh00Z+zMgIz3tzds4Na/C+lD+x02+5Cw9C7YWUkojrRnzR84eDi
	 hZXfk4NnNYTIWOPI37H32m0fochPwY8qDX9nqxz/o+gosyePm/13aCaFdI/jNIB0KmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898546;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=UcUhbVqWH9K49qyogE7Ti0h3Ng90HcVkm48PpRFhdXA=;
	b=w/X++Sj8lfA8uOVCbPbquvhycGjkID7ah5kljfZrx2RXWDeXGXwfolAImxW9Jz/DPZ3H
	 5sT5YNPz39z17ChyqX3aFTLRUwsXemdWKj+liX29UX+WiAXTdtn7+88PliDva3PmiW+7O
	 DammCVnRjR4fR0KiLK5qrPnY/uPkDb8herQD0PcCBlW013sAbqRAXjIwNMTnh3Y8Yeb86
	 tPa++K1bVMM9JIMcj5RKzoZ3qxwI3sljD5LxVUp3q/b7Z2aPIknw6PKQdE3Zj65Dihoqw
	 gPivIiZGFZjE4iM37gNdxsHb9hhLKlTYNA9Vq/XAeFt6z55Gd3cbmg08VVubeA3LmCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=d+BI9nhu;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4270C606A325;
	Thu, 10 Dec 2026 10:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4270C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=d+BI9nhu
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 555AE1476;
	Thu, 10 Dec 2026 02:29:02 -0800 (PST)
Received: from [10.57.18.105] (unknown [10.57.18.105])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 88CA83F632;
	Thu, 10 Dec 2026 02:29:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796898545; bh=Pf5l/EeGTgJrYdWPs3WbClGIhCspMFAekvRPDVOdFyI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=d+BI9nhueMEZwfn3eQ221BSZUvFaUbEG+mTPBt1Wfq0twFlPoaAj8UzKXoMJKmmy+
	 ojdVUZElPlUgm7x8hNBIlXcWCRTvdgCVVOzcIt2dHbFeYHwT3DuwdgnZhsfMzktFLC
	 Skv8Iy3najM+N12yMS6e1V3fvGRlTOQZKhUJ0Dxc=
Message-ID: <6c6757a6-535c-4ce8-ada9-e013dce23dbb@arm.com>
Date: Thu, 10 Dec 2026 10:29:36 +0000
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] thermal: rcar_thermal: release the IRQs before the
 sensors in ->remove()
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-kernel@vger.kernel.org, Daniel Lezcano <daniel.lezcano@kernel.com>,
 Zhang Rui <rui.zhang@intel.com>,
 =?UTF-8?Q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
 Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Magnus Damm
 <magnus.damm@gmail.com>, Geert Uytterhoeven <geert+renesas@glider.be>,
 linux-pm@vger.kernel.org, linux-renesas-soc@vger.kernel.org
References: <96ACCE72-CF79-4C6F-91CB-60C57EB0B3C4@stu.pku.edu.cn>
Content-Language: en-US
From: Lukasz Luba <lukasz.luba@arm.com>
In-Reply-To: <96ACCE72-CF79-4C6F-91CB-60C57EB0B3C4@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Yuanfu,

On 12/9/26 09:07, Yuanfu Xie wrote:
> rcar_thermal_remove() only masks the interrupts and cancels the work;
> the IRQs stay requested until the devres list is released after ->remove()
> returns.  That list is torn down in reverse order, so the per-sensor
> structs (allocated after the IRQs) are freed before devm_irq_release()
> drops the handler.  rcar_thermal_irq() walks common->head without any
> guard, so an interrupt arriving in that window - and, with
> CONFIG_DEBUG_SHIRQ, the synchronous call made by free_irq() itself -
> reads the freed sensor structs.
> 
> KASAN reports a slab-use-after-free in rcar_thermal_irq+0xbb/0x120 (read
> of size 4, priv->id in rcar_thermal_had_changed), reached from free_irq()
> via release_nodes(), devres_release_all() and device_unbind_cleanup().
> An excerpt of the report is included below the --- line.  It was
> reproduced by unbinding the driver in a QEMU VM running 7.4-rc6 with
> CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y.
> 
> Remember the IRQ numbers that were requested successfully and release
> them with devm_free_irq() at the start of ->remove(), while the sensors
> are still alive.  Disable the channels (ENR = 0) before that, guarding
> the MMIO against the error pointer that common->base holds when the
> probe fails early, because ->remove() is reused for the probe rollback.
> 
> Fixes: e0a5172e9eec ("thermal: rcar: add interrupt support")

I would say it's this commit, where it was already an issue:
Fixes: 1969d9dc2079 ("thermal: rcar_thermal: add r8a77995 support")


> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested in QEMU on 7.4-rc6 (KASAN, CONFIG_DEBUG_SHIRQ=y) with the in-tree
> rcar_thermal module and a stub device-tree node.  Unbinding the driver
> gives the report below in 3 of 3 boots of the unmodified driver; with
> this patch applied, the same unbind produces no warning or KASAN report
> (1 boot).  With a device node that makes the probe fail, so that the
> probe error path calls ->remove(), the probe returns -EINVAL before and
> with the patch (1 boot each).
> 
> A reproducer is available privately on request.
> 
> [    5.089536] BUG: KASAN: slab-use-after-free in rcar_thermal_irq+0xbb/0x120 [rcar_thermal]
> [    5.089541] Read of size 4 at addr ffff88800b765198 by task init.sh/76
> [    5.089543]
> [    5.089546] CPU: 1 UID: 0 PID: 76 Comm: init.sh Tainted: G           O        7.4.0-rc6 #2 PREEMPT(lazy)
> [    5.089550] Tainted: [O]=OOT_MODULE
> [    5.089551] Hardware name: QEMU Ubuntu 24.04 PC v2 (i440FX + PIIX, arch_caps fix, 1996), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
> [    5.089553] Call Trace:
> [    5.089554]  <TASK>
> [    5.089555]  dump_stack_lvl+0x68/0xa0
> [    5.089564]  print_report+0xcb/0x5f0
> [    5.089569]  ? __virt_addr_valid+0x19b/0x300
> [    5.089574]  ? rcar_thermal_irq+0xbb/0x120 [rcar_thermal]
> [    5.089577]  kasan_report+0x96/0xd0
> [    5.089580]  ? rcar_thermal_irq+0xbb/0x120 [rcar_thermal]
> [    5.089585]  rcar_thermal_irq+0xbb/0x120 [rcar_thermal]
> [    5.089589]  free_irq+0x350/0x4c0
> [    5.089595]  release_nodes+0x5a/0x90
> [    5.089600]  devres_release_all+0xec/0x140
> [    5.089604]  ? __pfx_devres_release_all+0x10/0x10
> [    5.089609]  device_unbind_cleanup+0x4d/0x120
> [    5.089613]  device_release_driver_internal+0x25a/0x2f0
> [    5.089617]  unbind_store+0xb1/0xc0
>   ...
> [    5.089745] Freed by task 76:
> [    5.089746]  kasan_save_stack+0x24/0x50
> [    5.089748]  kasan_save_track+0x14/0x40
> [    5.089750]  kasan_save_free_info+0x3b/0x60
> [    5.089753]  __kasan_slab_free+0x57/0x80
> [    5.089755]  kfree+0x324/0x510
> [    5.089757]  release_nodes+0x72/0x90
> [    5.089759]  devres_release_all+0xec/0x140
> [    5.089762]  device_unbind_cleanup+0x4d/0x120
> [    5.089764]  device_release_driver_internal+0x25a/0x2f0
> [    5.089767]  unbind_store+0xb1/0xc0
> [    5.089769]  kernfs_fop_write_iter+0x1f3/0x2b0
> [    5.089773]  vfs_write+0x5fd/0x7d0
> [    5.089776]  ksys_write+0xc9/0x160
> [    5.089777]  do_syscall_64+0x11a/0x610
> [    5.089780]  entry_SYSCALL_64_after_hwframe+0x77/0x7f
> ---
>   drivers/thermal/renesas/rcar_thermal.c | 19 ++++++++++++++++++-
>   1 file changed, 18 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
> index af6d09a75bb6..afe967e4c61d 100644
> --- a/drivers/thermal/renesas/rcar_thermal.c
> +++ b/drivers/thermal/renesas/rcar_thermal.c
> @@ -39,11 +39,14 @@
>   /* THSSR */
>   #define CTEMP	0x3f
>   
> +#define RCAR_THERMAL_MAX_IRQS	2
> +
>   struct rcar_thermal_common {
>   	void __iomem *base;
>   	struct device *dev;
>   	struct list_head head;
>   	spinlock_t lock;
> +	int irqs[RCAR_THERMAL_MAX_IRQS];
>   };
>   
>   struct rcar_thermal_chip {
> @@ -376,9 +379,22 @@ static void rcar_thermal_remove(struct platform_device *pdev)
>   	struct rcar_thermal_common *common = platform_get_drvdata(pdev);
>   	struct device *dev = &pdev->dev;
>   	struct rcar_thermal_priv *priv;
> +	int i;
>   
> -	rcar_thermal_for_each_priv(priv, common) {
> +	if (!IS_ERR_OR_NULL(common->base))
> +		rcar_thermal_common_write(common, ENR, 0);
> +
> +	rcar_thermal_for_each_priv(priv, common)
>   		rcar_thermal_irq_disable(priv);
> +
> +	for (i = 0; i < RCAR_THERMAL_MAX_IRQS; i++) {
> +		if (common->irqs[i] > 0) {
> +			devm_free_irq(dev, common->irqs[i], common);
> +			common->irqs[i] = 0;
> +		}
> +	}
> +
> +	rcar_thermal_for_each_priv(priv, common) {
>   		cancel_delayed_work_sync(&priv->work);
>   		if (priv->chip->use_of_thermal)
>   			thermal_remove_hwmon_sysfs(priv->zone);
> @@ -448,6 +464,7 @@ static int rcar_thermal_probe(struct platform_device *pdev)
>   				       IRQF_SHARED, dev_name(dev), common);
>   		if (ret)
>   			goto error_unregister;
> +		common->irqs[i] = irq;
>   
>   		/* update ENR bits */
>   		if (chip->irq_per_ch)

That looks good. There was some other fix [1] but for the empty
sensors list. handled in the ->probe function. Although, those
two should not affect each other and the other [1] still
needs v4.

Reviewed-by: Lukasz Luba <lukasz.luba@arm.com>

Regards,
Lukasz

[1] 
https://lore.kernel.org/all/179663162752.24100.13035726939700918674@gmail.com/
