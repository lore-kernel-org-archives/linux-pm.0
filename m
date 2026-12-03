Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326898;
	b=Jdlv6KBtYzaUvsJr5ELOnu42+kufoQyxeCAUeR1C7G1xaXVpHswv27oTCVQ9FWLkhMSO
	 1uyJlBg9omqGOxyEAVTi/RB/IXlxC0tZOrxqG5QI4LeoFbScl6v8CzQ1ar4p0WKKz1ThS
	 guECnyDze1VbMI7OdBZRzqR9TvsRGI0ARSJAjkmD6pJi/Lm/DdUeatB8EiBwPZzjFyje5
	 phv0lLnxzdZYg9NvH3Gw/MSWGsndGi7xLF/sf93h1HfDFZgdwwSfG97y/jmpqbTeZxYW9
	 T06u2IuQM9LqIAKCNe19PKyEwcBWVOqbLuoyGR/0f0GpJKjic7tHoIbOTPfhiljdGtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uhmYfhcvTJWrGsjOcpEmrcElosc2+DV20KLWHl+nIzg=;
	b=4YUQ0DVVz//nuyUXDoJAi/Q1igpNayd2ttlbqFeNPqX9euDnXHOXLJer6YZOWS8izkw8
	 8nN0pGuA/gclgkr9J7LQ1vfyTc0WP6vksFPmhObX8DE9CM7DF9SaA1ZCSMOWUMdmlVyOd
	 9nbKt2n6pe8hRWVTFPMAqvZ7BE5aZtA/D+6jp/sEF/O/mxdnrjXjl/tjAu3OYCF4B+yAf
	 BM9+z07hvi8sT3djFDui1HIdG5ukDTdqYA3FIi3XOMy2FQTLJwCb1SHWq1W4+jWztC3Zo
	 UbcG8kC5xTgw2N+aQiiJgS/RBUMLpN0HWxYau2Z+ouQ9pQ3JqsXqmES2IVVaC6DTT7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BKrf3hhJ;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 575AC60A3826
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 19:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 575AC60A3826
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BKrf3hhJ
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso273502c88.1
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 11:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796326897; x=1796931697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uhmYfhcvTJWrGsjOcpEmrcElosc2+DV20KLWHl+nIzg=;
        b=BKrf3hhJgSDLeUl5KdQu4V66QqvzSRbPAJlqE4E6xkndak8PLGm8RpMA+WQ4yBrWpm
         LAcYALrFiZMjVp4lI19xyxtTx10kvYHDaGTpvVNa3MZkLqjLcy6QYDCAF6CdmeFeJQwC
         ZsRkFSAWDrkzc+pNVHrsuQXYnctaM8MypcnKU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326897; x=1796931697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uhmYfhcvTJWrGsjOcpEmrcElosc2+DV20KLWHl+nIzg=;
        b=S2DT2/gJr11c/nbgazZCFEDK7gul9gA8fw59W4YFGPQAJPfJLifYdFQOkPwY2gA7U8
         i5gzpZK/3EEBS+esKLTnwA9ut+/Z1O27chzZAseEyLuKd6yFsCybnI2R4TKpkzOPpu15
         nUeg0hj2L8TiI0TxNW8MDhEbDMtJ/xnKvrfwgp432Q4T6+n8tVsYBh8D697XUbmHQ8I4
         DLimcH/t4MMubafHWFmVq8+bN8xIdnYFO2LU9slhbDBaMdKTr3aUvNR590XN9gfqgC9l
         IvF88PTC7dOd6Gevn+4/ZAJ9klVCGObDPGQXCjawbFFfxcnBUIrc9G54IBn4sNUXBK/3
         aJuQ==
X-Gm-Message-State: APuU4Z+8VHZLpTGRowm06WjCjGd5uIsQp6auZpDTFyiNUmTBGBYH0nI/
	KtRSY1ADGh85GzR5qOx5Z6zR/K9/ngF0MDcgC0E+xtxGat/gM5V+Wqd9CDkCwZznUckCtPejclO
	nfao=
