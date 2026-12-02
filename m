Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194876;
	b=wpczrmEtdUnN0FjC08PVGg7KRu9w5m93EN0CcIIx3bUUhFVbbs2Y2MF1J7hXnCZkqNQS
	 FUz08UnlypBHZFmLnQXUwcyfwfp0JI4OxIcWu2Qnh8sauRUs8xze+uA8lUesb34Vq3phS
	 iEbKV94hvyzZ2nVr+0WkDkneXNDLI9x4Ns13S9ouP0NwOV96EB49DJZGywa8JxzbdGlqI
	 zm1tRh+JlxsQBTihIIrmbJdRKhD6A6KCMjWVS0A8BFfgSfopcGGqJFELsFekgpRWi6I/1
	 c0Zh+51p4DY4+NnZ7n/dQ3CPrKV6lBLSzNIpcOCOc53evHc5OXTz8Ykh0EcCWAleYig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CtwMpfDBbE/0aWDmvzXsRMwo+/rVzDx4bEe8MBUP2jc=;
	b=nSzAUbtBu1MW1maEKJCR75hPw7B55hVTubfdmeoA8o/32NCJzs7FkTcO/gCzKIGIftNy
	 TOTwILp7tSZ+ZX2YHnHV3kFB+Ld1GTZpu1or0EwcR5hphyggVJPcsdjpbWIUuotjbx8Q8
	 RaTdb9WKM4iWxfmLE9KQ6h2q3akd+81oKY7FYOAZuMu6d4HDtRMui/FJnWlQDASzOfWuJ
	 E2Rhp/aiZVK8QDKkGhscIGbr2ZBAfO/XEIIey+noikj19sHmK92Uhpx3UFIXX2JegeZc1
	 Ya1Og1xCkEP31uOM8ws82ozFoZPw7KqeojKAGe4TptoGXw5w1aE1sFsFRoDknNHnakA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSjgYQO3;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FCC606A325
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 07:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17FCC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oSjgYQO3
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso6258161a91.2
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 23:01:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796194875; x=1796799675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CtwMpfDBbE/0aWDmvzXsRMwo+/rVzDx4bEe8MBUP2jc=;
        b=oSjgYQO35QPvnWaxn8d55BEiC67avDkgHQ0QtxDbLTV9mUqfVk8B0GzMqoN8KmAplw
         4my2Zh5SEbhEI6clvGAzztz7FBAG899NzGY53jWQO9lygpFtfU8uMj3uutlogSPgMhKo
         i0D1H5U4aGIrQrnx0QfMuGg4b08idj1yLAWSF2Ku3GKJ4I7+YslzM2b43U1gdNnIZc1J
         rpWvNKtgx14Z8892Tsu6acGSqZdgtYiD7W8h5hrKaTIrQWrWH1SgXJ0uOFkQgeDWUaww
         TScIeYTZiX7k/P4UYcGVH8L5GefmdmYiPN4LiHxeiIqoDRyCib1We5Bzrm7hbzi870+c
         JpPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194875; x=1796799675;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CtwMpfDBbE/0aWDmvzXsRMwo+/rVzDx4bEe8MBUP2jc=;
        b=trBogbg53/fc+q3NClnuGSkgXeBmMqWanZJrYGiwsbCA/mMMrjN3fvmum67b1JIYbX
         ETnllNFf0L/lQ2dJoKiG9dCMIp0VJ3K1RXAVFGMT4T/BGWDgxSxLK0O/s+Y6Sl2sNrDl
         F4DShFqsC4CuNQDLFqq6WOcPeFHakmhXkdLs6iCURT9fjh6rEnCb5ZDA7LUvISUidQ1A
         i10BxcwssXdcsRJj0jLdyMVTvgINbK947cvwyGiVNhM6iIGq9wbTLJwzjzNuFCmvMDHc
         vI1ui63hb5Z0ZdKvMbZUzSXTzLSfsO19Aedz6VTHO7unQAAPocXH1b7qXa8q5316h1KB
         bzPg==
