Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.121.53.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459782;
	b=nmlbFJoQbWBdaq75sGoadbFKjwOhDulhtHubqGuNTdUPkrVrlH2ll+hELp3vjxUYmfDT
	 QtemTCXrond3Y/Yhaa2CbB8wOS7Nq90aqT4hWQL5USS8vNu+NqTdminEpI3ljbdSZ9ZT0
	 2sjhEhuE1b1kcXvhYEoomqiJLvWWCuW32A1S6qTlWQ9gICxMEQT8b+DVMgZbu6R8cl/R7
	 BFF70eEnctslSzDfja3kpJ8MVUOVaGg/GQrelqzAGygbydd0embutzqaC5gjykeK9b19H
	 u3JYpPzH0ilvLZWVG1VVfFvF1/AUe80UvyKL789iI0WBTVMga8EzVxHj+zbqyBOJTMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459782;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-CMAE-Envelope;
	bh=EuEN2JV2TdHJxxcbg4351gYbj6r1HNG6ip1jDxbkmhg=;
	b=rXAQNuuqH1SIJ96jJlYoHr4qEetjxsiIGebYliJCdCA4yk0ULVcmVhVJBoTc+sWRVNTL
	 34WhPNl+l0oWNgiuXsYStKB1XXOlSOUvF6xHnVXNFYR0Gcq0IlAmoeUxKrt23hHlYK8x+
	 f9rbl7C1oNSwgsOz7sbGOiozsDlo90ALRfemMl5FFWO9zMq8gHiRqmO3LWZLz5zbKZ2QA
	 iQp2hMFnFwC8Zuw2e2cHJGl8B5vB10gZo/7edl2FF2ha3IoqigIeoZj3faks9dO6s/l30
	 NGgP9/qnYsh6Z8YL0M2rtZ12eEIigMPeo07S/xlhjhtzra4wY9qnzl73b3He4KDroJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=piie.net;
	spf=pass smtp.mailfrom=piie.net;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver1 header.b=PmGjKO4l;
	dkim=pass header.d=piie.net header.i=@piie.net header.a=rsa-sha256 header.s=secureserver1 header.b=uOaZIdzh;
	arc=none smtp.remote-ip=188.121.53.135
