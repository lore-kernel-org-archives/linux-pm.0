Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823785;
	b=j0Y9CLbK0aBOa488oPY6ZT+R4an9hB0VskEMbTBZps8YdSC5wncTbx34OYomgqE+mJSW
	 p/R1dhHo01lxBj8OniGZF5hYL+SGXPo7ONODZutsybRbNjfRsHTt5hY4N3W1JzFBaeha1
	 RMX2iSQtVh8aq3SN/36851noH5W97JUXaR9UpP/uNpwo3CgkgjYzDXLYI+La7IKnQENGC
	 tJJ9ZftJJYmh6mK4ee/eG5Zx5E4k2eWHMe19adDCUMTfDqtthCuAK8OJm1kdQBr8PL10C
	 TqXnonCMvIGNqfyHQH9UliiVcMveRrbLlzqZaZjEfEJx+o7mMT/iUij1NYITXTUydXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nE7SACxCbGeCtHkbmfVUTeOXYABJaNf6r64GNQ7sflA=;
	b=0W0yjOsddIRk5w7gaWB+uD4Cn38Y3Y2Z0GU5s92ePViD/XECoaW2tXvPLMojcTS26MkD
	 j6GqYYDUg/Y63qwkfMWRA9mbKlRvJOHTnIsCyIvE1w9qdyOtOWjVSK5cvR73SIG1TeAaa
	 KLZhYTEjkPn1VGpZ1LNGcCVWEf2/GkWBOjON+6WGiEwjcg3C/sEq9UP9wX9HAzqpCnrWq
	 wDTHGTUFQf/u0XiLTkQt3FaJQxq2QerdGxXES3VgJXyDByeOFPp4svxkkedMJ5VU1NFeb
	 gmWWhg17Wl7oOGYHIigIzYi0dsVzl207j4+UqKh5dyvSqMFhooyRl731nM2+FMqDHMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kT+9A7JJ;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EED606A334
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 13:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74EED606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kT+9A7JJ
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8dfd7870927so586023b3a.1
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 05:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796823784; x=1797428584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nE7SACxCbGeCtHkbmfVUTeOXYABJaNf6r64GNQ7sflA=;
        b=kT+9A7JJcdBLJZVV2qN0jpvAhHTc0Ke30ogjYhg4BhWf3sqXxdb36QL4eGZ6gnPbpQ
         NY1Ge1B3jm3wnfFZ2RjqIWY+tRcm2aL2evuQ5e/IySBA186V9xfryxnBvdyk/rzfJ9az
         oT5KnN+jubfNGT3v0+VscQUDTgZe6wGxTLBeGnQiOfiOWdLULDO0ec0HlDY++JujglI9
         KNVneZxinj0YnSQKIqCtsPqRJGA/M+rbbeSf7AUWYOgbh+7HPtyr0zjDlaojVL5Eek7t
         Cccu5sucTwlQB5dL4wDOrE+JgimT6RlzD7DWSwtl0zvY7dnkWOykP0QtxGmGl2J0rKJ+
         qgxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823784; x=1797428584;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nE7SACxCbGeCtHkbmfVUTeOXYABJaNf6r64GNQ7sflA=;
        b=RSvgFFB2crDRiZQ4aBHck0bCMp9lLWzz0e2SheHHUZAUEchQRIsb0fDAiLvvV2WLrR
         Oi23ed5Ramqy0ea9wia59oq1uuw+1poXp3kJR9xEBo2KSqSCz+per0xJ3Dnh3957Fshe
         lnmkMkADdznfgWkIAoqIHQEHqOWsmAUSCIexVP/97bZzM+/qWmzfHX/Z5I6vudzh6UJD
         RJMLj/3ICutB2S1k3xFggRh5+akXxvOVzBqRSwvwBZqoum/oEyDU6S4bkb3mph8LPQbF
         j9j3hmv9nrPz/j7v5K/yS9Y7nk0eYhmNHrZZOfZCzJTndHeaim4faBFH58h+DIkK2Sbq
         e/Zg==
