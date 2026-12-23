Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006658;
	b=kXuLkaGVXPuIW4SM71v5zHgLuz+nCksFnlRcQzsFpLPoysC+xik4SGZFVTsH5vRgFW0U
	 tNVzPcm7FbraoqONzLvGSQRC+vQXnNKpZ7uwTriqoHmLzsmG9h2p6VpfOUuPboxT/kKRW
	 ao9dI/pSwjxxsp84szn+31RmhZJpTDie+CTvG+ZuEmrWYcWur4jaLZA5Psh7H6exOnJrx
	 wQPDjISXtRJm3IG2Ka2qPcqUPFzT2OhI3KaYfAFFe8G8KzSijewBrWrQe6AWu6ucfrv+M
	 f5gaMu8FNUsR9NEQDEArh7PgUmXpe8SstS6vUvoh79CclHsIvQuo5foIQiBnQXrqXSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EDTs9iMk1hghc5eOvgMA/rZNVTqwgsclVLAzSvb+b8E=;
	b=lHtmr+Z+VKBH3LcWK+A1jL+iGWwJirpZtxrk68jkoubhwphfKoTV3tWjIzxs8GuTfrCx
	 1HsFtJDPGFYARc/NsWbqNPeTw6lu06J+OAkk8nie54g3Xqdzl3GKIhXdgNKyy5NlWwfqK
	 CmGi+OMYTqtkeNg3Q+lYkQcK+bcT9OIR0ZjKaAv3QjSKzSUNPg97Hi7PQDW21jBqOztJK
	 jfoOrGiXa0w/GeYtM3Kjgv6z/qeljCBpGrh2PNG6lc7kg+qt7TDZBzOMadRORaB6NnoQw
	 NUXuPgA4JC+m7uXryN2Q/VCdfuQTrwYXenbZ9B2lhawgOM3Jr/8xTrtT706PKA8N1KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owyFxDS1;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1CB8606A689
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 06:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1CB8606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owyFxDS1
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-50a68a295c2so1009142fac.1
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 22:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798006656; x=1798611456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDTs9iMk1hghc5eOvgMA/rZNVTqwgsclVLAzSvb+b8E=;
        b=owyFxDS19pNl9iCCNxmkL7OzbvigyBgXpuqU5q3+Ii32ka/d9xV109XFeto4yyMIVg
         t7a0QQ14zLa39/iYRxkietEHGmeccATgaBVOAOLwUBn6dQaaL6qgzTC7tGAgNcIh//RR
         bkaZ1H6cWfSYOFrqwqoxE8x/8zMoDUyQ450DsF+f/s6o0ELooWCm4Xu35MNkEv6Uf2H+
         xXstRqW+gCmzZ8dL6DJ3sHInVN82MJCSk0ZPLyZl4SATNouEKgI0T/RXGJ/40aDtYM6g
         n11XFCWaNsklfYuGV6XPZVdJku33csxCwvcdVTHxlI6iO8KL89vbH+HkmHpwaCGy7Ofu
         EQ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798006656; x=1798611456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EDTs9iMk1hghc5eOvgMA/rZNVTqwgsclVLAzSvb+b8E=;
        b=ptoQ4aI90rTXKAfwnj4CVIMjDIEmbDWUbh2T28Fdn3GcKMrTPQdxBVuMC70RTea5Zt
         PEoCKX+c2pi3cVn07AKAc0AdVhEHfYmo4rwipRl8TpuzaG2TPPjH+A7xf3s2w+4eFUzG
         UXmbpIzJcyVNWKRCIq2/Obr0G1tlhyINZhoLtjjhHVLxbGBg24o0/FuIdm054Yc/jfhs
         fdKoDu+DBXy4q8mkrYJAUpQesKdJu+pgdoCRs7Jzt1Zwdvx3GaIMeGZz+c4UFYUHT7Ye
         MfaCLKpjpCDPW7pj8vZqMbOC3nJAltdak6HhP+grgVa8M96iVgJ5//y2Z7hLJc4DAbU9
         FzeA==
