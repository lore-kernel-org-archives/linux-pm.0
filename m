Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097609;
	b=H3u//KfW4jpJiIyU/SqN5ragIleQtIIyYWZr8sE1HWbasG3EGoYMH5BcXeT1AINVEPTA
	 pgoO2+tDfXOamSaB2msgsL2nF68i7P8/eOAzyDKrcTEAMmMeo5RbSEb+OtmYzgVM1kmEK
	 /09k8VAiobKt4gBD/W3k2CrorF0u8nao9WtFRJxZohfsNCscsw8qvNUmu2hZJP3vp8Hlz
	 ZMZjLGj2a6VIh3ensME0bxw0Tt4HfuNemxlR1Y+Azfw0pXTwONP1DeBG8IYXkAxr2bny9
	 v8Rc+7xHdr27Yk62S51DkuU7LoQJ/cnhOUiAiUdqhkgu3QyYmmXQjo1mRXP5e6Y5MoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
	b=CeW+bn7Bt+UFaRSTDi8rrPiZe/weCfAqqpFqBczVL4WYXoy6Kfi80pEGKSVdKf/5y8aS
	 XpREzLWM1hMawRLH1F2Z9n9cN3O80XlYBon8j4OU54v+vpDoMPL240aBmxM7PIxt6TnmV
	 UUFWTESVn4UuOV2FNCsNnks1bLwUQE438b9kMME4ZiVRwmoLyMQF9bsxzgedooaUnUEgD
	 pH0qX6gEZbx8VCs+zioQR3R4DPX2r7ujPog/STEbTEJGNjqBwuWTZ3DbfHudVz+nE94ta
	 wZ3DfQEBCsyI5RtEphCHQTjt/cCMQbkAIHS1pvdS0NO7BE6uZGop2KFsAI75ewV9yAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7BhNDgW;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73EBB606A31F
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 07:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73EBB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7BhNDgW
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab58f2d41so6041914eec.0
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 23:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097609; x=1798702409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
        b=n7BhNDgWjurh7IF1g7Jf5MpeOaFEUbX/QPG7Xbg+vvmmKnWOROQkw30g7oXVn+6XaN
         sOi2+k2Xvv0BbBkBhIvrH7P+VVMH5FQkoNG2W1oWcFO1C6OtRoeoRA9kb2A/AWeDz2OD
         QEC7DftcZgjxsoCheoDVRXFcOgplO+Dp+4g+usUU88eAwUf0Pveoo9WISx5U6Xnk07Fr
         jQROpffOfflS2vEiLF0yLJfvkloovsqxgpzKhBqKeZnMTOqTnVPBGtt8QPbZVQ77kvV8
         VOlRg8ohgN4gbKLq43ZSMEn45LRt22m4Cn2MEHUDvpabBnLgNUJBztVujvXQE5hHgpK2
         4jzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097609; x=1798702409;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NCv3R5NqX5NIGZm9Hs7mKsU78b814FTt+/mHi/4I8E=;
        b=2u6MItCVHXt24W5ebwTw49Vbs3hJzNaxjZKpPHEv4EHla+cx3F7cARnofYDhi4Y1RK
         5bg/7PqqZw2k0nHL5VCp3FAj2vPzBPV8p/kSCekH50fPiKY3uaR9wQfgoeF3ZwQOZ9M6
         BNdtIUE7vqLM7CC1VFvQNOtDnGK1fcueCa3KId0MQ2htwH1dttCRN3XyzHqSQZpRBUfS
         LllirY77nv2RmcKU9LA9jb+zhrq1LVwliI+gp2gG87ozhuxd8/qRCp7JU9kYmbzjbGWO
         34ygZRmAAZswn0+565tBCJqNzyaP9GgILf1D0YwVve/jcnVHf0K/OjdJ+CiF6EUbtu/C
         PgCA==
X-Forwarded-Encrypted: i=1; AL+hErF6wc7LFsBip3sgb6j32bX06LRl7WXwdnLHNtNarTz+8/hnGAZdC4AMos2HNCspS5Xh0x4l4I1UUg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwUj0OiJskyESDcVwX0qEiFOWsm7duyRANoXeGSQld5ZjtQaeh
	HvoP8zeCyrNy0ReQQY79utTrnvR5vu1nTiU91IflzGxqR0oGt42OB8dA
