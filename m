Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435943;
	b=GRqTwkjj+q08mVX8t/jLqNG5SkfbXpaKLKmuVfTO79ybBLogaeuIDZmd7s4yKfstvELa
	 tGqnzc31uRDXoFbUCv25bkDwLQRFR2U2mwmgFZuEIzoYIA+vNuBTX+IY1ZAhb6zH7RJgE
	 QQjkYz7LolFz4hKVZoWRMVHxba9ol0CHmPvpVLHS5JJeWyj+orOKKKO/ClfvMoG1MW2zz
	 X0BrJ+8GvHTeIkPYRdmpL3FElwFDQJxMkjHrAV9Oh5jxyo1VeLX7edp21TVaaRWnfQNdj
	 3D2A3c1/Oke3tSwusaToQR+jQv0DNmGLRtNicE7OhjuASqPrkcdQHGn2/89hW+Wa+QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435943;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Date:X-OQ-MSGID;
	bh=1fxz+PW7WSGVZHxF9RFGWw4H2QnKhW2PQSWtodmnsPM=;
	b=GA3Y5TPZ0R1lA/XJ3zwbZKj/DApWu8sdvzIcFQq3SLnseJ8TS7cmqdHT1j+dAaLwiTRD
	 32TqrRKs5SdxknWGz+sgQozHCkEYjCwbuQLQj6CyYNE0Lihz0cPDBjO0v/AE+5X/OxroD
	 IDCUGQHbpyQsas68l443Lote8CXe4EK/XsazOlRPu59hwBA5s3jRzfBESgeY6M4xA2wLv
	 f/z/3Ee2u0iYZZmexnsFmNAkoz5M7uM3lB7DKXQmYgvJC9QO4BSlc1vKapsjq17xvGV24
	 Lrtv7UmZlkP+wQ/T2JzmuJy4YcmoOYvoKpIr/IzMBZ2O2mA1vbkmQJ+v10s7TOzmEXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=fHs0RNuN;
	arc=none smtp.remote-ip=203.205.221.210
