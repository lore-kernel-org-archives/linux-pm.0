Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015999;
	b=0BuzJTBkWdduHOSvipoK+IbyygCvLc0YqCg3XR6x1iyNc5m7SHbj14SKpdyqDdWrAKOF
	 N363i8I7qIoy0SruB4JU0NB5SD+H+MSYUlSYmZn/sZQxbf67mePQO7V7cbwsVF8FgWnHq
	 4ztMUtl/pAVe13f9lY8rIQtVD7Dt2wczn5aHv4ngTE+u/7rrT9RlbioUUPAJqSnLm5ba/
	 hmw8ur6fk0CgKCNCkVIxvpOOkaiEqRQUXZ47rKdbmV7MwtWh6v+orzi5oIzJ9O6wnVVb2
	 iMZMhmv43Kj+Qpvh2JIgmmkxv2rYXdc5nOPqk7SxrC9SOHntPb2HQnnYtyqc9uQrS0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vHc8UcTlZBZ/2B0jG8NXYQPV2vkGPPdAO+hB1/1Mc94=;
	b=DzkCPYWpHYwgU645Zh5z0HYgRxw1kPIY9+ThSJGZQIUwnI4sy9Qo1tQkokxVC6iM0AtX
	 nh7KJMtJ4b33pmg8A0AluWT2n80iz3S1W7NFs/kVSpOUI4AcxMp30sl+Ak1Q3pKNcoYEH
	 qSH9xkukxr9n8EeRP6F1OhwK5L/pvN9iZ3WpxnNZpfW5fLu8msleHDGzTZKzn3JKwk8Ao
	 AMStE4edsSSt2C2jecOQx/ExdhSRjHTXz7Db0TI0zUg+6UETAIeUqoS848eAgvJn8GBNt
	 iD9vyZ3hbgA6bNCW1FIb4Ds15NA7na2H9jL6+i9pUXj/ghr4cYA4oFLuYIFSfrMeBTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLJ69qrp;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9442B606A325
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 05:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9442B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hLJ69qrp
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-862aa241d77so3433022a34.0
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 21:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796015997; x=1796620797; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vHc8UcTlZBZ/2B0jG8NXYQPV2vkGPPdAO+hB1/1Mc94=;
        b=hLJ69qrpyT5rd4EVishs4DxQy8NbmJ2IvMz095mGLWoaNClg9kY4FS3R2/RKR++kx1
         ugRWlmsp4mOv/IWqhmjqr8KbY8FS1tuqkS37gWobbu2hEiHluw/Cd8g0Uos7VcredDHi
         ol1oVAk0O2KcWlBvr2KPCQk1JX1mzdOTjUSMa/lA41mTOR0GvjpwSuoVcss2zCGB2bvR
         ynA35zGcjRP6MzO9aUNY4khTyNgSGkEVbRYgTGDiz/uGV6vxPSLcBY1JtVrCC9f84/KZ
         xYBnzutUq/sSE7a5yQ4ZdKdDIIaKFD5qTzNBWk2r/Nk3F2EmgdOzJoIwNLJ5RmjHDd3H
         8dBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015997; x=1796620797;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vHc8UcTlZBZ/2B0jG8NXYQPV2vkGPPdAO+hB1/1Mc94=;
        b=UaHRoquzdQ3kxOQeiId9QWzIjrhwno8GPN6QB1W7eJWN3AcJe1XuxA9sUNJKGPj9uo
         fhHiQRH4t7tN4NFJSBPOYntmgrozoNIvNMXr8mK8V1FU1ylybwM5FcwurzJIJra9GYSW
         2gJT7GpWLMmKu+ASZ1v1Ov9fwXRNhR5AlUM/YdzZkXqHVOU2pULok6mFswlI5G/Xmz8x
         lk5L/4y01a386Tzx79rLhp760xnXDk5Mw1cAoDk9XUBodrQYhHb9dlzZi1mx5SnjBZ59
         KprO0rnVbsaznMlJVP3dQsY7tIPQR8oXecsuhE86YP0v390ns9NEZbrCxFWMZeXlsiUh
         ijQw==
