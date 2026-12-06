Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577746;
	b=Zsbp20Rsy1XMDW6Fx6xVi+h6HGmkqyzUb/e4uSmfhtdV33DudZatk/CM21jq01iUgza3
	 dX5k5ZyENrvgCWi8ltu0ZWDpz07123Oie8gGj1znKZtBfmXgqdhDdA+DTHj8/mm0gi76h
	 FxX9h4rf5Vm1PIsKcrjI+cOwRnimfNYCDaxzeOJ/eLg5aPMzi9W43i3+rTExUgi9OWJDd
	 RfOaus+TCHl0dvAx75AOQpilMt+vxF5aiDHHCWz5/o5rX3CZEsX9uuim5I2zaR53d/183
	 sZnsrmQeKrpUGnitxcYcNmgg3pVrY3mjob9xiqnJ4oRE6bX7NPykrUP7yaA8VI5hyRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Jn230KylT92dHqKN4GBNmleLVSovCRaOptxCXrRXj/E=;
	b=eWC/dtez9JFRw2z+LGAynsq/CZRJh7QYtZskoAmUPJbZu6UBNc4U8Hzkj/OEIUWhLl/l
	 Ff9syKeuv9EK8xHq3q+2g7BcwlEFHMRd1ZzX76xjsDgvXE3jSInyWGZVvmHMzxFHhH2rq
	 FotaXndMKdHKIqH0moupoUWkiZmPvnFkr1gp1GluAgTX9MTs00IF/nRoWHnp7Bq+tahvt
	 JvBpyWO4G3FaX5HcNBhnq0sl4WpuxnPwcw+GVxeq4pUM6LeUZbMn43e9uvZxim0TyDmvs
	 ZJ3Q4iLJNXwd9NgQytXyOiQ8IN+OU+SJ+zNoXhBRYn7Y17uccKuTVsSvA8FilWbQ2OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XoZ7exD1;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12BE606A31F
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 17:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D12BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XoZ7exD1
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so4393776eec.0
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 09:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577745; x=1797182545; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jn230KylT92dHqKN4GBNmleLVSovCRaOptxCXrRXj/E=;
        b=XoZ7exD17YIwitojBIUs1Sfi99zHbSDjmQw38v9SsH4vqOxe6q9oidARtQfSo5rrs/
         0u1sv1IPw+0bH8xOai3MZybvTqaQWAMA27FMMn4IIyWx14aXxDGSTdscFXgiRBpTxnZC
         /bLcFuILTA1wewKDuAtBPYdm4ydyAnzv4HHq1OvVj8jyvfAjxr7Xg9kAroEpWn+IQKg5
         MrZTqyZDHfMeHb23qrcPc64TrkQ5nv37rszssKA9sKCFI238Gsmq1yR3xa+69pafI5go
         VCoh2ZTdeX7xThdNqBMUJSM2PGhpQSEPLa1RMg+IXQF7A5Er/w58E24a63RKihCuZUf+
         SX6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577745; x=1797182545;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jn230KylT92dHqKN4GBNmleLVSovCRaOptxCXrRXj/E=;
        b=IrAGnfhqrAcosB9VJ0QZK7ODSUviVTgBxiexVcvUcft2XbRZjAdb6miSmraAyaMq3n
         LtR49+D4PTYr/KKxQs1c2PvYZqPhPLDxVuDdYccqLvYM34rfQDP+gZ8V+41v9lHKGb7z
         8Zsp3kd8UL4xQGVHSTywAKJH08wnvxBM6qdlDu2BuuA2Vi2sLA/Z3f2SsJ4HzFinTsfc
         ZI5gd4TfTl87hlyN57OykRgMzRvrByFxhKFBbT0uqogA4j1cjPpFcjmpJC9nAya0lKAy
         dC9serI3AaxU60dkTb8ENNXc+58hv0bn1oSZWAai+bsSesa6Sxb6LgDS4CyZFvAivZyZ
         G7PA==
X-Forwarded-Encrypted: i=1; AL+hErEYXqsybdI6hS76VUkalhLcnAwOc77XjdlgSDOF18qzxOkM7/udyRFcX7l2RSAm6QzclaQmkKTMKw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHxlE6mibw/J6wd56FemtMaHTffWE+RLpPz2Ie+JodbRWuutuWO
	jWFG8aEfEXgpqHsFxlMxhVGSxK4qZFAeiJLVuPdGsEaP4hviZHBdeR9IXvA1EKmmzZbrekpYD08
	MHPIdfaU23g==
X-Received: from dyboe16.prod.google.com ([2002:a05:7301:3d10:b0:386:f19c:18bb])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:d40d:b0:383:f646:9feb
 with SMTP id 5a478bee46e88-38751fe4bb9mr9000075eec.2.1796577744880; Sun, 06
 Dec 2026 09:22:24 -0800 (PST)
Date: Sun,  6 Dec 2026 09:22:21 -0800
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172221.3910807-1-irogers@google.com>
Subject: [PATCH] power: supply: ab8500_fg: Put kobject and wait for release on
 sysfs exit
From: Ian Rogers <irogers@google.com>
To: Linus Walleij <linusw@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

