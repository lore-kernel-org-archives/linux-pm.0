Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722571;
	b=0/M9KgxL2UgxJnkLPcgTd80Yj409Tc4u8WsUvXDPK25Tlbp+lrInfSlA/aTkoAgHwiyT
	 1AWI12NNXFw9ZHdqYp26l9Yr1xSbahMfhfMfC1m9nvf5V0vyaYOQwtrk4WQm0On5kHh8L
	 jqDQ+JTLY9L9OpI3A4huNN/U64TjlyXokYMehStKBv7U508m9CIs6yIUJbJBM0AvJJiSP
	 lR/m55iRcqkxZ4pJjbb9RWp/AA4y9beZlHjqaRUMps51r0nzAXbiIw74z3DTK5/twOIXX
	 FFBT8/ydUBVk8gmZNse92zbMRLmsBT4ZXeckW+MxxNhDNSYDwx4DhCENjc1rSqEyltQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722571;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=x0Muz1utoDCsWm1fSZv04n0VELDFcs5acTWlSsAuj70=;
	b=Kc2ZrN9wvykbe43hPPfa0IPk6E1N0golpWsgkcmAle+OU+/wVe/dypxJ2dAY6CfsgV5A
	 lWqkuHoaf4fq0DAMdOUmQ6RlR4sK4+TN2w9ts7wkuCwcGJIk0ma8EPGQ1M9v7tsrFPXhv
	 SOtdj8OHEotiHkj/W6P+4yAiBJbcOU/9+Tv9k2vRgw+5trzt0wq6LWDkt+n2b4lCG9/1c
	 /JfM0jSY/7cPyN5R0zmQ7IlopEGr8WgE0Q2n9PKRxKRewteDoDyUddGGRdWXcqr2pC4wT
	 WF7DLOl2vMD+/nDBWK5S1NrgTrU69r7HeHUPADZD2xz2ihKroLEqNyIiOpvFaE1irjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9cx22Ra;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7FE606A31D;
	Tue,  8 Dec 2026 09:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9cx22Ra
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DA171F0092B;
	Tue,  8 Dec 2026 09:36:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722571;
	bh=x0Muz1utoDCsWm1fSZv04n0VELDFcs5acTWlSsAuj70=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=c9cx22RaVufFC4D1DhDQY4XWhnNTfVL3pga2DNb74J3cNroPTnzt7PsXn5oSV9vbj
	 G1hH4K8dxFUARsaDS69Zpzi7oFQBTz1L/7mGvsiGn/OmgfnhoRWYZRyxWfWCTWJvDX
	 dRQpH6bVXa+H/WskjM4kJ9EbqmqXZHh7BPVqpldj780yBUaA93335Z7p5EMfCdd50G
	 mm9zWL42LHR98rMjHs6OfylDFWl3mR+arKf2RrsJok1AvAghPD31kfllmHDc+pIYGB
	 4Ma0GJ2yGABS6r6Y7gpJ4a2AdaZk8mGGciUY5Hx7Fi1rgzQ6F2+giFfTgTZTI6ofkO
	 hI6bD2U44oaeQ==
Message-ID: <5a97c037-8e74-4781-848c-37de5dd261b7@kernel.org>
Date: Tue, 8 Dec 2026 10:36:08 +0100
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
Subject: Re: [PATCH v2] devm-helpers: Disable work instead of cancelling it on
 detach
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>,
 Sebastian Reichel <sre@kernel.org>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261208003708.568232-1-ericyunlinchiang@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261208003708.568232-1-ericyunlinchiang@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 8-Dec-26 01:37, Eric Yun Lin Chiang wrote:
> A driver must set up a work with devm_(delayed_)work_autocancel() before
> anything that can queue it, such as an IRQ or a power supply. Doing it
> the other way around is a driver bug: the source can queue the work
> before it is initialised, and since devres releases in reverse order,
> the source is still live after the work has been cancelled on detach
> and can queue it again, to run after the driver's devm memory is freed.
> 
> Such drivers have to be fixed; this change only makes the helpers more
> robust against the bug, it does not make that order correct. Make the
> helpers use disable_work_sync() and disable_delayed_work_sync(), so that
> when a driver gets the order wrong, a late queue is dropped instead of
> running the work on freed memory. The next probe initialises the work
> again, which re-enables it. Say both in the kernel-doc.
> 
> Link: https://lore.kernel.org/r/7c433036-fb74-4428-974d-fe8ae3e7de8e@kernel.org
> Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
> ---
> Changes in v2:
> - Not RFC any more.
> - Reworded the commit message and kernel-doc as Hans asked: setting up
>   a source before the work is a driver bug, and disabling the work only
>   makes the helpers robust against it. The existing kernel-doc lines
>   are unchanged; each helper gets one new paragraph.

