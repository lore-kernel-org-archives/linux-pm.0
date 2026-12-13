Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161673;
	b=sDv2R7kZL/+GD3pOXOr9NyQdTBRT9F5gYjXBBnWZTc7cWDuDgHgVpzMiGecbFK3rOXNg
	 xSi+3uaCNXMcUdKwWSqBJ4EDHXtsdZXSGjvjFe4SuT1XCLlJBkLx/KTgT2W36dn3VmOqC
	 Xptx+XdC1oEkERvxwRSDPH5rasNS+PoJ8OeoEomPl53nLpZ5LR7l3yo0eXY/WtqdUJUe9
	 fTZADHS2pbG5bbngpqHDAakQP8mgpdxc1nf+CT9H5UV3wzcGPy9R2KqmQ+rjlGn+auLy1
	 2s1pvszkueZjW0qc3gJO0Cb5K2DLJtSSL/iDnzwm6VsuOt5nwqjZZoAsmEtRDBVJQsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sz4WKOFkkE4bJF2lK7/hVoXFVC1hLUdVjgzpoJphSJM=;
	b=FGrVNhAY/uadW6vkk6uAMWO3nwitwU34BcFHUxMLIB0gtyssUxjWl5ku+98Z15Z4aqs0
	 pL3Pqc+39lng65DvBOK10C8XShSkm67J4dSR6pFSdMpHBdM8gVQ0R/vpW6zdALhfq5WZ0
	 NOMmnjd6wjibHaGb7h65gjFXWdvc5Fdi3dwhcEVKMVx1gvhePj/JjveoucK/Nj3OehP7F
	 nthvbPvbQjVfORwh3PT1dt5MueSmfjbXPw/LDGbCmFk0gp6Qgnuuz5blpfVQhjynI0zDD
	 MR3kv+Z7Rd94BR0RXUQN3q63HgZmNHJpkyXdXYPqPIg4GFQgHskQ7YxwNR1GNDu75SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4k362P3;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F37606A330
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 11:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F37606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4k362P3
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso2795368a12.1
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 03:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161672; x=1797766472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sz4WKOFkkE4bJF2lK7/hVoXFVC1hLUdVjgzpoJphSJM=;
        b=g4k362P3ATh4/rwIAERAVjpyOFWwUP9mUBYQ1hrJ4UsEomoTvHSmqwTr85QN0h2+I4
         g4pKm3mgTjMEIEiy3jop1G1Fdt6SaBvyi/E1RXIY6oh37KmHgg8FCDBeIMUK0KDseva9
         pgSeeg3YE406WkZaVk92NQTPVCzRa8WAjk/W37wgzPXxBIBXerG62grfFZmjvnoy/KMj
         j26jGevak0sjVGJpF5M4uF4nZJiHFdh6+nwya7IjsXlf3hxde314HpTBIj1sHVLwSN89
         /JAUjz90OjHblRRiW43JJi+q0f75s5/AKF5dfcnyI+KfOeKax3xAaw3SVNxI+MxFbDKe
         9xow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161672; x=1797766472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sz4WKOFkkE4bJF2lK7/hVoXFVC1hLUdVjgzpoJphSJM=;
        b=X1fxxFU5IW0YlqJ+iByeOBpunKCcSoPkhFwunB5u2H+lY6xx0/MU1dPcLSvUm5jWKe
         moKl4gZQzD7d4DIfjUCnKBkxbiChlMURwSXAhAcEfeTse+oZc37gLr98CMsXL91dO5Id
         xbIQH5gckbCtS6y20LsWuUjCfh4GkUyOpu0My12kYJsMgVBtdJD6hTZVxpF3itHw/rmZ
         xxdRBFe008LMAMRwSDE14WM2Z8CZBSIXGmkSV9zMhIJBS7zPXfuItqPtQ3p15zq2R7+x
         DCzGhamN9I/BFWqAJ0Sz+/9cV651oS19qxDEFeMZX2w3ZDTkfs62mvfMMZdvQZIvYPGP
         XCkQ==
X-Forwarded-Encrypted: i=1; AL+hErGlQ4t4Ap2NLK/UZVp8qNix2LVZtwGFChtYcYOkr3+SE3FDXF6FxWxKp6XolgMq/jydGfO9Rre4Dw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/fQXlpit09L3u611mecvI7x2ZiLI8mG8qJ2J+Lu/O9bBJFeJ5
	zqzUBeCWdQXV0m3BykCUl24Wb0wP62We3tjEvry0jYhtUCj63T6mXaSm
X-Gm-Gg: AZFdTZfEqBwNfix/nTZOqgBK3xL4a9BZGbxfH4XUSnOMc8CUb/kOqyKJ+8RRuJRa8Ox
	SR/DiTV/E+qOYYP1+rqpaN/L3nrV5NIueFSpuOe/SG2TLVkc8XluhrY2+WIl2dzUEUCCkUYrej4
	Lq+w1dBfoVKgCGiTVvamI18LXjSBKRig4LjXHXNurU0gHjB2ZahpG3+IcIsW2fHQqyseaw62vjo
	/Rydv6A/j41BqNmoz2gfZ9DUXXc3AVi8DrezkyzEUYzWGStI+mOBmr0n8jUNZDWe7Sf+ZVajqwn
	t7CKeRWvLcdpMRQTU5Q348wUt2vTepwmVrpWFLAEp1s0gJXsN0asVqnVVef89EPYvrP0cDUR1KS
	DaOyCXdFEjMGQ8u6RaQuyMLcXXjQ9Qg9hGMzYWvuy/jpjtNuUEKmn/HuLhOZr+hY7jp65ivNx1w
	RM0Lpcg9J7N9hOE3AmV8gD1CnXrYjECgUAvwTS8HtiEaEZHqsvdZv+xCJFRq6zrFv902fC1iewe
	ESR1/87m32hNJpXDEvUvmBWEU1b9T5ToAkJd77GUJudRmF/5C5Y3UgpnwLwchu1DtWjYPZ+e0qK
	qu/t9vVA8PYINW2z2kN95b3P8QY=
X-Received: by 2002:a05:6402:3711:b0:6bb:d63d:e312 with SMTP id 4fb4d7f45d1cf-6c3c58f11aemr1532113a12.10.1797161671509;
        Sun, 13 Dec 2026 03:34:31 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d5331cesm1036398a12.19.2026.12.13.03.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:30 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 08/25] bcma: scan: Fix core revisions of 128 and above
Date: Sun, 13 Dec 2026 12:33:43 +0100
Message-ID: <20261213113411.2139181-9-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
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

The EROM parser used the signed return value of bcma_erom_get_ci()
to detect errors. A CIB with a core revision of 0x80 or more has bit 31
set and looks like an error. The BCM47622 WLAN cores have revision 0x80
or higher, so the scan failed with -EILSEQ on the first core. Compare
with -ENOENT instead, which is the only error value.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/scan.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index a351c808f4d0..f764e7d1c573 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -318,14 +318,14 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 
 	/* get CIs */
 	cia = bcma_erom_get_ci(bus, eromptr);
-	if (cia < 0) {
+	if (cia == -ENOENT) {
 		bcma_erom_push_ent(eromptr);
 		if (bcma_erom_is_end(bus, eromptr))
 			return -ESPIPE;
 		return -EILSEQ;
 	}
 	cib = bcma_erom_get_ci(bus, eromptr);
-	if (cib < 0)
+	if (cib == -ENOENT)
 		return -EILSEQ;
 
 	/* parse CIs */
-- 
2.56.1

