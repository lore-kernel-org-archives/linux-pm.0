Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818529;
	b=awQYniifrCjsRL4T469VLyLYj2nU6w3zHw8BZMUwTdd31baQr6raT2NfhdyLoHMuWdC1
	 oPDhK6LJgHUX7qfYPfuplJXBmved64cTuDEX1w3lNT56B7D/IVdoPapOyiGpizqL3wnf5
	 FfQbPfQzOzmrkUXlwuQN654FzP6r0jmk50H7/rQqoTAOG9OFxNwyrefG5XKgAqofGCpAE
	 KwdmJUJuCLN+/VP+ld/3qBDRHPhuwIKC5eCwd/840bFk/TdvVG3kUfhMFzGWQT1fYfTUP
	 Qbb3L+DXple1moFSXvArtxZRiytrJ3j/dtGFk80mbtd5XUBYRSnz3U4adasHZBWDdOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818529;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=HFDAxjh4pUfURXBRFRoSBrIrTQP+VbOfAdP3+eQO/5g=;
	b=J8soRXBWpvMPE7/BT9zsnGl/8Y3YUGB6cs13MrXleNq+5aiMB0BrrYDf4Nafse3DcN9R
	 bwThqzDEW/Y7SfqMxNYdzGZbyh9I0cMpj0Nlkqj9oML/HXwCY4NqWeX2A5STaSev3LBE6
	 nuI/+boiqyTQe3dDBz6/TVU7jlFIKL2QtHsOV/NPDjHnykTFQykx2+diw6cvIaarWI33t
	 y3aW/CgffROezVmPMCzNPyFDhuPtTMiP4pzIRWOBuHGXCgLnX6rG2kSigzKxowkRc0yxh
	 VXdo+BemSDCD3O+HSPnnrnHn5HTyxgP/Wm6RL34vnG1UnS97fjaSWwy95k+JoMqzqBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mUxDsCS8;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 158FD606A31F;
	Fri,  1 Jan 2027 15:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 158FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mUxDsCS8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=HFDAxjh4pUfURXBRFRoSBrIrTQP+VbOfAd
	P3+eQO/5g=; b=mUxDsCS82AooVjbUTDfvK5GEbSzDXwx6uhQiPtBlDtlOa4+iKb
	UdrYzUo37kZHzHOSJV5d+/QOaJBD5rHOVSprWODXyQo2fAeNiZRk387lk8wmnu4A
	i9NA2yz/fgQj27U5PrNgSDLoUHq7BwssSA+t41xO+Yk/H/bNfXrko0EFE=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQD3fLjXyjdrpW1kAA--.62889S2;
	Fri, 01 Jan 2027 23:48:39 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [BUG] thermal: int340x: processor_thermal: tz->lock deadlock in sys_set_trip_temp()
Date: Fri,  1 Jan 2027 23:48:37 +0800
Message-ID: <20270101154837.6181-1-wang-p23@mails.tsinghua.edu.cn>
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
X-CM-TRANSID:yAQGZQD3fLjXyjdrpW1kAA--.62889S2
X-Coremail-Antispam: 1UD129KBjvJXoWxAFy8ur4DJry8Gr1rCw45KFg_yoW5XF48pa
	y3Wr9IyrW8XF4rX348ZF48XFWktw1ktrWUZrs7Gr95Gr45Ary3tFyrtF1rAFW8CrZxJa43
	AF1qqrW0yF1DZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9qb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x0
	82IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUAVWUtw
	Av7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48J
	MxkF7I0En4kS14v26r126r1DMxkIecxEwVAFwVW5WwCF04k20xvY0x0EwIxGrwCFx2IqxV
	CFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r10
	6r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxV
	WUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0
	rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r
	4UJbIYCTnIWIevJa73UjIFyTuYvjxUyg10UUUUU
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgMTCWs21LCAZwAAsF

Hi maintainers,

A static concurrency/deadlock analysis tool flagged a remaining AB-BA
deadlock in
drivers/thermal/intel/int340x_thermal/processor_thermal_device_pci.c
(inspected on mainline commit ec4bfec84a86), which we confirmed by
manual code inspection and reproduced in QEMU.

Root Cause & Locking Cycle
--------------------------
Since commit 05eeee2b51b4 ("thermal/core: Protect sysfs accesses to
thermal operations with thermal zone mutex"), trip_point_temp_store()
holds tz->lock via guard(thermal_zone)(tz) across tz->ops.set_trip_temp()
-> sys_set_trip_temp().

Commits 52f04f10b900 ("thermal: intel: int340x: processor_thermal: Fix
deadlock") and a57cc2dbb373 ("thermal: intel: int340x: processor_thermal:
Fix additional deadlock") removed thermal_zone_device_enable() and
thermal_zone_device_disable() from sys_set_trip_temp(), but left
cancel_delayed_work_sync(&pci_info->work) in the temp <= 0 branch while
tz->lock is held. Concurrently, proc_thermal_threshold_work_fn() calls
thermal_zone_device_update(), which acquires tz->lock:

  trip_point_temp_store() [holds tz->lock]
    -> sys_set_trip_temp(temp <= 0)
      -> cancel_delayed_work_sync(&pci_info->work) [waits for work]

  proc_thermal_threshold_work_fn()
    -> thermal_zone_device_update(tzone, THERMAL_TRIP_VIOLATED)
      -> guard(thermal_zone)(tz) [blocks on tz->lock]

Controlled QEMU Observation
---------------------------
In a 5-vCPU x86_64 SMP QEMU VM (CONFIG_PROVE_LOCKING=y) on ec4bfec84a86,
an out-of-tree module raced trip_point_temp_store() (temp <= 0) against
proc_thermal_threshold_work_fn(). Lockdep reported a circular locking
dependency between tz->lock and (work_completion)(&pci_info->work), and
both tasks blocked across our 4.5s watchdog window. No physical Intel
processor thermal PCI hardware was tested.

Design Questions
----------------
Simply switching to non-blocking cancel_delayed_work() raises hardware
and concurrency semantics we cannot validate without real silicon:
1. If proc_thermal_threshold_work_fn() has already started when a trip
   is disabled (temp <= 0), how should its in-flight
   thermal_zone_device_update() and subsequent INT_ENABLE_0 re-enable
   interact with trip disabling and re-enabling?
2. Because PROC_THERMAL_MMIO_THRES_0 and PROC_THERMAL_MMIO_INT_ENABLE_0
   share the same MMIO register (also written in
   proc_thermal_pci_resume()), what synchronization and shared-IRQ
   status clearing behavior is expected across firmware pre-enabled
   boot thresholds, 1-second debouncing, and system resume?

Best regards,
Pei Wang

