Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753315;
	b=q5ejamKxEV2u9DWRu+w9TvvPY78B7AuAXiS+BXyBFRKZpP0uga6IC21ylce+teVOih/u
	 Wgge472wvWJMI1IXAuIIDEnnED8rgWpawszdKGPJfRuMSRveiVSjqJdXD05PgSQ2s9l3k
	 oPAk3eOK76WJoxNMhgnHu9bZuAZyOZdGRr6dizOMrJQvjZyqykTCRAPdjHAbCvMf6opWG
	 VFpzK/yvJMmdnIzxn9sRTy2FJ7kUZtMQHTZ9cgcjP7QsKqZkmM5UNV6sioEIHy7NYGVoc
	 lhJ9EfUd/rygPN1C3x7TbekJGpGboXvjk/3767jWBxOLrufxCt7RHirHh+AuQ3+ct6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I5T1dViKtjimH1t8qY5IsSM0VUzzkcpkAiJeiVelWqw=;
	b=5iH6esmsvdNN4V78q9bFq8M903FthDnI8dNYLx3O/X7H0q7TsmHEaP/mevR8JjhWVqjn
	 u4G74J1LT/oKEJbDUJtoUoImKiccZu9qzL9f61V9OYcZMETWCJ2YVA2aBt3nk1fexYB8P
	 GzutCi24LyQmzK3IZjkMgpqiTPJls3q//zqx5TEN4JZI9YQ1fMwnV39r3xRLvtM0PEF3h
	 mYp6fOQZ52fq2yM17pWgYcUjtxKZyY3iFCKEF1lfSRCPsRZeQ74bxtkMgqXkVj/wKoOnI
	 UQ/Ndix2yn0YzsgwpjYw/qE7cdXkzgeN+JTdeVinEvZAcOv92cA5hO1dJCwNz9MhTBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5DdJfvg;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B634606A32F
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 07:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B634606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5DdJfvg
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1603291f8f.2
        for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 23:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797753313; x=1798358113; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I5T1dViKtjimH1t8qY5IsSM0VUzzkcpkAiJeiVelWqw=;
        b=T5DdJfvgbw0u0tYqLvxyaAR67ek3A2lhI3xfSTpX9ESfPSbrL2aF1vTNvEDA2nZKYg
         OVRXK/CipVIPkXmrok1nLXSfBkSslsyeEWlVvrEF0Wewst6l5oDrbpVQEN2PmwZAEgT6
         CwUZ4QZqa0DSYtuBcYxMs3DYKyVyc7T0Z10QVTONJQMimP7FvkwB4okyCn0hqsHKj6sM
         NTDWB1KQ5OT6kwnFN6LOfvW32w3NVK12hB3T9fBA3H5USNz5wZgSbNImvD7zIpQbbpq0
         xr3B7bnJ2UUR34z83E/dp4X2kDrYB0YpThx7o7NHfYGoD1+IHruqsz63d6oq+x0ouUNp
         lUpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797753313; x=1798358113;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I5T1dViKtjimH1t8qY5IsSM0VUzzkcpkAiJeiVelWqw=;
        b=PwnGxfGaTX2WOguguVL76P2moD3L1GP+TaVEDk9UDYyy/dAOW3ek3W35xJwavevEIQ
         JFd6NNTlYmy6ihz+VnriFGwTbLsM7uVR7WZcFBE2cpo8uLTdg2wDzXPylNYgb5eImIcT
         zU00FHt3eAMjjrieK2Ddi6ecbT74t+FTb8BJDCl+u8pmW1yU4W9Zp23A+TO7HibIC2jo
         thzBfhK9trh6nV0m01f0/GWRgzU2b+DcNyN7pECx+paZ6gzF1jIOc4i4C5D0gFp2ZRX0
         WN4msDCorHuCDkZcTkRTYJJDBEVzuP3j8eWPVBSG1vYOOF3rJaZoN0TtbgJHHloHISMo
         XyQg==
X-Forwarded-Encrypted: i=1; AL+hErFFsnZOHQOLy+Lor5gIFnqZiwOCQDAW2eQmRlj+mprg1pPsl08BXgMFj7iuY/fQt0BGugh2wl2oBg==@vger.kernel.org
X-Gm-Message-State: AB4q+uG+Hys2wHXJR3y0CKLuXSp1tj6lyitrkJT4G1oFNfrFpmxrIUAt
	26RtzbVvGa107NRUUy+p71HtI1MZhHfN2E+UkittLhPlHd7Myzk3Nvaa6qVQdZZs6+Ocrg==
