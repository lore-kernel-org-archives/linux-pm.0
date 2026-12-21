Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834142;
	b=E5nqcb2yy0sBf3sLFBMMIfn3KgjwttThnR8oBo1msKq4Q+f6lYo4HmMuqugDEALa8lTL
	 K0iHLSKpn7+1xWfWuPf59EeeIs6movtomwJWq4Xj9vmwgPkG0U8Zo9WBYwDlIWiok3lEL
	 m//Fu+jEGrKF8+N8aRtbBcRuAIQlibQhgLCWIAO8yKApx5bWRmuiTmBgSKt4AJI5VMBhx
	 mMj5bSBtRse3TAzqY/Xf4aE3MyDcPsCNbPNByGvoHjh8h2fQ0Jy4J3gjWVgIx4QbYMTzf
	 utsPL3/tUtfOVUIAYtXFHyLT8o1a++CWm5e9VAD1brVyRJ5fpTYZwHuTWdR7PcGZpVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F+jiBwqSE35j+kabKHeYqd/6AWDABVfwokTxqr41mzU=;
	b=QJoqvPnwi627UHopHZTuUdBiW9rslfx9uEIDZGVoVKYK8YLZHa70KuIRgBSjbTbeFJ+c
	 wH5maRJDxBF1C5Q8AsijAJNr7PIW1LmVudEfmzO3TA7SmJCOe6W51i/vOIc1Fw7qBNT7z
	 4hjAb7fvl6D5WW4Alksboko3s1gFRU4v7PP1iWBUIkHqkXmEhogcUJpSbGxCP3xgL5L9j
	 9ymHQyTd54B5fnwvAPCQIme/AfTxuMggd3FjNjdQuWVNfHouNhvJjUGwFCCPuMrjNlPbZ
	 fg91H6iQ6+vK2EH5oR1r/jtNv24p5nazP0a5Li5NBLy1ZZ00KXnCRQWzu+8gdaZyfFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gP2jQsFB;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02FC9606A334
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 06:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02FC9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gP2jQsFB
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so22810295e9.3
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 22:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834140; x=1798438940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F+jiBwqSE35j+kabKHeYqd/6AWDABVfwokTxqr41mzU=;
        b=gP2jQsFBLg2dZyvLT/bNBN9F+cUj0JYRBPVsPxR5Ej6bIb65DBwluXvo73D9gqkKID
         ZCn2T/JAOnijdp4YKiYNnc36UCd6XopSna0Bj2UXG6+n2RdkRDkDeehlz2Ppu9+ZPhf3
         uTbZBiSHc4QzX73KEXf+slk8n+rZL41q8X9ahUwXhgmDs273WhsPGRM7Ih0G4jKgVv0R
         CbTq6F5Ib1PxwJ4RcabPiWjYEQBxWCO4jrkgn3lzN5yd6exDdVsaInRcK8msgseVVD3L
         k13XrW5kqa7zo5C4iYOJU0kRcHFYDfYgsxlJ6F39GJ/VsZ5Jey6lwzmbCxvvyssq9Hsl
         c9dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834140; x=1798438940;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+jiBwqSE35j+kabKHeYqd/6AWDABVfwokTxqr41mzU=;
        b=ZJ14xUs2pHLAS+InO5J5n2gj/qhw1M2zdITSaYrZ2X3WcIL8mMTAuPoC8IQWBaeE8y
         Aa4I6dHnT0ZxghDEVFVHQHbnJMNMbLeompXc2IukGrZhfZ5nLkofuRqtp/XW5xH4IO+z
         nJVdXtGlbNr8zOdQ8zbv8U2CyII/JKZH0gpfVHX7cRM0JTM7VT7HCVt56gFA0ftyYUCG
         U6KjzITYDcP2woX4QpbJMtTTrPur8Tnjnq+orwv57jXO68EoFL4CTd/JeLxAAV6os7VI
         drjXU0AmY8YQHpx0ieWfy7M+PMiqfsPU3FX8KaIqYjxpXU9TyJZFT1YjrGugIVD9JdFR
         pXgQ==
X-Forwarded-Encrypted: i=1; AL+hErFP+jv/HqP7zOce6t8peXBiXAKKGBdm4DvDGhm1g11z1h0rc2U1/zp0pqsa+L73mqCxEY3aZsdCxw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG+NHShPCgeAEjnUReuzQbU7rRtbAHHDD+QniZI6GncdKqcPgIR
	g9GLo9gKwe+NiB+HEcGP9SYNczB7wEB3vpyN1X2SscgDQK3cpDpjojl/
