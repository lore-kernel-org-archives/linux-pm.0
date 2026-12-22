Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953399;
	b=tL+zswfpGHwV+wWkfi3Oy0lBJpnNNToB4TUeoBLA55wL5EqLcD/ZOV5WuJ/WnlpgAIQs
	 sZSVe0eM1wzga3IUrqQ+j7Q3wcGo/OSYPXRCyd1WmKStYW5EUlNOqaaNA5HrZBy59842B
	 jWuAt6Xv+Ru/7eDud7dUfDwRD5R0B63D1nVFUDoseHPT9AIPxDMhKYaLaHr5VLkLPII0e
	 z5Y72by/9GgTPGKHfbwheiBGaXErFxiALhHhHVwIqpkT9gmsdjovMLFvzS5Y+8qvo6SZn
	 gKyaBr56o+KO1assfS6fYd1kXgmPyN9Zt51pJu1cugfCAD+xfr93n7WVODHbXTbki8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=LmuhOl+Njv5MhlRSm8jOPaIGwrO53wFBWtEiUoYdy4o=;
	b=xhax5uDOPOex4NHQfJTV7IPwEArXV/rySsxuwecP9N9FdNNu4PKKWYEioKwUuyrk9KbC
	 m8EKsfEqARkFaMmjtt9S56xJ/i6tmYlIu/sWtf5N41abmrzTKlWpMNbPdehIXYFE777nN
	 3sQWG4SBw+VUKu4vEqdzRjt5sHiTxKIhpuRUj64CaP3wCjtxKxcRS2n0+QA+BXmETCNLP
	 hkvZYoM5jlhNTIowQU1hYQ0NspvSabudnf69EGgJ2ow7oaI9f+1qKKOGLjR8KQL9iVybj
	 oIQk7nIe0Y7hXt2xbuVz/CRA86edKSgo9YABWXqafNUrQ5wi1myn96WyNlpjwP8d1mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jglow.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iHB3ksTv;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83AC4606A31A
	for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 15:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83AC4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jglow.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iHB3ksTv
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc0743d26bso9092205e9.3
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 07:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797953398; x=1798558198; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LmuhOl+Njv5MhlRSm8jOPaIGwrO53wFBWtEiUoYdy4o=;
        b=iHB3ksTvOCrMoQhLRjYPsdOSrfHgl/jNYAcjSWDm0F23V/lKYc99UbdcA8nB1LSzpB
         Vo+9Gd/E/n8bLr6P5/sU2V1w1KxnCW2MX9H1WHjdZG0Pf6vCsfBJyt0XY1bj8l4k7Bek
         iY9frRn2p/0MXZb650rsG4aR5wTa6BgStSG6CbZXZfmGIPY1YVw5J33LOIPtfuXYl5DI
         q2dPg5N8Uze2GBwxathyZfE5ExJAESUtLy95qiDFi9BEdoTxkDktzDYYac8gStJ5zg57
         MrHY0SCvTy8NBSxzpXllkOvLSszZoFBnMdU9Hh0D7lYNnS8lYRKGVZL92GyA/HEC1vYV
         bWeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953398; x=1798558198;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LmuhOl+Njv5MhlRSm8jOPaIGwrO53wFBWtEiUoYdy4o=;
        b=qDrv4fIiiBAN8cvoHhBrZYE4XMt8jHJ3WizCcFdbPyTxkiUOjEnn3hC0v9SALNx4sh
         EW+8nMeBiolkxZdUYIYWCaL8ldMOcPWdP5fKEC8guzMZrCV9xxXATgka1+erT6Kugns7
         Hv6N00Ga12/PKMsiG9cktUM9nX1yXGR2m/AZsDpcKWC7zZUK6VOEyhQ0F/L2EfaiMpZP
         kooWoOpxK+cDB3yo1AVxP6oCkfoEPXa44SXZ/uHssmTRy++8B6lDWT57ZZtCTFhBlrw/
         vcsTl9BOQzDrYKAiXhlb07eXYyK49HbFIyolBIpmldE4kyYl1N9Svpngfg9D8LEMidkQ
         miqg==
