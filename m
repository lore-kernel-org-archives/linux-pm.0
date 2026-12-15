Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374340;
	b=LsDDqh4bYRXt6JR0yPgFWUHBd78po/n+ecFeba9rOzvX9XI+N5G8FXGysBeUsIN2tyNh
	 1TXY7yxedjvKffq0maPwJCD4AfdNwLnYQm91a1EUhAO6lPNzIz4wghcThYbLkXZOiwdFn
	 0qgmPd2PgrvQHUaSoSNzL0heL9NPTReryecrkMXlcu3jqh4YUwTJEw1oy8i1iv8it+Rvz
	 +O0BASJVV9zbCEDsWl+Ropez96ghMKpZx1izm5VE3oalyMzghCdV+oSvqg9EUA5ibPDJq
	 +/EbbNFEGypKWDjS/cPcuxGGo4GnvuEO/DxqLtf6NxUnJVarrKRjqkQ9MU9rGoGt50Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rxbTUOpuuhEtRj4itxGhMMA8Op/5HodInVXtsa3GxmQ=;
	b=06zMRarsJ856V31ME0hk4nEd5x0cOGSfnBzdfP5scNYItBYnap34JeQYTX6PxcsbIjwo
	 6/bPLgj8LuNJhuZowHI9tm4z8TdZTg8xyL0L8K1OaUC0uvmcFvGpHlm+cu2k0rDhULzo5
	 iTbjys1nrFEAwchnPioiWY0TDx98kfkKfuLSBGsauVzBhOMBhWESakmmY3xts7SiyYjc6
	 HZHNftT7viVmunf0WIQySgx5dNZJg+BtXUISYHTb9xd+WrElBKzNAsHKRgsIb3eJ9b+Wu
	 UsrxoR+mhWOP2LJldlQfbJly+pKwSdgX5/AM2yZnyVNWh0w6FPXBE7sT516/jh5DB5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=By86fEUK;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF94606A31F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 22:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDF94606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=By86fEUK
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc36889656so9677185e9.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374338; x=1797979138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rxbTUOpuuhEtRj4itxGhMMA8Op/5HodInVXtsa3GxmQ=;
        b=By86fEUK70vyWnRmKOeJG6KTPi6HaeqcdusXgZhJpBWVA4+ijaoRE20fkwoE5JUKdx
         TPWZdFFcm4xYmEToU4WOXerQ6LAc9u021lundcqVzorzf0Y7Rsi6jN3pdi+4L+GMX730
         havma9DWDGk5iC+KPrp4os3kFZ1YX9Ktf4zqirmItrDwZ7VdqPaEmXetW7bcLkQLBCvu
         TaOV5tTJ/r+YsrdHGBs3SPsDWP9ZIxVZJi6T/vOx1BwsI9Qwafcf7Gl253BORc2lvlhr
         05BAXR6ghdsGDB/AI9zmBxc1pgvMbWo6pMZHhrqONOlgVG4MgCAktGlkxd49lY6EMTn/
         WQFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374338; x=1797979138;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rxbTUOpuuhEtRj4itxGhMMA8Op/5HodInVXtsa3GxmQ=;
        b=ZTXC0bLxf3HLYhHh3BaOP7OShVciXm5mKKFGpFEIXZqG25fNOwsmMUuZic14+GGW2V
         ZN543YGx/J+FZ8OgSFfkh4YpkVcaJE43dK/noUvqrsQNVyZ87F9/Q5TF/Eb3ewQfTXht
         cSuiewjlz0PcVQfg343A2ouVXZrcilv3eI+kq2v6jUU/VQ2I/qtgfGJyhff9soTrIDPK
         JrdKlaDchXIClbKGQ4Gr3gbOs5YXH1Y7e0Q7FF7d43vqiVLLaOQzfVbCjspl+SckUZW5
         4bY5MCHaACZKQ6MvLk+7QrU/37YGdG8avqqbHWNZRA/NE678H5xJYxdVdYHfsVKN6MZQ
         s8Kw==
