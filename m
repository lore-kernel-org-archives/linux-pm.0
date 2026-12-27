Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798380062;
	b=lzhIS7uCE+RqpLXbjDBHr6HUOtpAUM4Om/oiJL91mozT797HxVOl7BkTGqC5+5k/QZ7c
	 L6zlpgM95yv99TyzlpRkCnHT7JOR7mP4EW1lXmoUwlDxxKN+HASGQd626qa2+vleU6tt7
	 OaUZx7tHYsj14DWLWrrda4kZEMKUvRpLV42FImCBhjGdF2GpCJVbuIBITZ1cyBZymJRji
	 ozIOJLTlSmLsDdA0j5/diUbYfHicZ0OoyXtB7ZUIROkEQyqXDw4E1TTpHV7NdY5IQII+H
	 5ugAVH5ZRKm+yeWOdAMyb8SetvoKT3b19389qKi837MKLgu67d9D0xK9GJfzV5p48qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798380062;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bi4nOyxZ2JYgQdbw/VRZNXQ74AM9nig1QgGQsml2Sv4=;
	b=N5guy+aVUY/2QlNRh2MmqkZIiAf5wF4ADgv6OzQ6Uz7KK3RPMCycJbWp3/KvNonqHsVP
	 TFdU+1slPWuzDeykyxdB3XA8+iQZTYHB4053UfFvjkpy6m8MWdm1nYDiqHI1SxLW5X4om
	 UU2IzsRYn8RrU3861hlbqW4LSjpAGzA47LnBrmFp1siHAjAfcqhkPrIoBy/QoNf7DlsXs
	 sgXpJ98F7m9mvlic38RDVi4ehCb67Z4E9r4KdD/Ijm6jiiibZiR+vip//DHNL0P7IJYZY
	 5KnORfhO1OLv7MLwCKGnaD3uvxNt+SyLne/WDweN5NfIjSgzFpGs26rb9OP9p5MD7SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DidoIJl6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2975E606A326;
	Sun, 27 Dec 2026 14:01:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DidoIJl6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 877D11F000D9;
	Sun, 27 Dec 2026 14:01:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798380062;
	bh=Bi4nOyxZ2JYgQdbw/VRZNXQ74AM9nig1QgGQsml2Sv4=;
	h=From:To:Cc:Subject:Date;
	b=DidoIJl6DNZ486c5uO8hatY3rI3ZXaDL/1SEi1xlQqISmH1bBN45nHnzLMHuNC6cR
	 edMewUGp0fE62wGQsdyxNLidGqTwKxPZUYsNBMmn63nGc9LARoWi7zX+1IzSWbC7og
	 PmtK0YU+VkbalDj2AK4Xn8FqUb7xkEuT8PDQtArQ/ZG6uZvl9mloF/oMi+eZNbDSiv
	 TYnhrwvBrzrLCVucvG/U5Wmj/ZhTY27kyVLxWKDg8nJCKAEJjvem89C9B5Yak+2R8h
	 qAEIpGrkIYFmFsluKPQU63jvvytkJ0hxzsl9Kjl8pHBFj+VGXCPfpXjXmVxMJ++E+q
	 kgVmw6+Ln7fiw==
From: Sasha Levin <sashal@kernel.org>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Daniel Mack <daniel@zonque.org>
Subject: [PATCH] power: supply: ds2760: keep the supply name in the device info
Date: Sun, 27 Dec 2026 09:01:00 -0500
Message-ID: <20261227140100.3384906-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

The battery of a ds2760 reports garbage or an empty string as
POWER_SUPPLY_NAME in its uevents and in its uevent file, and building
such a uevent can crash the kernel:

  BUG: KASAN: vmalloc-out-of-bounds in string+0x22d/0x290
  Read of size 1 at addr ffa000000119fc70 by task kworker/1:1/86
  Workqueue: events power_supply_changed_work
  Call Trace:
   string+0x22d/0x290
   vsnprintf+0x73d/0xc70
   add_uevent_var+0x10a/0x2d0
   power_supply_uevent+0x81/0x340
   dev_uevent+0x338/0x400
   kobject_uevent_env+0x354/0x450
   power_supply_changed_work+0x10b/0x280
  BUG: unable to handle page fault for address: ffa000000119fc70

w1_ds2760_add_slave() formats the name into an array on its stack and
stores the address in the power supply description. The power supply
core keeps the description and reads the name through it for every
uevent and every lookup by name, long after the function has returned.
The crash needs a slave that was attached by a process which has exited
since, such as a write to w1_master_add or the modprobe of this driver:
its stack can be unmapped by then.

Move the array into struct ds2760_device_info, which is freed only after
the power supply is unregistered.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: bf4973553737 ("power: supply: ds2760_battery: merge ds2760 supply driver with its w1 slave companion")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

 drivers/power/supply/ds2760_battery.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/power/supply/ds2760_battery.c b/drivers/power/supply/ds2760_battery.c
index 142c7492c3c22..ec824baa0e194 100644
--- a/drivers/power/supply/ds2760_battery.c
+++ b/drivers/power/supply/ds2760_battery.c
@@ -110,6 +110,7 @@ struct ds2760_device_info {
 	int full_counter;
 	struct power_supply *bat;
 	struct power_supply_desc bat_desc;
+	char name[32];
 	struct workqueue_struct *monitor_wqueue;
 	struct delayed_work monitor_work;
 	struct notifier_block pm_notifier;
@@ -627,7 +628,6 @@ static int w1_ds2760_add_slave(struct w1_slave *sl)
 	struct ds2760_device_info *di;
 	struct device *dev = &sl->dev;
 	int retval = 0;
-	char name[32];
 	char status;
 
 	di = devm_kzalloc(dev, sizeof(*di), GFP_KERNEL);
@@ -636,10 +636,10 @@ static int w1_ds2760_add_slave(struct w1_slave *sl)
 		goto di_alloc_failed;
 	}
 
-	snprintf(name, sizeof(name), "ds2760-battery.%d", dev->id);
+	snprintf(di->name, sizeof(di->name), "ds2760-battery.%d", dev->id);
 
 	di->dev				= dev;
-	di->bat_desc.name		= name;
+	di->bat_desc.name		= di->name;
 	di->bat_desc.type		= POWER_SUPPLY_TYPE_BATTERY;
 	di->bat_desc.properties		= ds2760_battery_props;
 	di->bat_desc.num_properties	= ARRAY_SIZE(ds2760_battery_props);
@@ -700,7 +700,7 @@ static int w1_ds2760_add_slave(struct w1_slave *sl)
 	}
 
 	INIT_DELAYED_WORK(&di->monitor_work, ds2760_battery_work);
-	di->monitor_wqueue = alloc_ordered_workqueue(name, WQ_MEM_RECLAIM);
+	di->monitor_wqueue = alloc_ordered_workqueue(di->name, WQ_MEM_RECLAIM);
 	if (!di->monitor_wqueue) {
 		retval = -ESRCH;
 		goto workqueue_failed;

base-commit: ae66bd41b86fd8f69950054d5de8c721550161da
-- 
2.53.0

