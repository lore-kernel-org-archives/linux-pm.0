Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894653;
	b=bukUbq6wfJ2Qhi7fEuFt27kNoNUY4KKfNLzy+tFaCG9agQ8XdbBVHJu0WcrdUcIX35qy
	 lUF9Yc+eruE8q0Z6meImUa5IBJFwbWUYgx4yLQeveS+FFvnQAUE8+gtqLr5yX1eDSCb0d
	 7Usb98KzWck+Orwrq94HM/yLLggcCLyxE5ZeqGMpvFOqLZ5VTQQuT5gkKfzgXoI37WxiF
	 XVvYUTwHKNj8C75vrnXrbnvkq43Pzy+d7vpN4S6cojnlDmT/shZHPh/UbxRyQfD/dNAIp
	 F3/esTqhUm5P/BGy1p/OoD4rTWYW1y3eGPpvGr8duTMl4/jruaebpHLJyEjtxg9vpKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Cc:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Q6x8Gm1x8HEzYHPUyPAmhzN8hA8xMiywK6ZimX4paP4=;
	b=E4tyxvpPnLytrP/FTLplxStTkDW3UEtmh0Ck0lR1JxNvv2o2G/6vlYrWYhDX0MV892Se
	 6GToJuObuvqscvQzIVCt/igqtjnZFRdo1F5O2cLbYVhWPU05iIGX6DzF4MBsV5swmpWzK
	 51/mQVSQG2MucUDCx/f/f55hzVnaNRKxkx5Mn9nQcglJ7D51j7E9x9NVMnEigbzG6kL96
	 neb1cJRjsUbTtIHRK0DfuhelYQ14wv05yp5e8ebyvcBrkNwaeS//66FMn9SSp6rsTvstD
	 eiAqE27gmDWr6meWciSVXO3W7GTg/g4h4MutrEufvRc45PbHG88UlQsNrDpnUu3uhnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kiJC9TU4;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189AE606A334
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 23:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 189AE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kiJC9TU4
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3be058bbc73so2002011fa.1
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 15:10:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797894651; x=1798499451; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :cc:subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q6x8Gm1x8HEzYHPUyPAmhzN8hA8xMiywK6ZimX4paP4=;
        b=kiJC9TU4U8l5X12PPh9xgu8Lw28NA/aNo1UUh5XoXgqTo8Jcb8ZORylUMhrbcBYEIw
         GzKdbTSJxqqpeLemGSzemYkfpBlviKx0hHwLeU00JTlIozhNEZ9pqHLFD6NXasue1we5
         /R4qKNWCnfx94RKaVZNgIdT64phdzkOdqlJkjh9kwgUYNjEpdMupKyxwfZBNyqNjR4YB
         F8ewgi4Y0A9r5jZPMaYoONmNiTWUNXhB2KeSgAd/1cKXP1CKGJLWQQEeuUKuFO0XdwrR
         yafHfA6jdB5gk48ojHyls1E+CeKRbL2xBmMEX97kMnsB9RgbPbkpOQI8p5G0Ad8MkqWS
         6/yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894651; x=1798499451;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :cc:subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q6x8Gm1x8HEzYHPUyPAmhzN8hA8xMiywK6ZimX4paP4=;
        b=jRuf0pZRxs6wQRey+0k9/iAbgWoEsLC0R8lglcLPZvmBX4/LRmzIkuE+lMWpTjIFUQ
         93EnGh8SASQnpGBUDYuL8aBpIID+CjgG3G1mzyk1Ci+5rvLQg4IrJJjv8YrvZGEV3tcw
         ft8U3lwdJq22eot230kJ8Dba/mheqDy+wFWViWoeYCb/0gmfIH9SubfGu3qPjj+QFXlY
         O4e4WvzyQ/RtlW2ppevCMLyKuHzgngk4SnW4v3iSyPIihmzD7ZO5P4iOlQrtpfJBtpAF
         3L9uL38AnViiOSq7tUtwkWvPEpAFfxXhKO35WfhKhN2Wom6PUdZFTFU7P4R1mU7PVKW6
         6ZjQ==
