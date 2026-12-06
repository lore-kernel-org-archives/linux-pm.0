Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598223;
	b=iHDg1Cz8VipO/ZF/7fyDS+/fxWbLPEV5jUYSucO+ADc4w2LZUilB5rBN+5CjLSVKq9js
	 F3jef7tsDFx65ViFiG63mBvTAjZo9wU/7PaO5nO5fL5E+Lq39F1jjJ7UE+ZZW2GyUYUon
	 MQy48dd9Crf0wmNQ44MZi2dRVWeXAzHlzPKRpG8FbhX9nr2vK62JIBtPA49VwN9c/7uRK
	 k7NZqzwDJxCg7mp2E18p/cPFncJ+ybv3jarOJFjXYRA9z1FzVmQSReTsGjub4qnQrO5Kj
	 5IwJ74MV4eUOTga947YZHWjECODUQo+PmNAhNa6muGknRn5d7BcTMnXv6uMEbgIzCTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598223;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-MIME-Autoconverted;
	bh=dGGaWXH4PLAlJdSRCnYWOywy0xJMmamBaL5yDjl2kPA=;
	b=fXUD3gfvH9833eHxOMQ03mup3mdUwRKgfDbu194ny5kyKiPZiLCYzAlQRV0LwNAas08m
	 CismLYgENVi5fmqPXHKtPadlUzhCDGDgMeAHaK8Uexm9D/Nq/XK2RTsSIdornJpjifrTB
	 fenLeqxcCGqVxixGWX35vFUHUYF42S9N9hP6JVZu+LpjEO8h3SK7NjDdhfj8PIsUVs9Y+
	 kW8ZnmUMoXctc1LI8HNhFs+Sg4BOd3cw3nHJ8s+JoUCAyFFWEb322zdO2xaorxjWFrhG1
	 bWby0J02OevOEjrjzChIta5YaMOqKoiUC5cc1hZjXAaaL8RgJ8aRR/sLdksloU8b48A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tjozwik.eu;
	spf=pass smtp.mailfrom=tjozwik.eu;
	dkim=pass header.d=tjozwik.eu header.i=@tjozwik.eu header.a=rsa-sha256 header.s=purelymail1 header.b=iYkEUKOL;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=aHW1MJI1;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0F5606A31F
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 23:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC0F5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tjozwik.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tjozwik.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tjozwik.eu header.i=@tjozwik.eu header.a=rsa-sha256 header.s=purelymail1 header.b=iYkEUKOL;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=aHW1MJI1
DKIM-Signature: a=rsa-sha256; b=iYkEUKOL0bdRwzPNUdnHrYZoUpBwGQy5GqW9AozXVYtY9vAsW6ubzXtr33ADREXUlxw5urDWny6GpImGkGk8ripKRsrGUI6VBcuasQDiVMejIbkubzxYzsRTCWd2WuUeBb3gTs/Iuxh1as1k1R91pY/SUQmBihplplSfopkfxBXx/26PrwOmYYuTgCQhHSof9FlS6KKhVv7eFrsXr+0dzfYn+oWDyfZoak1qggGFro9i1qEPbwJh9WUFUvXWmdyrz+wvCwCjJr205+c5SgkN2dGpWQo9cPfhUBgt2BMcbHhdXiKfWmA9fxK3CdXo0nVaB0GV5UHH1Wu1pi8azdd/uQ==; s=purelymail1; d=tjozwik.eu; v=1; bh=sMFnops8IhydZXI50gBLK5Ym42ZImCrhypamCwmxVS4=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=aHW1MJI198DPwL18WCKtNU8N2UwchAlFOVB1ML/V94zE6SLfSa+L1YWhCBvu71ZUFc6ywzpjMjfZy95hfhzGcLWi3huVLkrmfKWXs/F1deReoLoVG/KYWkOny9fqGTxllVKS2Yvx4ty8pHWugBJp5ysCUDo5FhB/VkM/24xiY0HdU02J6w1gJAh08LKUBi/2e00cBDFkJcMFx6e1M+YbHh6Rquz0rHi97rlnnGH2jnIw+Ku1bWWWLIKY5e89ITw8GddFTV5NcecjrVOsLZKmKDdDAgmYht7bPAeLq5W9utatg/jWIr3XHlnCGXIK361nyOjuZXLgtzFEhE34C9OvYw==; s=purelymail1; d=purelymail.com; v=1; bh=sMFnops8IhydZXI50gBLK5Ym42ZImCrhypamCwmxVS4=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1868138:1540:null:purelymail
X-Pm-Original-To: linux-pm@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1802503796;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 06 Dec 2026 23:03:17 +0000 (UTC)
From: =?UTF-8?q?Tomasz=20J=C3=B3=C5=BAwik?= <tj@tjozwik.eu>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>
Cc: =?UTF-8?q?Tomasz=20J=C3=B3=C5=BAwik?= <tj@tjozwik.eu>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Daniel Gibson <daniel@gibson.sh>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	platform-driver-x86@vger.kernel.org,
	linux-pm@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] platform/x86/amd/pmc: Don't delay again after an aborted s2idle entry
