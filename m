Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006654;
	b=TQdnCWoBVoaLjVPFLsNIDP5D/O33l65+SgUT/0jU9PgJ6EubbJp1yhTUSC67DM5lUipt
	 QTGEQFijJONm+8nOCj6WcNQ5qpSjbGYHTk0SydSV8uzKgdgUIjFhLG99Qy4cZ6XSAN/gj
	 rdEGNi68o4ZHz0tPxqQ+uMv5guNFEj+gVC6ld2l+6e9gVqi6G/PbSZAbkVdNBgpS4cJ6f
	 maT7Nskco/Bt1D91q/hxf9RKQojFMx7hpVhmDWCIzB7lTIWx4NblbrtTQpUh4LQ2Q/EZZ
	 3dORv+9ys8D9xlzEOmD3r+ZCEttOGfbRQNgg1KcZeJZRpPwpgJ8r74VJ0NxsQibM6aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/BmKwOqALn6ak3zVnXEDq746DxMRpor2R5NVFc8iziM=;
	b=WVc4UOl/2d4Dlxh0vGfL3XNX/YCMcClOgYMeQpcfTgxwCkGZuozARcE84bmB62DBzm1M
	 BhhP53ouyVRNqtQOmdAdWjOy1+HiRDazhpAFAnvmQSFu+Bh1FFIYC94eSB8qoS87hq0js
	 nucI57GeDaqaNTLEcCrM9ActSu6Xl0oV/8lhXcmTZVIkAFG9FUpry64NJdeQp7sDq5zHD
	 tjDcqKLnYWbNfh1Z31CLTnnHmDkoCTUgTSUmotqPwGplza9WINewk2J0yMLvL0OTabHYA
	 Uz+gWemOiHGnuryKEcDTwzF7pixT6okfCbcPPgOXhejwtzR7E+UJYHQGIsp9wnqlBWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j6R/N8JR";
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903B5606A333
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 06:17:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 903B5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j6R/N8JR
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-512d4493c85so615803fac.3
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 22:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798006652; x=1798611452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/BmKwOqALn6ak3zVnXEDq746DxMRpor2R5NVFc8iziM=;
        b=j6R/N8JR9iX4S2Izq+0xZq+gto+nef7URVjuDBrrqMFndrQJlY497MsN7hF8GNBlkP
         ExnYeiZYn72OiL8UG21aZ+tlXMqAV4zeObpwheNq/3BSC5XPc48xJL1BMTIXnV6NmCeT
         Ibw0Svcr/4Ftl4Z1MHzRmm3MaUYccm+Xkowl9LaUWo91zotp1IWmrV/C+AzIkkLWbD3Q
         yo1PesIxDVUfcQs1Dkqf+FN258tgD941gGrtyocx8T6YhcrS0bGkKDKrEvffc91UrYsP
         /YyrdqBWEhVirW/1UAtf6OUcgrFNrSL6qZPKo95HHbb1wNSzqWjaN19xKJD4eWx6++6Q
         4UBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798006652; x=1798611452;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/BmKwOqALn6ak3zVnXEDq746DxMRpor2R5NVFc8iziM=;
        b=ZQKs8tSzNQO0SBJ40UQ8oO7yyfruqaeLRyeH3v7smVWhOxpKAWxCY6e7bGCOtKQfGO
         e3ZYjm+bqlNMKruqSwNRpnUFygGczDlA67cJvHOTPNme9oz1cIjN8MdiR4DmoetGUxow
         ACjO+en0RjQ/Va0I3Lx2Lw2CGqg//+gshJCGSnVqmbnUZkosdeVhLsUPaJI25B2H8Xwd
         B0dL6N5VLNblrIF6nRj+5Xrgczp79EJgU6+XBaG+Jvtib5LpW4oO8bItaBsZti5iPw23
         x+UJLd6rfk4YW3qkC8qjAWJGXSiGo9cBVyGCGmUNXQNPHy5ypcxzqv4N0mn66JYRfDZP
         128Q==