X-Forwarded-Encrypted: i=1; AL+hErGsfJEfSusGZZ+XIws64R6UNHix/z+beFRtY5EcB8a/pwMWeuyGGPLKD+trR8Q8L9kbdFkwuURMLg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE0jaO4cOftdNZd2jnsuPer8HuLFtLUv04UJoSMRXlPDfFBBcAo
	gMyISVDaV/mepnf908AwFSRSFP3IJSrHV3b4Bbu1oeZhCakmloUAEeW2
X-Gm-Gg: AZFdTZc9o8D63vBB0w4fXWXgk5Bl9iZGYwXNK2RUweT+hGTQANzNkM/TJPTi0sJ8QZ6
	bKJgibhyETD1/d//s9ajkGQJOk0So60eCFBnYshwi7TRmDQrKbcGw+hP1vcOBEBB9xKnkaNkqor
	HD+pODfFcYvilvP1S/8PcNMoWQAb9QMzfnVFdLBTIHwuBJ18tjQVhKD5lB+gu+4BPdl24+kJEYW
	u0qa7Kwk5oQgA1qsMMlM3SxClCuya3s4zShRTT+4FIvLnwOQjcGMiP9uhAlKN8uZbp7rJauHZut
	4CayC4rb1eQAwKWUyy21f1ex0SsS4v6pRu/vrsw7ll482gMMwiKCiumu/lgIxcIoH635vL2OTwi
	EOWC5UTyG3R1FV4zFEzTPmZVilhLWtvEfg/Dzvijn6xME/K8tLx7hD9+XHMvh5PhyP8pkAIBWKM
	UCqKxptr1+BuhohsJxeUTgpRwIWB1jQLn4ZOa19MiYd0YLew0U2vxdBet8JTp8kkpMn22ZEKef4
	/+MfGCNdYnAyopt576uqklGCbNN08EsvJcPjtLPfJCmW9CR05P/8THs4ffNGsr33Tn2KD5glziY
	DdxNa6j3IEGk0cm1NNlZuDUaiqXcbss6fxGHSQwmvkDfJOaxz0I20QilsOzZEREZ6fiilG25sRT
	N3/UFfg==
X-Received: by 2002:a05:651c:a110:20b0:3a9:db75:823b with SMTP id 38308e7fff4ca-3c253f37c68mr348901fa.17.1797894650935;
        Mon, 21 Dec 2026 15:10:50 -0800 (PST)
Received: from [127.0.1.1] (177-35-53-37.pool.ukrtel.net. [37.53.35.177])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258bcsm20547371fa.2.2026.12.21.15.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:10:50 -0800 (PST)
From: Oleksii Voronov <alex0plays007@gmail.com>
To: rafael@kernel.org
Subject: [PATCH] PM: sleep: Fix deadlock on devices added after dpm_prepare()
Cc: lenb@kernel.org, pavel@kernel.org, gregkh@linuxfoundation.org, dakr@kernel.org, johan@kernel.org, xujiakai24@mails.ucas.ac.cn, sashal@kernel.org, mdawid@gmail.com, flo@geekplace.eu, matthew.leach@collabora.com, linux-pm@vger.kernel.org, driver-core@lists.linux.dev, regressions@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Tue, 22 Dec 2026 01:10:22 +0200
Message-ID: <179789462207.15228.13611865095687990943@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hibernation hangs hard if a USB device is connected while the image
memory is being preallocated. The last messages on the console are:

  PM: hibernation: Preallocating image memory
  usb 1-2: new full-speed USB device number 5 using xhci_hcd
  usb 1-2: PM: parent usb1 should not be sleeping
  PM: hibernation: Allocated 4799091 pages for snapshot
  Freezing remaining freezable tasks completed (elapsed 0.001 seconds)
  printk: Suspending console(s) (use no_console_suspend to debug)

