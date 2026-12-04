Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353386;
	b=OO5V5K4CVm1Piglfhgq/YPxpEj4Uoxo9ysc6+S2+16q3pS6ZGuofLZvdbKiW1icfy3Ra
	 Xb5cHRvXx1p1lwVc5IA5qt4q7OJGBRXKtKVd2TAEvwY9QcWuiya1nNKSI7yzearP/360I
	 nMj1X2mYD7XWGDCY2cneDtl6TLohB5jo/EEh7ig7OWNHxqqgcQLHTat7IKV47sfdEwg+L
	 RntBh5KTOtv59H/08kgckkvub8iH57Y89IxTOdmxynLZZFfd7UrxxvZINWCKUrsj1oSD9
	 Xab4RltV9IUj9rdd3YLITKpbP4uKEqmPrEVP2F8HfJhW7WGAJ1zu9ziVRdeSpcigrSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353386;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=Kk3EDpkFYXxMplTQfpif+nUVw/rHycpFbTmhwChvUK8=;
	b=P+j4zdNsGCpI3N+o9HgVl3F+sh7q/UVBuTGAYBaxjbfQyzg5pQBqTfDy20QAMurTXRgx
	 +NoMj7adSdKig0sqHpBosc9hLzFYE/RUoRRb1ORfKO+yTQfmsWpWZg03XliHo1nJpGKne
	 sZ4I9jZ/wyV3+yqhNkBPU+00/6iyr/ptSwsCzM9dKmdAs1vGawbyln0BQkC1CwHumEKor
	 vmyJCQDk4LJ1Wg+L9g8qD4Jq9/LSMmbBwbMZfl2csLcNvFSVdgiiPw8py6tEKLS4+vZ3n
	 yGneuSJQ5AzQlVcdO1mI38HOMCL3xsuVaa+SInA9uuu/RyAslvUlIVsieRh0bWfvlzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Uf9stMtv;
	arc=none smtp.remote-ip=160.236.52.129
