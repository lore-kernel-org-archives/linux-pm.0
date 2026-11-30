Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042691;
	b=C1qnU1dI2bn8LejqY3S3SZpDw4TFUznY25TDo1wfaESk3jqdumTyGLdCu9+KqvYXBw8M
	 edxk2hYKSF4BlGzQZbeNHvPbO3Oz3H4YhL2idraNAAj1ZFx21in+QGfYAFcak73LKl5sL
	 eNpQqU52PHKt9XgsfABjY9ae3dd0o9evAohlh0cGA2/wY2gjoJxG3wzITjkkIner1OsTr
	 QyBf13at2A8vR3xTZRACPoYC/MRk+Q1MsmgjVk3bdnR7n35Omqn+HXEiayJLUCxyAeplm
	 0GJ+o6VKExXdd04HcI+Wew4iOxoOc/G2CDK3orbuhs9p38hF1tnoLHeVfnNi1TTYmcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042691;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=V13bZqYjdxmRUtiMjQtS1xyFC7cuOl/uLbWPSRv5GVk=;
	b=RmAgNG9JxSfuAg5cee9BQHxnqqK6Nx+R/YiwwDpRvbtfv/NdMwQJlqVp90/BS+OjITKh
	 i3o2VlGaWNFTwvFCBZ5DlSWphYQIuuTcHo7pNBq/sR98f4Ur7R1NtPEJTKaDzD6NtMmFu
	 NJEf+Lu4DDWU3vCtYdor+Gf9ShM1Sj0fyv8+3rRHb6n4YsxI7K0RX4g9HC2FlYDp+JDRV
	 lRw8iB8SxBwDN8EE4mNsdzBYo9bwIkv+EP0kCFv8HGCakM3JEZkpBJM2ofVL5546sYSke
	 1JthjMs6fkpf94Fb6+X7qg2IIoEUXxXfcWmlVgrHCyTEHpApCksS9KHjG0Gz25uJ6EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bt9j2Fft;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121F5606A320;
	Mon, 30 Nov 2026 12:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 121F5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bt9j2Fft
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=V1
	3bZqYjdxmRUtiMjQtS1xyFC7cuOl/uLbWPSRv5GVk=; b=bt9j2Fft5to/24q9rb
	cwsFvqzQSM+7GegIZFOaVnqgBCzPy+gu9J/9PQmPw4IqVfOcvSzPiaLI0KXFb9BS
	8wXR4L6RKiVNDA88L6BFdryaKo3pDPChEb8PQFR1A4s2FbVOtumAwNcjtcl2RWJg
	QQeC/JNxAeZP4p+EqrOtPSOlU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3H4W1bw1rqPEfLg--.13753S2;
	Mon, 30 Nov 2026 20:44:38 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: sre@kernel.org
Cc: mazziesaccount@gmail.com,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] power: supply: bd99954: select REGMAP_I2C
Date: Mon, 30 Nov 2026 20:44:36 +0800
Message-ID: <20261130124436.74649-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wD3H4W1bw1rqPEfLg--.13753S2
X-Coremail-Antispam: 1Uf129KBjvJXoWruFyxWFW7uw1DKrWDXw1DZFb_yoW8JrWxpa
	93KF1DCrn7tay5tF4jyFWxCFWUGanxtry5Arn7t345ZF9xZFZ093sYgF43tFyDAr4fCr42
	qF9agw1fXFsxGrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRsiSPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7RYn72sNb7ad-gAA3v

bd99954-charger.c initializes an I2C regmap using
devm_regmap_init_i2c(), but CHARGER_BD99954 does not select
REGMAP_I2C. The driver can therefore be enabled without the required
register-transport implementation and fail to build.

Select REGMAP_I2C so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 0902f8366491 ("power: supply: Support ROHM bd99954 charger")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/power/supply/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/power/supply/Kconfig b/drivers/power/supply/Kconfig
index ee7dc5f..2df63c4 100644
--- a/drivers/power/supply/Kconfig
+++ b/drivers/power/supply/Kconfig
@@ -1084,6 +1084,7 @@ config CHARGER_BD99954
 	tristate "ROHM bd99954 charger driver"
 	depends on I2C
 	select LINEAR_RANGES
+	select REGMAP_I2C
 	help
 	  Say Y here to enable support for getting battery and charger
 	  information and altering charger configurations from the ROHM

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

