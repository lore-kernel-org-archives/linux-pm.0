Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633595;
	b=hveuPHMUvYGVguRiJRBcQ0QeElkfd1Vh5NDDLgphJyn3H8rb/bdP/vO4Lns6wk/32nVX
	 0bcTYoN9+Lmr+a7kmZrVtQWBFP/zqJ1KNwW4STmXS1abR3iVP0sYntumTteiBsMRSHyDq
	 D3ski5vAuJvkl/xfEQvyrhBUNnApOTBm5L6cxYRYfVBzaKXh0yWl90TmwPlqdNqjlDknj
	 kNKZqOUI9m0Sl7YtBADppptMZZ0gDDEFvayoFNN8/0Z0vgHO6DRafIYJFw8beAd/DHwao
	 pgGSp6pkci+Ag9ttOSUefIPIzuTHPnbaVbNjv7y5kX2CjnWX29vu630J7VmcWKdDlCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633595;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=NpmB4X6gqtgLi1wcNXTJiEIWDDPLx9KO4BbXuvEOMN0=;
	b=sg31IuthiDzt5dRoc8kyJzA8cy/4ZdN1IahA1eGHcCP7U3kHZz0b/n0BlMECV8aAlW4G
	 iH8n3OLmvZ4Kwdfik53yY3Gi5XWifHZEq62xL15rX8leR7zY6Fau+JY4gNJe6E0hI2f3G
	 SjQLdYYt3VRaP9vo3HZg3aMCDRAxFe7lZyVUTghrDPGZbGHCsYSjYLF3+o4u/J3Tb4aQm
	 G2Bm9/oDzNNKs4rCbe7gvfHkGw0Q2OmmcBgjZ8DM5fHYsW55QoI9wzCqhv81qbu7Awe16
	 AlHmIUuQWLg8nOKq+spHDy+QEB2L0q3+hSzXuc8BwQmgDj64j25GlhFa6hc6mFsE4Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXtC1eC4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A896B606A31D;
	Mon,  7 Dec 2026 08:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXtC1eC4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B9EC1F0093B;
	Mon,  7 Dec 2026 08:53:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633595;
	bh=NpmB4X6gqtgLi1wcNXTJiEIWDDPLx9KO4BbXuvEOMN0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=iXtC1eC4fOeVhFUTeWvyv83V+XGbeb1n28/VmHHfGW/GM30RlqjabfejgOcTX5Ivx
	 eUhVYAv+JCYmHFq3l69AZI56cxUgdk4Fx5BxER4xOs2+TZIpU7QcCfDHncGJ97pBL0
	 0y3Xc6cKTjj2Bx1R4b4PkrG5+JEYUbME7hxVtTVDxq3Wso0SmdRkKVVyxPI46ObeVP
	 xinwjHRonT706D8CZ2Bwsusv2gRsCzIJc68Hqqm8psTUORJIOv4Z+OH3hEduqCb7Z3
	 XkheiFt/8GDrimGHkygqb2xaYOUSBRtouqdL7XrluyjuiTyCwYWTeHjX5abYZquNLQ
	 p5JBQSXmUXo6Q==
Message-ID: <7c433036-fb74-4428-974d-fe8ae3e7de8e@kernel.org>
Date: Mon, 7 Dec 2026 09:53:12 +0100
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
Subject: Re: [RFC PATCH] devm-helpers: Disable work instead of cancelling it
 on detach
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>,
 Sebastian Reichel <sre@kernel.org>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207005417.2257231-1-ericyunlinchiang@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261207005417.2257231-1-ericyunlinchiang@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 7-Dec-26 01:54, Eric Yun Lin Chiang wrote:
> devm_work_autocancel() and devm_delayed_work_autocancel() cancel the
> work when the driver is detached, but nothing stops it from being
> queued again afterwards. devres releases in reverse order, so whatever
> was set up before the helper, an IRQ or a registered power supply, is
> still live at that point. If it queues the work in that window, the
> work runs after the driver's devm memory is freed. The comment at the
> top of this header describes the same window for work cancelled in
> remove(); the helpers leave it open when the source comes first.

Setting up the event-source before initializing the work and thus
disabling the event-source after the work has been cancelled is a bug
in the driver.

If the event source is setup before the work which it might queue then
there is a race where the event-source might trigger the work before
it it initialized and that will trigger a WARN() in the workqueue code.