Received: from out203-205-221-210.mail.qq.com (out203-205-221-210.mail.qq.com [203.205.221.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA4A1606A324;
	Wed, 16 Dec 2026 15:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA4A1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=fHs0RNuN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797435939; bh=1fxz+PW7WSGVZHxF9RFGWw4H2QnKhW2PQSWtodmnsPM=;
	h=From:To:Cc:Subject:Date;
	b=fHs0RNuNgIwNK7K21RkZge7eDTh8eZceJsXOPL1LnpmRZ5qjIWYhDvGZJc1knuGmQ
	 giI+oSkljNpNrtRlhdrnl3e/oZlU806ldXDfae1k28ZdHbxSWjAN1hf8tqjg9k2l4y
	 aAbdvYU7LeUMukDWk3THdoQArEkv3e9PiX+2nf7I=
Received: from [127.0.0.2] ([58.247.23.192])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id B640B444; Wed, 16 Dec 2026 23:45:36 +0800
X-QQ-mid: xmsmtpt1797435936tslycpx02
Message-ID: <tencent_F4F49B820672885341ED9AAE8A72FFF57009@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNznUYzJAzdxZL5YxhnZ2Rztx/A9xkfkC54HQgDRMVQ8lxvymlkje0
	 Jogj8+/YuMk77Dnq1xQNvt/BguEDT+DN0iV9DxtUwHa/hsaXsdhw3oiG1CjyWcz+eAjmSSbfr6ND
	 qlm+DaegugfnJm/pZtxlAo7usQN38PwgZV/kdMyLquUkUplZbahJ5OIw+qbyM0ezMOi1R7B3cuDU
	 fOJdI/idklETernV/klZbNehj34JCiDogoJxWwPeL8VFNTDNao/51arTHF1wREGTxHF9dQxzNlZg
	 C6+MCJzelLGJiY2xwadE6juwpyf8XB9FjiaEzhjeazjNU/jm4X0/NACw7cb/PTlctDraqF6kVRuu
	 ovyuwTuQD4CObBvUduXoEZvRw8RJDO2oZfQ9VtE4p/smqZW5yHPL8hX/pLSkEKz4nGq3sFbKRURz
	 epdD0eJzK8GbHQ47ln7u/Fsohn2GvjTbkliUP1TjfJgj1I9MRWpP7jRsj2yQXfz6GMjre3W7ts62
	 YHCYBnYWYdBUJjZuR5Ww3kzkzeMNqf56aZEunqB+tCcMLrUx8eoxJh2h8iL8cX+lPqxVZhIwXSRi
	 MqltNE1twKaIULEFcAmYlniF2qHgLHdfmL7Yga8r6ZzOzJM/AdwqVV+DZRe1vCWxZSaPKvMOQQ/4
	 hetnGcmlDClhMxyGtw6Mv/EniTkV22zsnp5mBTEtFc215y1bzjOJFkwnzdFKx9qlIl/ZnsosKRQK
	 NMDz1OOOC1OHnePTOBm1tNLdxO/Ogw/Yjx+hwf6ZkYtuZ4lZguUpW4NaHkbv3NrON65rdxa9YLAY
	 4Umeh13jaFS7OdlOtosRXGcK6yin80qiDLDKt48SUFV5yaWuTAiCqUVwPLIc8GKG3uTZqY9axsPO
	 3wHyyrwAnevV7U5kbGISxb2qkW+532EOVBX+Ctg7bm+nx9nx8i7yn+YKcOEhEV2DloTYlrMegkvQ
	 XukO12q8FHms83xzfove6HN1EjAp0J6Sw6Xs3HAswiITABcNA5whhyuMh3rPthRAdVKh+9fEO9zW
	 xxQOdUnuCaoDSTb0lhQA2VzX5Fwn8YbO9kQP7IYF6rJumw6tqUms3293jjRQaJc9tVA1lNRZ1+Rc
	 2def0cD+im8bvBna0KT5BzbdBlhw==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Mingxuan Guo <gmx472@qq.com>
To: Rafael J. Wysocki <rafael@kernel.org>,
    Len Brown <lenb@kernel.org>,
    Pavel Machek <pavel@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Danilo Krummrich <dakr@kernel.org>,
    Johan Hovold <johan@kernel.org>,
    linux-pm@vger.kernel.org,
    driver-core@lists.linux.dev,
    linux-pci@vger.kernel.org,
    linux-arm-msm@vger.kernel.org
Subject: [RFC PATCH] PM: wakeirq: Let genirq restore disabled level wake IRQs
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Wed, 16 Dec 2026 23:45:35 +0800
X-OQ-MSGID: <179743593589.3428578.1374325074875844039@qq.com>

On the Xiaomi Pad 6 Pro (SM8475), the PCIe WAKE# handler ran over
20,000 times during a single resume. The root port uses a dedicated
level IRQ. If WAKE# is still asserted when resume_device_irqs()
re-enables the IRQ, it keeps firing until the PM core disarms it.

dev_pm_arm_wake_irq() enables the normally disabled IRQ before
suspend_device_irqs() runs. This prevents genirq from recording
that it needs to disable the IRQ again on resume.

For a dedicated level IRQ that is disabled at suspend, let genirq
handle the enable and restore the original state if the irqchip
supports IRQCHIP_ENABLE_WAKEUP_ON_SUSPEND. Record when the PM core
enables an IRQ so that disarm only undoes that enable. Keep the
early enable for edge-triggered IRQs.

Signed-off-by: Mingxuan Guo <gmx472@qq.com>
---
I compared two RTC wakeups on a 7.4-rc7-based kernel. In both
traces the resume task entered resume_device_irqs() on CPU0 and
the PCIe wake IRQ (GPIO96) was routed to CPU0.

                                      Before       After
    GPIO96 IRQ handler entries        20,621           0
    Resume interval (ms)             421.621       1.595

The interval covers only the gap between dpm_resume_noirq ending
and dpm_resume_early starting.

In two other runs without the patch, the resume task ran on a
different CPU from the wake IRQ. The handler ran 16 and 15 times,
respectively, and the interval was about 1.1 ms in both cases.
With the patch, none of the three runs showed any handler entries.

In all three runs with the patch, the RTC woke the system first.
pm_system_irq_wakeup() still reported the PCIe IRQ during resume
and Wi-Fi recovered. I haven't tested PCIe as the first wake
source or an aborted suspend on this board.

Could we miss a wakeup if the device asserts and deasserts the
level between dev_pm_arm_wake_irq() and suspend_device_irqs()?
Should we require an explicit opt-in from devices that hold the
level until serviced?

 drivers/base/power/power.h   |  1 +
 drivers/base/power/wakeirq.c | 29 +++++++++++++++++++++++++----
 2 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/base/power/power.h b/drivers/base/power/power.h
index 8823ace..59c0282 100644
--- a/drivers/base/power/power.h
+++ b/drivers/base/power/power.h
@@ -30,6 +30,7 @@ extern u64 pm_runtime_active_time(struct device *dev);
 					 WAKE_IRQ_DEDICATED_MANAGED | \
 					 WAKE_IRQ_DEDICATED_REVERSE)
 #define WAKE_IRQ_DEDICATED_ENABLED	BIT(3)
+#define WAKE_IRQ_DEDICATED_SYS_ENABLED	BIT(4)
 
 struct wake_irq {
 	struct device *dev;
diff --git a/drivers/base/power/wakeirq.c b/drivers/base/power/wakeirq.c
index ad23f0f..958a517 100644
--- a/drivers/base/power/wakeirq.c
+++ b/drivers/base/power/wakeirq.c
@@ -351,6 +351,25 @@ void dev_pm_enable_wake_irq_complete(struct device *dev)
 	}
 }
 
