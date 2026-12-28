Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474756;
	b=eXjgLVhjGvrCDjKSaOGM5vx1Dvat5wNf3grxGP59gqibSroFQCtJxK/3sEjCMs7a/LlG
	 InnPUpE5cmzzxmTxNeMyFIYke2yjF+/ZnxhFQF5UC5SkyKzevnKyfwxOu9ggtjAgNz2FI
	 w9Xuai6WSJUlzkuZxvjlh3ec8jvRkbdtRaCKzOGaXaEWC+mHzKnHKEVntsdUN7JREMiN1
	 MnHT7sI5QgjIEA+gnTS2qG8TqF1tSSMEJjrgWTwNWo3G8wRSjsUY64HUUtFQhooF7N1m9
	 2L7bi+VopZKlv4bYfYMlNrkzSHdJuW9b+Gyunwg5aQhc+wrReFmCIfxuMdvMxotakUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474756;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=N15gr1v+18yeUq/Fw0xn73C8OGrBhoLShHxOZsnlCsc=;
	b=1VYVmYtIQkSZTF5OHxr4fpBcxiObS2giG2G/1z1nna37/8HsbXD7/jHGwhpY3LbYRjJt
	 SxbAfuB3wmYAxajsv24IbpovSJmPZJY7qWAu+L9GXMBRC8eJsUG5nV7cSek0xHDV0rwgK
	 jRd2HC8mcyq5n1Niqn3AcAEFo0vX91kUfljWKP6eP7XxgymlbFQs3nljkQE9FKMc3Zn4V
	 YO0ipfCQNEw2W21ozZvJG6LR6Xx38MEAd+tTmNfXFQhqLn/8DdpnGelxeMXMVYcBE9oz1
	 9o8GB1PGm+H1vrTC6HP1MBAFPWnNlzJCDUky+1atymybm8p8EC7d7DE9cIiSnZ9nETA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GAOPop5T;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6885A606A31F;
	Mon, 28 Dec 2026 16:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6885A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GAOPop5T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=N1
	5gr1v+18yeUq/Fw0xn73C8OGrBhoLShHxOZsnlCsc=; b=GAOPop5TF8ucxp8V5I
	SiHjYvmGH90mLrmzFNdAC7rRXUXH/qSOyCLae0liose4+ULe74KkQM/yPHIl2lIk
	A+2/4aEEy0D0nXOUWP0RcpNOevM4Q2M55q6tePoeQqFzLJQovVMY2gzg8BgAtGaN
	Fewf/slwR9iMSHGv/40fwC8Xo=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgBHGZT5izJrN7gNOg--.7411S2;
	Tue, 29 Dec 2026 00:19:06 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: andersson@kernel.org
Cc: konradybcio@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	sre@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 3/3] power: supply: pm8150b: skip charger policy I/O while
Date: Tue, 29 Dec 2026 00:19:05 +0800
Message-ID: <20261228161905.6480-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-v2-06-power-y700-cover-20261228@163.com>
References: <river-v2-06-power-y700-cover-20261228@163.com>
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
X-CM-TRANSID:PygvCgBHGZT5izJrN7gNOg--.7411S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uryfGw1UAw1UuFW5CF17Jrb_yoW8GFy3pa
	9YkrZ8Kws8XFWUJ3Wak3W2kFy5WanYkFWUArW2gw18Aw13t39Ygws8KF15Gry0yrW3uFWI
	qFZIq3y7GF15Cr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UWxRDUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xqIjGsyi-pDcAAA3u

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/power/supply/qcom_pm8150b_charger.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/power/supply/qcom_pm8150b_charger.c b/drivers/power/supply/qcom_pm8150b_charger.c
index f86eb007c..f0cedd0f9 100755
--- a/drivers/power/supply/qcom_pm8150b_charger.c
+++ b/drivers/power/supply/qcom_pm8150b_charger.c
@@ -22,6 +22,7 @@
 #include <linux/power_supply.h>
 #include <linux/regmap.h>
 #include <linux/types.h>
+#include <linux/suspend.h>
 #include <linux/workqueue.h>
 
 /*
@@ -1039,6 +1040,21 @@ static void smb5_policy_work(struct work_struct *work)
 	if (!init_hw || !stock_policy)
 		return;
 
+	/*
+	 * The policy work reads the fuel gauge (I2C 15) through power_supply
+	 * once a second.  During system suspend the I2C controller is already
+	 * suspended, and one unlucky tick produced
+	 * "i2c i2c-15: Transfer while suspended" + WARNING/taint.
+	 * Keep the delayed work alive but skip all hardware I/O until the
+	 * suspend transaction has finished.  This changes no charge policy
+	 * and no register value.
+	 */
+	if (pm_suspend_target_state != PM_SUSPEND_ON) {
+		schedule_delayed_work(&chip->policy_work,
+				      msecs_to_jiffies(1000));
+		return;
+	}
+
 	if (!chip->policy_termination_set) {
 		rc = smb5_policy_setup_termination(chip);
 		if (!rc)
-- 
2.43.0

