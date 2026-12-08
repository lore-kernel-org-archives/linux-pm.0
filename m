Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690268;
	b=5MU03a4PXahC7AeLpM/9m1WJiyQiBDQrgdFxpAhejPTxtPwlE2mxg8WjqPRHLY4LD6vM
	 fm89Z4zZGwtKNAyAWk3FpKX9hYJspbkaSQe8AUzaaMzWNYQ3wlzPB4Zhfcx1DYtp/3U6c
	 gnx0Bih2mbNoZAPwA723wKfHk5/1ZCUaxLBRiYqMDIEOs6I3vsNXP6Y81W3rffNpfrIuw
	 cMnZqWh/X8LVKQTh9wR/7QfM9P8dtOmHgdPp3zGmQ/C67XRAJNNwr1NFRxZyKUlt5C8yW
	 cIk3ewQpVyUeLyqju9gYlCwn1A1HSiuL+6/YVL9N5jCm+ruSt/DheMB66aocvg8Ul3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e+NY6ICHaX93mW9w+/hyoBIuiWPnN0D+tjBiUuhI7sU=;
	b=WcPWDzFfLQNEZwF5EAB2w45lXX6w2syR66RUuJ8AgmkT/QcNYurYGjkjS3aPzPTTqlFR
	 kGayv6/nRkyWgjYUQJCZ8LNFG3zxd9jj1RLSq6QL6Zrk3hnRMH9+dd1OCoxEG8epu6cHY
	 SalJjz6rw7NiEPY73rQR4wf6kg+42BemA/q5ZWBQys23UYbQu2+9YZ+xOvKXRUk6mV9Pa
	 udXyGTvMRIRC7MTX83PvOUonPJt6NjyKiOX5G4/LM45Vde8pYwWIRtSUZlpXT44sW/6Ns
	 da2E2fqUb/1YxPTlFAG5tUdQ5NIeYnqP5ZXvnVNLvgH1FU1JUqkpS2UY5q2EDSixSXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXRzqtFR;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFA8606A32F
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 00:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AFA8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXRzqtFR
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so189179a91.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 16:37:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690267; x=1797295067; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e+NY6ICHaX93mW9w+/hyoBIuiWPnN0D+tjBiUuhI7sU=;
        b=xXRzqtFR62xSHtEhTxR07CvHFlC0N4JpIfkBkB9xRM3ylVaEPiFAuaev+t4475UKdM
         eUPb8rWlZh78SGpwTeQgyIWdVUtfxOVoXYR+TN3o3cRly+vgeELNcsLNr//HlLPAKqc3
         tj5WcgyFEx88grJJ/F8hle8b5YfKS7U9q6CuIZmumx3jMhQBBsjYQK5Q2649V3WfuSjP
         FEeP9BcVWbcyitU4ZNYHyPQi4QJYZQQTMpS+6PNQqzG3MLpMukwCsCyy6LRSjYzErxVj
         WluXAuni75U+yI8GnckpvcDkJ4gGHm0fzRyR963tjh9T1Cugu0PXtk0kg7RwnLELb64Q
         1/zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690267; x=1797295067;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e+NY6ICHaX93mW9w+/hyoBIuiWPnN0D+tjBiUuhI7sU=;
        b=mJuCHyYQK2L87eDIst/hDf4KgWZi0KfZs5KoCEe+zz9PrG0ZtRFMm7wt7fBgg79SXs
         QGQmSrmfihWYrf3Sgg5EKixdsJPOVX6qD+yoPbrLbepHn2tFUA6YmllXZriH+ugB7uSw
         9aIExcfNCCgwZy/oGrnfkyyi9Sbf9F8gAIKa/7VIztw6x+GibFsyQcJbnuGWdQL+WmNX
         v7JgrE/DiXFADAnsRG1AdxeSL5vamkqVeVYDtTwjupLCAZiesv4JKoJ4s3aMXNobCKeK
         0zMvVa746myBb3VXEbxUdwKIjZhS3KWJr+fc90jNM4AmfzFgxgJSj5nan9WoYgDamf6g
         pN7A==
