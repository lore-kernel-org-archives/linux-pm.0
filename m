Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010341;
	b=N7ZIiF9eQVJM/ON2nmxevN1PQbcru4UaqBv2Mo/TYkeS7xBA3ZMy7322Xmq5bZXFjOv3
	 pWflzmoVeHuvz1UGcTFGmzdLpCzxrfDj6xgL/EGe7T2XAbbWPnszi4LbRzCNOmbTbvSYu
	 XwWLiip84Lwph6GA4u7uX64EMP2ZfTVL3NwdFXE1hI/2CJt57E8N/ulNZIlPMYCLfXwFZ
	 otClkhT5ZjajioFkHrbz0Iz9zmI9uHdJG+wf3In/1aCQmEHCrNiRuNJj8mnSXwngoMPi+
	 EqsRs7mKCZWMThmV4XhOtmyXvsqxErbqXvvZ9d8qIC7HWgtumXRrqhH2BmtxdBr1opg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010341;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=wRVuYhDB58YZNUBbK67k+Ec413OsAGJWYkw5G9b+XM4=;
	b=RyEKlixDaSdd/dBTLrR5dJrnZ2NXFl8vwjr8/wRkGxZ9G3/oRwHaZQyx1p7DDB2576Ic
	 8QRzs6NKannUHzw32J2S7QZFTIEPdVZpNazCUjUvTQYWjqfGyGr99krQzkyY5cWiuS6V/
	 B1s2K628kVY+9XqWVIbyfSACNX2yr5xlrP1IJY+h/bO6QzkVQDRdUxzqDmfSqPsHTIC1b
	 7YQdujnzTRJyJiN/H/jF6xr/eCcPr6zrcd/dwU+V05rsYayFRXfXuU1gDTqTooxrSdJDX
	 Ai+4RoP6avmbZOrE72DOYraB4kmif9YBG1vSQFml0aQaJtInV9KE4GwiYFf+oJB6Vog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=Ly7PhnLP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=f2iiCOZx;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BBB606A31A
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 17:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72BBB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=Ly7PhnLP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=f2iiCOZx
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.phl.internal (Postfix) with ESMTP id 9DDE6EC02F1
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 12:32:19 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Fri, 11 Dec 2026 12:32:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797010339;
	 x=1797096739; bh=wRVuYhDB58YZNUBbK67k+Ec413OsAGJWYkw5G9b+XM4=; b=
	Ly7PhnLPrSAysqxOs35kxZEZ9CsCmwUI4OVWo21aEhfBMXKZRqDEuEhnGS8/hEPW
	sINIhoLRWpHC5zlRoDy/wJzbFj77cig+jP8aLoXeGvuCuFQmV/f3Rja/HI7pxCuE
	FDjFy9+JgQNGX3xBdhRGpOkabqDeIQ9x3Xod5RKsdw7eSjshLck4nyQQcLywXw3W
	HCJmdhQrYJ37VLN3FAsuPm4hztJjmSe0AeFb9lydoawMEaJpy0+ahK4GVelcjFHz
	UhbAuRLmYIldm+xt1oJT/r9WboO/Omr+PV8ew4rHzbXHEhP4j9VQq/a5ed2NFxoQ
	rlOj8H+f2S0xsok52SbprA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797010339; x=
	1797096739; bh=wRVuYhDB58YZNUBbK67k+Ec413OsAGJWYkw5G9b+XM4=; b=f
	2iiCOZxyzJvn+zHMjjhOp8fpOWuMT3VqJPmUbZJSd9M7DUlNote1irkQTDc+BZLt
	iuXxHgd5vx3tLhOdGpCPkgR+Ez0xIrB16IELY9YXIQbffHmdNrQUWYj9ipMjsV3B
	CwPC/oobLRelTNgVijfhqhblRZq3LcKk1+Q1Y55kjNnfEseMG2DNYaWCmpLW9j0x
	3XvoRFCim6wv18rPTY0pndCSXJxqjUXDeLEW6HGwlA2Bv8vr9hO2W7NyF+vN8/ji
	S/DfVpqoPwmZlgLA7lL3bz7zmX7ip01o3MsKJle2LowflR/e6O70TYC/2sL9SiHL
	l1kmh5dDvy9RcfTTpir0w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797010339; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:1xCZQ+sbkd7kIns5yaT8KMJuXpW1N3UP89Ukv9nNXK44D73
	ATkRFB540gBeD1PVP0xAJ+Q8uJJM4nODPq/iRNTpx7jkJtIjCS+VKs+py6PY9NOW
	0FEoM/GNFIzQHFatXCwJViZwn6EuAdtVubDHmVtbxuW7WLibTyGRhH8AoPgOTGDo
	g2AFQknqqamw7J0tn7R6de/eTkCrthaHcoao17//+NfTlMeaOhroKb446o1OOZQi
	8luJX4NMKrB+r297ZnsGlDr98tDMwQ+/iK2awk01LSe9VLjYHrR+eTD1G/1pydAe
	tSX03YEl4nfdQ4e5f/NXD9EtXSgXZaTPxLd4JLg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:hjZ2aO2DovnEuXrvdjIbaf6maa9XNh1LdFrmYY+HRWk=:F8+dnhAteZtvsteLicShqeMxTLDhWzxmAJ8GUQLzbFE=;
