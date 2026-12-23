Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014370;
	b=0CMsuqcF2YsCoQYgiHbkwqDwoK8iXwgWO9X+Duls5OEkMSm3nALlWbZEK5C0OIyK6/Le
	 arfUNIpaEqUbgdSREcXDdpeh1W9pmDxVeBBTvNKvWynEajtT1/lEsiOPghMs0BwqibMg8
	 XRtTCW0Rfql2Qp4HaPxnApXJgOifk0uC7VrFZoyKSbNCtEf0eHzMYN0QdZZ26sZtbWNdw
	 bAfZ122EkCgtNiGboagBEtanrsKsB5WEFjKFm9/Hn70WyOsP51EVuMiot7wCNQTufHBYs
	 4/a/46PJx9fZm0YnB4Vyc0vUlAstKanDssiW03Sd2/Tc197EDzJgdCa2betUzxrr3fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1BJasgAUs/tJ3SNra8kp1qN7FAzeXHFi6obk7uA5YBg=;
	b=jQY5F1/4yAk3dBmTdCDbcUJGOYr9E3NmsHDpNkDvE4gZQ64upMuRNO9KqsB2K5oI09nP
	 mAxfxKR9tnw0blnJLj/cfLfm7cT1YwR282flHhbPHEfU73Oy1dOozD1ujAJ9lBoOEu55L
	 GA4s5nTWB8JqsB8iqU39y6Gw7Vw89VYLKOLBK0syyP21PtBU9NwEseHwXK8RSckyk9M7c
	 hB2QX+1jTyUEeAEUxjz8WGmJmwY+onbO+lH63UVlOkjRBcAd3Rjzwi+ZcnzghvTJdRGd7
	 cJVcyH7Iy17ngLeDd7SCtAJxElhvUWAUCE8sW2pjhQ0l4wOWesr64RRzEzNaX5KOAlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=iaBy8SBD;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D521606A336
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 08:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D521606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=iaBy8SBD
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a2a394335so2156932eec.1
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 00:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798014368; x=1798619168; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1BJasgAUs/tJ3SNra8kp1qN7FAzeXHFi6obk7uA5YBg=;
        b=iaBy8SBDMVLY3Ca2wCvjufUvk3m5QxpPdiM7OkF48ncr29FB6x2G9W91uY2U5fskX4
         abxL3pcyyoq1qzZbh24YZyLOhnpFjoZtc7HQdG4kylwtK9aeDmr7kQuhWiSPE+Znfm15
         sKBbAtnuIh5CljOLGQQuK99dbXpsQ4g1Vm2Zlavgvk1vb/TCgk5uwJJFwUykw5I2J9NV
         a9JopaL4M+qbMxqUBSpZ/FrHbMmkXxYiilCLRSkjcGAtAm6/I8MAz9zON0aK5V/w6wbL
         AX+EbJcvcNTkF5zDETN/tMq+pyUcgNqL8P8xSv30Oq54ZgDOrROzKtXRTceMb2jUmuYJ
         wp7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798014368; x=1798619168;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1BJasgAUs/tJ3SNra8kp1qN7FAzeXHFi6obk7uA5YBg=;
        b=UMYuAXd+otP+XSQx3nSdoBDcE89AQhcWDqZ+6qXT6fcKaT76TyyAvi+UqbNn/htZZp
         W0TirBQM7TJgHgSywJbYb43NtcmSA+TPb/yEFxam0KTcbSAAa+FH7rbVrkVzvUQncIqm
         u9RSnTdRxCI3FKu+mwUCVGFhV5F8GhKOBsz0CKKzdfB0WBSLwRHSvX8inuybw8Qp7Lnb
         jPyxkuyW5BpInWhonVk16idvB6AcpJD0z8dr5lrnp/72tWQckUjEbGmDUNcwcmc+OHz2
         5wiRLR3j2v0gwlAC23h0XFjV8wsV/K9KWsTYWdVk3ebED7HF8XDcQjfedOjhWlPxe1m9
         b0fg==
X-Forwarded-Encrypted: i=1; AL+hErEtzjTggI7V/mJLye8m95apkfYjyOCrb7KifTVEApnTDBLEaLmXAsxEcbxZv4zWBUXzyFPBSR+3DQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFeBf/ihXvXag6kVe8z+Ht/CZIO2YbCJWQ5fMKuStVEfm7iXQZK
	j0QWhmBTdtkjbLR70DaywjHraPVFNeG4V8l2IyPBDXw7luU3tJ5lNs28tQ384eVl5JI=
X-Gm-Gg: AZFdTZfxOXTt6CkYwR9lte8KknoMt2tF2Uoiko4mxvTG0n4K3y4NpN7XZ8X5xJZa6pk
	guLTwvydY0ywq494LqBa3U2ybLDdRuUi7GwQjJLzQb8JPQQNMswUF5CBEMMTFjciAAxchmHdfWN
	kaN+LpiiF5ryt9qnjMqG7m99uIr3pJBLfrWxoBh3Vt7rZ8/TbEN6WZjMfvkDgrsqy5ba2vZzo/a
	l7L7ZpMUQHBasNJYYuew6fmKZdoW4rOTux//7oEvm2NyvEFk6SYEFI/q2alWFJolVgB7QB8NmkK
	UpZ+QQAfFVxItEKJ6aNJT8ulJqHUMGKSw8Gn1No0FBvwgZ91cMGMNzAcvaRi+Ujsyhj/7lqxke9
	uhd1yiXTtx2fufP5eqmU4ODBom+n3souvCFGnowsnS3YddBD7v7BBHaV9J6sh81BG8FVK8VsjJa
	lXqQ6oxfT2cyLqE5ABFUd82oz7PorpYHwcNCw5oRr7jHCcwzwXfWRn1+t95yvsUPWsnXKUwPafS
	YIA7HIW+quJ7SZlP4cynebOtRKU3/DlHHnWlIb8ynC/cVDD+CtZwYEeCj8X/nwe2dIDvmroWab6
	f4X1CRPl7gylSjjCc7Ht8FKDJFnABsDjjghBwKmdKGVtb8w4c+3qfzMkoxrADRmhnQ+FIhaxC/o
	x3tSGfMsYVfn9wcb8KSi5MroHiYPzZ7IqvFtAxRdPnCOZ9P+lm/z60pyowdELMs0apmpMHVmAEb
	0vOtzR8gYi3WlZ