X-Forwarded-Encrypted: i=1; AL+hErFTC06ww/89O/hvpYssKd3TBT/zbp8d/AH5xvQUZhvoAPbnChFXZfHu874iLRRscN+gbkkZYtSiNQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z822pnRlyngI37dpNG7eyVrcmn0Mh+UAIrzqxukJNft3KFnHIOu
	15XUTRo4ATE7KPKt0KkwLyOSlBWARoZcZjeKQA85SK9gnGE9d2ANiFM8
X-Gm-Gg: AZFdTZeekGxh6rMbhisk/5nhY5lf1wCD+HneMLqNr8tkUyhgcWumYaKFpEya4GcTFvU
	UWen2lhnQ+twdVHjbWNXOiYguhRcQJYnSfedg5QPNOVwBBdZrWQl/Jsr5QBJ8g5Q1eV2nlhQnVO
	Pg/5oV4Lec7eGlLks6OWt0cwflzGMGgFrygZupdJ7wWsZ2NaNgsjzsrSMrSrQuGeFFZhMmWuKVP
	eq643NLqXoQempIZBQf6gn7tYmwaMokwLax4Kxv6ewXRojO5BgAhOq1jPOZbHb2QBbESPOmxSpo
	lGnFrMC6Wu46zcWerV9iqkfmTz7NCljKL+8B7f+isu5ynnCajnBLHspgQYwcdSRdn0gLbvfIcDH
	L3y+tF3gB6DI46b5fK7eFgCsFgNb+Vdl7j/L5e4SvV+DOI45FYwdHR1g8BMtBXSrpHfLARk+qH7
	LzxqRVJnKCXvevxQt6at4eXNutm1Hyxe2kytAlK/nIMs0ZoBBCRAWJLJOKyw/epTe/6v+/o7o69
	C6bcLDn64xGRMYeBUSYhCyFJikiD86ojc7AKmRcLm73s6ZsdPz/JD/nWQvTBY05Y4YsbEkIWMeC
	Kg/GwC8jS6mgh6OVlbdO5I0E
X-Received: by 2002:a05:6830:82f6:b0:862:bc33:da95 with SMTP id 46e09a7af769-86315995c28mr33696193a34.20.1796015997499;
        Sun, 29 Nov 2026 21:19:57 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::d500])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863607d0f48sm12915394a34.7.2026.11.29.21.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:19:56 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Sun, 29 Nov 2026 23:19:43 -0600
Subject: [PATCH v2] power: supply: core: give each supply's epc_sem its own
 lockdep class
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261129-power-supply-epc-lockdep-key-v2-1-0aeb53501340@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NPQ7CMAxA4atEnmuUpD9AJ+6BGIxrSkQhUQKFC
 vXuqIWBCbG+4XtPSBKdJKjVE6L0Ljl/gVrZTAEf6dIKugZqBVbbyhidY/B3iZhuIXQDSmDsPJ8
 aCXiSAS0ddElmXTIzZApClIN7zPx2lyk4unT1cZhvvZnqBzb6N9wbNJiv940mmy+p4k17Jtct2
 J+nzxux5R8Ir6gw+xUVxVJ/IbtxHF+FWSTIDQEAAA==
X-Change-ID: 20261103-power-supply-epc-lockdep-key-2af05a195ccc
To: Sebastian Reichel <sre@kernel.org>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Hang Nan <2122295973@qq.com>
Cc: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796015994; l=4892;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=zZSPt5hPNlgJyxDjDgHWfRBITz4cpcXoFvXWE1/sQiA=;
 b=a1wWzBFRkWTL3DlBmX9y8R3lX3q5qyz1X8tZqP+ZPkWSz4Fv5jPlgR5KUOYh291/GzXMI1mVN
 XLdQiVZYajBCb3M9zI1tT5lcDlS8DuAr5Zq04tzpVlaL4ilXx39PELz
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

