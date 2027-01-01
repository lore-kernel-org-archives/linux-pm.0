Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.6.4.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818552;
	b=0h35gXfGtl4XVYZaehvIUgH2ZJsRtBkBUBCf+Mxv/uE9X9VIPAft9npr9+YtCSjv154g
	 VyjrLKty9+tAoyjCJeZ4QjRGcU7riWVvSx3Qoi54NTnjcdRD0P7JM51RhIdEoTdYJnqn1
	 Per1cuOmyJbWLnZSraSe3X+GR7oAjCK/lWss+1PxkX72zXuW0aS7LEGFmhfSPsvzR6tow
	 vqGY6sxFZK+P3usjM2sEk39bGF6RoMAT9lT2rG2AfsoF2TVh53ZXKomX6DfdKy+bo4tAt
	 HJsQXdx2bXVWKrys19MpWaL0Wy32rCrc9Uq4cM0wqAuJwF24tJ2c42hyni1sw6UVTPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818552;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=6kuYMIxyVG4cBAaH+rD08Eh7IVDKD2jXLSfifJwlMX0=;
	b=kPt8IF6dBprqpWOD9+eLxSvuhwT1b0dnGolhUXQ3VoBIgplV/1K1DfjBVibJwVlTI633
	 7drrImkzYHwalvVH8YbTGeYxUeKw/jH48KauBeHiB9dVS7tt842FwJQln1/UsPYpz1HTw
	 +Q5QsR/IH9sVs1iTrhxS6n0ExC29XxgjvG0M5t5NcIdYCYTAB2+T+DnPviG+42Bi1cziD
	 uBvlh3GgQuLcwify5f3zibjyVBb8Y7VHfMVRQatmxMyLnmZpyILJXkHjNpLqecinOXaDv
	 OmJXzorQAZzstI/M3NybkF1pTvPz7PytyfSKqnwwn55y853dpEYGhtnPN1XNPtZjfrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=i5S0lcGU;
	arc=none smtp.remote-ip=101.6.4.70
Received: from tsinghua.edu.cn (smtp46.tsinghua.edu.cn [101.6.4.70])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0EDB2606A698;
	Fri,  1 Jan 2027 15:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EDB2606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=i5S0lcGU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=6kuYMIxyVG4cBAaH+rD08Eh7IVDKD2jXLS
	fifJwlMX0=; b=i5S0lcGUNO8TJb++f2jmLq0PpHcNa8p/vwl0IM39YiKb6oroTo
	zTRuxWa8WVgQWiR1ggDP7Un3IASW1q/L3qzqzanTcAVFjm8MKP1hBAAo/GlfSc2Q
	jRLrCvRMqLmeylDawXWSfgl615heLQaH6hpjlBsuNkFmAWdlNjMMwPk5M=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQAHjbjiyjdrvW1kAA--.62709S2;
	Fri, 01 Jan 2027 23:48:50 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Frank Li <Frank.Li@oss.nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	Amit Kucheria <amitk@kernel.org>,
	Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] thermal/drivers/imx: tz->lock deadlock when disabling alarm IRQ in imx_change_mode()
Date: Fri,  1 Jan 2027 23:48:49 +0800
Message-ID: <20270101154849.6278-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:yAQGZQAHjbjiyjdrvW1kAA--.62709S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Kw4fCFW3Wr1fuF1rtF1DKFg_yoW8tw1Dp3
	y3W3sayrWkXFsru3W8Cr48GFWqqr4jkay8Xr18Gw1fWw4Yk34fXFyFyF48tFy0kry3Ja12
	yFy5tr9YyF1DAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBEb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUtVWrXw
	Av7VC2z280aVAFwI0_Gr0_Cr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	M4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43MxkIecxEwVAFwVW5Ww
	CF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j
	6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64
	vIr41lIxAIcVC0I7IYx2IY67AKxVW8JVW5JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr1j
	6F4UJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIx
	AIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07b7sjbUUUUU
	=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAQETCWs204CAZQACsz

Hi maintainers,

A static concurrency/deadlock analysis tool flagged a potential deadlock
in drivers/thermal/imx_thermal.c (inspected on mainline commit
ec4bfec84a86), which we confirmed by manual inspection and reproduced in
QEMU. Because coordinating alarm IRQ synchronization touches hardirq,
threaded IRQ, mode changes, runtime PM, system suspend, and driver
removal without physical i.MX hardware available for testing, we are
reporting the issue first for your guidance.

Root Cause & Locking Cycle
--------------------------
Since commit 7f4957be0d5b ("thermal: Use mode helpers in drivers"),
thermal_zone_device_set_mode() holds tz->lock across the driver's
.change_mode callback (reachable via sysfs mode_store() and
imx_thermal_suspend() -> thermal_zone_device_disable()).

When switching to THERMAL_DEVICE_DISABLED, imx_change_mode() calls
disable_irq(data->irq), which waits in synchronize_irq(data->irq) for
any active threaded handler to complete. Concurrently,
imx_thermal_alarm_irq_thread() calls thermal_zone_device_update(),
which acquires tz->lock:

  thermal_zone_device_set_mode() [holds tz->lock]
    -> imx_change_mode(THERMAL_DEVICE_DISABLED)
      -> disable_irq(data->irq)
        -> synchronize_irq(data->irq) [waits for IRQ thread]

  imx_thermal_alarm_irq_thread() [threaded IRQ]
    -> thermal_zone_device_update(data->tz, ...)
      -> guard(thermal_zone)(tz) [blocks on tz->lock]

Controlled QEMU Observation
---------------------------
In a 5-vCPU x86_64 SMP QEMU VM (CONFIG_PROVE_LOCKING=y) on ec4bfec84a86,
an out-of-tree module raced thermal_zone_device_disable() against
imx_thermal_alarm_irq_thread(). Both tasks blocked in mutual wait across
our 4.5s watchdog window and produced blocked-task stack traces. No
physical NXP i.MX hardware was tested.

Design Question
---------------
Would the maintainers prefer switching imx_change_mode() to
disable_irq_nosync() with a lock serializing data->irq_enabled against
the primary hardirq handler imx_thermal_alarm_irq() (plus explicit
synchronize_irq() / disable_irq() outside tz->lock in suspend and
remove), or a different IRQ/PM lifecycle split?

Best regards,
Pei Wang