Received: from mail-m16023652129.xmail.ntesmail.com (mail-m16023652129.xmail.ntesmail.com [160.236.52.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DB1606A333;
	Fri,  4 Dec 2026 03:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43DB1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Uf9stMtv
Received: from xf.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 570ed87a0;
	Fri, 4 Dec 2026 11:02:52 +0800 (GMT+08:00)
From: Finley Xiao <finley.xiao@rock-chips.com>
To: finley.xiao@rock-chips.com
Cc: cw00.choi@samsung.com,
	heiko@sntech.de,
	huangtao@rock-chips.com,
	kant@allwinnertech.com,
	kyungmin.park@samsung.com,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	myungjoo.ham@samsung.com,
	stable@vger.kernel.org,
	tony.xie@rock-chips.com
Subject: [PATCH v4] PM / devfreq: governor_userspace: Guard against NULL governor_data during switch
Date: Fri,  4 Dec 2026 11:02:50 +0800
Message-ID: <20261204030250.344848-1-finley.xiao@rock-chips.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261116014901.896762-1-finley.xiao@rock-chips.com>
References: <20261116014901.896762-1-finley.xiao@rock-chips.com>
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
X-HM-Tid: 0aa23f0131a203a8kunm468e1e7762288
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGRkZVk9DT00ZGU9MSE5LS1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=Uf9stMtvCVGQOz9bybO5VZq7El7Xg/SzGKo2r6zKRW4yfeYc+C0OZl5oCr/XMz1Ronr/ZIOZU+9e4Na5vU1GpKDJRbPMd54GqQZ+n+7PmQrB1gfQbAcVQLnNfyTc474Ko/zbdjvIHhbu0Yfncue5FlAxocBlNjpCn2zGEmfhLYQ=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=Kk3EDpkFYXxMplTQfpif+nUVw/rHycpFbTmhwChvUK8=;
	h=date:mime-version:subject:message-id:from;

The userspace governor is the only one that uses devfreq->governor_data,
allocated in its DEVFREQ_GOV_START handler (userspace_init()) and freed
in its DEVFREQ_GOV_STOP handler (userspace_exit()).

When switching governors via sysfs (governor_store in devfreq.c), the
sequence is:

STOP(old) -> df->governor = userspace -> START(userspace) -> userspace_init

Between the df->governor assignment and userspace_init() completing,
governor_data is still NULL (the previous governor never touched it,
and the core does not clear or pre-allocate it). During that window,
asynchronous paths that call update_devfreq() outside of the driver's
control -- the OPP notifier (devfreq_notifier_call()) and the pm_qos
notifier (qos_notifier_call()) -- take df->lock and call
update_devfreq(), which ends up in devfreq_userspace_func(), that
dereferences governor_data without a NULL check, causing:

  Unable to handle kernel access to user memory outside uaccess routines
  pc : devfreq_userspace_func+0xc/0x28
  lr : devfreq_update_target+0x58/0x158

Add a NULL check in devfreq_userspace_func() and fall back to
previous_freq, which is the same behaviour as the existing "no user
frequency specified yet" branch. This closes the race for all callers
since every path ultimately goes through get_target_freq.

Additionally, take devfreq->lock around every place where governor_data
is written or freed in userspace_init() and userspace_exit(), including
the error path that drops the data when sysfs_create_group() fails.
Without it, a concurrent OPP/pm_qos notifier running under devfreq->lock
could race with the setup/teardown of governor_data and read
governor_data after it is freed but before it is set to NULL,
constituting a use-after-free. Note that all DEVFREQ_GOV_START callers
invoke the handler without holding devfreq->lock, so taking the lock in
userspace_init() is safe.

Fixes: 5fdded844892 ("PM/devfreq: governor: Add a private governor_data for governor")
Cc: stable@vger.kernel.org # 5.10+
Signed-off-by: Finley Xiao <finley.xiao@rock-chips.com>

Link: https://lore.kernel.org/linux-pm/20260723080806.1451-1-finley.xiao@rock-chips.com/
---
Changes in v4:
- Rebased on top of devfreq-next, which contains commit 444612ce70e4
  ("PM / devfreq: userspace: Fix memory leak in userspace_init()") that
  rewrote userspace_init().
- Also protect the sysfs_create_group() error path in userspace_init()
  with devfreq->lock.

Changes in v3:
- Also take devfreq->lock around the governor_data assignment in
  userspace_init()

Changes in v2:
- Add Fixes: tag and Cc: stable@vger.kernel.org

 drivers/devfreq/governor_userspace.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/devfreq/governor_userspace.c b/drivers/devfreq/governor_userspace.c
index 8211aadb81f0..4ca3b28a4b26 100644
--- a/drivers/devfreq/governor_userspace.c
+++ b/drivers/devfreq/governor_userspace.c
@@ -24,7 +24,7 @@ static int devfreq_userspace_func(struct devfreq *df, unsigned long *freq)
 {
 	struct userspace_data *data = df->governor_data;
 
-	if (data->valid)
+	if (data && data->valid)
 		*freq = data->user_frequency;
 	else
 		*freq = df->previous_freq; /* No user freq specified yet */
@@ -93,12 +93,16 @@ static int userspace_init(struct devfreq *devfreq)
 		return -ENOMEM;
 
 	data->valid = false;
+	mutex_lock(&devfreq->lock);
 	devfreq->governor_data = data;
+	mutex_unlock(&devfreq->lock);
 
 	err = sysfs_create_group(&devfreq->dev.kobj, &dev_attr_group);
 	if (err) {
+		mutex_lock(&devfreq->lock);
 		kfree(data);
 		devfreq->governor_data = NULL;
+		mutex_unlock(&devfreq->lock);
 	}
 
 	return err;
@@ -113,8 +117,10 @@ static void userspace_exit(struct devfreq *devfreq)
 	if (devfreq->dev.kobj.sd)
 		sysfs_remove_group(&devfreq->dev.kobj, &dev_attr_group);
 
+	mutex_lock(&devfreq->lock);
 	kfree(devfreq->governor_data);
 	devfreq->governor_data = NULL;
+	mutex_unlock(&devfreq->lock);
 }
 
 static int devfreq_userspace_handler(struct devfreq *devfreq,
-- 
2.43.0

