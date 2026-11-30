Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042614;
	b=suGrw9BMuoSbaA0a/vDuNYG18KXNxS+q4f71Bfso9OQLzF716kigrkNFem/3BP55B3JW
	 6sb5KOJ0L+7QbbkLMN4cXPJ1lR8HHcXKrToIJXqM/1RptrFK+TKcLiAdyl+dIflZURXkn
	 lyFtmcYQjDfVj9HO825t4s+XECVPRL5BkXPsYbjsTcKM/w7BJlHH69fuvBKubq8T8q9tN
	 4DYngUZqkIT+CManJ7hJvaPWclMi9qixmX2WVSH0Xa52llPxesZFemr3hBDC96wUWCJv/
	 Qv40T2ZayHiF9zQ43USopD1pVg+FQBxHnlLtmYU/VjgjpSpZQnYuUuYIrU/yAxtZT+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042614;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=zpOVyyspr4LOz3EW97r/EhQA6/8yk3xz/Z46FsYSgx4=;
	b=F+WM/ul2tdi/0vf6RyMDWjne64iqJYM6uL7FQNs0acq/AGayhPeNh/6lHz3Eb/hEXSRi
	 DmnEM+h9p5PWzczhfafJOKtATmdW84YzfZ4sLaQa3z7HXRHdfvdeZDrIHmo6jOSoCPoYo
	 j39TAJf/LVxnv7A8lneFtBxWP4bFT0V4Il7iM0+1TfoTxZu1JCz0E3F5+ox8090MDxqwW
	 DP6MqagViUEl0+1Eb1ksr/Sd0G3GCMtgA+dpWv6kX6nNhBlrUBdawBpkVucHSLF/QdCYM
	 0zyw4+V5QVas4QV5ent08omqCf9YLagVnPM4Z+y2jTRYEniAAYZJj/EPft+bCzz0pHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RRr7wgal;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A45D2606A31C;
	Mon, 30 Nov 2026 12:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A45D2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RRr7wgal
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=zp
	OVyyspr4LOz3EW97r/EhQA6/8yk3xz/Z46FsYSgx4=; b=RRr7wgaltBuHX5l1mr
	0m+3Cc2XAinBQ9Lsl76Dw0/G2xxMK1ZZJdoW2n2hpt9W4+ihNcanVXxmJXvC4MOK
	hna0bbTtrpOfOAH5XqFn2sOZCzmliE1LeyX3BPnICKug21jm4KY2OdJfBs8k9xJL
	5EBQMi7Suo83m+ZWmG7YP9eig=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3gnRlbw1rWxNcJA--.44175S2;
	Mon, 30 Nov 2026 20:43:18 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: sre@kernel.org
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] power: supply: chagall: select REGMAP_I2C
Date: Mon, 30 Nov 2026 20:43:15 +0800
Message-ID: <20261130124315.74397-1-hppiscas@163.com>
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
X-CM-TRANSID:PygvCgD3gnRlbw1rWxNcJA--.44175S2
X-Coremail-Antispam: 1Uf129KBjvJXoWruFyxWFWUKw43Kr47GF45KFg_yoW8JF1DpF
	Z3Was8Crn7K3y5Ja1jyFW8uFy7GanaqryayF97tw1qvF9xZF92k34qqFW5tFyDArn5AF4I
	qF9aqw1fAFsxCrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRuOJ8UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gYT22sNb2ZdkwAA3B

chagall-battery.c initializes an I2C regmap using
devm_regmap_init_i2c(), but BATTERY_CHAGALL does not select
REGMAP_I2C. The driver can therefore be enabled without the required
register-transport implementation and fail to build.

Select REGMAP_I2C so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: fbc1d056d3f3 ("power: supply: Add driver for Pegatron Chagall battery")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/power/supply/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/power/supply/Kconfig b/drivers/power/supply/Kconfig
index ee7dc5f..b2ddb26 100644
--- a/drivers/power/supply/Kconfig
+++ b/drivers/power/supply/Kconfig
@@ -114,6 +114,7 @@ config BATTERY_CHAGALL
 	tristate "Pegatron Chagall battery driver"
 	depends on I2C
 	depends on LEDS_CLASS
+	select REGMAP_I2C
 	help
 	  Say Y to include support for Cypress CG7153AM IC based battery
 	  fuel gauge with custom firmware found in Pegatron Chagall based

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