X-Forwarded-Encrypted: i=1; AL+hErFMzq4t7SMtFfaNm3xyeV1/Buf5B5N39J51Rh9tOGKBO426/JqjsOzgGWnbVqLwVTbWOHjjgKu9wg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHEcFwP7Cij5NLDS0u9XtfbRr0p9/VSIohN47Zl3RZbpPPALtL8
	SUDpNAcXG7PRaBVgsuFj26VXaSFRy7dHDNHN8P8Pzf9O7m9Ke4P+AYb0
X-Gm-Gg: AZFdTZe+sE9DZ+06dFWy38QXZdSeSGfB7v2bRnkOPWd0z2qxPifbutfR6wn9btoJJSw
	i0BU/tLOJ0XVZFbT5XgdAfaMoNlKjSY9hsMX4jPB0XuxUNsdpczVK5kwYku25R/DoC+JeAFrPxz
	KzkLbCY0L+TdNpJVnk4lTo/DfnM7l7uMYz96z5LSti4gBks5zl6uswUn65sngyXXzTxdHWfmLsn
	t/8rWulP9M1/3XO420iD7r9uKgtr79yOpYk2XmcaCd8KPFr9U6ul+JCj3SxTIDE4Nt7SrySCB/c
	KIXHLYSZVteZUaPxLbiGU+yVxSAOGeRh4ouNTIxJbcBgv/qMFvREbGLIkIt8qZabnHK5/2XmEQL
	TySevsAhPALKILeZyH1yqrpmgSAVErwEP4zgRJVd3o79TIsfmTizQtD6haKpcNRs2dr7DqseCpP
	y6vKq5CvsAizlXcf4irUH/8O801omFTANwSGtBGOzmq2dSbn4NeCaPt6KBN7mSInHerG+OmxcvZ
	kiZN+Qap55Ucm4aVFzpPxQIYiJkVTztwD/kQnd/5/JXj11wPoO3VybtYWLcZiqK9oWyFfzmO+nn
	NdPZAC+QzZIwoKw902zClmQxN45DpM6oWfQH39H+cm2uY4HdD1+nkvPb5TIt2dn/MJEpPvS7EQO
	oYPPnHZeqadX5awOwX775vc5Npsn8bK8nTTncZ/atsWd2jrK+8hYjOuahxzPDDsBJ
X-Received: by 2002:a17:90a:d2c7:b0:3b4:aed:d423 with SMTP id 98e67ed59e1d1-3b86f55428dmr3129648a91.57.1796823783715;
        Wed, 09 Dec 2026 05:43:03 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-7932-5069-162a-9c7d-6588.dynamic-ip6.hinet.net. [2001:b011:2005:7932:5069:162a:9c7d:6588])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846513efsm2252415a91.11.2026.12.09.05.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:43:03 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-spi@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH 0/3] spi: Fix and simplify runtime PM resume error handling
Date: Wed,  9 Dec 2026 21:42:46 +0800
Message-Id: <20261209134249.28957-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This fixes and simplifies how drivers/spi handles a failed runtime PM
resume, by replacing pm_runtime_get_sync() with
pm_runtime_resume_and_get(), one patch per pattern:

  1. an error path that returns without dropping the usage counter,
     leaking it
  2. error paths that call pm_runtime_put_noidle() before returning
  3. setup callbacks that ignore a failed resume and access the
     controller registers anyway

Patch 2 does not change behaviour: the usage counter ends up balanced
as before, the code just no longer has to undo a failed get by hand.
Patch 3 makes setup return the error instead of touching a controller
that may be unclocked or unpowered.

The patches and this cover letter were prepared with the help of an AI
coding assistant (Claude).

Yiwei Lin (3):
  spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op
  spi: Use pm_runtime_resume_and_get() to simplify error handling
  spi: Handle runtime PM resume failures in setup

 drivers/spi/spi-fsl-espi.c     |  5 ++++-
 drivers/spi/spi-nxp-fspi.c     |  2 +-
 drivers/spi/spi-rockchip-sfc.c | 12 ++++--------
 drivers/spi/spi-rockchip.c     |  5 ++++-
 drivers/spi/spi-rspi.c         |  5 ++++-
 drivers/spi/spi-s3c64xx.c      |  5 ++++-
 drivers/spi/spi.c              |  3 +--
 7 files changed, 22 insertions(+), 15 deletions(-)

-- 
2.34.1