X-Gm-Gg: AZFdTZfMS4/Gm10v05tE+icctsAq5msGdQNjXNR1tNGznSb02r9lheNUTPP6RQJMU4Y
	WqSuTTM29MHbzo/1MBK+r3B0pqNQRm0cL2c+s0OfMAdGWLyE1+jL00ZEn0GotMxpc6bRQ6AwnRl
	ONl/G5ewiBPtHN0zlrzLBHPV8x8VMw0Cb0wDRn4k9d4KAE8oNiApsLhj0aAhFAcoafZKcPpFCEs
	ap+BrpGNsAxftvwFXukN62bUBCOZoyJwDiT2ZBEn9Frjtwl1W01NV4YtISMoh4DNvA3tWH5p81J
	vFSlBUcUcv67HI/J0qeEU7Xjke6BDHGAwrHfXEMKwT8PTDLnSGxGaHzrJmHaJk8hdVBbfsvEfni
	F0BCO1er6fkik6XKWeic+sll+jWjpIpIJORjF35TE7coSZuaNGs6BMZ1C93uAazpaOxAnKDH7or
	2ej1rRvDUAU16iCrh+viUsevcGjaazGzo0wQMUd8Jq6+oxSIfSByR5PtPh67B7NAbj4UDMcxQdC
	r730CifuIZZdayGSQXswy0kMd7JlThBFCtSj7k7f6fzz92YAVyBJLRfSk2/4UzDB7PeWa4GfGCp
	qrF1xOZtILFLRy67BUWUe0QSlyt8lmqnwPlNz7bsq6tONH/Q/M2aLwUYjoTy5gbDQ1VKqDA2Zst
	X4HabbSDvdddizi/0wB4Z2vQwPxBqyoFfCY7S8zhozcYXSn6SugwU7K8gv6Zx0ILolA==
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr11626542eec.5.1798097608459;
        Wed, 23 Dec 2026 23:33:28 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.33.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:33:28 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 0/7] Add BCM47622 support to the BCMBCA PMB drivers
Date: Thu, 24 Dec 2026 15:32:52 +0800
Message-ID: <20261224073316.285601-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The BCM47622 reaches its Power Management Bus through the same PMC3
interface as the BCM6846.

Add support for it alongside existing BCM6846 support by specifying
the BCM47622 specific data.

Tested on the ASUS RT-AX55 (BCM6755)

Ho Jie Feng (7):
  dt-bindings: mfd: brcm,bcm6846-pmc: Add BCM47622
  mfd: bcmbca-pmb: Add BCM47622 support
  pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
  reset: bcmbca-pmb: Add BCM47622 support
  clk: bcm: bcmbca-pmb: Add BCM47622 support
  hwmon: (bcm_pmb_pvtmon) Add BCM47622 support
  ARM: dts: broadcom: bcm47622: Add PMC

 .../bindings/mfd/brcm,bcm6846-pmc.yaml        | 35 ++++++---
 Documentation/hwmon/bcm_pmb_pvtmon.rst        |  8 +-
 MAINTAINERS                                   |  3 +
 arch/arm/boot/dts/broadcom/bcm47622.dtsi      | 46 ++++++++++++
 drivers/clk/bcm/Kconfig                       |  3 +-
 drivers/clk/bcm/clk-bcmbca-pmb.c              | 37 ++++++++--
 drivers/hwmon/Kconfig                         |  6 +-
 drivers/hwmon/bcm_pmb_pvtmon.c                | 73 ++++++++++++++-----
 drivers/mfd/Kconfig                           |  3 +-
 drivers/mfd/bcmbca_pmc3_pmb.c                 | 38 +++++++++-
 drivers/pmdomain/bcm/Kconfig                  |  5 +-
 drivers/pmdomain/bcm/bcmbca-pmb.c             | 42 +++++++++--
 drivers/reset/reset-bcmbca-pmb.c              | 24 ++++++
 include/dt-bindings/clock/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/power/brcm,bcm47622-pmb.h |  8 ++
 include/dt-bindings/reset/brcm,bcm47622-pmb.h |  8 ++
 16 files changed, 297 insertions(+), 50 deletions(-)
 create mode 100644 include/dt-bindings/clock/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/power/brcm,bcm47622-pmb.h
 create mode 100644 include/dt-bindings/reset/brcm,bcm47622-pmb.h


base-commit: 5a05cba5d4d4d5cd80e893bc0be7c36e3273c5b9
-- 
2.53.0

