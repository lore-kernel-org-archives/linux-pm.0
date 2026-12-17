Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496059;
	b=xThlH8PN6l1d5KsZ85vJsnqTBinkwyi5bNjvt2Qi5fIi+H71/otiLb8Z+TrXopcf/RFW
	 pFBWnpmy9dpMEXiFG6i4J657E00es+Owe8FeiqkPf3ycz23QZZSoRv6tiHUmaaNSi2iiY
	 fgrC5KxeKu4uOF9fZu/h901GJOC4fq8UsWi8hrMbodooQ7vtJGti22JbdlyYNwXoBpGQG
	 t56znuf6/HlLdCWf/8tank4aowQD691s9ex0N+B0OYRQuJWrkjkRx8+XKIWG/vZHu9oky
	 8ho6Ul0sfbRv01XHr/ZPsO6LIiPjz3W0rXhQ16uWuC8kGiyW6IxIXWzZ3s15N729yZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496059;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=otN62Xim5T3WNWa0WtPfuFoe2glax1Us1P0/LU4S8w4=;
	b=vhyUGh1ro1nniYSXsKKIXeHHuSphZakBAuvu8LJhcU3XqfvULON88Xf6GHQwIMZJzSf2
	 sFAe7U0o95faF8fYTogKeHEP6YRwQzKFWUkU93TD/hUA6vZf8KZFscX9kCawCDcpXmBpN
	 pQhjHQoSYFTBgUhrgaMehu0xhpl5lV8wi/9RN6f+GvRx7JjfKb+EYAiOaDg6SYVsqCRaY
	 SKWYYdP2ChM6yKY8Sl5FGehAYJFSw7+rhLhgQopr9rdLNI8ZaPBQHFsf9MZkzhcawklVA
	 cYWvzBrDl3CinTDTW5Gktf6rIvCUpNXW9USal/fTELc6A5vZPtPp3ir42g4Fo0oSMDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hisilicon.com;
	spf=pass smtp.mailfrom=hisilicon.com;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B441606A32C
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 08:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B441606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hisilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hisilicon.com
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jqkPt180kzLlXm;
	Thu, 17 Dec 2026 16:25:54 +0800 (CST)
Received: from dggpemr500002.china.huawei.com (unknown [7.185.36.170])
	by mail.maildlp.com (Postfix) with ESMTPS id 9E08140563;
	Thu, 17 Dec 2026 16:27:33 +0800 (CST)
Received: from whupemq100014.china.huawei.com (7.152.185.23) by
 dggpemr500002.china.huawei.com (7.185.36.170) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 16:27:33 +0800
Received: from localhost.localdomain (10.50.163.32) by
 whupemq100014.china.huawei.com (7.152.185.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 16:27:32 +0800
From: Jie Zhan <zhanjie9@hisilicon.com>
To: <cwchoi00@gmail.com>, <cw00.choi@samsung.com>, <myungjoo.ham@samsung.com>,
	<kyungmin.park@samsung.com>, <linux-pm@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>
CC: <linuxarm@huawei.com>, <tianyaxiong@kylinos.cn>, <zhanjie9@hisilicon.com>,
	<zhenglifeng1@huawei.com>, <zhangpengjie2@huawei.com>,
	<mojunjun4@huawei.com>, <prime.zeng@hisilicon.com>
Subject: [PATCH v5 0/4] devfreq: Add refcounts for governor modules
Date: Thu, 17 Dec 2026 16:24:53 +0800
Message-ID: <20261217082457.36761-1-zhanjie9@hisilicon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 whupemq100014.china.huawei.com (7.152.185.23)

A governor module can be dynamically inserted or removed if compiled as a
kernel module.  'devfreq->governor' would become NULL if the governor
module is removed when it's in use.

For user-friendliness, get and put the module refcount of a governor module
when it's in use.  As a result, unloading a governor module in use returns
an error, e.g.:

$ cat governor
performance
$ rmmod governor_performance
rmmod: ERROR: Module governor_performance is in use

Note that this can't stop force unload, so it's more of a
user-friendliness improvement rather than strict protection.  The
existing code that keeps devfreq working when 'devfreq->governor' is
NULL should still be there.

Patch 1-3 clean up mutex with guards and factor out a common governor
starting function, so as to prepare for implementing governor reference
counting.  They can be applied separately.

Patch 4 adds the reference counting mechanism for devfreq governor
modules.

This set is based on devfreq-next of 7.4-rc2.

Changelog
---------
v5:
- Patch 1: Remove 'goto start_new_governor' for not mixing guard and
  goto.
- Patch 3: Factor out governor starting rather than governor setting,
  excluding the stopping governor part.
- Rebase patch 4 on the above changes.
- Picked up tags from Lifeng, excluding patch 3 since it has changed
  (thanks!).

v4:
- Link: https://lore.kernel.org/all/20260729102348.3857779-1-zhanjie9@hisilicon.com/
- Patch 3: Return an error if starting new governor fails and restoring
  old governor succeeds, such that the caller won't get misled.

v3:
- Link: https://lore.kernel.org/all/20260519113251.3745140-1-zhanjie9@hisilicon.com/
- Rework patch 4 to make the 'owner' field assignment optional in the
  governor code.  This prevents device-driver-bundled governors (such as
  those in hisi_uncore_freq and tegra30-devfreq) from causing
  self-reference issues that block module removal. Additionally, merge
  patches 4 and 5 to clearly present the new 'owner' member alongside
  its usage.
- Drop patch 6 because it's no longer needed since v2.
- Update commit logs of patch 3 and 4 to clarify background and
  motivation.
- Pick up 2 tags from Yaxiong (thanks!).
- Trivial cleanups.

v2:
- Link: https://lore.kernel.org/all/20260513093832.1645890-1-zhanjie9@hisilicon.com/
- Rebase on devfreq-next of 7.1-rc1.
- Drop the patches related to the NULL pointer deference issue of
  'devfreq->governor', which has been solved and merged recently.
- Remove the dedicated mutex for 'devfreq_governor_list' because the
  refcount changes don't depend on that.
- Some minor cleanups and fixes.

v1:
- Link: https://lore.kernel.org/all/20260326123428.800407-1-zhanjie9@hisilicon.com/

Jie Zhan (4):
  devfreq: Use mutex guard in governor_store()
  devfreq: Use mutex guard in devfreq_add/remove_governor()
  devfreq: Factor out devfreq_set_governor()
  devfreq: Refcount governor modules while in use

 drivers/devfreq/devfreq.c                 | 182 ++++++++++++----------
 drivers/devfreq/governor_passive.c        |   1 +
 drivers/devfreq/governor_performance.c    |   1 +
 drivers/devfreq/governor_powersave.c      |   1 +
 drivers/devfreq/governor_simpleondemand.c |   1 +
 drivers/devfreq/governor_userspace.c      |   1 +
 include/linux/devfreq-governor.h          |  11 ++
 7 files changed, 112 insertions(+), 86 deletions(-)

-- 
2.43.0

