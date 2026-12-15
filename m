Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337464;
	b=WGUCQE8sibA2x/PdKP2cmAk+5eFlZFax7Wo4n3urR/lucCUXk6Vk9vLQJIneUpjnOkvf
	 +s9ZpzVtEC7xHyxvcwkNXMaWlz8FvpvJ5qpV+QTM61FT1wodduLoVv0TbQBMx47Zo4xsp
	 z0MyFENEIwdzoFl3KmQQECMT6QRoPHbzEfbLpsyCww7ax8OPRsrVByfwP83BH0ZgORKwX
	 beop3rshKEZHrtRMTYG0WohUUJDp/0MEI/DrxMNkGUeacI/2nFF5QWGrNfwAmLT/1V/oA
	 90a5I4JZXH7nR1dj0YaVhdd/ki+crRYyvziYzqxSzr6d/ZJc0AgDMCgGo9tAcJzo9/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337464;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-ID:X-MBO-RS-META;
	bh=jJtB5JrOGEL0VCn6/DiVLR8/u/jJO3NZ64tt+OjckQM=;
	b=4frE01c/Ehx/qAHSM7BqtgXJ70xymC5DsX3KKrsnxv3KE958CvnveVxTQPiYO7JkXU2K
	 g28occ5G0uslEb3lne0jLiKB6mb/rLCE2kdtWFBKpWPp1fe9YhQZ6K7z/nmzOEZqmBDNj
	 zvUnWIb+FQXmP1hgXXOys3KioUNbhkiyjdSVisDvf4WY5FDNdsQsRVKN5joZqkX3nvT5B
	 SNXLyegm3fizqxVEA/UldNwUvjcbBnGgIlyEbXnebZ/uYOFiA7ZNYgShsPO3p1MB6VAnN
	 RYYHsIxcZixj+d2hWdTCvNWRbB5rZEDyzHO2B0Ghovbbl43NjfNUKpEiJ9RlXqlQMjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=HyfMGSoN;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31564606A324
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 12:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31564606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=HyfMGSoN
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jpbnw1BGczMlsr;
	Tue, 15 Dec 2026 13:24:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797337460;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=jJtB5JrOGEL0VCn6/DiVLR8/u/jJO3NZ64tt+OjckQM=;
	b=HyfMGSoNxeohE8pN+OWQBG5DbygIj4a3ekrsa9joFcIUMQWSMmS102GIJfMNC1mmwJEVTJ
	k4hHlrgKu0ngJJqmuGhUq/zhUhCcHa5FIUtjIhA6J8YpnPOghKXjbZFyV5isGpy9VZDX7g
	BXiubMvuD41E90KvWnRjvOmhXSli8WZ8xah5em7P9XlfM+gFlg4vXWuhxBeJva/WcmxUpb
	Wowp1wGlbu9GptPEAHJJnZYjuHW3z8Rphvj/Dzz5WU3Ef+bEX4e5fauNSMYI9T8xSn9Xx+
	1U+Cay3BUy6LwYCPo6q9t+Td1Ob3elMNptCh5dLsOXbvCxA3ap0b5f6EbIpW1g==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Subject: [PATCH 0/3] cpufreq: Sync initial OPPs for clusters sharing a
 regulator
Date: Tue, 15 Dec 2026 20:23:58 +0800
Message-Id: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAF4xIWsC/yXM0Q6CMAyF4VchvbYJHVCjr2K40NFhNUHshJgse
 3eGXn45OX+CKKYS4VwlMFk16msqoEMF/n6dRkEdisHVjslRh09CPy/B5I1Bv7gesUXzjE0XuG0
 o8IkHKO/ZpOy/8qX/Oy63h/jPnoOcNyehmid7AAAA
X-Change-ID: 20261215-k1-cpufreq-fix-v7-4-rc6-35f6431f696d
To: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Shuwei Wu <shuwei.wu@mailbox.org>, Aurelien Jarno <aurelien@aurel32.net>
Cc: linux-pm@vger.kernel.org, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797337453; l=2129;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=Ny1v1rSj3yvIP939ODnC77znHS0MbIPMfzPx/s1Ccvw=;
 b=CUffH7j7q0nOLKe/9RpZaQLWh0Cq7RW8CtGfJ2oWXfe7iXjhJmhxCLXzNivHa45HkTPjca5xl
 Feq958jelN+CE9g0HPZWl2cfsszSvTiZ+myf68m6JckGmizKFV6cvlC
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-ID: 1859efe73fc61ece44c
X-MBO-RS-META: szxbnb6h8z6ht8czga4yqnkqzoo6cusg

On SpacemiT K1 SoC, both CPU clusters boot at 1.6 GHz and share BUCK1.
If one cluster scales down before the other has voted for its boot
voltage, BUCK1 can drop to 950 mV while the other cluster still
needs 1050 mV.

In cpufreq-dt, apply the initial OPP for each policy before registering
the policy with the cpufreq core. Only K1 enables this behavior.

Tested on an Orange Pi RV2 running Linux v7.4-rc6 with Debian 13
userland.

Reproducer: on a fresh boot with the performance governor, before either
policy changes frequency:

  echo powersave > /sys/devices/system/cpu/cpufreq/policy0/scaling_governor
  for cpu in 4 5 6 7; do
      taskset -c "$cpu" timeout 60 yes > /dev/null &
  done
  wait

Without the fix, policy0 drops to 614.4 MHz while policy4 stays at
1.6 GHz, and BUCK1 falls from 1050 mV to 950 mV:

  buck1      2  2  0  unknown   950mV  0mA  500mV  1050mV
     cpu4-cpu   0                      0mA    0mV     0mV
     cpu0-cpu   1                      0mA  950mV  1050mV

Loading CPUs 4-7 then triggers a kernel panic:

  [  108.712410] bash[318]: unhandled signal 11 ...
  [  108.802763] Unable to handle kernel paging request ...
  [  108.869033] CPU: 6 UID: 0 PID: 322 Comm: yes ...
  [  108.987345] Kernel panic - not syncing: Fatal exception in interrupt

With the patches, both policies requested 1050 mV at boot before either
had changed frequency.

---
Shuwei Wu (3):
      OPP: Add dev_pm_opp_sync() to apply the current OPP
      cpufreq: dt: Support initial OPP synchronization
      cpufreq: dt-platdev: Sync initial OPPs on SpacemiT K1 SoC

 drivers/cpufreq/cpufreq-dt-platdev.c |  5 ++++-
 drivers/cpufreq/cpufreq-dt.c         | 13 +++++++++++++
 drivers/cpufreq/cpufreq-dt.h         |  1 +
 drivers/opp/core.c                   | 34 ++++++++++++++++++++++++++++++++++
 include/linux/pm_opp.h               |  6 ++++++
 5 files changed, 58 insertions(+), 1 deletion(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261215-k1-cpufreq-fix-v7-4-rc6-35f6431f696d

Best regards,
--  
Shuwei Wu <shuwei.wu@mailbox.org>

