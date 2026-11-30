Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003794;
	b=jQjoSRJ2HaUmcFtuHBDRwRTWMoU9kX0aw+Ke3vElOIJqptRooaeMcFhWfpx9VMfYuXz6
	 czHYLt6019ka3z64dJoAcTSjSdLGRLPPhCycch/6bqc7ai7tB8xc8A45jEZ/4gyNrZ2qg
	 dl1AQTyFp80A+/fRsvMUwb/BGFsWIcwLzcaJvzgrLqy/F0pDRRx3odlO9LUZsr5f/6fhh
	 UpmcK9QM279UR0GBpiBQ2o5zlXQEufyvwq5+56xBEMgIjet1IYbaoIXabGzE/wkoqJwVs
	 k85koVsGQgeXxYXDxl9IbAJ1jX0Ot45QkzC7xzyJdQZzw+idoBm63aq9797PyZ0LtaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C9p+puKMAJJHhkkhg2WV8Bn1mpDDUGCw94n6dVgXCts=;
	b=0dm1BI37RFD/iCs3tlOa9rIXSQe1Qx/oI8OeZyWJSvYdMmZ6vVq3/qtOHMJTeOpmDdsk
	 bZfZpjuShLXEbgyDdwM7WWNnjmaiTIy9g/qda7AO2ZgaiBfkANY0KvNc6C9iAHepeNQwE
	 9/OqRNN2EXHX4l+HzeFUCOhEE479X2JS9m6bR51QgSCQdKi8Kbz8Z3a4SVHYpBF23Kzcm
	 1n37M3sNMwGkdQJGex9PIpZLL4Wpv16/mesWSa5aR/PJj0i3uaKhydfG++TBAfgkxTd13
	 Dw97CNAer8XZm1lkpM6muuVfsvZYbXBU/TZRbvo3GtJInUFzjo/SCaDPlwll1tesAIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEx1U3mR;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 204B3606A31C
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 01:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 204B3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEx1U3mR
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cde84cb8803so2751611a12.1
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 17:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796003793; x=1796608593; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C9p+puKMAJJHhkkhg2WV8Bn1mpDDUGCw94n6dVgXCts=;
        b=sEx1U3mRo4up+p4V4AqGIKNxAc3UJtrUQci5G0Wxy2S1WQOTI0YqkrWlyD8kZeS77s
         K9hQHTPOfRdD5UZsADB7QWlBlp2LjAlb8cmmwv7Ez97oQWNeKCgkm+nw2XUT82/TYWHV
         7IVzD21+hi7zSu3GgTd2du97FkoGYB4JLuMZT4kBtjyS5739xL1W/U9zT2Jrf6vG8LO/
         2+mrKPgCB77yRYjWYd/3wxgCxDV3AL3K9uNP2wrU+sDw8T8Z9Y2geescBjn/Z6WsvRaR
         lbJpAbWFSqkWkv92KJqzx0j4m+PsXFgATkoYSGG2bDmpWunDpC5d/R/eO8JoUs2EBlt1
         SDXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796003793; x=1796608593;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C9p+puKMAJJHhkkhg2WV8Bn1mpDDUGCw94n6dVgXCts=;
        b=z+QgF5xWCunPB9WpQ+o6lxbh+G3VLH5B0dghQUhN67mUbOPxUY0o9vd10Euy6bFsl+
         SijiTB5dOpG4r3tzr434dtIN0Ov62Ju/i9ECARSZnk55b6gSDCNjAUlDFemXJt0EvTuI
         Ac0MuEd0QzvkroBvk8v1eVGypdcgejH3Yyc/8ifr9l7xpAzz/YmrKRr9448FL2/kk3Al
         fYizNB2Qf0HaRldB2risu/34EBQ7OCTdvxDaDv5wZXOBYRx6n5bxhBnjx8FjNicGr+4o
         Ppqxh3NrESSN1zI1WRZiEfzKsXxeuu6mIPsAM8plQUqvIk4QJYjlDZBdw6IzWFY90Z7i
         dK3w==
X-Forwarded-Encrypted: i=1; AL+hErFH21YkQnYFpOngY+u8Gm9KiBtoPiiQb2iMgtTOUOC+SjEc4xriZUtbLLVvfoBDMSRRAR/LCNVueg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/o8L0R3hStjUjtf5RQhmRtG14IMePItExVKlIWa0475jrjhM82
	Q/p+NhCd/HBmsB1501WpOD+9vQb/qRb4gYJgMC/vOFJdeleYNzusQXr14PljgL3SkQn4uQ==