+/*
+ * For a dedicated level IRQ held asserted through resume, enabling it
+ * here lets resume_device_irqs() retrigger the handler until disarm.
+ * Let genirq enable it only while armed if the chip supports that.
+ * Keep enabling edge IRQs early so a pulse before suspend isn't lost.
+ */
+static bool wake_irq_needs_enable(struct wake_irq *wirq)
+{
+	struct irq_data *data;
+
+	if (!(wirq->status & WAKE_IRQ_DEDICATED_ALLOCATED) ||
+	    (wirq->status & WAKE_IRQ_DEDICATED_ENABLED))
+		return false;
+
+	data = irq_get_irq_data(wirq->irq);
+	return !irqd_is_level_type(data) ||
+	       !(irq_data_get_irq_chip(data)->flags & IRQCHIP_ENABLE_WAKEUP_ON_SUSPEND);
+}
+
 /**
  * dev_pm_arm_wake_irq - Arm device wake-up
  * @wirq: Device wake-up interrupt
@@ -364,9 +383,10 @@ void dev_pm_arm_wake_irq(struct wake_irq *wirq)
 		return;
 
 	if (device_may_wakeup(wirq->dev)) {
-		if (wirq->status & WAKE_IRQ_DEDICATED_ALLOCATED &&
-		    !(wirq->status & WAKE_IRQ_DEDICATED_ENABLED))
+		if (wake_irq_needs_enable(wirq)) {
 			enable_irq(wirq->irq);
+			wirq->status |= WAKE_IRQ_DEDICATED_SYS_ENABLED;
+		}
 
 		enable_irq_wake(wirq->irq);
 	}
@@ -387,8 +407,9 @@ void dev_pm_disarm_wake_irq(struct wake_irq *wirq)
 	if (device_may_wakeup(wirq->dev)) {
 		disable_irq_wake(wirq->irq);
 
-		if (wirq->status & WAKE_IRQ_DEDICATED_ALLOCATED &&
-		    !(wirq->status & WAKE_IRQ_DEDICATED_ENABLED))
+		if (wirq->status & WAKE_IRQ_DEDICATED_SYS_ENABLED) {
+			wirq->status &= ~WAKE_IRQ_DEDICATED_SYS_ENABLED;
 			disable_irq_nosync(wirq->irq);
+		}
 	}
 }