Date: Mon,  7 Dec 2026 00:00:56 +0100
Message-ID: <20261206230214.67295-1-tj@tjozwik.eu>
X-Mailer: git-send-email 2.56.1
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
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail

Since commit 0c2c928ea7d3 ("platform/x86/amd: Stop counting intermediate
cycles with metrics table"), amd_pmc_s2idle_check() sleeps for 2.5s on
every intermediate wakeup.

A wakeup event that arrives during that delay, such as an EC SCI, makes
s2idle_enter() bail out without entering a HW sleep cycle. After the EC
event has been handled, s2idle_loop() calls amd_pmc_s2idle_check() again,
which delays again. If the EC raises SCIs more often than every 2.5s
while the system is awake, this repeats until the next real wakeup, and
the system never gets back into HW sleep.

This happens on an Acer Aspire A14-61M (Krackan), whose EC keeps sending
UCSI notifications about every 0.6s. Since the above commit, suspend
there no longer reaches HW sleep after the first intermediate wakeup,
the fans keep spinning, and amd_pmc reports "Last suspend didn't reach
deepest state" on resume.

No HW sleep cycle happens between a check that returns with a wakeup
already pending and the next check, so the time since the last HW sleep
cycle has already been covered by the previous check. Record whether a
wakeup is pending at the end of amd_pmc_s2idle_check() and skip the
delay in the next check in that case. Every intermediate wakeup that can
follow a HW sleep cycle is still delayed.

Fixes: 0c2c928ea7d3 ("platform/x86/amd: Stop counting intermediate cycles w=
ith metrics table")
Cc: stable@vger.kernel.org
Signed-off-by: Tomasz J=C3=B3=C5=BAwik <tj@tjozwik.eu>
---
Notes:
- Tested on v7.3.7 (Fedora 7.3.7-300.fc45) on the Acer above, while the
  EC was sending SCIs every ~0.6s. Three suspends of 399s, 1108s and 69s
  spent 398.6s, 1106.9s and 68.5s in HW sleep, with no "didn't reach
  deepest state" warning. The first two ran an earlier version of this
  patch without the reset in amd_pmc_s2idle_prepare().
- With pm_debug_messages, they had 1, 5 and 1 intermediate wakeups from
  EC SCIs right after entry. In 5 of them, the SCI was already pending
  when the previous check returned, so there was no delay. Twice the SCI
  came in only after the previous check had returned, and the next check
  delayed by 2.5s. Another SCI arrived during each of these delays, so
  the check after it didn't delay, and the system got back into HW
  sleep. Without this patch, that check delays again, and with SCIs
  every ~0.6s so does every following one.
- Ubuntu lists 0c2c928ea7d3 as the fix for resume hangs with a
  Thunderbolt dock plugged in during s2idle (LP: #2168944). I couldn't
  test that case. This patch keeps the delay for every intermediate
  wakeup that can follow a HW sleep cycle.
- pm_wakeup_pending() has a side effect while userspace uses
  /sys/power/wakeup_count: the first call that sees a new wakeup event
  clears events_check_enabled. If such an event arrives during the
  delay, the call added here consumes it instead of s2idle_enter().
  Such an event doesn't resume the system without this patch either:
  s2idle_enter() bails out once, and acpi_s2idle_wake() doesn't see it
  anymore. With this patch, the HW sleep cycle is entered right away
  instead, and the next intermediate wakeup isn't delayed. Checking only
  pm_abort_suspend would avoid that, but needs a new helper in the PM
  core. I can add one if preferred.

 drivers/platform/x86/amd/pmc/pmc.c | 32 ++++++++++++++++++++++++++++--
 drivers/platform/x86/amd/pmc/pmc.h |  1 +
 2 files changed, 31 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/x86/amd/pmc/pmc.c b/drivers/platform/x86/amd/=
pmc/pmc.c
index 67731cd7c02b..7a6a9539030c 100644
--- a/drivers/platform/x86/amd/pmc/pmc.c
+++ b/drivers/platform/x86/amd/pmc/pmc.c
@@ -703,6 +703,26 @@ static int amd_pmc_verify_czn_rtc(struct amd_pmc_dev *=
pdev, u32 *arg)
 =09return rc;
 }
=20
+static bool amd_pmc_intermediate_wakeup_need_delay(struct amd_pmc_dev *pde=
v)
+{
+=09/*
+=09 * Starting a new HW sleep cycle right after waking from one
+=09 * can cause electrical problems triggering the over voltage protection=
.
+=09 * That is avoided by delaying the next suspend a bit, see also
+=09 * https://lore.kernel.org/all/20250414162446.3853194-1-superm1@kernel.=
org/
+=09 *
+=09 * The first check of a suspend doesn't follow a HW sleep cycle. Neithe=
r
+=09 * does a check after a wakeup that was already pending when the
+=09 * previous check returned: s2idle_enter() bailed out without entering =
a
+=09 * HW sleep cycle then, and the previous check already covered the time
+=09 * since the last one. Delaying again in that case would keep the syste=
m
+=09 * out of HW sleep entirely if wakeup events (e.g. EC SCIs) arrive more
+=09 * often than the delay.
+=09 */
+=09return !pdev->is_first_check_after_suspend &&
+=09       !pdev->wakeup_pending_after_check;
+}
+
 static bool amd_pmc_want_suspend_delay(struct amd_pmc_dev *pdev)
 {
 =09/*
@@ -762,8 +782,9 @@ static void amd_pmc_s2idle_prepare(void)
 =09int rc;
 =09u32 arg =3D 1;
=20
-=09/* Reset this variable because this is a fresh suspend */
+=09/* Reset these variables because this is a fresh suspend */
 =09pdev->is_first_check_after_suspend =3D true;
+=09pdev->wakeup_pending_after_check =3D false;
=20
 =09/* Reset and Start SMU logging - to monitor the s0i3 stats */
 =09amd_pmc_setup_smu_logging(pdev);
@@ -793,7 +814,7 @@ static void amd_pmc_s2idle_check(void)
 =09struct amd_pmc_dev *pdev =3D &pmc;
 =09int rc;
=20
-=09if (!pdev->is_first_check_after_suspend ||
+=09if (amd_pmc_intermediate_wakeup_need_delay(pdev) ||
 =09    amd_pmc_want_suspend_delay(pdev))
 =09=09msleep(2500);
=20
@@ -806,6 +827,13 @@ static void amd_pmc_s2idle_check(void)
=20
 =09/* remember that first check after suspend is done (until next prepare)=
 */
 =09pdev->is_first_check_after_suspend =3D false;
+
+=09/*
+=09 * A wakeup event that is already pending here (e.g. one that arrived
+=09 * during the delay above) makes s2idle_enter() bail out without
+=09 * entering a HW sleep cycle.
+=09 */
+=09pdev->wakeup_pending_after_check =3D pm_wakeup_pending();
 }
=20
 static int amd_pmc_dump_data(struct amd_pmc_dev *pdev)
diff --git a/drivers/platform/x86/amd/pmc/pmc.h b/drivers/platform/x86/amd/=
pmc/pmc.h
index 4633abf2cca1..f18d78b19c12 100644
--- a/drivers/platform/x86/amd/pmc/pmc.h
+++ b/drivers/platform/x86/amd/pmc/pmc.h
@@ -137,6 +137,7 @@ struct amd_pmc_dev {
 =09struct quirk_entry *quirks;
 =09bool disable_8042_wakeup;
 =09bool is_first_check_after_suspend;
+=09bool wakeup_pending_after_check;
 =09struct amd_mp2_dev *mp2;
 =09struct stb_arg stb_arg;
 =09const struct amd_pmc_cpu_info *cpu_info;

base-commit: 55b53566aca7ffffa2b0447ffc02e6b1dabca634
--=20
2.56.1