X-Forwarded-Encrypted: i=1; AL+hErEA5ewdt04NiFvuPI7hFbXX4LsHMa2X1gvU//3z9DGoPVIBKhc1vw3JWnPSjtmc2siiXWzhvSIyiA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEmXU3/OxAh94wR2x1PP1eV2Oz4K58OmMJA/CQERztyJU3oA3mr
	RthmrDEKFKeX5ma3V86TWbZqdjY8TUUyFm21kxkYV9G2LWo9apUAfaPI
X-Gm-Gg: AZFdTZdngoGAYfgSVBKBryt+qxUEdnOEyyQ8jWTNas4mr5P5ASjceaKyTayEY51Fks2
	Ki/Aa2nzrG+nsfIONx9R/y8k5YFbyc0mN1ZmmeIUrGl6g0eIpos6WxLr2iDco2KvHWMXaBa0fUc
	Xq6Giw/dewS2bE6rUuGTPvHLH7N/Qo8hIYvG5Y6Xq+SW/xSdduFn7hkQzscMpRDe28NrUa7NM49
	SV9+GAaxN9FHn/7P+6CK0+ZimymfIKZvW2G0Wk0xBfqv9kiZBhaeR/Y84LlMIGEh1plaRYXLTil
	cgqZXzGwU+EKvJZ5dPtZOHHenwxnHW6vIPSzvuTyyzXyN3bgD/UJrxltPUGOmOI20bfHboeDa4U
	Wecbf3uuv5A+jXuaT7R0K4wW/yHYOiWBnYCheiFe4kLruqYdvvgBqgSDy9VlV9E7zKRohYNjqVv
	8URa2PKzwKDCsBXL0VF7GaY6ntxT3CS9UzXz1RbPBOaw09xmqygxE1fbeA8VAYvkIBEsw322FFB
	YHDgHrEMljiDjN+6okh/OZitagP62uDuMSy/Qd0RCgDonWpNZ9cwtIEKTczayaiLPzznOlkYgu4
	mRKhI8K4/+ufgllU9wjb8nXfHnrNJgP4LGTB+bB7syv9HZgvzMNcHPo1UKd97ryiXjUHpw==
X-Received: by 2002:a17:90b:4a48:b0:3b4:1352:6ae with SMTP id 98e67ed59e1d1-3b5e06a2473mr11337238a91.30.1796690267255;
        Mon, 07 Dec 2026 16:37:47 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda8849sm1374293a91.8.2026.12.07.16.37.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:37:46 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Hans de Goede <hansg@kernel.org>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>,
	Sebastian Reichel <sre@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] devm-helpers: Disable work instead of cancelling it on detach
Date: Tue,  8 Dec 2026 08:37:08 +0800
Message-ID: <20261208003708.568232-1-ericyunlinchiang@gmail.com>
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

A driver must set up a work with devm_(delayed_)work_autocancel() before
anything that can queue it, such as an IRQ or a power supply. Doing it
the other way around is a driver bug: the source can queue the work
before it is initialised, and since devres releases in reverse order,
the source is still live after the work has been cancelled on detach
and can queue it again, to run after the driver's devm memory is freed.

Such drivers have to be fixed; this change only makes the helpers more
robust against the bug, it does not make that order correct. Make the
helpers use disable_work_sync() and disable_delayed_work_sync(), so that
when a driver gets the order wrong, a late queue is dropped instead of
running the work on freed memory. The next probe initialises the work
again, which re-enables it. Say both in the kernel-doc.

Link: https://lore.kernel.org/r/7c433036-fb74-4428-974d-fe8ae3e7de8e@kernel.org
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
Changes in v2:
- Not RFC any more.
- Reworded the commit message and kernel-doc as Hans asked: setting up
  a source before the work is a driver bug, and disabling the work only
  makes the helpers robust against it. The existing kernel-doc lines
  are unchanged; each helper gets one new paragraph.
