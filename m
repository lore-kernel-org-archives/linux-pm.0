Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796545525;
	b=j4c1nBL98XBpbWF7EMvWMVz+56io6elhSPkbrx7ql8nOE23CMuvo1+9j6Tl7YOC5OKgv
	 +3duOhEzcmnpzlYd/HpF+IvDySxC5F8w1VofxSj52P2tmasCW05YcE9QwlvfrqYpL5q07
	 GsAL7ytdGFyhjZ98YUlEKL3AChWwCPTQt5QDtWok3mKIXe3UuUcBeckvZ3dG7QkjHbA0R
	 0gsaURe8qeRsaBAfhAgHmBTUFpdul9I2P/f9E8R3GMe5bo00cDagfHDJ/1MZGBo5YnW3K
	 m5r/Eah/LGqFTciRe85m5ff8172vUVvfk8X1wL8umHbAOLGvzRLgUVodBstFcVDRPpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=69IWSSJRHeSJr3K6WvdRCFJ42UqThjDNAKSbCalMgUY=;
	b=dj2YguIs+jJafQM5YAVggvQBp9hFwde3CGKw/KVuH+rkHuHZqN9S8nQtcIV0NNqW8esv
	 fUeyvl5T5OmXqCf0fca1dvFoG21dEdTpugTkz7m2aL2MM6B6N1M1TVPp2fkSTIRjvF0Yz
	 D3nAtXNMK+2orh2tCJjwWWYU8/UiUZJonXatsiFEbtAEtbNQBAvI2T2K7YiNArJY99m4q
	 3Plxz2EA4WjvKlYH9XQhH6PVJEbwGiFyfS+i1kZUWdmhbwlTK1fY4ELr11Bov4ak4sD+W
	 vOZ/D+hIRmoq4yh9Q+DDodmBr1GumJSSylLXm5ATIQdCc71/UTMHrzfWkDSZpxATIMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJcK18C+;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D08D606A321
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 08:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D08D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JJcK18C+
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a2761c69fbso5468199c88.0
        for <linux-pm@vger.kernel.org>; Sun, 06 Dec 2026 00:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545523; x=1797150323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=69IWSSJRHeSJr3K6WvdRCFJ42UqThjDNAKSbCalMgUY=;
        b=JJcK18C+WqtDD5wKgCOvQ364FSJ8ykMaQlw7enk34Y6LMfO1BoaYmrNXd4FrQT7ptP
         qPutwsQa6CYvzBT+EgFGOoQlWBZdQDKlgbUHOMIMSEt0U9zBYQnnG5XNthPg+ZgarLha
         JBu40UrAgWhbkBn0t49iS5WPWqJqwSUir7lNhOlmHifkv+PmPIn3D2hbtDgx/GXinJy1
         nZtMo0EvCIu1VKThaj3waVz7b+2tFf8JsLDqdZ99MYdLqf68/cYT/tO/doMCW4A7PN8m
         +iMhG6PigN2P7XlT8lCFMHMU4K3eemv1Y51Ybgi/h1lDjLIccD5fZlVGDplsqdva5qfK
         UL2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545523; x=1797150323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=69IWSSJRHeSJr3K6WvdRCFJ42UqThjDNAKSbCalMgUY=;
        b=LqT6s02oQlFk43zLNslKzFKjYOa4Q0EjmwFILvW4dCD9PUen1VmPuTkpLV81geY19G
         7xY344ykAHopBpYfxrLHFjq0Ly0NF/PQD0D1NeQk+yAVP2eUaoRan5OvmIa2dlhPkLjP
         jNWec0QJTSXiSKn/OEaod9luFrnqoK2nHqlT9OznqC1yjYg1aM67K+p94oaG395YC9mv
         lOEFSi27l9yxzjIM0KjgfKRJD6gdvkkiALPYWqTK9eCyBT7TZ7m4e6Jd53dTvmLrYtqE
         HJrx8Jfnt72HZGDfZZowwQho5BUT9MqDQ5P0HFnf3qK6N/GF5xYm9UmAiOfFu1PKXv17
         TLew==
X-Gm-Message-State: APuU4Z/QT06DI+rBDqbFYkoCGIRfU/Fdpk5mVvaiUOvLTwaitDR4TEz6
	gX03KJaTpD5Vkn3cgFbBrEj8MM5s2yYR2+X7zPbjyh9E9+TKwtuo/IeS