Nothing is reported afterwards, because the hung task detector is
disabled during hibernation.

Commit 3855941f1e40 ("PM: sleep: Use complete() in
device_pm_sleep_init()") made the initial state of power.completion
satisfy only one waiter, on the grounds that dpm_clear_async_state()
reinitializes it before every transition. This is not the case for
devices added after dpm_prepare(). They are put on dpm_list, while the
suspend phases only walk the lists of devices that have been prepared, so
their completion is neither reinitialized nor completed. The parent waits
for all of its children in each phase: it consumes the only token in
dpm_suspend() and then blocks forever in dpm_suspend_late().

This used to be hard to hit, but since commit 783c81098445 ("PM:
hibernate: call preallocate_image() after freeze prepare") and commit
41112a787f91 ("PM: hibernate: Freeze kernel threads after image
preallocation") the image memory is preallocated after dpm_prepare() and
with kernel threads still running. That takes about 3 seconds on the
affected machine, during which the USB hub workqueue can add devices.

Call complete_all() from device_pm_add(), so that nobody blocks on a
device which is not handled by the transition in progress. The next
transition reinitializes the completion as usual. Unlike
device_pm_sleep_init(), device_pm_add() acquires a mutex, so it is never
called from atomic context, and the issue addressed by commit
3855941f1e40 does not come back.

The root cause analysis, the fix and this changelog were produced with
the help of an AI assistant (Claude Code). The reproduction and the
testing were done by hand on real hardware.

Fixes: 3855941f1e40 ("PM: sleep: Use complete() in device_pm_sleep_init()")
Link: https://lore.kernel.org/all/20260829094750.574649-1-mdawid@gmail.com/
Cc: stable@vger.kernel.org # 6.18+
Signed-off-by: Oleksii Voronov <alex0plays007@gmail.com>
---
How to reproduce: write "test_resume" to /sys/power/disk, start hibernation
and replug any USB device while "Preallocating image memory" is the last
message (visible with netconsole). Test results, counting only the attempts
in which the device was disconnected and connected again in that window:

  v7.4                                                  1 of 1 hung
  v7.3.9 (1 vanilla, 4 with the CachyOS patches)        5 of 5 hung
  v7.4 + this patch                                     0 of 6 hung
  v7.3.9 (distribution build), /sys/power/pm_async = 0  0 of 3 hung
  v7.3.9, 41112a787f91 and 783c81098445 reverted        0 of 9 hung
  v6.18.68 (distribution build)                         0 of 6 hung

Two of the v7.3.9 hangs were not provoked: a USB UPS (0665:5161) dropped off
the bus and came back by itself while the machine was hibernating.

I could not get a stack trace of the blocked task, so the place where it
blocks is derived from the code and from the effect of the patch.

The link above is a report of the same commit breaking s2idle on 6.12.y. It
was reverted from 6.12.y and older, but 6.18 and newer still have it.

 drivers/base/power/main.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/base/power/main.c b/drivers/base/power/main.c
index 88a31e09e..5d6ce0d0f 100644
--- a/drivers/base/power/main.c
+++ b/drivers/base/power/main.c
@@ -153,6 +153,11 @@ void device_pm_add(struct device *dev)
 	pr_debug("Adding info for %s:%s\n",
 		 dev->bus ? dev->bus->name : "No Bus", dev_name(dev));
 	device_pm_check_callbacks(dev);
+	/*
+	 * A device added after dpm_prepare() is not handled by the transition
+	 * in progress, but its parent may still wait for it in every phase.
+	 */
+	complete_all(&dev->power.completion);
 	mutex_lock(&dpm_list_mtx);
 	if (dev->parent && dev->parent->power.is_prepared)
 		dev_warn(dev, "parent %s should not be sleeping\n",

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1

