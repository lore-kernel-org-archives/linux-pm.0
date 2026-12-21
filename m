Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834146;
	b=4htCDjNQ37MmrYOCAgVFSDXpjCrL4Ii4LULTS8KlawxFTXK8/xnHzH6Qa900PnArazKb
	 GpLOKgeySHmAB8nDTnElNE47892nuksbBNWks1a5cyu+PXSOfuTJNZZDAdJpNxrD8X3X4
	 93vpBPPQ/G2hzm2N13PxGYGkHSvdoHLyMuSJ/BHDZoh5Ntrah3mJDHpAYMiXo+xnmlBE2
	 8VZgWA3uVGIjaaLDMfP/qwiW/OolKXkQJ49UIR+qO3tIhBzQ9BgVm+KXM4q4oehQY8xrt
	 mld7SRKgjJWxM3D1UNtOBup310KLNZo+HSsFpdqdF0JRwViE/H+SfvGDIXLfajlXw2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rx6f1nEJiQi/GCeyp/c3iTuefKOQJPk5y/V9NVINJ4A=;
	b=KedCsWL3WWOzq8TedBggx18tVsL+d4DFt/roFoiR+SEZ/7d5/rX3VnHAcfDvRRG7yY1V
	 O0YhI5r8UKL1HDQFmitwDDM+73ZepAFWFPHGOL0mmzSnNs5Ak8npOEuRNBR9Lwuwj9Gzl
	 644lcmfYTPl9QTXtr8+IAt12TmFQDATt6u6H6jW0+RydztJ+gEY4S0dHiAG58HH4X15jp
	 TgIqldlzA7Maxrmle4jJUvIECdkeEwBUDiHayi4fqBNwqrevGDHehEHcByhkDkTU3AzMI
	 8zeeBBhcbOsHMrqPGFKTPXO1+hqxlyxilhVkVzkoxFzH/PVhlZvygP1ZS+hG4bJ0+Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvHq3adm;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00098606A33E
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 06:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00098606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvHq3adm
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso4927605e9.1
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 22:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834144; x=1798438944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rx6f1nEJiQi/GCeyp/c3iTuefKOQJPk5y/V9NVINJ4A=;
        b=bvHq3adm1wKcentLctUTmabun3voCLGbWmzbPyGxTaHV/OuUiK8uPentV3xhHJCts5
         XjNlhV8rzroPT0lmqzxf4TBcWecgsG77BYlp2tdwvMgMdOQm55g+Qg1jWaowdJIboFGB
         IzvvDMQYyrO1E01bBYIOhwLtPkwqkgfQuC6KuWXjdi7DtVICSiHpVVTiEUy7nEydWSei
         RCU2P1rziWzGjCLx5TAZ9a4F7maAiKKB6PNz1tEKekM0o4EwWvxVsTx+TiDcw78Kfiwf
         Cp1XjKgrlhwC4xmZcMuhCc2jz+nY0+w4BwPbjhT/2fxFNaJI13qaZvL/wvx0nAv6wIVC
         5IkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834144; x=1798438944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rx6f1nEJiQi/GCeyp/c3iTuefKOQJPk5y/V9NVINJ4A=;
        b=1DXgct91xjpKVHcyq876PH1P5gvzTsgDSp6RqLsAWqbsKcPlJ4o/8OLeiH16asHxhc
         rKpg36Y3TAeg+jUg847nUAuGHMhyDkEvUlEejdKdAiRMaAn1xzN7SR/8IgNAtTUja0jS
         P7gaY02BlG93LLywWwy0snqTblTorLcOUO1IoW8eaxuPvFJUR4IcpOtgKI9l7/iScCo9
         YM3EYF0TyABIFqwDmmvOQavbIrDVmfhks9zhav6TmBNwbEYWqDrEuwRalUG2YxWc4oEF
         hDCSRhST5mq1MtmNxH4DeVncI9ybqkbmgwpC5XxRtCYDy7sWCoLnpSuTeLdnw0xzkB9K
         dAzw==
X-Forwarded-Encrypted: i=1; AL+hErE+xWmTA0Oo2HEltrAnSZiCexBQ1V8vQuJlzPDuhySWAIGQNIw/f+x3o0vyDh510fcbjQArjn0iLA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEYXGMTdUMd4EgnAydnJ3UWJZmteIsUq+XmvuzclwYXQ8DXMUPz
	PYrezxY3mll+8MWBcQN6oaQdOnMJb3au92G5RUKVqRCjW3pgno//N26N
