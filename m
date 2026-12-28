Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462484;
	b=rDw9xaxHUkBlPZ1Ra0a65gxR4QjOw+8BCI65DSuvi2PdNfiO19wyPT/R9l4SlNnu62E8
	 5i90O1ECpBv/xKZanyKlqu94x//x4jOmhbVs5WROpjRB4YqJFCW4bmWHslUqOd66pRJ9D
	 q5dDk9e4T1jfoO83CO9NRSGnrtjc4aSpzj3iKV1I4UW9W5ESjTr3Gwi7uTlq5zlx2DDVo
	 xNFSETTr07RqlbuPsOEG3AWoz5VH4UiCMDdwD7z8vLQDhG0nv3Ul641KcGrXUjeLlgIQ0
	 dzQocz4Gp92QO+XpCFCEiMzliurOuFf9wFH4UG90JFvJlQpavqp2pEJyG3gfQcocXVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462484;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=xd/Z3cX/7cy+cM8/4quWzilTkKhFl+r76ws9vwPgQ9w=;
	b=cmdGnRiPcaZvQ0X4P4B7HrL9Pujd3AgqBvii6OGM5BZH0xGFuwAHKYVdDoveGLMSUMnZ
	 FTtCgJ40OXVSJCuPeRMuk8RQI8hqNmQym+6uJV41+I9+WfSHQ/Wzktls8AfTl+lLfYeAQ
	 wavwCnCM1BecINXjYzcIzYXQfMNOnq0MovCQZrTqGEVyz4xNLXR7TyRDjQcCNYJr3XDPA
	 C0M9xCh23BIqRCxnuwzpuWeSomyBDyPOn7NDpSkD37x9SdDaz2+mpXmSm6Lp8/CVeStKm
	 kZWSVMXIRbfFgjX5w8Z3TTr6eMFN5A11Led947MMfsxd7oJTIo/VbWQMCz39ZX0TsPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VOrYuklQ;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E452606A696;
	Mon, 28 Dec 2026 12:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E452606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VOrYuklQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=xd
	/Z3cX/7cy+cM8/4quWzilTkKhFl+r76ws9vwPgQ9w=; b=VOrYuklQtR/duVYBnE
	DH5OD3453FqMKEkqUm9Ew65YIGvcF8jWNZHvP6AMSqp5qJWixtaobgaAo1KiB7Gx
	KfrZ2RlFQQZWs8A34JVhMlakeTrsGoiNjz9tXqmMGpiVu7OcwF4zQmBm5k9agWMh
	lG3XFD6VqWF4fnS0npqVB1OQw=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgA3l48JXDJrllOfOQ--.56023S2;
	Mon, 28 Dec 2026 20:54:34 +0800 (CST)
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
Subject: [RFC PATCH 3/3] power: supply: pm8150b: skip charger policy I/O while suspended
Date: Mon, 28 Dec 2026 20:54:29 +0800
Message-ID: <20261228125429.4049-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-06-power-y700-cover-20261228@163.com>
References: <river-06-power-y700-cover-20261228@163.com>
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
X-CM-TRANSID:QCgvCgA3l48JXDJrllOfOQ--.56023S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uryfJw45Cry3uryUKw1UAwb_yoW8GryUpa
	9YkrZ8Kws0qFWUJ3Way3W2kFy5WanYkrWUArW2gw1kAw13t39Ygws8KF15Gry0yr43uFWI
	qFZIq39rGF15Cr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U_nY7UUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AqAhGsyXAr+EgAA3B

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

