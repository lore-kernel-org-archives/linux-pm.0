Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006656;
	b=nUOorDDBcwRTFr48JIdwaRyp7r0UTjGVdwKXzfEEGyYcHWbiWhPPfhYKD2qCSb6XfatN
	 CkrSLmczEGIJgM8mdWU1I/ZUkTAnTGgYplGFAMMQv2kGLQLRsihIWmjHVaKPnVGTU+SI9
	 jhSs0g8iarnyZOyGITvY4w0N3a2BqfJSKeXuVz7IkMrWIOPeNxITwXlHAjZMArndKSLsE
	 iz+yYPzqnMsFKP47r6OZiRf1/+InxZ76DZz7+BZqEh9pzfhUvYKz0lMhDBRqdzItJM1Og
	 dDYD3cRrrY95sIO947NtPt/keRcQAOZrsJPfanVabIzlWTE3IE06qMjzOWCiwlK5bTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zFG6xCeYKfvxLUqELSYRwZ/jS8iBtnI56839fVy6B8o=;
	b=Kmd4H+AAsUnoj+VRM53yi6FeWQUtjYY2h9jjS2F0heLvIV3BrgETQDQmiObnv9ZIsejs
	 +cPPqu80xSyn1W3aSBkl/zZoWBJUTN2dO/gqZUtixzVUUlW2YKutBmYtEXo/XETHkvOJl
	 TTTxUBeQSH/G2U48Oua6ywbF6Vt3Q7GcWxgWWDaHJVXZdHo1/ctOCOAfXLwvbJlw/khaa
	 maq9shRrc0FpQpeXUrDz+T9SLiANg2t8+8Z3xPon5KBPOBAGRMWQqiHjnr9RgIYkbcCXR
	 Nlbp7f7M71dWBzBFFLTpVdhUYOXAqXQ5svkNTYXahhCy8VOw1CoawItRF+VtBdCgP4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+c8C0gx;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B58D606A685
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 06:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B58D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+c8C0gx
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-50a3033c316so883452fac.0
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 22:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798006654; x=1798611454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFG6xCeYKfvxLUqELSYRwZ/jS8iBtnI56839fVy6B8o=;
        b=Y+c8C0gxulUMV2Z3PpZGG2abSVNxvSERFdKuSuRQsrytXekEyD48lOk3rcKNWZT0m+
         4gpDBqQSs3EYKhYJhw3PyqkxbTpx8FbYMNfmR3nhILqh4f+voMntFZQegsSHXELHFXh7
         MYd1LfAEGWYhUIaLEPpB8gycm/c8sJalbOHN8ekAG+BXukgbKAJ+eb5YUydBV64e2YKl
         +yXHMyzt5D2fen8LhaRGKgq4/F5vz5TNHsnvSSMMIKQwTEN7lhnCOtcFe5U1614fq0Pf
         7oHfpojmq78VZ9q3J2kospuFSitLe5HGYROtWIIK7Ff6bY4g3sB0k7w38yP3m0gNfIcS
         iIbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798006654; x=1798611454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zFG6xCeYKfvxLUqELSYRwZ/jS8iBtnI56839fVy6B8o=;
        b=JoOjjA2Xcp49B8706fqBedJaKBI6nbRMo6ne03KS9xBCzAKg9pETOB6Yavt/sALI9F
         fyD7G93RHMAbiUEpLr+cK/Inen3hjVpinsAhatfWKRBZqe0iPFGpsfxAhlTgSYohYc94
         05CSwpOLYy+DF+iaXqWi3elskEutUmruslhIkhAnTaDdX/Yy11G3ogE0tGrL61tCDP9Y
         b6KPWyM9mFmsLat+esonhRgEvkfKZt3XeZ9xBB66uKXYvuUNsvUV14dBGNOW4ZJ69zxt
         TjI9mdSCNmd4CQuZpLc5Uby1xGstfme8C1IjQNDJul1T9G8adVVMOKOarmqDL5lgmA6Q
         ziFA==
X-Forwarded-Encrypted: i=1; AL+hErHow52Pt5X6lktFshfU7LUnFdmoU8qYr1nUvu1Um4vwPX55dl706l7yWcohqNNVi+LL6D9ab91Quw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFey2ZBviMPIEvR0uGiIzUVZI/JdwWmiFfr+OT7o3mJgUYU5lOl
	ZNBmdRiwNush7nS4bgFOGMzGKp1sPVbJV3scbZsezIQta3FrwdMal1nZ