X-Forwarded-Encrypted: i=1; AL+hErEBGB/jhyLe/3Ak0F2/qr4L5XbfUPrQYDIb06X6o9EiEZMfkrDvT3kWvjnApdWob9+W7FQOWuCyIg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFYh61LsbMaaGjvXJA/Bi6BIPa4KsNoBk2ZVWFUSonXSm+MeTbP
	zWjJd2q/NXwASXQWYREMGtM9tGZJxGjy8BC8petOnCx8xDr9KQF1G0ET
X-Gm-Gg: AZFdTZfni07RoM0xoMlf6KtTQRFnfcyyGUMh/MAleLWqOFXQqloYQVK4vBKcB7S83hZ
	SwyE2DJyZxYVYcyr/eqyxtRrlkw5xOl9mEuEDYoS3CH8QfezlPAX85EvR9RuEtlOjDykGFEgZt1
	etszoc1i1ou4v/XUPLBzBSPSB0riv1+l/9hVWjucClAKxa8Cy1tALPEJzrEN56h/END6m4wOgya
	5rdm6/Xy9lyTuq+xEYXkWx7sTOlv6H+TB6d4dQ8v0br3b+x4Z5h/pADWXKtCIMGR+z6UCx8D1mC
	AtdJdfNaa/l9xli65dDnCKHG/WznWyzRWcI34BSHhOqer7yWX/9nYvQKXIahyXah8WjpJYS0CCh
	l9Z5nt+JOzgkNq1qv26xT9+3AY2xpVTeV1uNcm5HxBn7kAiPXW08bywRxoF5UOT7KabAT6qSmZB
	i6LEHmGnmKJpiMNTQaS+IA4pL8JgUAht8yMZp1YpecFkaQjiXSG2yPoRyQh01K/XXF9C5S+PpIv
	jVGBPE/CUU/NFj/uKIToWnYaZCxs5PM383QWNUGPsy8PhemkC25Fw0IsL15q4GfgyYdKcneNdU9
	/b7FBPU3X18asWCykfKWkC/ojsTmGcDwTbAwEC5AynpH5gWeD/xJuqQWFIrgOyvfJZKRD7qjsrA
	R1BxVshJKOvXgpn+oNHWwuTQBLZKfg3JOMfJ5gjeiNhq/9stQ2OPbe9sWydBp2pmkzyGYrcTaoS
	gBKSxkRNNbwtbP
X-Received: by 2002:a05:6870:3191:b0:513:801:5c5c with SMTP id 586e51a60fabf-51a781e2bbdmr3929208fac.31.1798006652483;
        Tue, 22 Dec 2026 22:17:32 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm11282617fac.15.2026.12.22.22.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:17:31 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Lucas Stach <l.stach@pengutronix.de>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/2] pmdomain: imx: Unregister the power domain devices on errors
Date: Wed, 23 Dec 2026 06:15:33 +0000
Message-ID: <20261223061723.2810326-4-oss.patchbox@gmail.com>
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

The GPC and GPCv2 drivers register one platform device for each power
domain, but never unregister them. When a later step of the probe fails,
the devices that were already added keep using the regmap that is gone.

An LLM helped write and run the reproduction tests.

Tested on next-20261221 with KASAN, on the QEMU arm "virt" machine with
test-only device tree nodes whose registers are plain RAM. A test-only
kprobe makes adding the second domain device fail. Before, on i.MX6Q the
next probe fails with "cannot create duplicate filename" (-17), and on
i.MX7D the first domain hits:

  BUG: KASAN: slab-use-after-free in regmap_update_bits_base

With the patches the next probe works in both cases. Nothing was tested
on real hardware.

Yuho Choi (2):
  pmdomain: imx: gpc: Unregister the domain devices on errors
  pmdomain: imx: gpcv2: Unregister the domain devices on errors

 drivers/pmdomain/imx/gpc.c   | 11 +++++++++++
 drivers/pmdomain/imx/gpcv2.c | 10 ++++++++++
 2 files changed, 21 insertions(+)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1

