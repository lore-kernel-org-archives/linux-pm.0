Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645563;
	b=ZdCz6gJmI156zwUiJnI3+5GgtrInWU7UULXg+LfGDv+pS7aCk/SLl0M0fZzBobsrhE1I
	 tU6Hp3fBIdc2D6q3VZYScmPjJbbM36ljb5PyLt3ePOIbzHj36C7Ox1gjOwGc7/GNqB5w9
	 MwgUi1KTAbwTeuGbn/iirgZH8MRlYkC0jP3vqNvon2FSD5sGKT6KFiNWT01UYbCX9NDlI
	 Nb2QGOhg/HNNU1iA4UJhHvwDyeetG5ELE+f2Td9/oVt44gn6nmmzpMWb34wBZ96ib7RpR
	 nai9G7elA5iL79KycUHVtQUyPPwSt97U/LV9z3D80tRJbMlBnoTa1ce1pmQesV6hg1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9QVvzhO26u8WC5nVl5DmfKpC3HMI5KMhwWvTXGr0ssA=;
	b=G1Fkm3kHoWGxs5eHvrQvVV0/KvtxIQcii7xmwCevoDnsNmJv6HqUZ8DWip4uhV8zm0P3
	 eWX/xTfrJLnCi26HnTLgVVoIOLw+SK7gKseRt2FEVXrd8QSsYAAUxag2DfelHhgi9qjef
	 yh0/yY3zy4kmDaa+2FtJGOy1WUTnG9cCSn8keaSA1/YJarAY9u3SXc1/L0DPH8sMTCNZv
	 z1yQkkOK36Gdb63vn/sp6LyBg7oHcfZSUUocW4w7XxTDCEwIe9HjwfUHmwp+yNefuDVMx
	 bpoIWwMhl6Od3daR4wfNx+QyWadembfgJ2Zw9wHSfCKfFesoiX3P4DP/M3JPVSIsJgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l2Z/T6fk";
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8236606A31F
	for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 15:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8236606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2Z/T6fk
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so3266269b3a.3
        for <linux-pm@vger.kernel.org>; Wed, 30 Dec 2026 07:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798645562; x=1799250362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9QVvzhO26u8WC5nVl5DmfKpC3HMI5KMhwWvTXGr0ssA=;
        b=l2Z/T6fkrSfdBCKOi86POX9fgDpYM+lH8M1SV3L9GvPnKRooZzClLpWBpXX+BMGFl6
         2Z/zATXW3FvodvP+ukxg+QzRdzW8aP9YkXFU29QZ0skPvDSO2Pv+uWoKFwNkZEme6Fwg
         5E4QoYQVro2ozbosk7BaTGvdW9qpI0AP4lFtHyD1GWNRPzfkpm85/NTO4XrcscAlFJDq
         9OwkTBpboSm07kr7VFJ9jxYvq0QEzbFRsiJvRWZzHTV/m8VUeYWip25DfB5EQgxc1U3I
         7L0S3yqy97kRqwD27OOEkLy8i+psx6xJ+njzlvkiQKDDwC5fuUOoQrfCPoNw6DV790fp
         J1rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798645562; x=1799250362;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9QVvzhO26u8WC5nVl5DmfKpC3HMI5KMhwWvTXGr0ssA=;
        b=X2Vc6rUMMKWCPtEyNjiX02et+XksZFYbfJfr42SgbE0qm3pvw5V1idQCd9qRLRmrcz
         LGd3uegSp3n9rTxAKVBjVuAIeCBO5gWqDavunKLF7XE9M2LqeeL0y/+QfnLRQZV+pKDZ
         wOVX8FvKAY1BS1S3aDNzqBwxEtDcPzbPVgafXoNoB1mfqp5Oad54eoS/uaNaMhT26wCv
         zxCxVyLVTLYGDM/0cqmI26Ly0OPqSJULOtze7IhsUCb6NPVRSvOexlQjRp61wUCG0zSZ
         YiXMkuhdRvYd+tU3KhOnjIIVfP8SYu0W7cCN1p0knLIGr8ynZevWF8adJRWWS1z1djLJ
         56aA==
X-Gm-Message-State: AB4q+uHolHdPa46VdgNtq15KWif6VVhcYiShE4j/0sZ+4YbA+ut/dww+
	IB+WPmyyhOEP+XdOwpYPcX3LWoDPCKb+s6tOcUmFU1HtjDjZPZRFGFZjjbqj
