Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.45.100.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567924;
	b=Pp93iszJA0p3mr73iaHeP/G7TwB6S2ry8DaX4ACBahs4fAwJfPdkDOjgizSjXY0sotmH
	 QtuNzkdoWpjZP9XROjOrBL71YoAb6VgsBBzjJiw05WFaw/fEG5+J8BoZSJYblvlygvFlM
	 WEc6AxK3TidZgOfHsPVtCsPPGoieW0DAmIIfrY+HzlpTm6xyfpYFZhWijKNVuHY7SrrbQ
	 4mhwxsphHfv5SAbKObmpvjlR94m3+/a8ggA/n/3ndvBDu7hPIC1/RYbEQVHcZCI/fAziI
	 phsGt6/OGfu/tQCKzyroLv0I5IRV5AVroPvSheSNsBvmfC7ItiPvmhPLb1Y0QNpG1nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567924;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Type:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o+e41aC2seYbinI2FixhjvMt0tUQ3Jh7UwvZRx8P+zo=;
	b=FkkWKHuBdP5g/zZrwnwe3r3LqhK3/vBsyZ+XBVAgtmk5lU9jLJpxwlwBzWeUDXLFcCHH
	 htTWE7ebN8uy8EUHl6YMaBrh82xri0/tp2Et6ecXvbZvKDVHVhn8BZzTgKQE2EantSiRV
	 l4XhyCMOk2J5vLVK5e322uGOuf8k3/dnn9HDqHG2iNVZakOlN+BtHB+1Qmxeq2FTQ8bse
	 PJneNQgiC2hO7YebrYoMmfxIDT4XDc9ZPwGWJQWXYFD6l9xE/jwLtc4SduSjdIav2J/z4
	 e2Y+rkCFaITQd5OSYaZiztQ7iyAYLswTfJegc+7P8Ux7YO7RdSl7I6tU0vES5aP8rCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=geekplace.eu;
	spf=pass smtp.mailfrom=geekplace.eu;
	dkim=pass header.d=geekplace.eu header.i=@geekplace.eu header.a=rsa-sha256 header.s=202612 header.b=Bbortmmq;
	arc=none smtp.remote-ip=5.45.100.158