X-ME-Sender: <xms:ojMca1aFRf0S1AZqUte4dD5Y_g0XfrSf7qtx5DzyN5yEs78gJUknnA>
    <xme:ojMca99GW_4zouHOYfDBm5yd1PZJM5RVFA4OiUez7zhDhR_FG0l46vryKSmKwuzQA
    cIsFHC7pKxLBRTSb88eRPb3KZ3O3TcMhZKqVwerS4WUgfbDNwQ1Sn6cDQ>
X-ME-Received: <xmr:ojMca3MdqEyYVAECaQyimQdt1Qlvw09SWzaJjsAueR5JcwItuEmJSh2-MUk9f5ACihQjKxx0p90kdWrvolan1BE640kCzFA>
X-ME-Proxy-Cause: dmFkZTF/FfEvMuuxzC3+od2NQKObR5X1WKOQ8XjnvHKv9VdSToCq1kpbTDfu0ldBTDrVix
    DEtu7u6sZJ71IluKZOtURBLwhxnMNOhrpGpgybOOo1d8q4wKMVzxk5W59Zz4NCNUespryG
    glJgLuUHy/r2qEZOCetuP63AG0EOlYaq6jgWOL3VLtAAZtglSz1XFO29t+A7hm6/ofqBlN
    1ktO33vZFslQUzB5mEEyv6jrXTlPxwP/Nq9wxlK10PJnTsm96LHSPAGgj0Ve17RKfKAgoo
    eZl2vUQi+/ka2ZKql2K7aELw8lPj+oQXENDCqG/hVdyTSpeSnzOPe95gEDUtrbZOH+PkD/
    G9Nj16VQdJZd9PT9BKAyLtx8M3140joP5J5XAVUqkY0Bg+BALWwjXQmTJEmpXumwAhiq7a
    /ULPlwMd2IDg0vcJEJHq4W6DBkPbnNrzDhyU2m0s2WWah/11Omp0WqKcXc+z88DlStbgJ+
    pOfGWSKkbfJnHB57f1+KSIGcFFTCUmGQl3Fr+OXTdHqmHCvCfNJhhabTMCfp502gURqQLI
    IsRjeMtv3xFetVY95mYiSVpBlh/uIzFbbWj6UDU2vOLtNNEDoLmb8rhv0lXjf7laDjLij3
    8dk7Z1RtOf/eSLSXiByiKYgrj1YFAxd+oC994+E3KA1wdl8GNWP7X4q4wHwA