Thanks, patch looks good to me. Also great to see the new kernel-doc
paragraphs warning people about the potential bug.

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans


> - Dropped the comparison with the comment at the top of the header: as
>   Matti pointed out, that comment is about mixing remove() and devm
>   cleanup, which is a separate problem from the initialisation order.
> - Dropped the list of affected drivers. They are fixed separately, and
>   neither side depends on the other:
>   regulator: qcom_spmi: Initialise OCP work before requesting its IRQ
>   power: supply: generic-adc-battery: Initialise work before psy registration
>   power: supply: adc-battery-helper: Initialise work before psy registration
> - v1: https://lore.kernel.org/r/20261207005417.2257231-1-ericyunlinchiang@gmail.com
> 
> A queue attempt after detach is now dropped instead of run. None of the
> 66 in-tree users queues and expects the work to run after its own
> autocancel action; their flushes are all in probe, remove(), suspend,
> resume or shutdown.
> 
> Tested: the local KUnit test from v1, rerun on v7.4-rc6 under UML with
> KASAN. A device-managed timer that queues the work is set up before
> devm_work_autocancel() and keeps queueing while the device is
> unregistered. Without this patch KASAN reports slab-use-after-free in
> 3 of 3 runs, with it in none. With the source set up after the helper
> both are clean, and unbinding and binding again still lets the second
> probe queue the work. Built all 66 users with allmodconfig W=1 on
> x86_64, and the 61 of them that build on ARM: no new warnings.
> 
> Also run on an AST2600 BMC (Linux 6.18, no KASAN): an out-of-tree module
> built once against each header, with the same source-before-helper
> order and the work counted after the autocancel action. Old header: the
> work was queued and ran after detach in 5 of 5 runs (40 times in all);
> new header: 0. Re-probing ran the work normally with both.
> 
> This change was prepared with the help of an AI coding assistant
> (Claude); I reviewed it and stand behind it.
> 
>  include/linux/devm-helpers.h | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
> 
> diff --git a/include/linux/devm-helpers.h b/include/linux/devm-helpers.h
> index 708ca9131..f79eca15d 100644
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
> @@ -42,6 +42,12 @@ static inline void devm_delayed_work_drop(void *res)
>   * driver is detached to avoid accessing removed resources.
>   * devm_delayed_work_autocancel() can be used to omit the explicit
>   * cancellation when driver is detached.
> + *
> + * Call this before setting up anything that may queue the work, such as an
> + * IRQ or a power supply. Setting such a source up first is a driver bug: it
> + * can queue the work before it is initialized. The work is disabled rather
> + * than only cancelled on detach, so that such a bug cannot also make the work
> + * run after the driver's resources are released.
>   */
>  static inline int devm_delayed_work_autocancel(struct device *dev,
>  					       struct delayed_work *w,
> @@ -53,7 +59,7 @@ static inline int devm_delayed_work_autocancel(struct device *dev,
>  
>  static inline void devm_work_drop(void *res)
>  {
> -	cancel_work_sync(res);
> +	disable_work_sync(res);
>  }
>  
>  /**
> @@ -67,6 +73,12 @@ static inline void devm_work_drop(void *res)
>   * is detached to avoid accessing removed resources.
>   * devm_work_autocancel() can be used to omit the explicit
>   * cancellation when driver is detached.
> + *
> + * Call this before setting up anything that may queue the work, such as an
> + * IRQ or a power supply. Setting such a source up first is a driver bug: it
> + * can queue the work before it is initialized. The work is disabled rather
> + * than only cancelled on detach, so that such a bug cannot also make the work
> + * run after the driver's resources are released.
>   */
>  static inline int devm_work_autocancel(struct device *dev,
>  				       struct work_struct *w,
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

