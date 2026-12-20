Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753306;
	b=w0wSgrRcilWQiTVhpwtidwnELalGWsmqaUWN3/NzctqJuok/GUCP7WMaaAJGKEewsOTR
	 Ajk096vVsFfWkegvnyYszmsCJnv6GDZ9frHI1YIfFKUI/UIam7wWmNLPZqffw0lo9k4B2
	 aZGp0ZeAjUhFb3xedQRgULUf9QAuQi++5nLcsaHKHgEC8Zi8cFlmRsSgkoWYbuoojTg0t
	 X8T/4MWKmJ7p5Yy2Sq8biv3r2DSudkTJFZJfEPBfTR0tLf/5xti4TFxgGy/6q72+rKqBX
	 WIOsvyx2RTBklzDFfwf1KHjas7NbWkDwA9soDPlHx8piog7uUQ6X1LVXMFt0qbVCeTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OyERUUKmNzO+pytxaAZMwKJqzEbj2tUJinW63mHQRd4=;
	b=mu22z9cy+ilosHWyQxOHz/N7XLF01wmF5+IJVqPTMFuP9OFrQjTRVIJhcOVUYbv9QOod
	 RLC40wZbK76cI7StnAYKcmzCXL2QIeDmrpCsqhJNU1Pul34OmB5si22scKsgUvfOfCIY1
	 wisWWKQtzUs2VH5284hotvAhJGofPf21djFr8D73DR5XNbs9GVCvdmCSJeWdPtPp9mP5W
	 EGVLZ5cPRjn0op93N5WTOkqMs1TxCh3ntv5fbj6TsEhxj3J7/r90q5EvKOhe27ZXK71W2
	 f4ROGk0OTibX6hKPWsUn0qib/iqKXAuZNamAt0QGxoHeSQNdVj2hjHAVdj+XFbk7EzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H6yybnKP;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956C6606A33B
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 07:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 956C6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H6yybnKP
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso522770f8f.0
        for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 23:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797753305; x=1798358105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OyERUUKmNzO+pytxaAZMwKJqzEbj2tUJinW63mHQRd4=;
        b=H6yybnKPtBDiUAm2nIg5XH8BKOL4/5TF5CU4fIs2jpxe6AjE6IBLIYxvqsYKeE4TuY
         3QNH3HHVGaAAhQ/XO7pq6aAeF4G5iZN69xOjCzByvPxUP/MzKqJ9hi8mexDbRLQ6WXDO
         fWr6uxW5fP+yNGPEjPjy05M+wn/bw0VO4alaQFqJlKo/vnu5ku4cZ3dltMaiECHR0eQy
         pU/QxxnktXb/XVhAyxNWpMUFqRgKvKuidrcGIR9vgNSci0fSk7omIrZWxPQ5/gaW9aSf
         4FJ4qf/JqLbZ7anxB4ciL14eWyXBxwE5sktXOAy8ynoTpNqyOLPVkWKYLD7MOpEIN/Lc
         YbpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797753305; x=1798358105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OyERUUKmNzO+pytxaAZMwKJqzEbj2tUJinW63mHQRd4=;
        b=MCtP6C6SM+vO1fOxsXfrcqabD++oDjQk6hIDQOMoMHWMQEx8eCO7L6BVz+YC6OJ3NX
         1ZHd0eIywn6MJdNi4GVRhENNFsDha24kZdYqApxGKP26gHepH1aOBI+7NfoJq0/IIKSM
         Da01EHwc5E8iA5zCMcDrF+4z2A6imeSS1kNPXh/1jDCHF8ft+7t4GOHWJt5nChnXGoRT
         uupJ0vmanoKE7/O9f5O0nLb0oWuoVV2vXWKiTughiadsoN+JOHQv9XNWgk+IYBPweJX7
         TowGRT/2EMC6nvLs7+9TAPiAdO3AJNjZvFRbeaP7yYB45iinTPcBe9+jDILfv0WxKRTX
         znew==
X-Forwarded-Encrypted: i=1; AL+hErFriBSKSkQMooR7PaTbo/F0wb3aRVD71iSa5OCsdX0+DX9R8c9UfLmy8EzQn4w9pGIB94FknDckJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF+Tfph+DSU8u59SCfzOWnHpJ0gdTcnZ3Y5WdwHiejMp2AASmrO
	9GAyN12mPNmW02VFREsLm8M0rnuvT7Xlr2V1dOxBJjUlHADbf7MJWZtm
X-Gm-Gg: AZFdTZdsgDpifx5NeWh0V8QyBU4ZDtiJL+h/eFDMw5ZjJ4lkcXM7Djgo1ssytw0olB1
	JhHazH2sYm381MzyhvC9x71fQ7IdvYRO0GNYTs+UcLuXimkgcA/Y7+6o5pQ2QmtDyZH1VCxLpl4
	I6YehGVNU6b5hG9iTAld2s0hxgliaj/PcTG0c7/GaMABpGrxJH2zGpA46JNTnGSCuQMjrhGg0Kh
	SLbSSEpjvP/8RQC4nqCt2gh7Wpa5+a4sXAgjoiK6tFAEnhRpcBJEYSlFliROhwLa0PhexF8WFTp
	PApqUcVQIuOSVXOyn4bPv7h+XmUOU37nHHk+ZD0ErponaMUjXuVKbcZTpDzmyHP4+IKpQkKtMrl
	EUh/9UfPctVVePCTf6xZiGpHwUlvCeVdria1V+DVJFVPwEw88A+j8Jv5BHHFdwWUgal/WQX8WnM
	xxZ7HY9YHbTkxHEkp1oYtRmZ93IM4rHw+UmDypqblVFULBH2etcsdVSu48hEUbRQkFOCwUlRq+c
	Durp58E0Mou38Np07RFRDJs7IKp5FuVaJYQzTpgcHMEWNyn5bXE3UoI2QHphvnnUgIZ9ne9A6/R
	wpWG9gGs59SMb2sXz+TYojk/G1nDcnP32QbytIRkrOyal2E4slpxONo1TZ3tqDWh6Wromt1HWBD
	/cXi9JCyevtDrknkRgblM61noEu5KDNRJnwSpB5UU9USMa1oV08gbvDpAjEX2OA==
