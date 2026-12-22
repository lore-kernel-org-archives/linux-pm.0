Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942328;
	b=R6rS2YtPBqkCldl5dRTbNIg2yCg4dbvwQqgxg6SkxkStc4GBFYruEYAfxYbp0zR23WG6
	 61eyrPx3i2bTWxo1UUTLqclLaH3/Lfmk+myK1Oz9qUtoXqgVPKkSXz+oDSNVRWqnvr4QS
	 lGhicyt+VOoql0E9j7n0vwjUpM/62FvIqrSb3dN5IUiBSilyqwPN3eFWwgtz62KxdtjIn
	 0aoqqZdEpAwMt2mHKS1CZnTBZtQbt7MZzF4Sb/pie+lT9kUl4fHgf4ugR6Q7Zr+121aW4
	 5luPSIH6DbFAkMLBG06Xqs/CEJrxOGM4jtNm0Q0YrzS3QpSEOvscAYX5ERFcIRN7Xgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942328;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=bvjQ1z1ULZBYJePt3lqZz2yaa2HTSKCvEqjr2QcjdoM=;
	b=FrhkWwC8roJINF4GXoDqNXqqfLJSHRPST6K7ZPcYAhWb7R9e7AOwdm8K+HWl9G17hgaW
	 vGtlFdRzgFyDBMwxH0+xugAg+1muaS88lD4/jswS82UzoRnS+CMoTWHmi0ppJXwxERgYw
	 354Ubwc03vT1hBc+E4s/Z4wjt8KkTFtj4zLk0g9bfIpmHLNqBJZtc4h8aJLpD0gOf+R4n
	 A6WkCkhCl1UFnga/kPHhvnWpuiiSbU3t458lg6BBL8OO+LJ7WDT7Ou3C6QJ9LoLu61/im
	 YtbhTzeP/pcVJaXGgcxGUMWmSkJW11qTvPcQXQnEhSlkPRNpStjbimCTZquCQ8uk8ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=WjW8iH9u;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C08606A333;
	Tue, 22 Dec 2026 12:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C08606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=WjW8iH9u
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71d932c11;
	Tue, 22 Dec 2026 20:25:20 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: lee@kernel.org,
	sre@kernel.org
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2 0/4] mfd: Release PMIC IRQ domains on teardown
Date: Tue, 22 Dec 2026 20:25:15 +0800
Message-ID: <20261222122519.1097131-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa29db69aab03a1kunme6171a6e141085
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSh5CVkxJSk1LHU4aTx0eTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTE
	1NVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=WjW8iH9unmW+1oDl8zpklVPfysVrNlLkHiMzOmCejx360akhio/rAGUj68cc4+nL9Z+ZO6av3Q424YSwIYypdAz05r1vclU0EKLgesgCJveuAcJJi5Yt+k9Kvv8R7nUHSsclTtfA0PdhwufRaOshhU3qdXu230UYoyEa/OIqyxg=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=bvjQ1z1ULZBYJePt3lqZz2yaa2HTSKCvEqjr2QcjdoM=;
	h=date:mime-version:subject:message-id:from;

The MAX8925, MAX8998 and 88PM860x MFD drivers can leave IRQ domains and
mappings registered after the underlying chip data is torn down on probe
failure or driver unbind.

Dispose of any mapped interrupts after child devices are removed and
before removing each IRQ domain. The 88PM860x battery managed IRQ fix is
split out into a preparatory patch so that child IRQs are released with
the battery device before PM8607 tears down its domain; patches 3 and 4
should therefore be applied in order.

Changes in v2:
- Declare new loop counters inside for() statements across the series.
- Check for a valid parent IRQ before allocating descriptors and
  creating legacy domains in max8925 and 88pm860x, and adjust the
  max8925_probe() hunk context to avoid checkpatch's indent warning.
- Downgrade the optional max8998->ono IRQ request failure log from
  dev_err() to dev_warn() (e.g. exynos4210-universal_c210 wires gpx2-7
  to both gpio-keys and max8998 ono).
- Split the 88pm860x_battery managed IRQ lifetime fix into its own
  preparatory patch ahead of the 88pm860x MFD teardown change, and
  clean up the PM8607 domain if requesting core_irq fails.

Compile-tested on x86_64 (COMPILE_TEST) with W=1.

Guangshuo Li (4):
  mfd: max8925: Release the IRQ domain on probe failure and removal
  mfd: max8998: Remove the IRQ domain on probe failure
  power: supply: 88pm860x_battery: Bind managed IRQs to the battery
    device
  mfd: 88pm860x: Release the PM8607 IRQ domain on removal

 drivers/mfd/88pm860x-core.c             | 33 +++++++++++++++++----
 drivers/mfd/max8925-core.c              | 38 +++++++++++++++++--------
 drivers/mfd/max8925-i2c.c               | 17 ++++++++---
 drivers/mfd/max8998-irq.c               | 24 ++++++++++++----
 drivers/mfd/max8998.c                   |  5 +++-
 drivers/power/supply/88pm860x_battery.c |  4 +--
 include/linux/mfd/88pm860x.h            |  1 +
 include/linux/mfd/max8925.h             |  1 +
 8 files changed, 93 insertions(+), 30 deletions(-)


base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