Since commit 9f7f7a859451 ("power_supply: serialize property access with
unregister"), power_supply_get_property() takes the target supply's
epc_sem for read. Every supply's epc_sem is initialised at the same site,
so they all share one lockdep class.

A driver that reads another supply while holding a lock that its
get_property() callback also takes is then reported as a circular
dependency, even though the two semaphores belong to different supplies.
sc27xx_fgu_get_property() does this with data->lock and the charger, and
a fuel gauge driver in preparation did the same with its charger:

  WARNING: possible circular locking dependency detected
  kworker/2:1/60 is trying to acquire lock:
   (mutex_#2){+.+.}-{4:4}, at: mt6397_battery_get_property+0x50/0x23c
  but task is already holding lock:
   (&psy->epc_sem){.+.+}-{4:4}, at: power_supply_get_property+0x34/0x80

Lockdep then turns itself off for the rest of the boot.

The shared class also makes a get_property() callback that reads another
supply, for instance through power_supply_get_property_from_supplier(),
report "possible recursive locking detected". max77759-charger does this
with its TCPM supplier.

Register a lockdep key for each supply, so that only a supply's own epc_sem
is ordered against its own locks. Initialise epc_sem with __init_rwsem(),
so that lockdep still names it &psy->epc_sem rather than after the key.

Fixes: 9f7f7a859451 ("power_supply: serialize property access with unregister")
Tested-by: André Draszik <andre.draszik@linaro.org>
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Since v7.4-rc1 power_supply_get_property() takes the target supply's
epc_sem, and every supply's epc_sem shares one lockdep class. A driver
that reads another supply under a lock its own get_property() takes is
then reported as a circular dependency, and lockdep switches itself off.

Tested on an MT8173 tablet (Amazon Fire HD 10, 2017) with PROVE_LOCKING:
the report came at boot with a fuel gauge that reads its charger under
its own mutex, and doesn't come with this patch (debug_locks stays 1).
André Draszik has also tested it on a Pixel 6, where it fixes the
recursive locking report.

This patch was developed with the help of an LLM coding assistant.
---
Changes in v2:
- Initialise epc_sem with __init_rwsem(), so that lockdep keeps calling it
  &psy->epc_sem (André Draszik).
- Name the "possible recursive locking detected" report in the commit
  message too (André Draszik).
- Picked up André's Tested-by.
- Link to v1: https://lore.kernel.org/r/20261125-power-supply-epc-lockdep-key-v1-1-c8a41b8a4470@gmail.com

Changes in v1 RESEND:
- Added Sebastian's Collabora address; no code change.
- Link to v1: https://lore.kernel.org/r/20261110-power-supply-epc-lockdep-key-v1-1-39bd0a237a6c@gmail.com
---
 drivers/power/supply/power_supply_core.c | 4 +++-
 include/linux/power_supply.h             | 3 +++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index de15314ef954..390968368886 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -1662,6 +1662,7 @@ static void power_supply_dev_release(struct device *dev)
 	struct power_supply *psy = to_power_supply(dev);
 
 	dev_dbg(dev, "%s\n", __func__);
+	lockdep_unregister_key(&psy->epc_key);
 	kfree(psy);
 }
 
@@ -1765,6 +1766,7 @@ __power_supply_register(struct device *parent,
 	if (!psy)
 		return ERR_PTR(-ENOMEM);
 
+	lockdep_register_key(&psy->epc_key);
 	dev = &psy->dev;
 
 	device_initialize(dev);
@@ -1809,7 +1811,7 @@ __power_supply_register(struct device *parent,
 	}
 
 	spin_lock_init(&psy->changed_lock);
-	init_rwsem(&psy->epc_sem);
+	__init_rwsem(&psy->epc_sem, "&psy->epc_sem", &psy->epc_key);
 	init_rwsem(&psy->extensions_sem);
 	INIT_LIST_HEAD(&psy->extensions);
 
diff --git a/include/linux/power_supply.h b/include/linux/power_supply.h
index cce61137aef4..3cfe2520862e 100644
--- a/include/linux/power_supply.h
+++ b/include/linux/power_supply.h
@@ -371,8 +371,11 @@ struct power_supply {
 	 * the callback is still using it.
 	 * Must not be shared with extensions_sem: callbacks may read their own
 	 * properties, which takes that one for read.
+	 * Each supply has its own lockdep class: a driver may read another
+	 * supply's properties while holding a lock its own callbacks take.
 	 */
 	struct rw_semaphore epc_sem;
+	struct lock_class_key epc_key;
 	struct rw_semaphore extensions_sem; /* protects "extensions" */
 	struct list_head extensions;
 #ifdef CONFIG_THERMAL

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261103-power-supply-epc-lockdep-key-2af05a195ccc

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