X-Gm-Gg: AZFdTZdrLhRKXjR6cxneg7QQLFi6qmUiAjxRzmemGWB6ae8GBMBks7fORn0Aeiyf9SU
	bMPAQWvQPhhnziP7S29yTjkj0H9CCHESstCRfNbyzLNRqBpC/wu745UPoDpa4iM1FQhxxvPpchK
	B5jc3nKRiR5VD8rhM19SoS1Ei9+f9qzCvtp/qzANJEoolWGbi9fxEFsjPQpAnyjkH/tpBBbopoW
	QANwpvNjUp4bLPd46MNWhk838mq9YqwsfWXjm4F403mgISKMHATj72HSp6FG4R2GvjCQOOjJwLQ
	RDD7OBRmZv7MsuocUThgV67cJSAbjNaMGz6fwQe+S4gqA9piFUQRT4oz86bPl9smQ8sLz0/9mWU
	YZLLSPqjNsfpM3pBAvKsDxGjU7nXWqZCVzsWJhqp/qeYxkDP6QoiEN36/IKi6VhEmLr+4wu1lLH
	xDHurOHbvIzMurqgzHzrq7gmdD9qsH/DFgTo4NxDTr8NqS4ekz7LcSUYSbAAN1jVtRiyfdPkbm3
	GYXjgmwv3cfxuG/qdaP7yX+kRdhC351R67LXkhLofRLpuycLWIkFf1C6Cu+g7wxnb5JKCddcY4t
	S8+e5h53j5Sm+L89IfEEHZDVyTUUTtMbSFzOBp3cQrv4JGD73rjEi2AsALN7xyBDvLd+bssi8oG
	kH/HUVIyZKZqHHXDAoKk37A5TGSxYMFpIHp4gPtk0SGpf3BuwbdQtRsCwfPpVwIhR7nTu7hI=
X-Received: by 2002:a17:90b:1802:b0:3b4:1359:45e8 with SMTP id 98e67ed59e1d1-3b41c92c55emr30452549a91.44.1796003793302;
        Sun, 29 Nov 2026 17:56:33 -0800 (PST)
Received: from sscapacity ([115.145.173.196])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b420e1307csm49129697a91.7.2026.11.29.17.56.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:56:32 -0800 (PST)
From: Jaegyun Lee <dreams200260@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Jaegyun Lee <dreams200260@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-pm@vger.kernel.org,
	Jinmo Yang <jinmo44.yang@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] power: supply: core: do not queue changed_work once psy->removing is set
Date: Mon, 30 Nov 2026 01:55:23 +0000
Message-ID: <20261130015529.2128266-1-dreams200260@gmail.com>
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

power_supply_unregister() sets psy->removing, drains ->changed_work and
->deferred_register_work, and then calls device_unregister(), which
frees the supply unless another reference is still held.  Two paths can
queue changed_work again in between:

  * power_supply_changed() queues it unconditionally, after dropping
    changed_lock;
  * power_supply_deferred_register_work() checks ->removing only when
    device_trylock() on the parent fails.  If its trylock succeeds after
    cancel_work_sync() has drained changed_work, it calls
    power_supply_changed() while unregister waits for it in
    cancel_delayed_work_sync().

The supply is then freed with changed_work still queued, and the work
runs on freed memory.

Check ->removing and queue changed_work in the same changed_lock section
of power_supply_changed(), and set ->removing under changed_lock in
power_supply_unregister().

Fixes: 7f1a57fdd6cb ("power_supply: Fix possible NULL pointer dereference on early uevent")
Cc: stable@vger.kernel.org
Co-developed-by: Jinmo Yang <jinmo44.yang@gmail.com>
Signed-off-by: Jinmo Yang <jinmo44.yang@gmail.com>
Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
---
 drivers/power/supply/power_supply_core.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 1cc203f2780b..f8b21dcabb56 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -154,10 +154,12 @@ void power_supply_changed(struct power_supply *psy)
 	dev_dbg(&psy->dev, "%s\n", __func__);
 
 	spin_lock_irqsave(&psy->changed_lock, flags);
-	psy->changed = true;
-	pm_stay_awake(&psy->dev);
+	if (!psy->removing) {
+		psy->changed = true;
+		pm_stay_awake(&psy->dev);
+		schedule_work(&psy->changed_work);
+	}
 	spin_unlock_irqrestore(&psy->changed_lock, flags);
-	schedule_work(&psy->changed_work);
 }
 EXPORT_SYMBOL_GPL(power_supply_changed);
 
@@ -1955,8 +1957,10 @@ void power_supply_unregister(struct power_supply *psy)
 	 * cover, and it may still dereference driver data that the caller is
 	 * about to free.
 	 */
-	scoped_guard(rwsem_write, &psy->epc_sem)
+	scoped_guard(rwsem_write, &psy->epc_sem) {
+		guard(spinlock_irqsave)(&psy->changed_lock);
 		psy->removing = true;
+	}
 
 	cancel_work_sync(&psy->changed_work);
 	cancel_delayed_work_sync(&psy->deferred_register_work);

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.53.0