X-ME-Proxy: <xmx:ojMca6GtDLlFiSBEyMiVy2lC2A9ZlB6ZW1cowcN0eTJiw_9RQnPFpw>
    <xmx:ojMca1yhaaalSY8vWSy46LOSCjqDmzATOocRrz987uCTeu7Y9VlICA>
    <xmx:ojMca7raLJ3AoBJu2ne6bG_ffzOHv-QQofYJmM8_TfPzZdVEHGqvEg>
    <xmx:ojMca7leBKXSQ2GirBwfogWiEL0lxcyf3ih9GlDl16ujqvc3dqwytQ>
    <xmx:ozMca9muw7WxT2D6LGHWot4mxeMmh_QhZb6jxvglXjFay_Jpix6tcWh8>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 12:32:17 -0500 (EST)
Date: Fri, 11 Dec 2026 18:32:16 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.com>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Subject: Re: [PATCH] thermal: rcar_thermal: release the IRQs before the
 sensors in ->remove()
Message-ID: <20261211173216.GC2981378@ragnatech.se>
References: <96ACCE72-CF79-4C6F-91CB-60C57EB0B3C4@stu.pku.edu.cn>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <96ACCE72-CF79-4C6F-91CB-60C57EB0B3C4@stu.pku.edu.cn>

Hi Yuanfu,

Thanks for your work.

This is a duplicate of already posted work see,

20261124022219.1834499-1-shunsheng1218@gmail.com

or

20261208134006.225299-6-lee@kernel.org

And please check the comments on those they apply here. I think we can 
avoid devm_free_irq() call by stopping the work queue and disabling the 
interrupts.

For this patch,

Nacked-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>

On 2026-12-09 17:07:07 +0800, Yuanfu Xie wrote:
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
>  ...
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
>  drivers/thermal/renesas/rcar_thermal.c | 19 ++++++++++++++++++-
>  1 file changed, 18 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
> index af6d09a75bb6..afe967e4c61d 100644
> --- a/drivers/thermal/renesas/rcar_thermal.c
> +++ b/drivers/thermal/renesas/rcar_thermal.c
> @@ -39,11 +39,14 @@
>  /* THSSR */
>  #define CTEMP	0x3f
>  
> +#define RCAR_THERMAL_MAX_IRQS	2
> +
>  struct rcar_thermal_common {
>  	void __iomem *base;
>  	struct device *dev;
>  	struct list_head head;
>  	spinlock_t lock;
> +	int irqs[RCAR_THERMAL_MAX_IRQS];
>  };
>  
>  struct rcar_thermal_chip {
> @@ -376,9 +379,22 @@ static void rcar_thermal_remove(struct platform_device *pdev)
>  	struct rcar_thermal_common *common = platform_get_drvdata(pdev);
>  	struct device *dev = &pdev->dev;
>  	struct rcar_thermal_priv *priv;
> +	int i;
>  
> -	rcar_thermal_for_each_priv(priv, common) {
> +	if (!IS_ERR_OR_NULL(common->base))
> +		rcar_thermal_common_write(common, ENR, 0);
> +
> +	rcar_thermal_for_each_priv(priv, common)
>  		rcar_thermal_irq_disable(priv);
> +
> +	for (i = 0; i < RCAR_THERMAL_MAX_IRQS; i++) {
> +		if (common->irqs[i] > 0) {
> +			devm_free_irq(dev, common->irqs[i], common);
> +			common->irqs[i] = 0;
> +		}
> +	}
> +
> +	rcar_thermal_for_each_priv(priv, common) {
>  		cancel_delayed_work_sync(&priv->work);
>  		if (priv->chip->use_of_thermal)
>  			thermal_remove_hwmon_sysfs(priv->zone);
> @@ -448,6 +464,7 @@ static int rcar_thermal_probe(struct platform_device *pdev)
>  				       IRQF_SHARED, dev_name(dev), common);
>  		if (ret)
>  			goto error_unregister;
> +		common->irqs[i] = irq;
>  
>  		/* update ENR bits */
>  		if (chip->irq_per_ch)
> -- 
> 2.43.0
> 
> 

-- 
Kind Regards,
Niklas Söderlund
