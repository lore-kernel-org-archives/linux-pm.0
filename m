Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620589;
	b=2sHwK2K+BjPiYUYo7ex6F7HukVQpCqpmi52QXTROKJpER2XN1K0EqJUNTRddSa2h8P+7
	 K1ogedcavg+BypvkVsTrrXgdWUPkanUQCH/FJ3DXD/l631v4VU5YQAObk7c7HRqQ0VrPH
	 q5+zqGLA5PFAwmmwwcKP707gCC1IH1wOWTHNU5XJqYwM/Pl23xhlamdd8t9rKMT4ro/i+
	 ZKGauzmI1nnJsEwiud5ORmKiGvRTGPi2ecOfJ2h9zhgKrg/5MwW6JT+UXqqaPJo9priP5
	 qzA2ah986/Wex3krFn9XibdhqIpgqcjN02vgLLgCRLfQ3bRitf9iK95hdE4VJQvwF3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620589;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=EW+MEpxhVzzP+H2i5whCUGYwgwpATdy29z1HzCaLSYk=;
	b=CKbsYCDLKHeGnC8AGcASoSrcDkjF4rrM5CCsgB2A1R7hRgC1iCd8LmGoSDXkQ0C6k7mv
	 nvvlZ9JZfTcKivEHChU325NTq1eCZVDmgxMkCTdP+H/3K9Q9qHo2/A3nBZ6yPEfIAHGzU
	 eM+oYHbU5gNyNwF/leI5ToM8VnnCooumEnnqw+sL8s8QJi5iHYgZJdGDU3XKr56lQyC2L
	 l07ACyfUFfRjozd74TBgusxCQGb6gTr2sTrJ1wmGNN1EePq2wi+6GmFmmFtpRJc+tmGct
	 gcXT68HY0SwifOqETGULsVtTZqrMdyvyOH8oc62v6oNeoc9DitvDwHQYm79jraooMMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="U/Gx/qQc";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D7E606A335;
	Wed, 30 Dec 2026 08:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D7E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=U/Gx/qQc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=EW+MEpxhVzzP+H2i5whCUGYwgwpATdy29z1HzCaLSYk=;
	b=U/Gx/qQcwEp4sBpjI2CXLy9FJ/kKgtEeRNbarF5HxuMFwBliTb57SsuvCF6rdL
	av2EwEwIkV9v2ob870Hjm500PeMx/9vtKv5eZGU3+knhOsvts3DeQpTFC08ws0PD
	U3HysYBFBjnDgaeqshatCfAHz/dDOoNVngyRe1BkdZzZA=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3t62bxTRrGLFgSQ--.61088S2;
	Wed, 30 Dec 2026 16:49:31 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: sre@kernel.org
Cc: pali@kernel.org, casey.connolly@linaro.org, linux-arm-msm@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v4 0/1] power: supply: bq27xxx: expose bq27z561/bq27z746
 charge voltage
Date: Wed, 30 Dec 2026 16:49:31 +0800
Message-ID: <179862057146.5288.17368376296591268571@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3t62bxTRrGLFgSQ--.61088S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xw4rCw47tFy8Aw15CrW8tFb_yoWkAFg_u3
	y7G3W8Xw1UurW29wn5AFnavrn2k3yUKrnrAFZrJF1ayrWUXa15GF9rZF93Xr1DJFZaqrZ2
	gw1vvr4SyF1S9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8QdbUUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7Bt-g2s0xZtzCwAA3y

This is v4 of the bq27xxx change. v3 used the standard
POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX property, read register
0x30 on demand, and propagated I2C errors. sashiko-bot pointed out that
bq27z746_regs and bq27z746_props alias bq27z561, so the v3 commit message
should not imply that only bq27z561 gets the new property.

bq27z746 shares the bq27z561 standard register map and property list; its
deviations are only in AltManufacturerAccess registers. Its standard
command 0x30 is also Charging Voltage (mV), so the inherited property is
correct for both chips. v4 updates the subject and commit message to say
so; the code is unchanged from v3.

The Y700 charger policy will be rebased on the standard property
separately; the generic bq27xxx patch does not contain Y700-specific code.

Compile-tested on the Y700 7.3.11 tree (bq27xxx and charger driver objects);
the gauge register 0x30 was observed as 4480 mV via the existing sysfs
property. Runtime validation of the new standard property is pending a
kernel reboot.

River Zhou (1):
  power: supply: bq27xxx: expose bq27z561/bq27z746 charge voltage
---

