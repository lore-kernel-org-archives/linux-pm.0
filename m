Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894818;
	b=BweK0knxGzJayDfZ152GZVO6ksfs0QWHMXKSMHolXpi/vJd0ljP9CuVhekcnIPrx6LDQ
	 TxpNSSjY+SgC8zJl+e4ID0bOedUL6DoHCvxFe9Pv7AZXlmH2Xbl6pB5kxbnEpcpwoU0Xq
	 JCLbkO6+LeZnQs82Gxb27hQR17MwKdDxiOu35cyEj/8ao78+BkQFHeL4vuHzZlCLWC5mz
	 bRl9Yx6UnjX+dYK3xF1agjil93VZhml7hx6UxK5EAqH7RWUeuspf6egr3oLdGtA4Ds95e
	 6pfAa+BsjN1UCwcrsnCvk+dbFQRTJ88sOJuvNbzlzPlN6u3k1dxiYj/2wz12CQxBoyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894818;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+3XoB6KzaZwmD0Nvs3U3klBhK26rFQ8w1Zdj7fdj+7U=;
	b=4v8GL08xzAg/vcoTS42srI3FQ53cn4VCLcMue/s/nTvRTIIHkgCy4rq02zGHxtTknRyz
	 PrccK3i7bGgnAraVK1ks3BkPx8lciSFonrzVh3Xl8BnOPcjJ8eafxBc6FrGGnf+diF3LV
	 1gWI5TFobr2kbQ2EhmpLUePX17u/E6LD95ZyUb0XOuaat/4DT2lMYO0iOS/0DoREjCLC2
	 L085l28JViCSZ63BSonJM/nXAz87u5i0QKdJuCQDAOZ6j4C+bUU4lptHsngLRtaHpakUY
	 3Dx/b+CXSCeo5uIJAR/ES+Vp9b5Ex22rQr2N0cdUR7ZKTDL2srx7MIUKBTiCOOmmeAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=gy9HiNgV;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58AEA606A31A;
	Mon, 21 Dec 2026 23:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58AEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=gy9HiNgV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=+3XoB6KzaZwmD0Nvs3U3klBhK26rFQ8w1Zdj7fdj+7U=;
	b=gy9HiNgVnRwPAyxz2R+/1nA4vz/Jl3EIWDpyQ3ItijqvJ3WpPGARsaV5RxsNne
	j5hDgMW7PnatB2Bl7jWvdmtWIOwzvguScTrNeQYPlK8NoHR48PWe8alxerWJLuEd
	gmLhutMp9FKy1IttElN4fD5UxCrLqazT5erXXLd2UR/nA=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgCnVh6esilrRnG_AA--.46811S2;
	Tue, 22 Dec 2026 07:13:34 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAH8umbsilrzFYzAQ--.49999S2;
	Tue, 22 Dec 2026 07:13:32 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Sebastian Reichel <sre@kernel.org>
Cc: "Pali Rohár" <pali@kernel.org>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 [PATCH] power: supply: bq2415x_charger: fix timer_work self-deadlock on error
Date: Tue, 22 Dec 2026 07:13:31 +0800
Message-ID: <179789481175.243262.6262691829759516676@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgCnVh6esilrRnG_AA--.46811S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxGFWkZFWrZF1kGFWUXr17GFg_yoW5KFWUpw
	45GrZxJr4IqF47JFnFkrZ8ua4rKwsrJry8GrykJ34q9Fy7Jr47JFykJFyagFW7JrWkArsa
	k3ZYqr1fJws3Kr7anT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkSb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26r1j6r1xM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r1j6r4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62
	xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCF
	FI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lOx8S6xCaFVCjc4
	AY6r1j6r4UM4x0Y48IcVAKI48JMxkIecxEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE
	74AGY7Cv6cx26r4xMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr
	4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxG
	rwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8Jw
	CI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Cr0_Gr1UMIIF0xvE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUT5fHDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQcICGspRmUH4gAAsC

