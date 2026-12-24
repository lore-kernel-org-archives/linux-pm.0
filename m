Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074221;
	b=Wrv+K0Is7sSD/KkUAZp96hklZ7VOaWDA2ijIYaZbnUBxmfuxMLJA3CEmUzFVxzjc+7r6
	 3VftoQM1s4DXChXwtyyUc+Qw7pMOaDUB8YXJa7AoaykVBBjwiNW5gvO9uzVZ/0BtKQeKL
	 tc3EsBg8zMW33oJcm0sDpXeSItGgLMGmfie+qVpmkH1BtJ9HRgzQDPQy/5kZ9lz8XP1tu
	 bBkgiWt7ws9dkgsJmKk7aZZLI21jQTdTFzcBueb/g3oDW0LXz90w3tJx/6mh7fK4HchTy
	 5I/eiwL2r4nwPatB6lYqiSt+Z5OaMCnUKEx+hqpSCQ5AW+frjXFWW+YmmMJ2XJaXCnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vi3gS9CqEY7tJVnNa0ceZbPUAzVL0gXW0HcjqT/m3Ds=;
	b=2xIgks4XRNDHzw4YBZcL+yP5WMuQTzKpFTl7ghkOSRPVGi9hAOPLRp0RN1woPxOBttKi
	 4JqYfW25OhF7GAIA+8eBg5/nQipx0V/sOQ14o/OQl4ifKYbOfjAjXW2oBfw7IBX2FcHyj
	 PJcGqnzngLX5jQw3RPlZRUhAPSnIY4i/S3J2oVKsMtX+iNxLbMZFzZC6Zq+mX2FN7h+ZN
	 H4Am8S894olig3mQ2FiQ1denOtLevgr7ApGcerUr7twaxRJvedzYulQzjF9lECjNNeA3y
	 b4W8g19xpzRpSl5AOBoKCIfMtKyPygJ3n3FfOKU90wzEDxhij/IMaQlWGbxQNRNWQfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5keFI5t;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D7F606A31A
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 01:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5D7F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5keFI5t
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-73d0b393271so1082389eaf.1
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 17:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798074220; x=1798679020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vi3gS9CqEY7tJVnNa0ceZbPUAzVL0gXW0HcjqT/m3Ds=;
        b=Z5keFI5tfIAOvtuiR6Nfo2LF61RTrt3Cp+7R7BZi0HgbQ2BvNifkEqxwwM6J/aety8
         wuPhjFXfetass7DoTx+GbY3qNKzanGe06pcY0Z9JIyyk2ojD03xjuHuM9/QWxwqxfxof
         QBA4q9Yc8uB2TI7ZUvNBc6bKgnu5tPNkFeE/u6W2VaDgxVFmTMWU16NcMznZAQw55dIe
         AKPnLp+8fWOcHeR90bivkEpTAYaOLY/5B3GZuGIQ9UMCiIBqrEjdVABqeA0W0EhdO6Tc
         4pa3m8gwSt1vA0vv+mbuktPd6E9H/mQ8LQ4FlcX7w41BM7sacmyGKpSAMJ6ElVF6ThQE
         idkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798074220; x=1798679020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vi3gS9CqEY7tJVnNa0ceZbPUAzVL0gXW0HcjqT/m3Ds=;
        b=gV60qJmy3SfGfLp8cd27TfU3JNnd5ekU6F6dIafZAONnheFTw5JZ9uOzozANZ3OTF3
         aanYNglMQvl+oYZxVt6lEBGuRZdB4x7yhKHGGobjfLOhqp4Cg5iGg+1d0y7U3RsLBvcF
         bGc2q/Y08Mbk46BDtekDKTTrfO42IgsNn/CTY66WfQmJD9iyFnTH+BTT07qiCVyovQMS
         JQmAO0CBB2DlGS+nVGXsM7h2MhAdHLTJslid0BM1c0TyfpHLyl698VVcJ1s5Xd+peQlF
         nPh5Lh4h0a4PNlKQ38cZa0Sc3enBPRzDMDSMCiTf7aI18R1vzqt47BXIj3UYY/rt+E0z
         79Ww==
