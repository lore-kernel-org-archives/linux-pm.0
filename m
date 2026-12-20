Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753303;
	b=L0GLtIdOtwgwAmotWgT4BnDC3eThsQp1pPh/21Y02pU1kfW3j6aYTOioKsWy/c4qwPJ8
	 Qwdo0S5tsxvC8hqTJz2s+mPsv20S33rSr5hg3c3E5uqQmHq6C/atr/AJ8qqBNHUtUQMIC
	 QUlP/F0owm61IEDJ/4DHjsFAs6sGb424qO/W9mgouQWmsZwjf9tidiB/ou3ULl6+fGDam
	 yX/Uj264rew0RPyVNZRAZ5WkkrBGsvPl59gMgZcNt8htvVg7Du6dG5OYBEhSuZIEolP/n
	 pW/JP5E3S2eYg7wyVIgzkj0C+i+211t4K3jXDKCFd1g9L0F5Hw6tRzeUnsDitwckvYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N2YdqYCXBawNSdAAGOU1N+8xSWN/itPmEGe9GIBLv94=;
	b=BZjCvKzWl/162fHq4O1VoFcVQy+yg/+5ceqHnfGjtGxe5SNP4E2U3yK2B8qGNHS5C4+f
	 3U4I86r8Z8lyeKzw8sG4YgDFpfuLkM6MnDVfPvE0ltOQVRjUWrzaKSqo6ZnUxOEP8KM7t
	 c1hZf9OmhFQ2ZMo7NSxjvvcftMBjlniQJroEWILxqtqunntnd921SuMEH5u5XS2pH4sXW
	 8veik1pleTNzZJopyFZKqNmNwLgZ4LqtS9eDiYHeHpggNG271o4ry6yKHtumGDC+k+Y4u
	 xl9XT5u76FyVDxEDwziFJjTGsryuk8wqIuuKaLZJrZxM4MB5lfJdC/5AWHQFidP5pgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOYHMn4W;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA55606A32F
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 07:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA55606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOYHMn4W
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1298176f8f.3
        for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 23:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797753301; x=1798358101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N2YdqYCXBawNSdAAGOU1N+8xSWN/itPmEGe9GIBLv94=;
        b=DOYHMn4W+QuRIW9geK29+wttkMt+y86V18NqwoZOPoQ8XufQCXTuYPiyuVWV6ZWhxU
         32P/dxmRM0lVfRD975Wz0Dz9amMSe4IiIcUgTrzGvjaaH0uJlQ+G5VO7LjZTa9lr3XJS
         9Ksr6/1ia1wFcD+ztlbJHNNySgKYCNgXRs6rKXw7TjbEOEqg4HM84NBUGvNPv6+6WvwU
         2QK132CObQs0M1M6bTvifhZ1V91uMlrcT078KI0Rmdj8lUIUaLdEom8P21R+oEkE9LOm
         9e+FykovRNFozwEyE2kxZixeFGCBi+OYys9def9vTP31ukCqI0jDClQLAEPMNCosIAe4
         4idg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797753301; x=1798358101;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2YdqYCXBawNSdAAGOU1N+8xSWN/itPmEGe9GIBLv94=;
        b=Teqq1yFA+z40wVfBOVMIrg6RmXWOjnGCVp2FFpOEuBN/rNJ8fWmw04xWBSl4fxBJfR
         Xao0bzP7iuhs/vg4fIGhmsBI3DloKsTYjlDvbfjzNYJeJx+Dl2+QnGto4PXhv9v9wjce
         OvKm/5cPhviuTKU3WOkmn/BXi75ASg5ie7fGMr/TkEBL6x0KMZYpxfoNn/tVVa0jkmq3
         IqG0LN/9PjfA2tjqPYe1b/7ktYi+Svv5bEwT0KpQ4LGomqMlTuWWeq7uiN/cpT01aUn+
         uuYgE3GlA2xegIzcLOxefY8AARCN6fPg97jHiExtpI3Uqh04MQNZvibYPxi+DHRoHqzG
         Vp+g==