X-Gm-Gg: AZFdTZd1po2OPsJO5f8hdcvr/da4Q2boxqSC5u9bVMru7YFuhLUp/4mwj6b8kx9lRe3
	MYZk4Z7EX9y3K1bmaLrEijSJLc12JlZBocTcPdZL95dmDYFbzlCpQE+q48IvShowkyoA1vXgXwk
	Lqc/MnKQFMGYRAKAdjZmCgFjSX6DdWfvJz7Gn/fKskKVAlSrfYOlstMKYH2WLgCUV61maiqVmxb
	AAUWjEZZnUFJXxBzH5e7Od2zkxX6nlU6VYyZoobFyhW9JGy3a3PRT1Oc/g6J2zLNeA5/+Dtopdp
	IF7NfA549DOEEsvGtEn24oUHOXK2ygV1T9kkBQdFKhp1sasto9j7PVXF03wYWDhfDULjcZaX7ut
	ujJxNksENKksDm9ynO2zbymJtym5KkdavCv1Nukjai7EQG3lHA+bEZo+jzy9bx0Sl5kNhHcY7RR
	BBNjr4oihbwHQMAoJ3TAiNQ7KtzYXvsMUgL3vO/e0q3ffTxa9LYSzqBNqMJoYrx5auN8GkFXEFl
	kP3NbAbh4/Hl3S6uffsLY7P9vYKksRt6EK4XtWRLJcQ6YWcicvxcHc8aZspGELwMLAuNbdwR+/g
	ymeVaJ3wF6adaKbpZU7I97ptxQLrTrGZU4T99cVBd2m0LqZeCBULHgsN+vDVWoa9ALkSElDt2ta
	h4CEW0+o3vQugNbeKDC+jGIisQ/1BygERbcRkdBtNXHL4uSGKrEfGiDiYGRLsEQ==
X-Received: by 2002:a05:600c:4f84:b0:4bd:c354:3892 with SMTP id 5b1f17b1804b1-4bdc3543c3amr19550585e9.2.1797834140116;
        Sun, 20 Dec 2026 22:22:20 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm178584335e9.9.2026.12.20.22.22.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:22:19 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH v2 0/3] nvme-pci: hibernation fixes
Date: Mon, 21 Dec 2026 06:22:00 +0000
Message-ID: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Found while making hibernation work on a Surface Pro 11 (X1E80100, WD
SN740, DRAM-less).

- 1: allocate the HMB with NOIO in the reset work (new, needed by 2).
- 2: free the HMB on freeze/poweroff instead of re-enabling a stale one
  with Memory Return after restore. Found by reading; no failure
  reproduced.
- 3: quirk for this drive on this machine: no normal shutdown in the
  boot kernel before the jump to the image. With the shutdown the
  platform reset itself in 16 of 69 restores; 0 of 102 without it.

Changes since v1, all from the Sashiko review:
- the shutdown skip is a quirk and restarts the queues
- the HMB is freed after the controller is disabled, without Set
  Features
- new patch 1
- order changed: HMB first
- notifier under CONFIG_PM_SLEEP (W=1 warning with CONFIG_PM_SLEEP=n,
  reported by the kernel test robot on v1)

v1: https://lore.kernel.org/r/20261220075435.1269722-1-ramonjesusmiranda@gmail.com

Tested as a backport on a 7.3.9 based kernel. Builds with W=1 on
next-20261218. nvme-7.5 does not have NVME_QUIRK_APST_BUF_512 yet, so
patch 3 conflicts there in nvme.h (context only).

Written with the help of an AI coding assistant (Claude); I reviewed
the changes and the results.

Ramon Jesus Miranda (3):
  nvme-pci: allocate the host memory buffer with NOIO in the reset work
  nvme-pci: free the host memory buffer on hibernation
  nvme-pci: add a quirk to skip the shutdown before a hibernation
    restore

 drivers/nvme/host/nvme.h |   8 +++
 drivers/nvme/host/pci.c  | 107 ++++++++++++++++++++++++++++++++++++++-
 2 files changed, 113 insertions(+), 2 deletions(-)


base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.43.0