X-Gm-Gg: AZFdTZd2E4Hhfeh/yvaapORwL6FAmYSuBYg+v59LqFBQQiddgjW0G4nwaQtJqu9Ki+k
	zjfUu2MXhqItM+wMnm5V1ROt2faqwfi2SGvvzHV1KZoIhwJbdRZ/vQixI2+lHbnxDCBWPO+A7tG
	qF0a3rA25mDsMF6LhuNYe7OLqog98uFLQ2lmGKAP50DKJWpzjsrHITLY7N2VpaMywFOSQyVIFpV
	0VLgB0bVJFR8S+6Rf5Zbej3VDgEaolq+e+RbmriWCrHXXIXGEYWvTcWtUNzHu9ekNTX6eiRaQ9o
	xsKey5CslqaYwq/R6vhB5satMMCwRIN6omY2tiTuokyHGkt1mm0QHfpfDLCV0yPFO7VSmmUVUhc
	481tHhIo5ohMRsOO7Nlmrc8BMoihYchuBPS6xe+RaOmRpQcvwPQGM9mCMHuB89yrTUafNxXxrrX
	/HiKyya3IwawqbGMfVOJO8rGKJsTRwBE2L51Dus1azKLU8DgBFdtoMVEri5n3UfNem1CHmhZiNb
	Kldt4EKYSCzmE5Aw4WLZugT8/41xS6sjhWfjYE7ZotmnDsK04bGmeXijw0xD0zTMV4w6qyGk637
	IxNyuNZ62EikrnWU8U+ikXawNuvNMWjjjzzkEkKrYs0semvLnBhwAv7COREr+A2B/V913tXnkJc
	KkTEBKcl3IH15i1KcIyjn5pT6EXpkgkAMqteOfR1lOcXhtPJZYXj9FSbZxKcavmo=
X-Received: by 2002:a5d:5c89:0:b0:4ee:8d91:c6ed with SMTP id ffacd0b85a97d-4eee3f6db24mr6121858f8f.55.1797753312524;
        Sat, 19 Dec 2026 23:55:12 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce81dsm8774143f8f.46.2026.12.19.23.55.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 23:55:12 -0800 (PST)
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
Subject: [PATCH 2/2] nvme-pci: free the host memory buffer on hibernation
Date: Sun, 20 Dec 2026 07:54:35 +0000
Message-ID: <20261220075435.1269722-3-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
References: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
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

The host memory buffer stays allocated over freeze and poweroff, so its
descriptors and contents are saved in the hibernation image. After
restore, nvme_setup_host_mem() finds the buffer and enables it with
NVME_HOST_MEM_RETURN, which tells the controller that the contents are
unchanged. They are not: the pages hold what they held at snapshot
time, while the controller kept using the buffer to write the image
and then used the boot kernel's buffer.

Disable the buffer and free it in nvme_simple_suspend(). A new one is
allocated on thaw and restore and enabled without Memory Return.

Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Found by reading the code. I have not reproduced a failure caused by
    the stale buffer, and there is no A/B test.
    
    Tested on a Surface Pro 11 (X1E80100, WD SN740, DRAM-less, 64 MiB
    HMB), carried on 7.3.x based kernels since 2026-11-23, about 220
    hibernation cycles: a new buffer is allocated after every thaw and
    restore, btrfs device stats and SMART media_errors are 0.
    Compile tested only on linux-next.

 drivers/nvme/host/pci.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 8279412cdbd5..7c90f792f2b3 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4316,6 +4316,16 @@ static int nvme_simple_suspend(struct device *dev)
 {
 	struct nvme_dev *ndev = pci_get_drvdata(to_pci_dev(dev));
 
+	/*
+	 * Give the host memory buffer back and free it. Otherwise it is saved
+	 * in the hibernation image and nvme_setup_host_mem() re-enables it
+	 * after restore with NVME_HOST_MEM_RETURN, although its contents are
+	 * those of snapshot time and the controller has used it, and the boot
+	 * kernel's buffer, since then.
+	 */
+	if (ndev->hmb && !nvme_set_host_mem(ndev, 0))
+		nvme_free_host_mem(ndev);
+
 	/*
 	 * Before a restore the controller is handed over to the image kernel
 	 * within milliseconds and nothing is mounted: disable it, but do not
-- 
2.43.0