X-Gm-Gg: AZFdTZetjBL0bUFyBssfy/gMhBN2mXb572FC+r1dM1IVgt76O34R0upb6mST+Ip6uC8
	Ziw9sNAX7IqsImPSc+yqH6TXyPEE9BGsFA7I/dCaUkhrXBVkVsEd3L8HQtJR/XYFAm83DAPKijZ
	FfAg/m9zYUf8/P87ybCG1vfP1Qu1L+00Hew8k7NODyr7HdcWYAmr0T57ahvdz8y08wUQEioI6xA
	pFa0leSHz7tsrbu26JuTh/IbD10fYAHL5wPKXr+vzqD6KR6t0LD+mi9C9lA749e6XnbfzDzAG6q
	whjb1Z+d6TRdodRoWLE9aB8QHCqhBrip6eXbI5H1Jwi6kK45QYsNr5Ysa1Y7lSSQE53PSn2u9vF
	Gey/yjYOOnkzciZd/3O8lqGIkCgf9tH6n2T9atnCYtJGJ8r55PxKA7UtSE7Bu35lunI3VtjY43G
	+b8kAo2xUmFO0/g7w8ALfF14YLvb0G1SaB29tSE8lxItj3h/tdP7b4qSfpbrcjHfTd9qXS8tnT7
	IcHFa7U+IqK6BibgZl0MyTh06DXLo3zBDLpxceelvUgXNZfyvd2xgoAdNYu27K8XIxgS03wV18U
	UYFNMqVuw88Si2Edq9Q/tLhGOlu30MPz1mg4BIoHDBdWtneYCcluzGsc0XFCY+wdOnyOwWOkGTK
	8UqMOYkrxsqnC6jmtsitgCRZL2+YiGYic3kArGdTeRO5bzHDv4D1E3rorlJTkemOCWkHfZcbBWg
	hJiBT3FEg=
X-Received: by 2002:a05:600c:3111:b0:4bd:a39f:2316 with SMTP id 5b1f17b1804b1-4bdb25528famr103543885e9.12.1797834144324;
        Sun, 20 Dec 2026 22:22:24 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm178584335e9.9.2026.12.20.22.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:22:24 -0800 (PST)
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
Subject: [PATCH v2 2/3] nvme-pci: free the host memory buffer on hibernation
Date: Mon, 21 Dec 2026 06:22:02 +0000
Message-ID: <20261221062203.33513-3-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
References: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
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

Free the buffer in nvme_simple_suspend() once the controller is
disabled, as nvme_remove() does. A new one is allocated on thaw and
restore and enabled without Memory Return.

Fixes: 87ad72a59a38 ("nvme-pci: implement host memory buffer support")
Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    v2, after the Sashiko review:
    - free the buffer after the controller is disabled and without a Set
      Features command: no race with a running reset, no command on a
      quiesced admin queue, no stale buffer left if the command fails
    - Fixes tag
    
    Found by reading the code. I have not reproduced a failure caused by
    the stale buffer, and there is no A/B test.
    
    Tested as a 7.3.9 backport on a Surface Pro 11 (WD SN740, DRAM-less,
    64 MiB HMB, IOMMU, one segment): 29 hibernate + restore cycles, a new
    buffer after every restore, no nvme errors, SMART media_errors 0.
    Not tested without an IOMMU (multi-chunk allocation).
    Compile tested only on linux-next.

 drivers/nvme/host/pci.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 353e1acd95d2..3fb4fe7a59db 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4303,8 +4303,23 @@ static int nvme_suspend(struct device *dev)
 static int nvme_simple_suspend(struct device *dev)
 {
 	struct nvme_dev *ndev = pci_get_drvdata(to_pci_dev(dev));
+	int ret;
+
+	ret = nvme_disable_prepare_reset(ndev, true);
+	if (ret)
+		return ret;
 
-	return nvme_disable_prepare_reset(ndev, true);
+	/*
+	 * Free the host memory buffer, which the disabled controller no
+	 * longer uses. Otherwise it is saved in the hibernation image and
+	 * nvme_setup_host_mem() re-enables it after restore with
+	 * NVME_HOST_MEM_RETURN, although its contents are those of snapshot
+	 * time and the controller has used it, and the boot kernel's buffer,
+	 * since then.
+	 */
+	nvme_free_host_mem(ndev);
+	ndev->hmb = false;
+	return 0;
 }
 
 static int nvme_simple_resume(struct device *dev)
-- 
2.43.0