X-Forwarded-Encrypted: i=1; AL+hErHCzAkVzznN3+CXP0svMEwVj4/EHJrOCxGCa/g7mzexFN9+QjpC9BJFrVSaxAbejkH2aenIJ9pnDQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGl0Aqm9lXiQ7wMgWeegzPJrGl+o/mvUPpBoEMCasRZ7YqI41WF
	j39BvZqocTGcdJpLyAC6480LRMUj/V9WrHNzytXORY6fkxjX6p0DKEFw
X-Gm-Gg: AZFdTZcyvMP1j6XQsuTWQqLy3u2EwtQyzXOsxoyAnprlYbvxAJwKBhxk1vd+mGidm2H
	jFv7pUwDK/ZnXcV02NxctoGX4O3aAQMMk03exZEA0d8llEF3NexT30g3FaN4keDuKrcI2hJ7zph
	gQbLZFBDNbC47SOTR3Hu6H5iiCxTPKr+ErVERBFJD6Je2T9ravpUuEkJZ3iG/h7gauqngnZbkkB
	gM6b9IU/N8Ugdcd/eGy3VZsXBl/g6dwP3x3BEjuvj2zww0k3qlFZMnaLE8m18ZgZZN+Z1qRlfFS
	361zcQehQmFkRD+uuh9N/X4QA+X5O9jd8EZsHUCf84Hq3qgLAPN9tMb782v32LX9OrS0wmsWm5Z
	abRkJV8pq0UDsSFDQqLWcko0dhqFSLk4N+vWkFhlf/0a85KIuEMhwAX8MpfC97AFm/zfYbdruxn
	Y5bzpkcClsAvPmYGmLRZKmppH5GOLIbYiPTKk1d19a8tzuMjAF0F8j0pZinfrgokHDVy0l3CMEo
	jXhI8u7H31QBP8DoNFpSH9yq7txW0B3MKj7Kh7r+grXktzuIY51JOAOgIbgCXEjJ0zZgh4ZTJiX
	3KVQDdet9SdeUJsXgpcW740gZAvcmCRuvJ3gWj5iaxGVoFtfLS7U3cAmP3RF7RD1UbHBPdp5YEC
	UlEIqq91+tNtB9XGp1Z96G5rfxY0LJ/Ma4EdEfJZztr7Ia+8LDJSCKs0DrZJCYPqPbjsiKlqWS8
	zD8DQZwalJhVL9
X-Received: by 2002:a05:6870:160a:b0:4ad:827b:dcf5 with SMTP id 586e51a60fabf-51a76637b90mr3999080fac.10.1798006656558;
        Tue, 22 Dec 2026 22:17:36 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120b71c487sm11282617fac.15.2026.12.22.22.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:17:35 -0800 (PST)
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
Subject: [PATCH 2/2] pmdomain: imx: gpcv2: Unregister the domain devices on errors
Date: Wed, 23 Dec 2026 06:15:35 +0000
Message-ID: <20261223061723.2810326-6-oss.patchbox@gmail.com>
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

imx_gpcv2_probe() adds a platform device for each child of the pgc node.
When a later child fails, the devices that were already added stay
registered and keep using the regmap that devm frees after the failed
probe. Unregister them with a devm action.

Fixes: 03aa12629fc4 ("soc: imx: Add GPCv2 power gating driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/pmdomain/imx/gpcv2.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pmdomain/imx/gpcv2.c b/drivers/pmdomain/imx/gpcv2.c
index f3b805fb11d6..b46074883ce7 100644
--- a/drivers/pmdomain/imx/gpcv2.c
+++ b/drivers/pmdomain/imx/gpcv2.c
@@ -1506,6 +1506,11 @@ static struct platform_driver imx_pgc_domain_driver = {
 };
 builtin_platform_driver(imx_pgc_domain_driver)
 
+static void imx_gpcv2_unregister_domain(void *pd_pdev)
+{
+	platform_device_unregister(pd_pdev);
+}
+
 static int imx_gpcv2_probe(struct platform_device *pdev)
 {
 	const struct imx_pgc_domain_data *domain_data =
@@ -1593,6 +1598,11 @@ static int imx_gpcv2_probe(struct platform_device *pdev)
 			platform_device_put(pd_pdev);
 			return ret;
 		}
+
+		ret = devm_add_action_or_reset(dev, imx_gpcv2_unregister_domain,
+					       pd_pdev);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
-- 
2.56.1