Received: from sxplsmtpa04-13.prod.sxb1.secureserver.net (sxplsmtpa04-13.prod.sxb1.secureserver.net [188.121.53.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B400606A321
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 22:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B400606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=piie.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=piie.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver1 header.b=PmGjKO4l;
	dkim=pass (2048-bit key, unprotected) header.d=piie.net header.i=@piie.net header.a=rsa-sha256 header.s=secureserver1 header.b=uOaZIdzh
Received: from localhost ([109.90.180.58])
	by :SMTPAUTH: with ESMTPSA
	id dxOSxflj4i6RrdxOVxivH4; Wed, 16 Dec 2026 22:22:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver1; t=1797459766;
	bh=EuEN2JV2TdHJxxcbg4351gYbj6r1HNG6ip1jDxbkmhg=;
	h=From:To:Cc:Subject:Date;
	b=PmGjKO4lPAkEL4XoCKPvc/JZ5QklD5qVPJ/nUCu/v9YxON89vabOq+QqrYnl4JbrO
	 2SgvjPm9FTIumQwM+DhUsvPnE/ka+bEya2p93ebj7S88Sx/BvyX1urpwf3uc516UZd
	 hZL0tD/BVssw2lpI2WUzitHvvyc/QIhS0xaMQVUHyb0y1sk1X27r5jxfBfw7iwpQj5
	 /wJqXqhXMtYCuD1AQYq17aHKU22sVLtxbmGwZ2Q0noFVKfBJhp68xprDNCr+JR7Abj
	 gcd9R7BvRoESe2b7ljEV3RWQo5V4d8GsFGKD+CK4aiAqJGcjCYfT8ShAPumism/n6U
	 DGK6UptNGZhRw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=piie.net;
	s=secureserver1; t=1797459766;
	bh=EuEN2JV2TdHJxxcbg4351gYbj6r1HNG6ip1jDxbkmhg=;
	h=From:To:Cc:Subject:Date;
	b=uOaZIdzhHVHV1tgHh0ZDRMOMaVHPKgDRCyREbSaD/ynuMGllgKyRZMA93zr/bwG8C
	 rtjJOJsRXMohexOehXBaR7qjWbidkG0TEILwm6oRQQx80vCvpFUUEMDV2HpTt9CTT0
	 PVx6dQLEodmfpTzZxh2kd+z3kv6ZCAhdhawtRzaWCsW+ZjwywqbCSaZFb33gIcxoGj
	 kJS+maAw7ZG7JcwRtUAky4N2aA/YTQCq90tjwj8KwVAtzjVzt/5xBg0BJQWAuLvLWZ
	 qRDo9WlkokltON4uZTRmJ+qBEgmTeP95c0izAV66rkfeHA7+zOIbR2lrsXq5PwS0j8
	 3iICv21hkRqAg==
X-CMAE-Analysis: v=2.4 cv=A/v5rKWG c=1 sm=1 tr=0 ts=6b230f35
 a=ujCVow8R4Y5jPCx6COW8WA==:117 a=ujCVow8R4Y5jPCx6COW8WA==:17
 a=IkcTkHD0fZMA:10 a=VwQbUJbxAAAA:8 a=t3YNmgBSAAAA:8 a=ZX20Dp-AIql2__NtAogA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=ctH_qozkpUrkr3SVbfwb:22
Feedback-ID: ae7a46c46cac8514ac876a0f33fcba65:piie.net:ssnet
X-SECURESERVER-ACCT: peter@piie.net
From: Peter Kaestle <peter@piie.net>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	linux-pm@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	rafael@rcpassos.me
Subject: [PATCH 0/7] Restore and test acerhdf fan control
Date: Wed, 16 Dec 2026 23:22:29 +0100
Message-ID: <20261216222238.58175-1-peter@piie.net>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfAddOjqU8q9zuBY5HzD5UVuhzJVdnejqUS60CM8URiYYZ5Rpn+ZnMoQiRJPd5/DUyaukwF67sJKmyj3qfYelXUEIRPcveiOMJfqcWe5GBKqPrq6l7iiR
 wh3+yEM0kqJPTVoHkhBNsSXHKE2ReKleN+CjKkMiQ8W3Oskg2sF7KneSkCSTTAEse4lQXK3xb8AFORhYH9rlON8Ge3vhi+sfkDb3WjakA+Hnu06sVXRfvkcB
 VxnHTqBl+UUCta+OyEprFmNr28J+8cuQuSTpxQW+YbHgVXN4jCL4QmGKiUvDDqaI9Zu7QtCpL6EhUqpd3hq9fgpnvmrMTMChL/JdSCe1AJs/YejtvnpKRv52
 01SLanoqXAs2ejxgEH8TC2B2ziUDqueINbXmSHMubgjz4/taJRaOD0GJW4agszPBheJ3hG6vCJFiE6PvAznEv/C+dvmH59eDWGFJKeVQ1VVSkKHasu5NUA+f
 Lo7kDb06cxKmbQxenW5V8wCOTADBy2mZDavThfsAAC9wpi7p3xxhZUWei7GhEcquu/NRlmCuD0Mt7PmEwhoOsGgQXDNqNr/syN2KBy7mNyIziwW2zqqsNb9u
 yjg=

From: Peter Kästle <peter@piie.net>

This series restores periodic polling when acerhdf fan control is
enabled through sysfs and applies the module parameters before
registering the thermal zone. It handles EC write failures, fixes
firmware handoff on unload, and completes the DMI aliases.

The bang_bang change reapplies cooling targets on zone re-enable.
The series includes an interactive Aspire One AOA110 test and ends
with a change from Rafael Passos to silence probing on unrelated hardware.

The probe change was checked in QEMU. The AOA110 was used to
exercise fan control, including re-enabling in the hysteresis band.
Codex assisted with patch review, drafting, and simulated script tests.

Original probe patch:
https://lore.kernel.org/platform-driver-x86/20261206011404.595867-1-rafael@rcpassos.me/

Peter Kaestle (6):
  platform/x86: acerhdf: Restore polling and apply fan thresholds at
    load
  platform/x86: acerhdf: Handle EC fan write errors
  platform/x86: acerhdf: Restore firmware fan control after teardown
  platform/x86: acerhdf: Complete DMI module aliases
  thermal: bang_bang: Reapply cooling targets when enabling a zone
  tools/thermal: Add interactive acerhdf hardware test

Rafael Passos (1):
  platform/x86: acerhdf: Return -ENODEV silently on non-matching
    hardware

 Documentation/admin-guide/thermal/acerhdf.rst |  93 +++
 Documentation/admin-guide/thermal/index.rst   |   1 +
 MAINTAINERS                                   |   2 +
 drivers/platform/x86/Kconfig                  |   2 +-
 drivers/platform/x86/acerhdf.c                | 216 +++---
 drivers/thermal/gov_bang_bang.c               |  13 +
 drivers/thermal/thermal_core.c                |   3 +
 tools/thermal/acerhdf/aoa110-test.sh          | 633 ++++++++++++++++++
 8 files changed, 852 insertions(+), 111 deletions(-)
 create mode 100644 Documentation/admin-guide/thermal/acerhdf.rst
 create mode 100755 tools/thermal/acerhdf/aoa110-test.sh


base-commit: 0c96cc29d5403fd53da416cbb3689282fecf5b24