X-Gm-Gg: AZFdTZffcz+6QupOJx2rBN/qEKPa8ZWuEUZQe+l1COJIMDLrpEHXi3CxFKp6r6wCrJp
	xts64nKnWxuGxH3+hdwUBq279u9AyYktMv6tQ2ggKO6gJYjNFQc4CUzx+20dxm9JENsrHDi7eJb
	V3NssgZcjzVmW1pS93gvZhnF0vOldQA4VSdwL2mCNTO7MJCGy+9d30h/t+dgtUbuVO+UV6yZMsj
	AyDDmvP24fxoogVkZFKyRXUbxe9SRF+psG6zy4FxQ3JCI10gUyMbj0Iroj0X7uD2wEgJkScUpcy
	zexbEvfdKFwTYKm5l0aSdzT5QfftHAcpQG0SSBsGTK1tYbD2ekSiXQcVEbntn+3iwTKQJCY4Qin
	kKhODxymDhrh+q6w4AxLW11ykfbJDv10YEmkzEI6qQRgIcyvBALA4hnfk3pDcsJ+bflwOplxo4M
	P/UO6tuYSIqOegTqBl973/27v+jk7JSVW1qPbszL8+GN2Dp8FFYwpzFlaUkEKqhdAVl9Y+BVgIq
	gLNJeBE4WgD/VUOzW7rkrlRqMDa+Kng6gZjHPjjgiqndhAFOvMeWKn5HR15icAd1f0p9X9g4h+t
	WxNDJ71PFa50BdcmGyTdPXCLy0OFGVUHdbNzXXuq2oSKgophRcG/s+DbuelZq1q4L9yzhR1856w
	C+mPU2eL2dGzGIg==
X-Received: by 2002:a05:6a00:3c8e:b0:8f2:3a73:7ccd with SMTP id d2e1a72fcca58-8f274dc63f9mr19337144b3a.44.1798645561843;
        Wed, 30 Dec 2026 07:46:01 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:c4bf:c632:cc61:87a3])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628e3edsm25454301b3a.45.2026.12.30.07.45.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 07:46:01 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: brgl@kernel.org
Cc: linux-pm@vger.kernel.org,
	krzk@kernel.org,
	xuanzheyu6@gmail.com
Subject: [PATCH] power: sequencing: keep the enable reference if rollback fails
Date: Wed, 30 Dec 2026 23:45:55 +0800
Message-ID: <20261230154555.39543-1-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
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

From: Xuanzhe Yu <xuanzheyu6@gmail.com>

When a target's post-enable callback fails, pwrseq_enable() rolls back
the unit enable and clears the descriptor's powered_on flag. If the
rollback also fails, the unit keeps its enable count, but the descriptor
no longer records its reference. As a result, pwrseq_put() skips cleanup
and a repeated pwrseq_enable() can take another reference.

The in-tree production providers currently return success from their
post-enable callbacks. The KUnit test models the double failure.

Keep the descriptor's enable reference and save the post-enable error
when rollback fails. Return that error on a repeated enable request
until a successful disable releases the reference. Explicit disable and
descriptor release can then retry cleanup.

Extend the post-enable KUnit case to cover a failed rollback, a
repeated enable request, and cleanup through disable and put.

Fixes: 249ebf3f65f8 ("power: sequencing: implement the pwrseq core")
Signed-off-by: Xuanzhe Yu <xuanzheyu6@gmail.com>
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---

Testing: Built the affected UML objects with W=1 and ran sparse.
The post-enable regression test fails with the original code and
passes with the fix. All 17 power sequencing KUnit tests passed.

On arm64 under QEMU, all 17 power sequencing KUnit tests also passed
on mainline f69035c81d74. This patch applies to mainline and
linux-next. The current pwrseq/for-next branch lacks a comment used
as context in the first hunk of core.c.

The static analysis candidates were inconclusive. The diagnosis is
based on the callback contract and the error handling in the core.
Codex assisted with review, testing and the additional text.

 drivers/power/sequencing/core.c         | 23 +++++++++++++++++------
 drivers/power/sequencing/pwrseq-kunit.c | 33 +++++++++++++++++++++++++++++++--
 2 files changed, 48 insertions(+), 8 deletions(-)

diff --git a/drivers/power/sequencing/core.c b/drivers/power/sequencing/core.c
index a400215..14e34e9 100644
--- a/drivers/power/sequencing/core.c
+++ b/drivers/power/sequencing/core.c
@@ -268,8 +268,9 @@ static void pwrseq_device_put(struct pwrseq_device *pwrseq)
  *                      user cannot break the reference counting for others.
  * @pwrseq: Reference to the power sequencing device.
  * @target: Reference to the target this descriptor allows to control.
- * @powered_on: Power state set by the holder of the descriptor (not necessarily
- * corresponding to the actual power state of the device).
+ * @powered_on: Whether this descriptor holds an enable reference.
+ * @post_enable_error: Error from a failed post-enable callback whose
+ * rollback also failed.
  *
  * Note: The user that requested the descriptor from the provider is
  * responsible for the serialization of access to it. Concurrent threads must