bq2415x_timer_error() is called exclusively from bq2415x_timer_work() on
fatal errors and calls bq2415x_set_autotimer(bq, 0).  However,
bq2415x_set_autotimer(bq, 0) acquires bq2415x_timer_mutex and calls
cancel_delayed_work_sync(&bq->work).

This deadlocks in two ways:
1. bq2415x_timer_work() attempts to synchronously cancel its own
   currently executing work item via cancel_delayed_work_sync(&bq->work).
2. If a sysfs caller concurrently disables autotimer via
   bq2415x_set_autotimer(bq, 0), it holds bq2415x_timer_mutex while
   waiting in cancel_delayed_work_sync(&bq->work), while
   bq2415x_timer_work() -> bq2415x_timer_error() ->
   bq2415x_set_autotimer(bq, 0) blocks on bq2415x_timer_mutex.

Because every caller of bq2415x_timer_error() immediately returns from
bq2415x_timer_work() without rescheduling bq->work, clear bq->autotimer
directly in bq2415x_timer_error() instead of calling
bq2415x_set_autotimer(bq, 0), and use READ_ONCE()/WRITE_ONCE() for
bq->autotimer accesses.

Fixes: 0bc98cc61552 ("power_supply: Add bq2415x charger driver")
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

 drivers/power/supply/bq2415x_charger.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/power/supply/bq2415x_charger.c b/drivers/power/supply/bq2415x_charger.c
index 4fa923396b0e..ed402cf7900c 100644
--- a/drivers/power/supply/bq2415x_charger.c
+++ b/drivers/power/supply/bq2415x_charger.c
@@ -854,12 +854,12 @@ static void bq2415x_set_autotimer(struct bq2415x_device *bq, int state)
 {
 	mutex_lock(&bq2415x_timer_mutex);
 
-	if (bq->autotimer == state) {
+	if (READ_ONCE(bq->autotimer) == state) {
 		mutex_unlock(&bq2415x_timer_mutex);
 		return;
 	}
 
-	bq->autotimer = state;
+	WRITE_ONCE(bq->autotimer, state);
 
 	if (state) {
 		schedule_delayed_work(&bq->work, BQ2415X_TIMER_TIMEOUT * HZ);
@@ -881,7 +881,7 @@ static void bq2415x_timer_error(struct bq2415x_device *bq, const char *msg)
 	if (bq->automode > 0)
 		bq->automode = 0;
 	bq2415x_set_mode(bq, BQ2415X_MODE_OFF);
-	bq2415x_set_autotimer(bq, 0);
+	WRITE_ONCE(bq->autotimer, 0);
 }
 
 /* delayed work function for auto resetting chip timer */
@@ -905,7 +905,7 @@ static void bq2415x_timer_work(struct work_struct *work)
 		bq->charge_status = charge;
 	}
 
-	if (!bq->autotimer)
+	if (!READ_ONCE(bq->autotimer))
 		return;
 
 	ret = bq2415x_exec_command(bq, BQ2415X_TIMER_RESET);
@@ -1045,7 +1045,7 @@ static int bq2415x_power_supply_get_property(struct power_supply *psy,
 
 static void bq2415x_power_supply_exit(struct bq2415x_device *bq)
 {
-	bq->autotimer = 0;
+	WRITE_ONCE(bq->autotimer, 0);
 	if (bq->automode > 0)
 		bq->automode = 0;
 	cancel_delayed_work_sync(&bq->work);
@@ -1120,7 +1120,7 @@ static ssize_t bq2415x_sysfs_show_timer(struct device *dev,
 	if (bq->timer_error)
 		return sysfs_emit(buf, "%s\n", bq->timer_error);
 
-	if (bq->autotimer)
+	if (READ_ONCE(bq->autotimer))
 		return sysfs_emit(buf, "auto\n");
 	return sysfs_emit(buf, "off\n");
 }

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