X-Forwarded-Encrypted: i=1; AL+hErFr6uC9ATrh2DnNMD9clXvtzpi6j/Vt6cn1dZ+kXQWVQflaovHOInqbfycZWoPMxwCPT7A2LMKHdg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9kwR5swdifGqK42P+uLwOupND+GKVLdiCM5eFqyu/unY0Qz5eI
	lHiZonTJ3OXgrMmwkUJcSawtfNnUPPa+0YucNSa/TZrRqrcUa9D9qOc=
X-Gm-Gg: AZFdTZdtJeGKjm6szBvZD/4OfurwzE/QcOlWGV87w5ObakoHpjEsPZ6QVk3w9e0AH6W
	RNbvfTwJCPP9r6vySWvMmuCOnGAq2yCUw4yV15k2/8Ww3QoXCB7cF2kBFmUcma5FAMWEbgVTnuG
	qpmguYoEu0Gk3xR+0+fldPGECyItQi1zJIJoetoDyB7ECBkDGT18zwyDJtFQJ0kcqZq+PzGe4kb
	0Ns7Bf06IjM+/ILeW/Eg7XZ6C3g9P6JHjk5UFcb2VlYT7MXovCoc2CSI4PSYQv0E3Hr2/Idr5I4
	mUPuRLSzVLRDLOz2R0W3pTXeL3+aOs1OBy4kFv+OyOZoC5amIH25qJ9nrRcgBnbxE2u23IHzZ9n
	Edgs+su2s8y+LA+sWyVCn6Il+2oT8K6FLzqD2CHrEBFKlxpTFTDKbwrlccKj13+3rHL4EANrA3t
	oT8ySwMKFas9e94BN/DfaIq6z+MPWmcGbz+NSonAK7SJUYSQy4Uhbb1By0RlOwnS1DANd0v4D6S
	T/KXvou8lEof3ikzaO/6aehmhDx9a5JB/awooMCKVkXAH+EeA5lBYNsGGq8cbDrs88NIc4y80dp
	5XNy+X4CpXusjy/lBfjnGQrDWXhtmGsUjdMRPnxoOe/nNFfL321AQjHJoKSc8xAnPgw/
X-Received: by 2002:a17:90b:5109:b0:39e:21a7:5df5 with SMTP id 98e67ed59e1d1-3b41c92ca38mr39742435a91.24.1796194875008;
        Tue, 01 Dec 2026 23:01:15 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cd04:33e8:ca6f:ad5e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm45824244a91.14.2026.12.01.23.01.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:01:14 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Georgi Djakov <djakov@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] interconnect: imx: Hold a device reference for main NoC QoS
Date: Wed,  2 Dec 2026 15:00:45 +0800
Message-ID: <179614499784.318.14935344223464085211.imx-icc-v2@gmail.com>
X-Mailer: git-send-email 2.50.1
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

imx_icc_node_destroy() drops the device reference held in qos_dev. For
nodes found by of_find_device_by_node(), the lookup supplies that
reference. For the main NoC node, imx_icc_node_init_qos() stores the
provider device without taking a reference. Removing the provider then
drops a reference belonging to another owner.

Take a reference to the provider device when assigning it to qos_dev so
that both paths own the reference released at teardown.

Fixes: f0d8048525d7 ("interconnect: Add imx core driver")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Changes in v2:
- Updated the commit message. No code changes.

v1: https://lore.kernel.org/r/20261201183829.474c6efd48b8.imx-icc@gmail.com/
Review: https://lore.kernel.org/r/aw71FFXhTWEVqUm0@SMW015318/

 drivers/interconnect/imx/imx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/interconnect/imx/imx.c b/drivers/interconnect/imx/imx.c
index 9511f80cf041..f930a947a622 100644
--- a/drivers/interconnect/imx/imx.c
+++ b/drivers/interconnect/imx/imx.c
@@ -124,7 +124,7 @@ static int imx_icc_node_init_qos(struct icc_provider *provider,
 	struct platform_device *pdev;
 
 	if (adj->main_noc) {
-		node_data->qos_dev = dev;
+		node_data->qos_dev = get_device(dev);
 		dev_dbg(dev, "icc node %s[%d] is main noc itself\n",
 			node->name, node->id);
 	} else {
