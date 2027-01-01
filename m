Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818511;
	b=42EOVc6jFpiaDrgnmwez1q3dnBS2vMB/9PxhwSHcD6UYXyFazRfwOmrJxRfLku6RknzK
	 tI24NAuhRwzpo0/SRG3+jvUtQsq1IqHY3c6XcI5u8JO14oLrDW1EKozg/sMx92Yb/VioS
	 N1Q3EtMvBYFL5wbdMX//HEBxPc6TN83d7LodUDhBkPEk4Xh1xYtL6T3PqBhEI0LT7SCsh
	 cCyuzhxkHrSKy6hrJ+7yfFC337vl9RuP6VIQx+7LFeeRcMoHoD1bgoJ6aA4S+ZB/JgXpI
	 M1tmEbT0j5xsenPP18JKnadah6i06oiZlIWgMbEWl709q8IQINNRcYVmFZ1yDT2180w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818511;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=lHfvcVpaRo8PaQMtG9mmhe2uhxE1hJpPl4XyzEP++oY=;
	b=tqF/YQfrq8IACR24XA1+Ol4M8zapJzTXij1bI+cd8pwBsc/oCpLi/9ccsHWBTjUTGknM
	 ddF5DvyYCKJ0dsn0NEx+tNbwhU8x24jHMgDyH1yBpzqHbRBoA1Fdm/XmHq6Ra6MsSDVgr
	 7/ZviA8WjFlQupf6MdWvWmSqQ5zyWZtaYDqBRmMrnr22oMXGH9l5OKLtV4Kl2ZJP2mhiy
	 M9ajWSepXlpa+OO5YQGxBJZwSurcxJS0PnEYs7SA+xPVOnW16Xjx+wyiy9XNJw1Dor0Z+
	 ekM4bUeTIpJcgBcfWC0VFAx1i/QHoTxNIMBE29OjuyEEsics0cbQDXNdv9STRV6gGoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mails.tsinghua.edu.cn;
	spf=pass smtp.mailfrom=mails.tsinghua.edu.cn;
	dkim=pass header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=KTwK5adr;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8F0C8606A685;
	Fri,  1 Jan 2027 15:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F0C8606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mails.tsinghua.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mails.tsinghua.edu.cn header.i=@mails.tsinghua.edu.cn header.a=rsa-sha256 header.s=dkim header.b=KTwK5adr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mails.tsinghua.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=lHfvcVpaRo8PaQMtG9mmhe2uhxE1hJpPl4
	XyzEP++oY=; b=KTwK5adrUQ3HWTUrH+UAKFPyo1G1C6VwkS1C8UBP2XhQzYb6fp
	h1i3SoZaXn12dKKnxzxORSvR5yTpk4j8CINE2hmeHO7jjsWSCYYYhOSvoogwqV34
	Kdw/IJvIFRqttCalksezFpvtgGoH63E59lvq8QaclHMEkDEFJPPAw1/C4=
Received: from localhost.localdomain (unknown [59.66.217.214])
	by web2 (Coremail) with UTF8SMTPA id yQQGZQBnxbrKyjdrCj41AA--.14636S2;
	Fri, 01 Jan 2027 23:48:26 +0800 (CST)
From: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
To: Sasha Levin <sashal@kernel.org>,
	Sebastian Reichel <sre@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] power: supply: lenovo_yoga_c630_battery: fix deadlock on unit change
Date: Fri,  1 Jan 2027 23:48:26 +0800
Message-ID: <20270101154826.6112-1-wang-p23@mails.tsinghua.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231211241.900903-2-sashal@kernel.org>
References: <20261231211241.900903-1-sashal@kernel.org> <20261231211241.900903-2-sashal@kernel.org>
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
X-CM-TRANSID:yQQGZQBnxbrKyjdrCj41AA--.14636S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Kw45Jw4UKFWUJr43Kry7GFg_yoW8Kw1fpa
	90grs8tw1kJFs3X3yDu3WxZryj93Z3JFyakry7Gry3Z3yag3W7KF47tayrZFyDArs3Ar42
	k3Z5K393uFWakrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Sb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6ryrMxAIw28IcxkI7VAKI48JMxC20s026x
	CaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_
	JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r
	1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG
	6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr
	1UYxBIdaVFxhVjvjDU0xZFpf9x07bruciUUUUU=
X-CM-SenderInfo: 5zdqwgrsstqzpdlo2hxwvl0wxkxdhvlgxou0/1tbiAgITCWs21LB0lwAGsG

On Thu, Dec 31, 2026 at 04:12:37PM -0500, Sasha Levin wrote:
> When the EC reports the capacity of the battery in another unit, the
> driver unregisters the battery supply and registers it again with
> ecbat->lock held. power_supply_unregister() waits for the tasks that
> are reading a property of the supply, and they wait for ecbat->lock in
> yoga_c630_psy_bat_get_property().

Hi Sasha, Sebastian, and all,

A static concurrency/deadlock analysis tool independently flagged this
same ecbat->lock vs psy->epc_sem (power_supply_unregister()) lock
inversion in drivers/power/supply/lenovo_yoga_c630_battery.c (inspected
on mainline commit ec4bfec84a86).

These observations are from the unpatched kernel at ec4bfec84a86.
We have not tested patch 1/4 and do not have a physical Yoga C630.

Using an out-of-tree simulated I2C/SMBus EC at 0-0070 and userspace
sysfs reads in a 5-vCPU x86_64 SMP QEMU VM (CONFIG_PROVE_LOCKING=y,
zero kprobe delays), we tested three register sequences against
unmodified yoga-c630-ec and lenovo_yoga_c630_battery:

- Control run (battery present at boot, 0xda=1, fixed mA unit
  0xc0=0x02 throughout): during probe, power_supply_changed_work()
  emitted a lockdep circular locking warning against the
  ecbat->lock -> psy->epc_sem order established in
  yoga_c630_psy_probe(); subsequent 200 userspace sysfs property reads
  and 12 EC notifications completed without entering
  power_supply_unregister() or blocking, with unit_mA unchanged
  throughout.
- Simulated battery arrival with fixed mA unit (0xda=0 at boot so
  bat_psy initially registers with the default mWh descriptor, then
  0xda transitions 0 -> 1 with constant 0xc0=0x02 and EC IRQ 0x25
  fires concurrently with userspace sysfs reads): irq/*-yoga_c63
  blocked in power_supply_unregister() -> down_write(&psy->epc_sem)
  while the userspace reader blocked in
  yoga_c630_psy_bat_get_property() -> mutex_lock(&ecbat->lock),
  triggering kernel hung-task warnings.
- Simulated transient 0xff SMBus read on 0xc0 during
  LENOVO_EC_EVENT_BAT_INFO on an already-present mWh battery: likewise
  entered power_supply_unregister() under ecbat->lock and blocked
  against concurrent sysfs reads.

(Because no physical Yoga C630 laptop was tested, we cannot confirm
which of these EC sequences occur on real firmware.)

Best regards,
Pei Wang