X-Gm-Gg: AZFdTZeUFyWzwlKX6y+OZYm6QA1z+KIaTVKdzDWrJMfDvMGhJnP+UhzM6/Bs14rRaPD
	D0sodb+YwQkrc5axnKT2v5xWSvdMW6adc2LClLIndlJ1BvzjwfJOlMXaPL7CcwCEigwBcTShEfL
	rqRGgxDYfOe+aMXVsbciW1InRnGFkZKoTu4lqFAaflkvwCwjBEdaxRI9WJ5HBIR0EzgwBsnbq4w
	PRNxUqVezdlmJ2shCseZsSLP4bhOhQ20jqkKuGu5oLd3+i0+HHYxcpnMSCQo6jCWxsvYqWhSRmB
	cro51mjye7BD9xJW03IY31eEYYwBflmmbw7yttwItp12B/elYUpN7RqeMJEl0ZO6EEHu3d/ezIw
	D76XHAnUDMX/4s6ILEsNFQh4JzDkfnNHhfuJ5cTA8f7WGoOQaf14zNhffhSOVjWVf3RZK4kfQd0
	o5GLH0hBSZve1eW0GUk4qlQv11K0vel1NT0uErY5NZYtbDBKL0Ao0vXBFD44jvR6eaD3ShT106+
	9HDHDUGqoZtOs6WWA3v81VyNWzhs/Ei6o4KH/VmZlz63hfEz7pDqBA4wo4r0KbX7QIZYgZjwVlU
	Io7fiiHHb9mlWX5NrgptqERRiconTZld6W4WD6jD4e7ZNOPA6Hjg/cGCIQ==
X-Received: by 2002:a05:701b:2203:b0:1b5:c1c7:6a4a with SMTP id a92af1059eb24-1b5d70ed213mr7090159c88.25.1796545523348;
        Sun, 06 Dec 2026 00:25:23 -0800 (PST)
Received: from DESKTOP-0MCCH07.localdomain ([103.240.170.43])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm23353219c88.7.2026.12.06.00.25.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:25:22 -0800 (PST)
From: Prachoday Sutar <prachodaysutar7@gmail.com>
To: sre@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	pali@kernel.org,
	afd@ti.com
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Prachoday Sutar <prachodaysutar7@gmail.com>
Subject: [PATCH v3 0/2] Add TI BQ27Z558 fuel gauge support
Date: Sun,  6 Dec 2026 13:54:59 +0530
Message-Id: <20261206082501.10506-1-prachodaysutar7@gmail.com>
X-Mailer: git-send-email 2.25.1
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

The TI BQ27Z558 is a single-cell fuel gauge documented in the same
Technical Reference Manual as the BQ27Z561-R2 (SLUUC54) and is register
compatible with the BQ27Z561.

Patch 1 makes the bq27xxx I2C driver take the chip type from the OF
match data via i2c_get_match_data() and use client->name for the
battery name. Until now, probe always looked up the client name in the
I2C ID table, so a device bound through a fallback compatible got a
NULL ID and crashed.

Patch 2 adds "ti,bq27z558" to the binding with "ti,bq27z561" as the
fallback. With patch 1 applied no BQ27Z558-specific driver change is
needed, and the battery is still named after the exact chip
("bq27z558-N").

Testing:
- Build-tested on x86_64 with W=1, with and without CONFIG_OF.
- dt_binding_check for bq27xxx.yaml and checkpatch --strict are clean.
- Hardware: Kneron KL630-based board with a BQ27Z558, running a vendor
  Linux 4.9 kernel with BQ27Z561 support backported and "bq27z558"
  added to the driver's I2C ID and OF match tables, with only
  "ti,bq27z558" in the DT. Voltage, current, capacity, status and
  temperature read correctly. This shows that the BQ27Z558 works with
  the BQ27Z561 register map; it did not exercise this series or the
  fallback compatible.

Changes in v3:
- Keep "ti,bq27z561" as the fallback compatible (Sebastian).
- New patch 1: add the chip type as .data to all OF match entries and
  use i2c_get_match_data() and client->name instead of
  i2c_client_get_device_id() (suggested by Andrew).
- Drop the v2 patch adding a "bq27z558" I2C device ID; it is no longer
  needed after patch 1.
- Drop the separate "Add BQ27Z558 support" driver patch planned in the
  v2 discussion, for the same reason.
- Put the driver change first, so the fallback binding never exists
  without a driver that can handle it.
- Correct the testing description. The v1 and v2 cover letters wrongly
  said the fallback compatible was tested.

Changes in v2:
- Add a patch with a "bq27z558" I2C device ID. Binding via the fallback
  compatible alone left i2c_client_get_device_id() returning NULL in
  probe (reported by the Sashiko AI review).
- Binding patch: drop the claim that no driver changes are needed.

Link to v2: https://lore.kernel.org/r/20261126201959.28743-1-prachodaysutar7@gmail.com
Link to v1: https://lore.kernel.org/r/20261126191906.25708-1-prachodaysutar7@gmail.com

Prachoday Sutar (2):
  power: supply: bq27xxx: Use i2c_get_match_data()
  dt-bindings: power: supply: bq27xxx: Add BQ27Z558

 .../bindings/power/supply/bq27xxx.yaml        | 72 +++++++++---------
 drivers/power/supply/bq27xxx_battery_i2c.c    | 76 ++++++++++---------
 2 files changed, 78 insertions(+), 70 deletions(-)


base-commit: 7778cfebeb93187a47251df6ad3fbbb5709e6786
-- 
2.25.1

