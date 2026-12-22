Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797918183;
	b=gmnUWBoXk8QT/jlXz5CFsmo/TWG6DonObNTKH/aYtBOyc7N0xTSpUWdSdA/rBf4ATLqF
	 QWKIoumfvA0jkmysrL+CNfTFXB74RYCW/yJHyhfOTh+P4gZgwr3pR2dZxdwvAQf5r7lu+
	 uuIWc+VIxyG7HaPBRBbw8Fd7uk1uKeaFN1lzBCD0/7gUSSm63GIiu8rMRB9NxaAAp5Rxt
	 NbnY/vVNcZNaHAT9TOJpdIOfjGa+Bh8ck8eE5h19mk7O6OZdpYH2bNg3XNNjHDyE0+f1H
	 Usfg0i6Vp292H7NAcWPDic9ip4c3gQq/HMCMh+yVRVQ2/6P00LHjaMMM4kWtNfMZBFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797918183;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XuAtlWOdGek9NwRDgnfpgoooDyLik5Cl50CgQjxo2Tw=;
	b=JK5aUuHuLUJEEAp/FWUKTVu0HMW2YgI/UqhLM9eDyklt6a5Qaoo5LDIc67J8PqFTApGJ
	 NzMXDO8NM3gEPnXCsGshnjF/YEhibt2tuFNwzKhTOXMOLn9SPIIuwXZPW6tI/mVhwT/4d
	 w/ZXRoqO+Q8izrNV5BW/4d2H0/h7dRG70NU26R5CWfYfXBoOsmHVAsduYqZ6E113IcDnv
	 UubDaGJsesF7PbQf1AkuMWe/arcbZtbZwjBy8EMg6kZ2PP+L8ZL1j9U9R5WbxJwE1bdAP
	 5ivdQ1LHJ/39lva3y2hmdp+SWLJg/WwUCReGU9iWN932u+IVx142WoBvzBZ2pz31i+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=lKwPTl1w;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 298D3606A31A;
	Tue, 22 Dec 2026 05:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 298D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=lKwPTl1w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=XuAtlWOdGek9NwRDgnfpgoooDyLik5Cl50CgQjxo2Tw=;
	b=lKwPTl1wGqTbydcYZw/XlSrpjBuP2eBL8TkWAu/y4m8M4WnLVD5kfumAVUe5nk
	7ie7DhKaCDET543XA4V2yCGe8l8P7skUhYGoYzW0vpJ6cxJ24At4sZCJiatjVTxs
	C6VwoLZmuOvonNC45k0FiYh7kDEsA6p0tPDV/fNwPD4Js=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgAnXxrgDSprqFaMAA--.50139S2;
	Tue, 22 Dec 2026 13:42:56 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wDHGFTeDSprfGsdAQ--.15498S2;
	Tue, 22 Dec 2026 13:42:55 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] powercap: intel_rapl: avoid hrtimer_cancel() deadlock under
 pmu_data->lock
Date: Tue, 22 Dec 2026 13:42:54 +0800
Message-ID: <179791817449.243262.13488968466565433163@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgAnXxrgDSprqFaMAA--.50139S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxXw1kJrWkXw4xWr1xWrW3Wrg_yoWrJrWrpF
	WxAry3tr10qFs7Xay8AF4kurW5XwsaqwsrJw1fGw1SyFsF9ayrJa18ZFWFvFWjyr17JwnF
	yw1rtryFkFsrAFDanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUk2b7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s0DM2vYz4IE04k24V
	AvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l
	5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8CwAm72CE4IkC6x0Yz7v_Jr
	0_Gr1lF7xvr2IY64vIr41lc2xSY4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v
	1sIEY20_GF4l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s
	026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF
	0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0x
	vE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2
	jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUT5fHDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYJCGspRzUboAABsP

rapl_pmu_event_stop() acquires data->lock via raw_spin_lock_irqsave()
and calls hrtimer_cancel(&data->hrtimer) when data->n_active drops to
zero.  hrtimer_cancel() spins until any running rapl_hrtimer_handle()
callback finishes, while rapl_hrtimer_handle() attempts to acquire
data->lock via raw_spin_lock_irqsave(), causing a deadlock.

Use hrtimer_try_to_cancel() in rapl_pmu_event_stop() under data->lock,
and check data->n_active and !hrtimer_is_queued(hrtimer) under
data->lock in rapl_hrtimer_handle().  If n_active dropped to zero while
the callback was waiting for data->lock, rapl_hrtimer_handle() returns
HRTIMER_NORESTART; if an event was concurrently started and re-armed the
timer via hrtimer_start(), hrtimer_is_queued() avoids calling
hrtimer_forward_now() on an already-queued timer.

Also call hrtimer_cancel(&rp->pmu_data.hrtimer) in
rapl_package_remove_pmu_locked() so any in-flight callback finishes
before the rapl_package is freed.

Fixes: 575024a8aa7c ("powercap: intel_rapl: Introduce APIs for PMU support")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/powercap/intel_rapl_common.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/powercap/intel_rapl_common.c b/drivers/powercap/intel_rapl_common.c
index f58649ff4f53..586e5ac73418 100644
--- a/drivers/powercap/intel_rapl_common.c
+++ b/drivers/powercap/intel_rapl_common.c
@@ -1282,7 +1282,7 @@ static void rapl_pmu_event_stop(struct perf_event *event, int mode)
 	if (!(hwc->state & PERF_HES_STOPPED)) {
 		WARN_ON_ONCE(data->n_active <= 0);
 		if (--data->n_active == 0)
-			hrtimer_cancel(&data->hrtimer);
+			hrtimer_try_to_cancel(&data->hrtimer);
 
 		list_del(&event->active_entry);
 
@@ -1402,18 +1402,25 @@ static enum hrtimer_restart rapl_hrtimer_handle(struct hrtimer *hrtimer)
 	struct perf_event *event;
 	unsigned long flags;
 
-	if (!data->n_active)
-		return HRTIMER_NORESTART;
-
 	raw_spin_lock_irqsave(&data->lock, flags);
 
+	if (!data->n_active) {
+		raw_spin_unlock_irqrestore(&data->lock, flags);
+		return HRTIMER_NORESTART;
+	}
+
 	list_for_each_entry(event, &data->active_list, active_entry)
 		rapl_event_update(event);
 
-	raw_spin_unlock_irqrestore(&data->lock, flags);
+	if (hrtimer_is_queued(hrtimer)) {
+		raw_spin_unlock_irqrestore(&data->lock, flags);
+		return HRTIMER_NORESTART;
+	}
 
 	hrtimer_forward_now(hrtimer, data->timer_interval);
 
+	raw_spin_unlock_irqrestore(&data->lock, flags);
+
 	return HRTIMER_RESTART;
 }
 
@@ -1662,13 +1669,16 @@ void rapl_package_remove_pmu_locked(struct rapl_package *rp)
 
 	list_for_each_entry(pos, &rapl_packages, plist) {
 		/* PMU is still needed */
-		if (pos->has_pmu && pos != rp)
+		if (pos->has_pmu && pos != rp) {
+			hrtimer_cancel(&rp->pmu_data.hrtimer);
 			return;
+		}
 	}
 
 	if (rapl_pmu.registered)
 		perf_pmu_unregister(&rapl_pmu.pmu);
 
+	hrtimer_cancel(&rp->pmu_data.hrtimer);
 	memset(&rapl_pmu, 0, sizeof(struct rapl_pmu));
 }
 EXPORT_SYMBOL_NS_GPL(rapl_package_remove_pmu_locked, "INTEL_RAPL");

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