@@ -280,6 +281,7 @@ struct pwrseq_desc {
 	struct pwrseq_device *pwrseq;
 	struct pwrseq_target *target;
 	bool powered_on;
+	int post_enable_error;
 };
 
 static const struct bus_type pwrseq_bus = {
@@ -894,6 +896,9 @@ static int pwrseq_unit_disable(struct pwrseq_device *pwrseq,
  * progress, the function will block until it's done and return 0. If this is
  * the first request, the device will be powered up.
  *
+ * If post-enable and its rollback both fail, a subsequent enable request
+ * returns the same error until pwrseq_disable() releases the reference.
+ *
  * Returns:
  * 0 on success, negative error number on failure.
  */
@@ -906,8 +911,10 @@ int pwrseq_enable(struct pwrseq_desc *desc)
 
 	might_sleep();
 
-	if (!desc || desc->powered_on)
+	if (!desc)
 		return 0;
+	if (desc->powered_on)
+		return desc->post_enable_error;
 
 	pwrseq = desc->pwrseq;
 	target = desc->target;
@@ -929,8 +936,10 @@ int pwrseq_enable(struct pwrseq_desc *desc)
 		ret = target->post_enable(pwrseq);
 		if (ret) {
 			scoped_guard(mutex, &pwrseq->state_lock) {
-				pwrseq_unit_disable(pwrseq, unit);
-				desc->powered_on = false;
+				if (pwrseq_unit_disable(pwrseq, unit))
+					desc->post_enable_error = ret;
+				else
+					desc->powered_on = false;
 			}
 		}
 	}
@@ -973,8 +982,10 @@ int pwrseq_disable(struct pwrseq_desc *desc)
 	guard(mutex)(&pwrseq->state_lock);
 
 	ret = pwrseq_unit_disable(pwrseq, unit);
-	if (!ret)
+	if (!ret) {
 		desc->powered_on = false;
+		desc->post_enable_error = 0;
+	}
 
 	return ret;
 }
diff --git a/drivers/power/sequencing/pwrseq-kunit.c b/drivers/power/sequencing/pwrseq-kunit.c
index c2899f3..14f6bdd 100644
--- a/drivers/power/sequencing/pwrseq-kunit.c
+++ b/drivers/power/sequencing/pwrseq-kunit.c
@@ -81,6 +81,7 @@ struct pwrseq_test_ctx {
 	int post_enable_calls;
 	bool enable_error_a;
 	bool enable_error_b;
+	bool disable_error_a;
 	bool post_enable_error;
 };
 
@@ -123,6 +124,9 @@ static int pwrseq_test_disable_a(struct pwrseq_device *pwrseq)
 {
 	struct pwrseq_test_ctx *ctx = pwrseq_device_get_drvdata(pwrseq);
 
+	if (ctx->disable_error_a)
+		return -EBUSY;
+
 	ctx->disable_count_a++;
 
 	return 0;
@@ -841,8 +845,8 @@ static void pwrseq_enable_rollback_on_top_failure(struct kunit *test)
 /*
  * Test target->post_enable() on both the success and failure paths: it must
  * run exactly once per pwrseq_enable() call that actually powers the target
- * unit on, and a failing post_enable() must roll the unit back and clear
- * powered_on so a subsequent pwrseq_enable() is called again.
+ * unit on. Verify that a failed post_enable() either rolls back the unit
+ * or retains the enable reference for cleanup.
  */
 static void pwrseq_enable_post_enable(struct kunit *test)
 {
@@ -918,6 +922,31 @@ static void pwrseq_enable_post_enable(struct kunit *test)
 	ret = pwrseq_enable(desc);
 	KUNIT_EXPECT_EQ(test, ret, -EIO);
 	KUNIT_EXPECT_EQ(test, ctx->enable_count_a, 3);
+
+	/* A failed rollback leaves the enable reference with the descriptor. */
+	ctx->disable_error_a = true;
+	KUNIT_EXPECT_EQ(test, pwrseq_enable(desc), -EIO);
+
+	/* Enable must preserve the failure until the reference is released. */
+	ctx->post_enable_error = false;
+	KUNIT_EXPECT_EQ(test, pwrseq_enable(desc), -EIO);
+	KUNIT_EXPECT_EQ(test, ctx->enable_count_a, 4);
+	KUNIT_EXPECT_EQ(test, ctx->post_enable_calls, 4);
+	KUNIT_EXPECT_EQ(test, pwrseq_disable(desc), -EBUSY);
+
+	ctx->disable_error_a = false;
+	KUNIT_ASSERT_EQ(test, pwrseq_disable(desc), 0);
+	KUNIT_ASSERT_EQ(test, pwrseq_enable(desc), 0);
+	KUNIT_EXPECT_EQ(test, ctx->post_enable_calls, 5);
+	KUNIT_ASSERT_EQ(test, pwrseq_disable(desc), 0);
+
+	/* Releasing the descriptor also retries a failed rollback. */
+	ctx->post_enable_error = true;
+	ctx->disable_error_a = true;
+	KUNIT_EXPECT_EQ(test, pwrseq_enable(desc), -EIO);
+	ctx->disable_error_a = false;
+	kunit_release_action(test, pwrseq_put_wrapper, desc);
+	KUNIT_EXPECT_EQ(test, ctx->disable_count_a, 6);
 }
 
 /*

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.54.0