X-Forwarded-Encrypted: i=1; AL+hErF5CpgkMhyjtZxeiaUeFOe5sRb0fuMqm3+MUrYdibKeR5483aiMWPxYlaWjJmD10dymDT+/GsCCiw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGzKmtxGyr+EB3c+o8MRQSYgNzr3e/w/0NvKLaX4DhH9IlVf2+E
	OV10ih8owOzayaIKRGPMgTt9oCn33cw2NYhKS07nWMefi7A9Mvgv1i4F
X-Gm-Gg: AZFdTZdvAsYzV4VXCOEQzP0ohvvxY7z/3VrUz8vs2ad5hkmXwcQGCIP2F+YMhhDFCXY
	KVSxXNWOZzLqXFUrQRY5sbTK9w2R5QZ2rYri9l4kSAtjxH5A2SnA2BYxoGblsS2vbgRE3PsK362
	vbheaaSWO8avkPtjeQCko2ciWd4Hv/Bssth/LfduvLPU0hMo93Ims8HvzRHPCk//6AT9UG87Awk
	TpXn1YSNl4UVVfGbeQ8403UFP+WHBdINwrtiBy2HFBcXaEKrCXuziAUeO2CtxLODl3epIIXPDBN
	ZibLkPgc2qBSIG6E+5B3NoK+LLs5sSo7fW+vGnjgbZCsM6v6oduySRV2B4knCnspmURWVz1WwkB
	gJpa7FCqWeUtsbFOvZcoSW5CeWaAL8MALS/rUbGjiP5y8qdhEQkmgJlE1WRsoFx+r9WUaGWI/PL
	ahkf4u7DTzv/QO0XaVtIj51wIOMmIMP4WR2R5yyYEy1ghOZNojyZKbVPLXN44M792k+TVoLwDuQ
	x0ghU6ht/CpmAYEuV4d7hxre38HCtqEzhVdXdNNb3OtYJPtgYSgHaaA/1Dn2FevkAIHNB/2K0nt
	2lYuOoW2+yAN4Tu756tDPUHNmeJE7OXJzeD0MzvK1eZ/zn2FgsG1Ikp//uaGLm52vytFJNVBPfo
	dxfull1RXXQk+Qzx+AAnGLeDWKtNlr77+PcrBF+0B39NWqGXdW1RVnheWkYSfKQ==
X-Received: by 2002:a05:6000:25ca:b0:492:3176:3d6f with SMTP id ffacd0b85a97d-4eee38b520cmr5876677f8f.47.1797753300759;
        Sat, 19 Dec 2026 23:55:00 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce81dsm8774143f8f.46.2026.12.19.23.55.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 23:55:00 -0800 (PST)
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
Subject: [PATCH 0/2] nvme-pci: two hibernation fixes
Date: Sun, 20 Dec 2026 07:54:33 +0000
Message-ID: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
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

- 1: do not request a normal shutdown in the boot kernel before the
  jump to the image. Here it was followed by a platform reset in 16 of
  69 restores; 0 of 73 without the shutdown.
- 2: free the host memory buffer on freeze/poweroff instead of
  re-enabling a stale one with Memory Return after restore. Found by
  reading; no failure reproduced.

Patch 1 makes the drive count one unsafe shutdown per restore, and the
cause of the reset is not understood; details in its notes.

Tested on a 7.3.9 based kernel. Builds with W=1 on next-20261218.

Written with the help of an AI coding assistant (Claude); I reviewed
the changes and the results.

Ramon Jesus Miranda (2):
  nvme-pci: do not shut the controller down before a hibernation restore
  nvme-pci: free the host memory buffer on hibernation

 drivers/nvme/host/pci.c | 49 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 47 insertions(+), 2 deletions(-)

-- 
2.43.0