X-Forwarded-Encrypted: i=1; AL+hErHrUQkYWByL2yy3YK5cXqJI0vQdBCuJcae/Gn3WQXRcSrBUB8CnNymB1Y7XpqnyUe6jfa1wRioQtA==@vger.kernel.org
X-Gm-Message-State: AB4q+uENw5lIIUcf2r4DO80vRso1GATDRqt9E2wkIxl5dNR4sNnCXrPy
	Ae86MbpTk3wYm5snz4sTH6f3aK29oX1BPsnTqQYc8Rxkw8XYgNlR8/f7KARLppBRo9VrhGwAWIp
	9xA==
X-Received: from wmla9.prod.google.com ([2002:a05:600d:2389:b0:4bd:b873:b414])
 (user=jglow job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:5704:b0:4bd:8348:62b1
 with SMTP id 5b1f17b1804b1-4bdcf8aa300mr34872175e9.13.1797953397790; Tue, 22
 Dec 2026 07:29:57 -0800 (PST)
Date: Tue, 22 Dec 2026 15:29:31 +0000
In-Reply-To: <20261222152931.4063677-1-jglow@google.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222152931.4063677-1-jglow@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222152931.4063677-2-jglow@google.com>
Subject: [REPRODUCER] pmdomain: core: Race two runtime suspends
From: "=?UTF-8?q?Jakub=20G=C5=82owacki?=" <jglow@google.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Brian Norris <briannorris@chromium.org>, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Here is the KUnit reproducer for c27fbf5a02c3. It first checks that
sequential puts power off the domain. It then releases two workers on
separate CPUs to drop their references. Both puts can succeed and both
devices can be suspended while the domain stays on.

  ./tools/testing/kunit/kunit.py run --arch=x86_64 \
      --kunitconfig=drivers/pmdomain --qemu_args="-smp 4" genpd

The test skips on one CPU. It stops at the first failure or after
2,000 rounds. A pass doesn't rule out the race.

This is for reproduction, not inclusion. The test selects the hidden
PM_GENERIC_DOMAINS symbol to run on x86 without a platform provider.
I used an AI coding assistant to write the test and run it in QEMU.

---
 drivers/pmdomain/.kunitconfig        |   4 +
 drivers/pmdomain/Kconfig             |  10 ++
 drivers/pmdomain/Makefile            |   1 +
 drivers/pmdomain/tests/genpd_kunit.c | 187 +++++++++++++++++++++++++++++++++++
 4 files changed, 202 insertions(+)

diff --git a/drivers/pmdomain/.kunitconfig b/drivers/pmdomain/.kunitconfig
new file mode 100644
index 0000000..a27fce4
--- /dev/null
+++ b/drivers/pmdomain/.kunitconfig
@@ -0,0 +1,4 @@
+CONFIG_KUNIT=y
+CONFIG_PM=y
+CONFIG_GENPD_KUNIT_TEST=y
+CONFIG_SMP=y
diff --git a/drivers/pmdomain/Kconfig b/drivers/pmdomain/Kconfig
index 20aea5f..b2dbc35 100644
--- a/drivers/pmdomain/Kconfig
+++ b/drivers/pmdomain/Kconfig
@@ -1,6 +1,16 @@
 # SPDX-License-Identifier: GPL-2.0-only
 menu "PM Domains"
 
+config GENPD_KUNIT_TEST
+	tristate "KUnit stress test for generic PM domains"
+	depends on KUNIT && PM
+	select PM_GENERIC_DOMAINS
+	help
+	  Use KUnit to test runtime suspend in a shared power domain.
+	  Check that the domain powers off after two devices suspend first
+	  in sequence and then on separate CPUs. This test needs two online
+	  CPUs and may miss the race even if the kernel is affected.
+
 source "drivers/pmdomain/actions/Kconfig"
 source "drivers/pmdomain/amlogic/Kconfig"
 source "drivers/pmdomain/apple/Kconfig"
diff --git a/drivers/pmdomain/Makefile b/drivers/pmdomain/Makefile
index 2523857..d8244ee 100644
--- a/drivers/pmdomain/Makefile
+++ b/drivers/pmdomain/Makefile
@@ -21,3 +21,4 @@ obj-y					+= thead/
 obj-y					+= ti/
 obj-y					+= xilinx/
 obj-y					+= core.o governor.o
+obj-$(CONFIG_GENPD_KUNIT_TEST) += tests/genpd_kunit.o
diff --git a/drivers/pmdomain/tests/genpd_kunit.c b/drivers/pmdomain/tests/genpd_kunit.c
new file mode 100644
index 0000000..2fad2d6
--- /dev/null
+++ b/drivers/pmdomain/tests/genpd_kunit.c
@@ -0,0 +1,187 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Overlapping runtime suspends in a shared power domain. */
+
+#include <kunit/test.h>
+#include <linux/completion.h>
+#include <linux/cpu.h>
+#include <linux/device.h>
+#include <linux/jiffies.h>
+#include <linux/pm_domain.h>
+#include <linux/pm_runtime.h>
+#include <linux/workqueue.h>
+
+struct suspend_pair {
+	struct generic_pm_domain pd;
+	struct kunit *test;
+	struct device *a, *b;
+};
+
+KUNIT_DEFINE_ACTION_WRAPPER(unregister_device, root_device_unregister, struct device *);
+
+static void genpd_test_remove(void *data)
+{
+	struct suspend_pair *pair = data;
+
+	KUNIT_EXPECT_EQ(pair->test, pm_genpd_remove(&pair->pd), 0);
+}
+
+static void genpd_test_detach(void *data)
+{
+	struct device *dev = data;
+	struct suspend_pair *pair = dev_get_drvdata(dev);
+	int ret;
+
+	pm_runtime_disable(dev);
+	device_lock(dev);
+	ret = pm_genpd_remove_device(dev);
+	device_unlock(dev);
+	KUNIT_EXPECT_EQ(pair->test, ret, 0);
+}
+
+static struct device *genpd_test_add(struct suspend_pair *pair, const char *name)
+{
+	struct device *dev = root_device_register(name);
+	struct kunit *test = pair->test;
+	int ret;
+
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, dev);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, unregister_device, dev), 0);
+	device_lock(dev);
+	ret = pm_genpd_add_device(&pair->pd, dev);
+	device_unlock(dev);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	dev_set_drvdata(dev, pair);
+	pm_runtime_enable(dev);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, genpd_test_detach, dev), 0);
+
+	return dev;
+}
+
+static struct suspend_pair *genpd_test_setup(struct kunit *test)
+{
+	struct suspend_pair *pair;
+	struct generic_pm_domain *pd;
+
+	pair = kunit_kzalloc(test, sizeof(*pair), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, pair);
+	pair->test = test;
+	pd = &pair->pd;
+	pd->name = "kunit-genpd";
+	KUNIT_ASSERT_EQ(test, pm_genpd_init(pd, NULL, true), 0);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, genpd_test_remove, pair), 0);
+	pair->a = genpd_test_add(pair, "kunit-genpd-a");
+	pair->b = genpd_test_add(pair, "kunit-genpd-b");
+
+	return pair;
+}
+
+static void genpd_test_resume_pair(struct suspend_pair *pair)
+{
+	int ret;
+
+	KUNIT_ASSERT_EQ(pair->test, pm_runtime_resume_and_get(pair->a), 0);
+	ret = pm_runtime_resume_and_get(pair->b);
+	if (ret)
+		pm_runtime_put_noidle(pair->a);
+	KUNIT_ASSERT_EQ(pair->test, ret, 0);
+}
+
+struct suspend_work {
+	struct work_struct work;
+	struct device *dev;
+	struct completion *ready, *start;
+	int ret;
+};
+
+static void genpd_suspend_worker(struct work_struct *work)
+{
+	struct suspend_work *w = container_of(work, struct suspend_work, work);
+
+	complete(w->ready);
+	wait_for_completion(w->start);
+	w->ret = pm_runtime_put_sync(w->dev);
+}
+
+/* A clean stress run does not prove that the two suspends overlapped. */
+static void genpd_test_concurrent_suspend(struct kunit *test)
+{
+	struct suspend_pair *pair;
+	struct suspend_work *w;
+	DECLARE_COMPLETION_ONSTACK(ready);
+	DECLARE_COMPLETION_ONSTACK(start);
+	unsigned int cpu, other;
+	unsigned long left;
+	int i;
+
+	if (num_online_cpus() < 2)
+		kunit_skip(test, "needs two CPUs");
+
+	pair = genpd_test_setup(test);
+
+	/* First check that the same two puts work in sequence. */
+	genpd_test_resume_pair(pair);
+	KUNIT_EXPECT_EQ(test, pm_runtime_put_sync(pair->a), 0);
+	KUNIT_EXPECT_TRUE(test, dev_pm_genpd_is_on(pair->b));
+	KUNIT_ASSERT_EQ(test, pm_runtime_put_sync(pair->b), 0);
+	flush_work(&pair->pd.power_off_work);
+	KUNIT_ASSERT_FALSE(test, dev_pm_genpd_is_on(pair->a));
+
+	w = kunit_kcalloc(test, 2, sizeof(*w), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, w);
+	w[0].dev = pair->a;
+	w[1].dev = pair->b;
+	for (i = 0; i < 2; i++) {
+		w[i].ready = &ready;
+		w[i].start = &start;
+		INIT_WORK(&w[i].work, genpd_suspend_worker);
+	}
+
+	for (i = 1; i <= 2000; i++) {
+		genpd_test_resume_pair(pair);
+		reinit_completion(&start);
+		cpus_read_lock();
+		cpu = cpumask_first(cpu_online_mask);
+		other = cpumask_next(cpu, cpu_online_mask);
+		if (other >= nr_cpu_ids) {
+			cpus_read_unlock();
+			pm_runtime_put_noidle(pair->a);
+			pm_runtime_put_noidle(pair->b);
+			kunit_skip(test, "second CPU went offline");
+		}
+		schedule_work_on(cpu, &w[0].work);
+		schedule_work_on(other, &w[1].work);
+		cpus_read_unlock();
+
+		/* Always release and drain both workers before any assertion. */
+		left = wait_for_completion_timeout(&ready, HZ);
+		if (left)
+			left = wait_for_completion_timeout(&ready, left);
+		complete_all(&start);
+		flush_work(&w[0].work);
+		flush_work(&w[1].work);
+		KUNIT_ASSERT_NE_MSG(test, left, 0UL, "Worker start timed out");
+
+		KUNIT_ASSERT_EQ(test, w[0].ret, 0);
+		KUNIT_ASSERT_EQ(test, w[1].ret, 0);
+		KUNIT_ASSERT_TRUE(test, pm_runtime_suspended(pair->a));
+		KUNIT_ASSERT_TRUE(test, pm_runtime_suspended(pair->b));
+		flush_work(&pair->pd.power_off_work);
+		KUNIT_ASSERT_FALSE_MSG(test, dev_pm_genpd_is_on(pair->a),
+				       "Domain stayed on in round %d", i);
+	}
+}
+
+static struct kunit_case genpd_cases[] = {
+	KUNIT_CASE_SLOW(genpd_test_concurrent_suspend),
+	{}
+};
+
+static struct kunit_suite genpd_suite = {
+	.name = "genpd",
+	.test_cases = genpd_cases,
+};
+
+kunit_test_suite(genpd_suite);
+
+MODULE_DESCRIPTION("KUnit test for overlapping genpd runtime suspends");
+MODULE_LICENSE("GPL");