X-Gm-Gg: AZFdTZdpzSZ5yz7TQsyp+fqNerNHyYGRU9nfx4aG2StlIROtEHnhQQVBgxWUKGGLPEG
	c2EC+dTjEvNDk1Ls/pVZHrEFy0uZ6nV5ZJT4o/VqDg7BQoOjYZ5cOsv96WWXjh7TimDf1FLrF5a
	iSFaEDqGP3/3jvJPzKDuIxVVxJ5hp0f/S5YJb3And/WfoYoCisanBDlUAfPzc8en7tPQa1p/0LQ
	gYrwy2qjmFvBejB+qOY8KSjZP7gyP1zjH63zdX4X0mBvncxGXGtr7HSisiUD381iviFP1cwXvzh
	F6oez7Aj0fp3VrVw2/pdiUF53w8pcQQ7djJv5JCP8PxcNACVkY1TbTBXQu90WRCTse4KSX+KJWp
	lkS8cGeSjRRxya54pbjXAjVuqajlNxaoAPYVW0zmL5Cae2K6VdDLWDFgSRO/Py5qPZDei6AjmFd
	LECPFTAT6uZj2lW6s2sjUGO0BKthHknVY49IdsNwKrryTGbMWuXkW6EVo7hKFpTiAjc3Hral7Te
	9Kzr6tdUN7M7qkfqQs2Ra5BxEO8pMqfd2tYOPtnHydnVNj6/xYB1nabuimtnCQDb+HUAR7TnH5D
	WH90qA0fdqR05PXX2yswU6mT/lSL7LAXbpoKjSu32M8XYSjtpR8jNK5+wZC2eKcP52aIfm8m6AC
	usKi/fjej7GZ9R975kt89PqLb7S1FO+IbQbti9WaHzC1yoG6FUcbVw8M0w07H8MmGRojhDYDymw
	Qqd8pzBNibyMwM
X-Received: by 2002:a05:6871:e7c9:b0:4b6:4d25:7fe6 with SMTP id 586e51a60fabf-51a778113d9mr4134489fac.24.1798006654536;
        Tue, 22 Dec 2026 22:17:34 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm11282617fac.15.2026.12.22.22.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:17:34 -0800 (PST)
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
Subject: [PATCH 1/2] pmdomain: imx: gpc: Unregister the domain devices on errors
Date: Wed, 23 Dec 2026 06:15:34 +0000
Message-ID: <20261223061723.2810326-5-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223061723.2810326-4-oss.patchbox@gmail.com>
References: <20261223061723.2810326-4-oss.patchbox@gmail.com>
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

imx_gpc_probe() adds a platform device for each child of the pgc node.
When a later child fails, or when the driver is unbound, the devices that
were already added stay registered. They use the regmap of the GPC
device, which devm has freed by then, for the next power transition.

Unregister them with a devm action, which runs before the regmap is
released.

Fixes: 721cabf6c660 ("soc: imx: move PGC handling to a new GPC driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/pmdomain/imx/gpc.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/pmdomain/imx/gpc.c b/drivers/pmdomain/imx/gpc.c
index 5e70997eb135..30c52b1fc31a 100644
--- a/drivers/pmdomain/imx/gpc.c
+++ b/drivers/pmdomain/imx/gpc.c
@@ -417,6 +417,11 @@ clk_err:
 	return ret;
 }
 
+static void imx_gpc_unregister_domain(void *pd_pdev)
+{
+	platform_device_unregister(pd_pdev);
+}
+
 static int imx_gpc_probe(struct platform_device *pdev)
 {
 	const struct imx_gpc_dt_data *of_id_data = device_get_match_data(&pdev->dev);
@@ -512,6 +517,12 @@ static int imx_gpc_probe(struct platform_device *pdev)
 				platform_device_put(pd_pdev);
 				return ret;
 			}
+
+			ret = devm_add_action_or_reset(&pdev->dev,
+						       imx_gpc_unregister_domain,
+						       pd_pdev);
+			if (ret)
+				return ret;
 		}
 	}
 
-- 
2.56.1