X-Received: by 2002:a05:7300:372c:b0:38d:74:dbb6 with SMTP id 5a478bee46e88-38d0074de74mr5490203eec.20.1798014367786;
        Wed, 23 Dec 2026 00:26:07 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-d2d-2239-8c34-6647.sta.dodo.net.au. [2403:4800:34cf:9200:d2d:2239:8c34:6647])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm42800310eec.13.2026.12.23.00.26.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 00:26:07 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
	stable@vger.kernel.org
Subject: [PATCH] driver core: Don't reorder deferred devices while probing is blocked
Date: Wed, 23 Dec 2026 19:25:58 +1100
Message-ID: <20261223082558.39991-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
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

deferred_probe_work_func() moves every device it retries to the end of
dpm_list with device_pm_move_to_tail(), together with its children and
consumers, before it calls the probe. During a system sleep transition
probing is blocked, so the probe only returns -EPROBE_DEFER again, but
the move has been done by then.

At that point the devices are not on dpm_list: the PM core has them on
dpm_prepared_list, dpm_suspended_list, dpm_late_early_list or
dpm_noirq_list, depending on how far the transition has got.
device_pm_move_last() takes them off that list. The resume phases and
dpm_complete() walk those lists, so the moved devices get neither their
resume callbacks nor ->complete(), stay marked as prepared and
suspended, and keep the runtime PM reference taken in device_prepare().
Nothing reports it.

The work can run in the middle of a transition because
deferred_probe_timeout_work_func() triggers it from a timer. With
CONFIG_MODULES the default is for it to expire 10 seconds after the
last driver was registered.

With v7.4 in QEMU (powernv9, where the six PCI root ports stay on the
deferred list waiting for a supplier), suspending the devices about 9
seconds after boot with pm_test set to "devices", a pm_test_delay of 15
and initcall_debug:

  PM: suspend entry (s2idle)
  PM: suspend debug: Waiting for 15 second(s).
  probe of 0000:00:00.0 with driver shpchp returned -517 after 17 usecs
  [and the other five]
  pci 0000:00:00.0: deferred probe pending: (reason unknown)
  [and the other five]
  PM: suspend exit

15 devices are then not resumed: the root ports, the NVMe controller,
the network card and the xHCI controller behind them, and the USB and
SCSI devices below that. With deferred_probe_timeout=1, which makes the
timer expire before the suspend, all of them are. Afterwards the NVMe
driver has no interrupts requested, reads from the NVMe and USB disks
hang, the network card does not answer, and a power-off hangs in the
shutdown of the NVMe controller. With this patch all 15 are resumed and
work.

I found this with hibernation, in out-of-tree work for PowerNV: there
the timer expired between the restore of the image and
dpm_resume_noirq(), and 53 of the 378 devices on dpm_noirq_list were
gone from it.

Stop processing the list while probing is blocked. The devices stay on
deferred_probe_active_list, and device_unblock_probing() triggers the
work again once the transition is over. device_block_probing() waits
for the work with wait_for_device_probe() after setting
defer_all_probes, which is what really_probe() already relies on when
it tests the flag.

If the timer expires during a transition, the "deferred probe pending"
warnings are no longer printed at all: the timer work moves every
deferred device to the active list before it prints them, they now stay
there until the transition is over, and the timer does not run again.
The rest of that work, fw_devlink_drivers_done() and
fw_devlink_probing_done(), still runs in the middle of the transition
as before. Keeping that work out of a transition altogether would be a
separate change.

device_link_add() and device_move() can reorder dpm_list too. They are
not reached from a blocked probe and are not changed here.

The reordering was added by the commit below. The flag tested here came
later, with commit 013c074f8642 ("PM / sleep: prohibit devices probing
during suspend/hibernation").

Fixes: 8153584e3fdf ("driver core: Move deferred devices to the end of dpm_list before probing")
Cc: stable@vger.kernel.org
Signed-off-by: Trung Lê <8@tle.id.au>
---
 drivers/base/dd.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 52123251965d..868fb663a997 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -98,6 +98,18 @@ static void deferred_probe_work_func(struct work_struct *work)
 	 */
 	mutex_lock(&deferred_probe_mutex);
 	while (!list_empty(&deferred_probe_active_list)) {
+		/*
+		 * While probing is blocked for a system sleep transition, a
+		 * probe would only be deferred again, and moving the device to
+		 * the end of dpm_list would take it, its children and its
+		 * consumers off the list the PM core has them on at that
+		 * point, so that they would not be resumed. Leave the devices
+		 * on the active list: device_unblock_probing() triggers this
+		 * work again.
+		 */
+		if (defer_all_probes)
+			break;
+
 		private = list_first_entry(&deferred_probe_active_list,
 					typeof(*dev->p), deferred_probe);
 		dev = private->device;

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1