X-Received: by 2002:a05:6000:40ce:b0:4eb:b9bb:6c48 with SMTP id ffacd0b85a97d-4eee3e77722mr6659719f8f.33.1797753304842;
        Sat, 19 Dec 2026 23:55:04 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce81dsm8774143f8f.46.2026.12.19.23.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 23:55:04 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH 1/2] nvme-pci: do not shut the controller down before a hibernation restore
Date: Sun, 20 Dec 2026 07:54:34 +0000
Message-ID: <20261220075435.1269722-2-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
References: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

The boot kernel freezes devices before it jumps to the hibernation
image, and nvme_simple_suspend() requests a normal controller shutdown
there. On a Surface Pro 11 (X1E80100, WD SN740) the platform then reset
itself a few milliseconds later in about one restore out of four, and
the machine cold booted instead of resuming.

Nothing is mounted in the boot kernel, and the image kernel resets the
controller on restore anyway. Only disable the controller in that case.
Freeze and poweroff while creating the image still shut it down.

Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Why the shutdown notification ends in a platform reset is not
    understood: the PMIC logs a PS_HOLD hard reset with no fault. The same
    shutdown in .freeze while creating the image has not failed.
    
    The drive counts each restore as an unsafe shutdown (SMART
    unsafe_shutdowns +1 per restore). If that is not acceptable I can limit
    this to a quirk.
    
    Tested on a Surface Pro 11, 7.3.9 based kernel, hibernate + restore
    cycles, failure = spontaneous reset during restore:
    - unpatched: 16 of 69
    - shutdown skipped from a kprobe, same boot kernel: 0 of 44
    - an earlier version of this patch (same logic, without the init error
      path): 0 of 29
    Compile tested only on linux-next.

 drivers/nvme/host/pci.c | 39 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 72c95342afeb..8279412cdbd5 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4180,6 +4180,26 @@ static void nvme_remove(struct pci_dev *pdev)
 	nvme_uninit_ctrl(&dev->ctrl);
 }
 
+/*
+ * Set between PM_RESTORE_PREPARE and PM_POST_RESTORE, i.e. while the boot
+ * kernel quiesces devices before jumping to the hibernation image.
+ */
+static bool nvme_pm_restoring;
+
+static int nvme_pm_notify(struct notifier_block *nb, unsigned long event,
+			  void *unused)
+{
+	if (event == PM_RESTORE_PREPARE)
+		nvme_pm_restoring = true;
+	else if (event == PM_POST_RESTORE)
+		nvme_pm_restoring = false;
+	return NOTIFY_OK;
+}
+
+static struct notifier_block nvme_pm_nb = {
+	.notifier_call = nvme_pm_notify,
+};
+
 #ifdef CONFIG_PM_SLEEP
 static int nvme_get_power_state(struct nvme_ctrl *ctrl, u32 *ps)
 {
@@ -4296,7 +4316,12 @@ static int nvme_simple_suspend(struct device *dev)
 {
 	struct nvme_dev *ndev = pci_get_drvdata(to_pci_dev(dev));
 
-	return nvme_disable_prepare_reset(ndev, true);
+	/*
+	 * Before a restore the controller is handed over to the image kernel
+	 * within milliseconds and nothing is mounted: disable it, but do not
+	 * request a normal shutdown.
+	 */
+	return nvme_disable_prepare_reset(ndev, !nvme_pm_restoring);
 }
 
 static int nvme_simple_resume(struct device *dev)
@@ -4599,17 +4624,27 @@ static struct pci_driver nvme_driver = {
 
 static int __init nvme_init(void)
 {
+	int ret;
+
 	BUILD_BUG_ON(sizeof(struct nvme_create_cq) != 64);
 	BUILD_BUG_ON(sizeof(struct nvme_create_sq) != 64);
 	BUILD_BUG_ON(sizeof(struct nvme_delete_queue) != 64);
 	BUILD_BUG_ON(IRQ_AFFINITY_MAX_SETS < 2);
 
-	return pci_register_driver(&nvme_driver);
+	ret = register_pm_notifier(&nvme_pm_nb);
+	if (ret)
+		return ret;
+
+	ret = pci_register_driver(&nvme_driver);
+	if (ret)
+		unregister_pm_notifier(&nvme_pm_nb);
+	return ret;
 }
 
 static void __exit nvme_exit(void)
 {
 	pci_unregister_driver(&nvme_driver);
+	unregister_pm_notifier(&nvme_pm_nb);
 	flush_workqueue(nvme_wq);
 	kfree(nvme_pci_quirk_list);
 }
-- 
2.43.0