X-Gm-Gg: AZFdTZeDq5jx2++wpZNjX5JgRN2lttEfq79tW4Z5/n7EsBtTlMgjlotH0GZtZb+nFt8
	HKtENVfmDut/WrL20g7iyZnJHIPL4haqfGPH14VAqjNnk05rSku26CmeAa25y7Os1An8usmNUAN
	5hJjSx6hqe9S9PeYLl9MgA6LKaI02zjoVekKRjCu3GTHRwLY2ZPHHQVizfp8LRpiXOQz74raHnF
	VIpOrbHaFMIbIpOe9dANAPlPh/ddtb9QV+huBoyQRLcwkwjzJNeXLH8rT3ErY1SW4ckdoBBGhyi
	NlAdA/9D4gJ41hWSl50E4ktthZxx4PIjPnqqJAp3OiVbdspqd8iJAeMOm4aiAyeNPiWQoavNti3
	2qEwhnECHmfpXLn8jNtkMNi2+pxASCcAnKH4vD7whdan1MC7Ah20MfYjCmN/YSoKXpfCpzivUhy
	CPjd2ZKpRuXEjDEWTIGAsW53/i4d8E6o+jRLuacc8CRak8lP+5cyFDeCERqHqJe6O3lyf2+Qx+J
	nzKWBgpbG8a9HYTBIQnjLqGpnzzpsfBrDMAJ5FzUpGhBpVNVhGKuxS2u+TCmdX1keljjHMhWzVN
	GERrPw08C3hTJSD6NJtCkq/puKt/WrKsPxgLnLl+6N9U/Q5zMC0BZfUcmpf6D3DbgVE=
X-Received: by 2002:a05:701b:2719:b0:1b5:a525:aee5 with SMTP id a92af1059eb24-1b5a525b322mr17146943c88.36.1796326897345;
        Thu, 03 Dec 2026 11:41:37 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:4525:1fcf:d79:44a0])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1b5d6455949sm236888c88.9.2026.12.03.11.41.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:41:36 -0800 (PST)
From: Brian Norris <briannorris@chromium.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev,
	Alan Stern <stern@rowland.harvard.edu>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Brian Norris <briannorris@chromium.org>
Subject: [PATCH 2/5] PM: runtime: Document automatic last_busy updates for idle/put helpers
Date: Thu,  3 Dec 2026 11:41:03 -0800
Message-ID: <20261203114105.2.I784485714a0b997df1c2f7bc62008d17be89126c@changeid>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203194116.2654103-1-briannorris@chromium.org>
References: <20261203194116.2654103-1-briannorris@chromium.org>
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

Now that rpm_idle() and __pm_runtime_idle() automatically update
power.last_busy before suspending or dropping the usage count [1],
update the kernel-doc comments for pm_runtime_idle(), pm_request_idle(),
and pm_runtime_put() to reflect this.

Also clarify in pm_runtime_autosuspend() that it respects the
autosuspend delay unlike pm_runtime_suspend(), since this remains as a
rare case where *_autosuspend() suffixes represent important
differences.

Factor these updates into Documentation/power/runtime_pm.rst, where
there are fewer cases where pm_runtime_mark_last_busy() is needed.

[1] commit 26236a3e8803 ("PM: runtime: Update last_busy before calling rpm_suspend() in rpm_idle()")
    commit f25af755f2fe ("PM: runtime: Avoid suspends without respecting autosuspend delay")
    commit 236d545edb01 ("PM: runtime: Update last_busy in all rpm_idle() paths")

Signed-off-by: Brian Norris <briannorris@chromium.org>
---

 Documentation/power/runtime_pm.rst | 11 +++--------
 include/linux/pm_runtime.h         | 21 ++++++++++++---------
 2 files changed, 15 insertions(+), 17 deletions(-)