X-Forwarded-Encrypted: i=1; AL+hErH0CzJXpCrZyzLcMnHQy32ZT//UszI4STHLmTTvv38wOO6bvQn47Cb2UdZHfkpYz+N1nrwCrA6QBA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFezejSvJcuJmrRU8OJdRYIgDAkH0j15a0pcsMga7CrV5Q5Bk3z
	vL/VBH9lMkwpyCwboLgd8d14j2+2ZRV9YpG+FHkv/P1VAsDpXB70Cexu
X-Gm-Gg: AZFdTZfr0J164Q4ZYgXxFEKFC+wLqblBfqMBtRvLBMZgRNZvtsYoG6icx431mP5Y3lw
	HPrNbhmsudtFn4BDFjuuMq3CkJqyaS1bPI+SI8Y3bp0tGAqTzSkZj5VeULFcmEMDidt80IbwBqB
	aO4Jg8vSxfeDpfh6RQVnVLTIeq97UBXiOXbdtgmWPMJfZKw4J9X+4pssaUrY4jaTl5j/mKHJcWk
	56EKVnNy/JG+nYU2okvjUSAHjkbqvVz4VQIcoXP6hPIK4bQmmyk2B8hNovd2ee/wtW95I81P15A
	iYFwMb2wpLPuZ28aKxc8X8liWusCQYOHrJ/vB+EH5ebwKxnhHNLDu+45iKB1ZTZXM48LEXwxqhe
	L24P7ctN10xAyl3TWYQVtRsJcnwX9Ol7K63LO8OSwHvd55Kd0VG4dBf6/jNQLksYAr7XUnlTZTw
	/G9N8haj7NC0yJpRJcLz+JdSFyl85zKW3BsFig+5TC4hMvPILeGRse2n7zqmbkcDzP8gFx7KToA
	/aJbzhMmrlag37lKxuo7c3gkvstwJoBTM2KhZ3wKvTIbljUdlEsX5EXOq95HzASRQVARqe87gxi
	gk9EDRzkNj22X0VttKGL7qjJmvRdEStni6UUHtLDYcruim91ZcVlvRzMwubTuAs9gRvA/9na7B9
	TNmCFihtBbr5SX3Z6/HTkZWauaXEIhv4=
X-Received: by 2002:a05:6820:c2c6:20b0:728:b3fe:18e8 with SMTP id 006d021491bc7-73ac74ec183mr4236638eaf.69.1798074219615;
        Wed, 23 Dec 2026 17:03:39 -0800 (PST)
Received: from rain.luddy.indiana.edu (rain.luddy.indiana.edu. [129.79.247.43])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6b8164fcsm11275724eaf.13.2026.12.23.17.03.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:03:39 -0800 (PST)
From: Gengda She <sgd1818520@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Steffen Dirkwinkel <s.dirkwinkel@beckhoff.com>
Cc: Luyao Bai <bailuyao1997@gmail.com>,
	linux-pm@vger.kernel.org,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <linux@weissschuh.net>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] power: supply: core: register LED triggers outside extensions_sem