Received: from zulu.geekplace.eu (zulu.geekplace.eu [5.45.100.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E85606A31F;
	Tue, 29 Dec 2026 18:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00E85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=geekplace.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=geekplace.eu header.i=@geekplace.eu header.a=rsa-sha256 header.s=202612 header.b=Bbortmmq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=geekplace.eu;
	s=202612; t=1798567915;
	bh=o+e41aC2seYbinI2FixhjvMt0tUQ3Jh7UwvZRx8P+zo=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=BbortmmqakN9CHOSTjWEpwY2L/M5P+ITPkaw7+9I7oQEXhMws6C+cItHaId+pKvB6
	 FR2B/CsEm0vCNxl5GBhQd52GB/cUi6dHOrCDRDvqMyieYFKHUmj/24icabLu+WaLC0
	 kfK+Qqc2hh+K8hZHAXnVErOUXt2AZYNTDtxlO7jnJuMgPJiuqtKcKAf+a48pMdYtVc
	 ebUIMiqa5QqkCMf+NQLqZW5pNiTT7dPlujqG0ipT/6yxPmRJt/oYXI3HFneWKOc80v
	 Hv++0iHujRUNE36WIEltgyzArehtPcOzbqA9caDO1dPRPPJEkaGOnw/XDARiPfejIV
	 +9ApsNx88nfJA==
Received: from localhost (unknown [IPv6:2001:4091:a245:800e:34fb:50ff:feac:591b])
	by zulu.geekplace.eu (Postfix) with ESMTPSA id 300D24A059B;
	Tue, 29 Dec 2026 19:11:55 +0100 (CET)
From: Florian Schmaus <flo@geekplace.eu>
To: Oleksii Voronov <alex0plays007@gmail.com>, rafael@kernel.org
Cc: lenb@kernel.org, pavel@kernel.org, gregkh@linuxfoundation.org,
 dakr@kernel.org, johan@kernel.org, xujiakai24@mails.ucas.ac.cn,
 sashal@kernel.org, mdawid@gmail.com, matthew.leach@collabora.com,
 Hugo Sales <hugo@hsal.es>, Arun Iyengar <aiyengar1990@gmail.com>,
 linux-pm@vger.kernel.org, driver-core@lists.linux.dev,
 regressions@lists.linux.dev, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH] PM: sleep: Fix deadlock on devices added after
 dpm_prepare()
In-Reply-To: <179789462207.15228.13611865095687990943@gmail.com>
References: <179789462207.15228.13611865095687990943@gmail.com>
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 19:11:42 +0100
Message-ID: <179856790261.2757898.15253633021806116856@geekplace.eu>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On 22/12/2026 00.10, Oleksii Voronov wrote:
> I could not get a stack trace of the blocked task, so the place where it
> blocks is derived from the code and from the effect of the patch.

Thanks for tracking this down. Your analysis is correct. I can reproduce
the hang with v7.4 in QEMU by connecting a USB device during
preallocation (4 of 4 attempts), and it blocks where you expected:

  wait_for_completion
  dpm_wait_fn
  device_for_each_child
  dpm_wait_for_subordinate
  device_suspend_late
  async_suspend_late

With your patch, 4 of 4 attempts succeeded. Powering off and resuming
from the image worked too.

The new device is still not suspended ("usb usb1-port2: device 1-2 not
suspended yet"), because it was never prepared. That comes from my
commit, not from your patch. I will send a separate patch that calls
dpm_prepare() again once kernel threads are frozen. The hang still needs
to be fixed in the PM core, because devices can also be added after that,
for example by a threaded interrupt handler.

> Fixes: 3855941f1e40 ("PM: sleep: Use complete() in device_pm_sleep_init()")

My commit exposed this for USB: with only 41112a787f91 reverted, v7.4 did
not hang (1 attempt), because the hub workqueue was frozen until after
resume. submitting-patches.rst now asks for a tag for such commits as
well, so please consider adding:

Fixes: 41112a787f91 ("PM: hibernate: Freeze kernel threads after image preallocation")

> Call complete_all() from device_pm_add(), so that nobody blocks on a
> device which is not handled by the transition in progress.

This looks correct to me. An alternative would be to restore
complete_all() in device_pm_sleep_init() and keep the no_pm check in
dpm_wait(). That also fixed the USB case for me. In addition, it fixed
the case Hugo described, a linked consumer that is never added, which
still hangs with your patch. I tested that with s2idle and a test module,
not with libata.

I do not think that this would bring back a real problem. According to
its changelog, 3855941f1e40 avoids a lockdep warning when
device_pm_sleep_init() is called with a raw_spinlock held. But
lockdep_assert_RT_in_threaded_ctx() only checks for hardirq context, and
the only trace I found [1] is from the complete_all() in
device_pm_remove(), which that commit did not change. It was triggered in
the netns cleanup worker, so it looks like the false positive that Arun's
patch [2] addresses: the check reads hardirq_context with raw_cpu_read(),
so a task that migrates at the wrong moment sees the value of another
CPU. I have not verified that this is what happened there. Jiakai, did
you also see the warning from device_pm_sleep_init()?

Rafael, which fix do you prefer for the PM core: Oleksii's patch as
posted, or restoring complete_all() in device_pm_sleep_init()? I am fine
with either, and would not want this to delay the fix.

The tests and part of the analysis were done with the help of an AI
assistant (Claude Code).

- Florian

[1] https://lore.kernel.org/all/20260509093125.3442948-1-xujiakai24@mails.ucas.ac.cn/
[2] https://lore.kernel.org/all/20261128-lockdep-rt-threaded-v1-1-7976173c8c49@gmail.com/