X-Forwarded-Encrypted: i=1; AL+hErFdpnBgKm8SkhTRKY4QqLWWnJbJnWRLoBfo4BXYgyq4CbyceQY5N2P6LRfvi9tKpI/5N8g1pJKrJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEiHl0ppOs2cVryCL/LKvD1Z7ARajheU4MYlV3pikTJnEKH/Dz1
	tRhV7kC3l7044MhP7WoYvhmAz5+Va/hw68iK1hlx9zPie38RpUv3XRHe
X-Gm-Gg: AZFdTZfbragZ37jIq/Y1uEttLHDRGQ8NbbZwsuEvtRN+lcA1wZpigZny/Xxi5eKb+NM
	cyWMfh41txMgdFG3S9gVFOU9BJgRFdYZMUubk+yvBfq1LcCCWFYAtF1wm2bZuqVj2tkLauk8cEl
	4bZ9buxxGR7FuDzGOmXs55N1orlUztqPvvrTjSR2BgoBvKA/32/BJij8qszlRV6cjjBqcreVPng
	rsdZbGNijVLzla17pYrBphYBda32gQZMalBCyyOZXDtEifECU5pozJdHxe9td7chRNT2kqsTd5X
	yEzAl/p5zQfBDEUmseCjdx4Wft5d59InpjUek7EYwUaL5y26KDxcPN5OmMlX1qBlenMWpIr+OIs
	T+zul1tv7J1+BLYuVFKDer1LbCeAiwBxEj/i3Wc9TpZ2XOoqDlae20NIFC0P/r3V194G8LUHCW5
	1eSF2bZnC5+AefzGohnjkCdT81ZuNBo/xhFFX+b9l+6h9aoZeMvzcD5wgz3dn8kDkfKneLsUajA
	fqIV1u+qjVacYtzZwdt6OQtmxTpKEYwY/IUHrKJCuvZ35I4SF+8iee1qLkvvIYjHe/rqsg5xl2l
	gJ+8idIckLJ+LrrzJUcPlogMCC0=
X-Received: by 2002:a05:600c:1d2a:b0:4bc:366c:3a34 with SMTP id 5b1f17b1804b1-4bd936aa02dmr6723025e9.14.1797374337771;
        Tue, 15 Dec 2026 14:38:57 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327cc2sm1230157f8f.37.2026.12.15.14.38.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:38:57 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-pm@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v2 0/3] pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains
Date: Tue, 15 Dec 2026 23:38:53 +0100
Message-ID: <20261215223856.177803-1-wafgo01@gmail.com>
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
Content-Transfer-Encoding: 8bit

The BCM47622 has two WLAN slices, each needs its power zones on before
the bus can be read. The PMB there is reached through the PMC3 keyhole
registers, not like on BCM4908. This series moves the SoC specific
data into a struct and adds the two WLAN domains. They are always-on
for now, because a power-off needs the PMC firmware.

I tested it on the ASUS RT-AX56U (BCM6755): both slices power up and
bcma finds the cores, unbind/bind of the WLAN driver works.

v1 was part of the RFC "wifi: brcmax: Add driver for the BCM47622
802.11ax MAC". Jie asked to split it, so the PMB part is alone now.

Changes in v2:
- check the pm_genpd_init() return value and unwind on all errors
- poll the keyhole with 1 us delay instead of a busy loop
- split out of the WLAN RFC

v1: https://lore.kernel.org/r/20261213113411.2139181-1-wafgo01@gmail.com

Wadim Mueller (3):
  pmdomain: bcm: bcm-pmb: Move SoC specific data into a struct
  dt-bindings: power: brcm,bcm-pmb: Add BCM47622
  pmdomain: bcm: bcm-pmb: Add BCM47622 WLAN domains

 .../bindings/power/brcm,bcm-pmb.yaml          |  11 +
 drivers/pmdomain/bcm/bcm-pmb.c                | 278 ++++++++++++++++--
 include/dt-bindings/soc/bcm-pmb.h             |   2 +
 3 files changed, 259 insertions(+), 32 deletions(-)


base-commit: c27fbf5a02c3b0fb7834cc0561a9764e283b67e9
-- 
2.56.1