Date: Wed, 23 Dec 2026 20:03:27 -0500
Message-Id: <20261224010327.3592841-1-sgd1818520@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Since commit 25453aaffac0 ("power: supply: hold extensions_sem when
creating LED triggers") __power_supply_register() calls
power_supply_create_triggers() with extensions_sem held, and that
function calls led_trigger_register(), which takes LED subsystem locks.
In the other direction, activating a power supply trigger on an LED
reads a property of the supply with LED locks held, and the property
read takes extensions_sem. Commit 64dd6edfc421 ("power: supply: core:
Fix extension related lockdep warning") had removed this lock order. It
is back, and lockdep reports a possible circular locking dependency
when a power supply trigger is selected for an LED.

Only the two power_supply_has_property() calls need extensions_sem.
Make them under the lock in power_supply_create_triggers(), register
the triggers after it is dropped, and call
power_supply_create_triggers() outside the extensions_sem section of
__power_supply_register() again.

A static analysis script flagged the lock ordering. An AI assistant
helped review the finding and draft the fix, test steps and commit
message.

In QEMU with test_power and CONFIG_PROVE_LOCKING=y, writing
"test_ac-online" to the trigger file of an LED produced a lockdep
report before the fix. Repeating the test with the fix produced none.

Fixes: 25453aaffac0 ("power: supply: hold extensions_sem when creating LED triggers")
Signed-off-by: Gengda She <sgd1818520@gmail.com>
---
 drivers/power/supply/power_supply_core.c |  8 +++---
 drivers/power/supply/power_supply_leds.c | 33 +++++++++++++++---------
 2 files changed, 25 insertions(+), 16 deletions(-)

The test checked lockdep and did not reproduce an actual deadlock.
test_power registers its battery extension after the supply itself,
so the test did not cover a supply that already had an extension
when the triggers were created.

An extension that is registered after the two properties were looked up
still gets no triggers because power_supply_register_extension()
does not create them.

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 8196d23af534..c2b64ef650df 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -1838,11 +1838,11 @@ __power_supply_register(struct device *parent,
 	if (rc)
 		goto register_thermal_failed;
 
-	scoped_guard(rwsem_read, &psy->extensions_sem) {
-		rc = power_supply_create_triggers(psy);
-		if (rc)
-			goto create_triggers_failed;
+	rc = power_supply_create_triggers(psy);
+	if (rc)
+		goto create_triggers_failed;
 
+	scoped_guard(rwsem_read, &psy->extensions_sem) {
 		rc = power_supply_add_hwmon_sysfs(psy);
 		if (rc)
 			goto add_hwmon_sysfs_failed;
diff --git a/drivers/power/supply/power_supply_leds.c b/drivers/power/supply/power_supply_leds.c
index 538cc0440e53..7a33b1f36dcf 100644
--- a/drivers/power/supply/power_supply_leds.c
+++ b/drivers/power/supply/power_supply_leds.c
@@ -137,9 +137,6 @@ static int power_supply_create_status_triggers(struct power_supply *psy)
 {
 	int err = 0;
 
-	if (!power_supply_has_property(psy, POWER_SUPPLY_PROP_STATUS))
-		return 0;
-
 	power_supply_register_led_trigger(psy, "%s-charging-or-full",
 					  &psy->charging_or_full_trig, &err);
 	power_supply_register_led_trigger(psy, "%s-charging",
@@ -170,9 +167,6 @@ static int power_supply_create_online_trigger(struct power_supply *psy)
 {
 	int err = 0;
 
-	if (!power_supply_has_property(psy, POWER_SUPPLY_PROP_ONLINE))
-		return 0;
-
 	power_supply_register_led_trigger(psy, "%s-online", &psy->online_trig,
 					  &err);
 
@@ -187,15 +181,30 @@ void power_supply_update_leds(struct power_supply *psy)
 
 int power_supply_create_triggers(struct power_supply *psy)
 {
+	bool has_online, has_status;
 	int err;
 
-	err = power_supply_create_online_trigger(psy);
-	if (err)
-		goto err_remove;
+	/*
+	 * Check the properties under extensions_sem, but register the
+	 * triggers without it: led_trigger_register() takes LED subsystem
+	 * locks, and activating a trigger takes extensions_sem under them.
+	 */
+	scoped_guard(rwsem_read, &psy->extensions_sem) {
+		has_online = power_supply_has_property(psy, POWER_SUPPLY_PROP_ONLINE);
+		has_status = power_supply_has_property(psy, POWER_SUPPLY_PROP_STATUS);
+	}
 
-	err = power_supply_create_status_triggers(psy);
-	if (err)
-		goto err_remove;
+	if (has_online) {
+		err = power_supply_create_online_trigger(psy);
+		if (err)
+			goto err_remove;
+	}
+
+	if (has_status) {
+		err = power_supply_create_status_triggers(psy);
+		if (err)
+			goto err_remove;
+	}
 
 	return 0;
 

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