- Dropped the comparison with the comment at the top of the header: as
  Matti pointed out, that comment is about mixing remove() and devm
  cleanup, which is a separate problem from the initialisation order.
- Dropped the list of affected drivers. They are fixed separately, and
  neither side depends on the other:
  regulator: qcom_spmi: Initialise OCP work before requesting its IRQ
  power: supply: generic-adc-battery: Initialise work before psy registration
  power: supply: adc-battery-helper: Initialise work before psy registration
- v1: https://lore.kernel.org/r/20261207005417.2257231-1-ericyunlinchiang@gmail.com

A queue attempt after detach is now dropped instead of run. None of the
66 in-tree users queues and expects the work to run after its own
autocancel action; their flushes are all in probe, remove(), suspend,
resume or shutdown.

Tested: the local KUnit test from v1, rerun on v7.4-rc6 under UML with
KASAN. A device-managed timer that queues the work is set up before
devm_work_autocancel() and keeps queueing while the device is
unregistered. Without this patch KASAN reports slab-use-after-free in
3 of 3 runs, with it in none. With the source set up after the helper
both are clean, and unbinding and binding again still lets the second
probe queue the work. Built all 66 users with allmodconfig W=1 on
x86_64, and the 61 of them that build on ARM: no new warnings.

Also run on an AST2600 BMC (Linux 6.18, no KASAN): an out-of-tree module
built once against each header, with the same source-before-helper
order and the work counted after the autocancel action. Old header: the
work was queued and ran after detach in 5 of 5 runs (40 times in all);
new header: 0. Re-probing ran the work normally with both.

This change was prepared with the help of an AI coding assistant
(Claude); I reviewed it and stand behind it.

 include/linux/devm-helpers.h | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/include/linux/devm-helpers.h b/include/linux/devm-helpers.h
index 708ca9131..f79eca15d 100644
--- a/include/linux/devm-helpers.h
+++ b/include/linux/devm-helpers.h
@@ -28,7 +28,7 @@
 
 static inline void devm_delayed_work_drop(void *res)
 {
-	cancel_delayed_work_sync(res);
+	disable_delayed_work_sync(res);
 }
 
 /**
@@ -42,6 +42,12 @@ static inline void devm_delayed_work_drop(void *res)
  * driver is detached to avoid accessing removed resources.
  * devm_delayed_work_autocancel() can be used to omit the explicit
  * cancellation when driver is detached.
+ *
+ * Call this before setting up anything that may queue the work, such as an
+ * IRQ or a power supply. Setting such a source up first is a driver bug: it
+ * can queue the work before it is initialized. The work is disabled rather
+ * than only cancelled on detach, so that such a bug cannot also make the work
+ * run after the driver's resources are released.
  */
 static inline int devm_delayed_work_autocancel(struct device *dev,
 					       struct delayed_work *w,
@@ -53,7 +59,7 @@ static inline int devm_delayed_work_autocancel(struct device *dev,
 
 static inline void devm_work_drop(void *res)
 {
-	cancel_work_sync(res);
+	disable_work_sync(res);
 }
 
 /**
@@ -67,6 +73,12 @@ static inline void devm_work_drop(void *res)
  * is detached to avoid accessing removed resources.
  * devm_work_autocancel() can be used to omit the explicit
  * cancellation when driver is detached.
+ *
+ * Call this before setting up anything that may queue the work, such as an
+ * IRQ or a power supply. Setting such a source up first is a driver bug: it
+ * can queue the work before it is initialized. The work is disabled rather
+ * than only cancelled on detach, so that such a bug cannot also make the work
+ * run after the driver's resources are released.
  */
 static inline int devm_work_autocancel(struct device *dev,
 				       struct work_struct *w,

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

