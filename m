Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664013;
	b=BFiE0mkANe6z0QCraY7UaW3O6YnXfkT0datmQb9KY60vBYRe85Gr4RLKJwZt5PQuF7tz
	 He0jeBTOpGNZjZ7svEde1YA0TfFee/DV/X+sAljlTiUBdmQ9G3NpH2dOtKAJsgjT3D4G5
	 tL1rmsH2vxHmL7twz7tfx1RFDO9yM4CN0uDfMRPDeR1VsMdjI+wreUvUIDoEoFtgX8TRk
	 WXDOebUF2VbmlXiYQ6vHCNx7C0YUnloXnmAi7FGMo5o5pFy765zUOwYSCWjbKxi73QRCh
	 F/K+3kInPO2lkBvuueSzmVKqkEXH7ofgJ60JWPLr0Fk7+Ida+zL3rr9AR2kxAuSJVxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=02i98F1br/Cb0j4A1FC+SeWfn0oZptzp9uL8+ir1QSo=;
	b=5YCH1lygy5RoyMi9uqN1uuj6Pf4wR0rNuPQmgM4Tstw4eBhBVKZ3SqW9QNzF+uvk4kus
	 6xmu2F0qp2tk3KI+teYWsJ/nZwrOmgibVjyk2qsBlz1ZKKBPjimhEWAWYFpCJL+p+36Aq
	 5HzTHLnIfnN8Pyz4nigDCCxZ3aJQQ77iOu92sXbyWB3ME55EkHKmZThii8tuuzu7joGjv
	 BRp+PboE2HDWRgABUpxtXF0BpsrLM141S3qOXTmBX237eN44c+0MvniZuU12tYlnWhUU4
	 TAe4mj6Iw0AWUZ7p7mZIE5Ldm64JuzI4WliGlSB2ew4GaelmLRjrmWmJ79Hxxs4bVow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTtmCdfA;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201D1606A682
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 17:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 201D1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTtmCdfA
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f04b676219so22888285ad.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 09:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664010; x=1797268810; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=02i98F1br/Cb0j4A1FC+SeWfn0oZptzp9uL8+ir1QSo=;
        b=JTtmCdfARUbdXNAS9xwq0JW+6mQ0PZLOJgeCHlQ72nDTbaBrXCOsB86D/Vq0BzX4+K
         Tk4bMLT7mGVRNQRYtTnxl0t2XiKqGDqtp+TjNtFoLkI912UgbV6FenPscYRNxJxqpdD8
         4VVTlfvW/Jz/0z6nVPVaQ4yX6Vr/8G/R47oYlokPcqAK+sZTQWy5S3wJQmKJudChWSEq
         jRVeeYJMnJrkEOR8ncLHpNBOcOWuSNGXJ8PqUu3YYeodtmjRpoPxkaedh6QtO8EueZpC
         0jnZniKb3l3FLNeTzKZHq+M0UVhW7tHD1cte07tAnZKwPyarE+slHk06dJJNhsivQMaH
         CUpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664010; x=1797268810;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02i98F1br/Cb0j4A1FC+SeWfn0oZptzp9uL8+ir1QSo=;
        b=DARCUjuirBhk0WeboiOIkfIgU6HFKKvxPU/6GvSbQIApfNpORNdIaHLS32ibm4d3oE
         yq1yM1TAzinHaWzds9Xyh889fGINj5L69sIGl58Oe+VdeqU0ASeNWGN8N2quWolQ58oE
         /gg/Zd0joaB/cy0MbF5kKzJMi+IfWUWsJqW6zCok2T8P7EZiTTPrR7kqKAp9gMC7lZ3l
         Jl9XkRdLjE1pVtpS0kephclHjyyEvr/G4M9s/ohNu8ojclHXkmkY9bTbprOM05rW3ndo
         ekHGW6PmqA6H1lazQs2wLD0WMnUNMc5xuiJIEEL9mT1AkzXwieH+qLlytSIcilrVAZps
         jnEw==