diff --git a/Documentation/power/runtime_pm.rst b/Documentation/power/runtime_pm.rst
index 569456591071..d29d45b437b4 100644
--- a/Documentation/power/runtime_pm.rst
+++ b/Documentation/power/runtime_pm.rst
@@ -405,8 +405,9 @@ probe. This can happen with systems such as the network device layer.
 It may be desirable to suspend the device once ->probe() has finished.
 Therefore the driver core uses the asynchronous pm_request_idle() to submit a
 request to execute the subsystem-level idle callback for the device at that
-time.  A driver that makes use of the runtime autosuspend feature may want to
-update the last busy mark before returning from ->probe().
+time.  Because pm_request_idle() updates the last busy mark automatically,
+drivers using autosuspend do not need to update it before returning from
+->probe().
 
 Moreover, the driver core prevents runtime PM callbacks from racing with the bus
 notifier callback in __device_release_driver(), which is necessary because the
@@ -1096,12 +1097,6 @@ accordingly.
 		pm_runtime_set_autosuspend_delay(dev, 2000);
 		pm_runtime_use_autosuspend(dev);
 
-		/*
-		 * Update last busy timestamp so the driver core's post-probe
-		 * pm_request_idle() respects the autosuspend delay.
-		 */
-		pm_runtime_mark_last_busy(dev);
-
 		/*
 		 * devm_pm_runtime_enable() ensures that pm_runtime_disable()
 		 * and pm_runtime_dont_use_autosuspend() are called upon driver
diff --git a/include/linux/pm_runtime.h b/include/linux/pm_runtime.h
index db28b46bd0cb..7e27700aef21 100644
--- a/include/linux/pm_runtime.h
+++ b/include/linux/pm_runtime.h
@@ -355,9 +355,8 @@ static inline int pm_runtime_force_resume(struct device *dev) { return -ENXIO; }
  * pm_runtime_idle - Conditionally initiate autosuspend of a device or suspend it.
  * @dev: Target device.
  *
- * Invoke the "idle check" callback of @dev and, depending on its return value,
- * initiate autosuspend of @dev or suspend it (depending on whether or not
- * autosuspend has been enabled for it).
+ * Update the last access time of @dev, invoke its "idle check" callback, and
+ * if successful, initiate autosuspend of @dev (if enabled) or suspend it.
  *
  * Return:
  * * %0: Success.
@@ -406,7 +405,8 @@ static inline int pm_runtime_suspend(struct device *dev)
  *
  * First update the last access time, then initiate autosuspend of @dev or
  * suspend it (depending on whether or not autosuspend is enabled for it)
- * without engaging its "idle check" callback.
+ * without engaging its "idle check" callback. Unlike pm_runtime_suspend(),
+ * this respects any configured autosuspend delay.
  *
  * Return:
  * * %1: Success; device was already suspended.
@@ -445,8 +445,10 @@ static inline int pm_runtime_resume(struct device *dev)
  * pm_request_idle - Request an asynchronous idle check for a device.
  * @dev: Target device.
  *
- * Asynchronously request the PM core to evaluate whether @dev can be idled
- * or suspended, invoking its ->runtime_idle() callback if provided.
+ * Update the last access time of @dev and asynchronously request the PM core
+ * to evaluate whether @dev can be idled or suspended, invoking its
+ * ->runtime_idle() callback if provided (and respecting any configured
+ * autosuspend delay if autosuspend is enabled).
  *
  * Return:
  * * %0: Success.
@@ -578,9 +580,10 @@ static inline int pm_runtime_resume_and_get(struct device *dev)
  * pm_runtime_put - Drop device usage counter and request asynchronous idle check.
  * @dev: Target device.
  *
- * Decrement the runtime PM usage counter of @dev. If the counter reaches zero
- * and the device has no active child dependencies, asynchronously request the
- * PM core to idle or suspend the device.
+ * Update the last access time of @dev and decrement its runtime PM usage
+ * counter. If the counter reaches zero and the device has no active child
+ * dependencies, asynchronously request the PM core to idle or suspend the
+ * device (respecting its autosuspend delay if autosuspend is enabled).
  */
 static inline void pm_runtime_put(struct device *dev)
 {
-- 
2.56.1.915.g69d5ec7298-goog

