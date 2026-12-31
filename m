Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.36.144.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798758792;
	b=P53gbL36NqctmfX9DHkmR7SIF1Kbhq+AcLELlVKP5nLuf+b3f7ngH5QRZXw4Vk2ehCVv
	 RWKi81p8vV5vEzXbkZjeucL7BKfrrzWMkOZ0tJ9UYhvEkKgftoOD8kom8j+arA+nc5S1l
	 KrToBVceEgFhGupb83NSUYO9yr7PU/CsG7HpiIAwOSjwebqi+czDQyW/WjK3lIL6wdgyv
	 IUXJrOwHV42XXwCe8YZsN0PfPbvWb/O0MNzWs8UNfNsk1dBPc8bgSoeIr8qksL2JAXBee
	 1/kdBXYwfHzSnmeSXDrMxqndQiLsMnPu6eV8twHIDLJj91AxYZ3eKuy9pHrdy8D8RAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798758792;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=Mh+ssy9ZGndcNzFY2hr/7EqkbbDPnXpsflnFLYzTXyk=;
	b=Ut3wtj8vR5tWEXsmQ/WMwHVSbY+n14DlO+T3NYDay1KCz65PXTudfLwsHCYUfspzaNFr
	 +hSVGcqmgnBgG1TMLiDaYnlK7+EV1ccpIYVZ/a3SYKEYguPh1QI7kH1MejJDPtDTpLFZv
	 zF25dR4buYEO17Y2KypguornRmFTgw/wfp5kTL2m+g8XXGoOqZR+OKEtl1hMOQpkWO0xw
	 9PV6Dp1LxepDtfx3li9JwSwGtVio67Tk0rFfs78wJH3btiW8TarRHnrmhQssLr5Ktizvf
	 TeZl114W73JsptJHBf4iPNt30r98ng087nt5zX3CgKYbC1ntsjISVLpYbQxRRXxP7ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yoxcu.de;
	spf=pass smtp.mailfrom=yoxcu.de;
	dkim=pass header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=yMUsn+bc;
	arc=none smtp.remote-ip=194.36.144.171
Received: from morty.yoxcu.de (morty.yoxcu.de [194.36.144.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3884606A31F;
	Thu, 31 Dec 2026 23:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3884606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=yMUsn+bc
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 983C41D82731;
	Fri, 01 Jan 2027 00:13:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1798758789; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=Mh+ssy9ZGndcNzFY2hr/7EqkbbDPnXpsflnFLYzTXyk=;
	b=yMUsn+bcREo2urWXEB7CRNH9uIX6vFdcakPUrxx7CkFaD4L/s27rR0h+VpItn9R832cBrs
	wudBYRH8p/DjyVyxBvglYZfvIaGDmgnKo9E0Istpaqz+ZPffY3jUJXEzpfWOFQgGTr4Z1C
	pdVItpJd4yyiuIo9byv4V+VbiSdKV+46nc7PmpLadQE4yzOlTpumGBXsRfaj2Zz+wDHsY2
	ynWIJhZDftemdtz/g8OQRrgfhx55bRb5uONhs54NQ1Expg56FFYdvArRjKCCS+bvdo8sza
	Ehvi4BtmaVpjHb9T6fwFm95D+4x5dW05XMmSnKeUY7mau3n+vcvvATwaKYqKcw==
From: Michael Auer <mick@yoxcu.de>
To: Sebastian Reichel <sre@kernel.org>
Cc: =?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] power: supply: bq27xxx: wait for the gauge to answer after resume
Date: Fri,  1 Jan 2027 00:12:53 +0100
Message-ID: <20261231231259.2475111-1-mick@yoxcu.de>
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
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

A bq27541 on a OnePlus 6 sometimes NAKs the first I2C read after system
resume (twice in 2621 traced resumes, the next try 11 ms later worked).
The driver caches the error, so for the next 5 s the battery is reported
as missing, and the desktop starts its critical battery action.

Read the flags in the resume hook until the gauge answers, for up to
50 ms, and only then queue the update. Normally this is one extra read.
If the gauge does not answer, the update reports the error as before.

Suggested-by: Pali Rohár <pali@kernel.org>
Signed-off-by: Michael Auer <mick@yoxcu.de>
---
Changes in v2:
- Read the flags in the resume hook instead of a retry in
  bq27xxx_read() (Pali)
- Sent alone, it does not depend on the other two patches of v1
- v1: https://lore.kernel.org/linux-pm/20261121204137.848173-3-mick@yoxcu.de/

Tested on a second OnePlus 6 with a bq27411 (7.1-rc1 based kernel,
s2idle), not on the bq27541 that showed the NAK:
- 34 normal resumes: one read in the hook, 2.1 ms (median)
- first 1 or 2 reads failed by injection: the battery stays present,
  without the patch it was reported as missing every time
- all reads failed: the hook ends after at most 59 ms, resume goes on

On for-next only build tested.

The analysis, code and commit message were written with an LLM coding
assistant (Claude Code). I reviewed all of it.

 drivers/power/supply/bq27xxx_battery.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/power/supply/bq27xxx_battery.c b/drivers/power/supply/bq27xxx_battery.c
index 26349f00ebd9..e303b84f6f04 100644
--- a/drivers/power/supply/bq27xxx_battery.c
+++ b/drivers/power/supply/bq27xxx_battery.c
@@ -46,6 +46,7 @@
 
 #include <linux/device.h>
 #include <linux/devm-helpers.h>
+#include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/param.h>
@@ -2373,6 +2374,15 @@ static int bq27xxx_battery_suspend(struct device *dev)
 static int bq27xxx_battery_resume(struct device *dev)
 {
 	struct bq27xxx_device_info *di = dev_get_drvdata(dev);
+	bool single_flags = di->opts & BQ27XXX_O_ZERO;
+	int flags;
+
+	/*
+	 * The gauge can NAK the first read after resume. Wait until it answers,
+	 * otherwise the update below reports the battery as missing.
+	 */
+	read_poll_timeout(bq27xxx_read, flags, flags >= 0, 10000, 50000, false,
+			  di, BQ27XXX_REG_FLAGS, single_flags);
 
 	schedule_delayed_work(&di->work, 0);
 	return 0;

base-commit: 0573359ca7a313cfe272982d817e128af914aac5
-- 
2.43.0