X-Gm-Message-State: AB4q+uE8XZYszcy325UpAAISM8/XBY40lKYJvAsL4m33wn4KFF2Rs63s
	BiFFD/HFtTdf++l+T+uxlmQcjRXjyYljeC0jsstwfTQqdTqB2PN6z89l
X-Gm-Gg: AZFdTZcdIMNiCYk6sX9wO/hU0//lQ023vKKSa4Y4AFlBICZJ4D0V9CuOyt5g6HLQxcV
	cxxuD0zPIQSlYdSC7zbqD33WT+XogBcEoibI9sc0+0pc+yebHWRX7BWGoejT32Wxgr4RvauLGwI
	IS/hTwc/frsoy+uYw1OpTWSNSBQjMb9hdtx90wegWDVgUHTpXB3rbsruaQm97N+tQsLYYyUTRKr
	4FAD/ZqkCV2SLXUNi58ZlWnIIgS2Kl2w+RteNq0NlYECUrsrSvj7u2iu31jM8RuLsLiGsnkeqIL
	dlu8ENV/aDCd+kLbyllMxFokjmMdzElVuEPPgIjpsZpLeEFFWHmoZVWRBvng7rzM44KcYSbaKsQ
	iraznP65d1uTqk/EEwvtCcPfo0Au9ZK6zVPwF8xOLFq14TUuPIjDFNzrLGp9vztFOmkcpECtLTH
	8Wpbp1Q2ac+bwja52dh4yfqzQncG5hhUbAE1lLtHSj0p45QHO11jBY5ZgHdnXkvifQb4fDxRrsO
	3gjVyvbjkBMl27kKVD0dug5WMQmvv0Hy7VYuub6f2tQX46Go4Bu7O9HEET5dAKeeODqqAfuG1as
	O7zvsjtpnLtqJn/oT7grzLjkzSbsBV3BKjipS0ML547Bdw2gxfl5URyk7k2VSQxfmK9V9QIrM6p
	YBKcJPwLhZKYA+oRQb+AAKHcl6Lot8ViaoA8FiaYWQpu9gqKSBz664FuJckXKEpCE
X-Received: by 2002:a17:903:1b4d:b0:2f0:22fe:65e5 with SMTP id d9443c01a7336-2f1ba231805mr107076625ad.60.1796664010223;
        Mon, 07 Dec 2026 09:20:10 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e830sm54546955ad.3.2026.12.07.09.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:20:09 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Han Xu <han.xu@nxp.com>,
	Haibo Chen <haibo.chen@nxp.com>,
	Yogesh Gaur <yogeshgaur.83@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-spi@vger.kernel.org,
	imx@lists.linux.dev
Subject: [PATCH] spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op
Date: Tue,  8 Dec 2026 01:20:03 +0800
Message-Id: <20261207172003.59613-1-s921975628@gmail.com>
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

pm_runtime_get_sync() increments the usage counter even when it fails,
and the error path here does not drop it. Use pm_runtime_resume_and_get()
instead, which leaves the counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/spi/spi-nxp-fspi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-nxp-fspi.c b/drivers/spi/spi-nxp-fspi.c
index 66cb58f95fdb1..814b4feefc8e6 100644
--- a/drivers/spi/spi-nxp-fspi.c
+++ b/drivers/spi/spi-nxp-fspi.c
@@ -1136,7 +1136,7 @@ static int nxp_fspi_exec_op(struct spi_mem *mem, const struct spi_mem_op *op)
 
 	guard(mutex)(&f->lock);
 
-	err = pm_runtime_get_sync(f->dev);
+	err = pm_runtime_resume_and_get(f->dev);
 	if (err < 0) {
 		dev_err(f->dev, "Failed to enable clock %d\n", __LINE__);
 		return err;
-- 
2.34.1