> In-tree drivers that set up such a source before the helper:
> - qcom_spmi-regulator: the OCP IRQ handler queues ocp_work;
> - adc-battery-helper (used by ug3105_battery and intel_dc_ti_battery)
>   and generic-adc-battery: external_power_changed() queues the work,
>   and the power supply is registered before the helper.

Please fix these drivers to do things in the proper order.

As for this patch itself, it will make things more robust, so I think
the idea is good. But please reword the commit message and comments to
make clear that setting up the event-source before initializing the work
it might queue is a BUG.

Regards,

Hans




> 
> Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
> ---
> Sending this as RFC because it changes what the helpers do for every
> user. A queue attempt after detach is now dropped instead of run. I went
> through the 66 in-tree users and found none that queues and expects the
> work to run after its own autocancel action; their flushes are all in
> probe, remove(), suspend, resume or shutdown. The other way to fix this
> is per driver, by setting the helper up before the source. That works
> for qcom_spmi-regulator and generic-adc-battery, and I can send those
> instead if you prefer. It does not work for adc-battery-helper: its
> documented usage asks for adc_battery_helper_init() after the power
> supply is registered, and the init reads psy->battery_info.
> 
> The four drivers above were found by reading the users. I looked at IRQ
> handlers and power supply external_power_changed() callbacks as
> sources; other notifiers and timers I did not check across all users.
> 
> Tested: a local KUnit test, not included here. A device-managed timer
> that queues the work is set up before devm_work_autocancel() and keeps
> queueing while the device is unregistered. Without this patch the work
> runs after the devm memory is freed and KASAN reports slab-use-after-free
> in every run; with it there is no report. Ran on UML and on ARM32 QEMU
> (ast2600-evb), both with KASAN. The same test passes with the source
> set up after the helper, and when unbinding and binding again (the
> second probe can queue the work as before). Built all 66 users with
> allmodconfig, x86_64 and ARM, W=1: no new warnings. Not tested on the
> affected hardware. I can post the KUnit test if it is useful.
> 
> This change was prepared with the help of an AI coding assistant
> (Claude); I reviewed it and stand behind it.
>  include/linux/devm-helpers.h | 20 +++++++++++---------
>  1 file changed, 11 insertions(+), 9 deletions(-)
> 
> diff --git a/include/linux/devm-helpers.h b/include/linux/devm-helpers.h
> index 708ca9131..16071e3e2 100644
> --- a/include/linux/devm-helpers.h
> +++ b/include/linux/devm-helpers.h
> @@ -28,7 +28,7 @@
>  
>  static inline void devm_delayed_work_drop(void *res)
>  {
> -	cancel_delayed_work_sync(res);
> +	disable_delayed_work_sync(res);
>  }
>  
>  /**
> @@ -37,9 +37,10 @@ static inline void devm_delayed_work_drop(void *res)
>   * @w:		Work item to be queued
>   * @worker:	Worker function
>   *
> - * Initialize delayed work which is automatically cancelled when driver is
> - * detached. A few drivers need delayed work which must be cancelled before
> - * driver is detached to avoid accessing removed resources.
> + * Initialize delayed work which is automatically cancelled and disabled when
> + * driver is detached, so that sources released later, such as an IRQ requested
> + * earlier, cannot queue it again. A few drivers need delayed work which must be
> + * cancelled before driver is detached to avoid accessing removed resources.
>   * devm_delayed_work_autocancel() can be used to omit the explicit
>   * cancellation when driver is detached.
>   */
> @@ -53,18 +54,19 @@ static inline int devm_delayed_work_autocancel(struct device *dev,
>  
>  static inline void devm_work_drop(void *res)
>  {
> -	cancel_work_sync(res);
> +	disable_work_sync(res);
>  }
>  
>  /**
>   * devm_work_autocancel - Resource-managed work allocation
>   * @dev:	Device which lifetime work is bound to
> - * @w:		Work to be added (and automatically cancelled)
> + * @w:		Work to be added (and automatically cancelled and disabled)
>   * @worker:	Worker function
>   *
> - * Initialize work which is automatically cancelled when driver is detached.
> - * A few drivers need to queue work which must be cancelled before driver
> - * is detached to avoid accessing removed resources.
> + * Initialize work which is automatically cancelled and disabled when driver is
> + * detached, so that sources released later, such as an IRQ requested earlier,
> + * cannot queue it again. A few drivers need to queue work which must be
> + * cancelled before driver is detached to avoid accessing removed resources.
>   * devm_work_autocancel() can be used to omit the explicit
>   * cancellation when driver is detached.
>   */