ab8500_fg_sysfs_exit() only called kobject_del(&di->fg_kobject) without
kobject_put(), leaking the kobject name allocation on unbind, and
ab8500_fg_ktype lacked a .release callback while struct ab8500_fg is
devm-allocated. On probe failure or unbind, devm frees struct ab8500_fg
without waiting for final kobject cleanup (for example under
CONFIG_DEBUG_KOBJECT_RELEASE=y).

Add a completion-based release callback to ab8500_fg_ktype and call
kobject_put() followed by wait_for_completion() in ab8500_fg_sysfs_exit()
and the error path of ab8500_fg_sysfs_init().

Fixes: 13151631b5bd ("ab8500-fg: A8500 fuel gauge driver")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) was queued
  in driver-core-next for v7.5-rc1 via commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), and commit 45eeed1f8094 ("kobject:
  Require explicit initialization of struct kobj_type::release") annotated
  struct kobj_type::release and marked remaining sites with broken kobject
  lifetime using FIXME comments. This patch resolves one of those FIXME
  sites.

  [1] https://lpc.events/event/20/contributions/2392/

Notes:
  Based on driver-core-next (commit 45eeed1f8094, queued for v7.5-rc1).
  If this looks good, please let us know whether you prefer to Ack it for
  driver-core-next ahead of v7.5-rc1 or pick it up via the subsystem tree
  after v7.5-rc1.

  An AI coding assistant helped audit teardown/error paths and locking,
  verify Fixes commits, and draft the changelog. Build-tested with
  LLVM=1 (arm64 allyesconfig) and checked with scripts/checkpatch.pl --strict;
  not runtime-tested on hardware.

 drivers/power/supply/ab8500_fg.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/drivers/power/supply/ab8500_fg.c b/drivers/power/supply/ab8500_fg.c
index f5a0bb821ee8..fc680555aa19 100644
--- a/drivers/power/supply/ab8500_fg.c
+++ b/drivers/power/supply/ab8500_fg.c
@@ -191,6 +191,7 @@ struct ab8500_fg_flags {
  * @fg_check_hw_failure_work:	Work for checking HW state
  * @cc_lock:		Mutex for locking the CC
  * @fg_kobject:		Structure of type kobject
+ * @fg_kobject_unregister:	Completion for fg_kobject release
  */
 struct ab8500_fg {
 	struct device *dev;
@@ -234,6 +235,7 @@ struct ab8500_fg {
 	struct delayed_work fg_check_hw_failure_work;
 	struct mutex cc_lock;
 	struct kobject fg_kobject;
+	struct completion fg_kobject_unregister;
 };
 static LIST_HEAD(ab8500_fg_list);
 
@@ -2538,15 +2540,15 @@ static struct attribute *ab8500_fg_attrs[] = {
 };
 ATTRIBUTE_GROUPS(ab8500_fg);
 
+static void ab8500_fg_release(struct kobject *kobj)
+{
+	struct ab8500_fg *di = container_of(kobj, struct ab8500_fg, fg_kobject);
+
+	complete(&di->fg_kobject_unregister);
+}
+
 static const struct kobj_type ab8500_fg_ktype = {
-	/*
-	 * FIXME: Broken kobject lifetime (needs follow-up fix): fg_kobject is
-	 * embedded in devm-allocated struct ab8500_fg; ab8500_fg_sysfs_exit()
-	 * only calls kobject_del() (never kobject_put()) before devm frees the
-	 * struct on unbind, and on ab8500_fg_sysfs_init() failure kobject_put()
-	 * races with devm freeing the struct on probe failure.
-	 */
-	.release = NULL,
+	.release = ab8500_fg_release,
 	.sysfs_ops = &ab8500_fg_sysfs_ops,
 	.default_groups = ab8500_fg_groups,
 };
@@ -2560,6 +2562,8 @@ static const struct kobj_type ab8500_fg_ktype = {
 static void ab8500_fg_sysfs_exit(struct ab8500_fg *di)
 {
 	kobject_del(&di->fg_kobject);
+	kobject_put(&di->fg_kobject);
+	wait_for_completion(&di->fg_kobject_unregister);
 }
 
 /**
@@ -2573,11 +2577,13 @@ static int ab8500_fg_sysfs_init(struct ab8500_fg *di)
 {
 	int ret = 0;
 
+	init_completion(&di->fg_kobject_unregister);
 	ret = kobject_init_and_add(&di->fg_kobject,
 		&ab8500_fg_ktype,
 		NULL, "battery");
 	if (ret < 0) {
 		kobject_put(&di->fg_kobject);
+		wait_for_completion(&di->fg_kobject_unregister);
 		dev_err(di->dev, "failed to create sysfs entry\n");
 	}
 

base-commit: f62fba71a846ebe59423bfd057af023b418935a0
prerequisite-patch-id: 0c92fd08a2376cb98bfbdcef5ba7bcb32075d477
prerequisite-patch-id: 1e2cd2b77bef1c236921c67ffb4806ee7cded3b1
prerequisite-patch-id: 88457d4b66de450f7202f3723fd8a53cf0b82f4e
prerequisite-patch-id: dd14276baa6d3a7d32438adbcf5c4e4b750911c6
-- 
2.56.1.915.g69d5ec7298-goog

