Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540148;
	b=r356Hm8X6UEODvBK6thjcNLsVwKRsFazGTzdnq/lpJtwHdvv2h80ivA//+wiymEDTEBF
	 2PoRYF+uVWOXKfmBghoLDfSe9U7BvgXPFLdQ0z8+XgmtlK3u2eckyCcEm8cm/yfbJaKqn
	 6avbwxI+8Hr9S5JQRE+GESugVTasE1COIHN4QL/NCZa6xOuFCxwxXTirPd24eKUmUonrR
	 sJrz507+uiQsWMSInNVJVUDHGXCju/9Q69tsci10jGqrMXP9xCUm/zZikZIvNOA32xXd9
	 BLKU5kQB/+dkSs25TYRaDyM5doz4+XewNdRoIqLbGyCna8tbgEoANj0/1DzfCShmY3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K77K8U7mOH1FpapCx/0cxbTAkMJfAdv/amyqxLX0tJk=;
	b=nSoYgmtcxdkSjL8rHozk0ORIngmEOok+NclTKUYDnzmfH4i2PF9a+8vmYy4aFOIkNStj
	 XZ/lRW67a7ZYxrwzW3l067H654mbOTQ9DSeVTaP8KGmcNknNOycfUDUlP96TYXpmEF4dc
	 EeU+96eE0lYwTZoRkZc+na7bGS7iYlBgi2GhUQKEtEPQw3KZo2Qt+q8t8l4X1JA1ooQ9E
	 jBS5xpZkfulodgVHI/TcQ2crMqrp8BWPTDvfN4bovotdBRyxA1P/0uL3niHlgH4X2mMDz
	 ZQipT0/Exd++BNa/SeXnzbN/2/g2eNE4MaHPog7eyB4WM4XfxPqy+Ncsr9J+JRxCv0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5SuCK5i;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C599606A68A
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 20:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C599606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5SuCK5i
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c71ef500aso89638885a.2
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 12:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540147; x=1798144947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K77K8U7mOH1FpapCx/0cxbTAkMJfAdv/amyqxLX0tJk=;
        b=Q5SuCK5irrGRpT13FZ49g7fuSrfWd0rb4cxDx7Y6gIvGQ5v7Fvk+w4OPQIloJPmmCr
         6MOyI7iZ1wNnbmsNVlGImkrMC5Papshr5ErVeYzcmTmLi5pNgS7iucGj2si6eCk6pGM9
         opquO555k0z2bNaxtz429DnCckn9j+Bzd3NflnxbZSqUQ2TXnjTa56R7s86AvKzhnENO
         YirH7ZfQKVy4xCIJAEipiUDxb2f0RqYLUhyA/3+vZfMepmJLFGCMGTaEZiQGdl6SgP5L
         fFybMQpbx40fOMfUAzTO+B8ymPwG9FByg7h12dacXKob9h3ZxRNzFwVEjMl3IXLgNOpJ
         uq6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540147; x=1798144947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K77K8U7mOH1FpapCx/0cxbTAkMJfAdv/amyqxLX0tJk=;
        b=jJy642Xxjit116Nc7zIUDKPKFV1ai5aeySciMF0lkM+1dVylOm7aKtZwr2/E7A8QzS
         xPV6AG40LxbcwepCfRxkDj3x6PiTbHOQhs2DJr2BHWBf58xGMDQi6M3rsRLrN97cr16c
         1wWisQO/LXlVYhnli6i1ELP5w2N1ggp8cz/2r4IJ6lvrZu62EHGsd6ilAiWRx8OapGKj
         LjOBrzawwK4UbsdlfsIWJeBtAK09H7zqE8GdwyCugyP9dX+jzwEm6dcgOa1d9Jq9s/aH
         XuICG4r/BKaHC2KxKHizJhIoc5OL4yIcS56drovNvVwDlusqD+/24bXASh56pcC9lyro
         FP7A==
X-Forwarded-Encrypted: i=1; AL+hErHnVrznq1YlFLjRwPJsR/uvQ7PydvHp02YOqFCx0b+cpWiXqVmYUWSiaoQsAHQ4KROL0DN0+Ucdpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMP1SJCLvwz4ZpCuEIfkzIRcRDLsUNo7aM8lBHXrahCIFXllf7
	pozQG6zFJ06mecf7aFFVjMgrFoFyELJjsPiLH5brdfr/dhvB60Q9LqDX
X-Gm-Gg: AZFdTZf11f3ekk1paYm1q4tPyCdlW8l8+ckw8tDIKvZonaARsmX2uPKIkpJEMpTHCcp
	0vj6oG8vAsj78GleO8pqR4gpxw+mr55BiIm84WeAmbadqYQloVhCPXJIN2bm51+PjWUdfb5uMDY
	uhjsn0BTX8+CB1ZGbO0Q0C3/uB9IwVD9v4udJXha0iAs7+Bld6UABBZnmTSY65qicyghwPOzSZA
	VI07odYIzxp8rfS6iTbHoqwTsKtD3IkjDj+lXVGO9U8i3MGnX7QH8TCqVTzYvdK7AdclLQnueJI
	mqI3XgUZNMBP+jsa/lAD1pWDw8sdu0zcCM4B0zoSZvInOeiMbj23Hd4TbIvPaPfpWQExmSN6hQz
	DX9ddFoag4zdSGgvXEgtD7JyQja+xCAC5pTB79I0+06Iy43oJx1LeZqtGfyPmXRIusTxcp9iIGK
	O8kN+Lowtx3syLWRQp7P5F9q1XH2/a2NYuv9463KN306SlVCseSMx3XK2w2dLotlGA3MfbV422d
	0djFv09OGpy8gckRYEQJuUKODsorp+ajQVtbrduTxKCKseO16tp/XIfMJ+tDSwDqx5mwKO14O9L
	nEsQRtoEimuIm+5P8CyBJ+2+h1XwlpgBCL1P9Mn71BF546e1+knDHtR6x4BsDQWgdiTYT0Ztgoo
	tHEWGsDqn01ixJtIOR6XjjXtX99idvTnjaAmLVZIxRm8lBhYP20Sut+vvUUJI5upuG1wdQy3og6
	69zG2u5KtGTnBzAaINf6RhmGaNK24YKFMqwB7ADXmMbxsMfK3fvhDtddFkGFxnPeakXR6srHyAG
	ZjQg5ZTgQDN1sPqXrBa1Z5aBu9bT0FeZIPSaE5jV0mYV/qbu8Ydz6m632Vv770hHpr96go+6v37
	CNE/CCDKpzk=
X-Received: by 2002:a05:620a:410f:b0:94c:99b8:1d4d with SMTP id af79cd13be357-94f11149d39mr591029085a.14.1797540147049;
        Thu, 17 Dec 2026 12:42:27 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5051:1300:ccc9:a930:d3d0:1d4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm448055785a.39.2026.12.17.12.42.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:42:26 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Herman van Hazendonk <github.com@herrie.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] clk: qcom: gdsc: Use devm_pm_genpd_init()
Date: Thu, 17 Dec 2026 15:42:23 -0500
Message-ID: <20261217204223.54227-3-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217204223.54227-1-jesse.casco@gmail.com>
References: <20261217204223.54227-1-jesse.casco@gmail.com>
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

If gdsc_register() fails, the power domains it has already initialized stay
registered with genpd, while devres frees the regmap they use.
gdsc_unregister() does not help, as it only runs after gdsc_register() has
succeeded.

Use devm_pm_genpd_init() to remove the domains both on probe failure and on
unbind. gdsc_unregister() still runs before that, so it only has to remove
the provider and the subdomain links.

Also remove the links when adding the provider fails, as genpd does not
remove a domain that still has subdomains.

Fixes: 45dd0e55317c ("clk: qcom: Add support for GDSCs")
Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
---
 drivers/clk/qcom/gdsc.c | 27 ++++++++++-----------------
 1 file changed, 10 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/qcom/gdsc.c b/drivers/clk/qcom/gdsc.c
index be9c14eb7..7ccf6fc6f 100644
--- a/drivers/clk/qcom/gdsc.c
+++ b/drivers/clk/qcom/gdsc.c
@@ -426,7 +426,7 @@ static bool gdsc_get_hwmode(struct generic_pm_domain *domain, struct device *dev
 	return !!(val & HW_CONTROL_MASK);
 }
 
-static int gdsc_init(struct gdsc *sc)
+static int gdsc_init(struct device *dev, struct gdsc *sc)
 {
 	u32 mask, val;
 	int on, ret;
@@ -522,7 +522,7 @@ static int gdsc_init(struct gdsc *sc)
 		sc->pd.get_hwmode_dev = gdsc_get_hwmode;
 	}
 
-	ret = pm_genpd_init(&sc->pd, NULL, !on);
+	ret = devm_pm_genpd_init(dev, &sc->pd, NULL, !on);
 	if (ret)
 		goto err_disable_supply;
 
@@ -645,7 +645,7 @@ int gdsc_register(struct gdsc_desc *desc,
 			continue;
 		scs[i]->regmap = regmap;
 		scs[i]->rcdev = rcdev;
-		ret = gdsc_init(scs[i]);
+		ret = gdsc_init(dev, scs[i]);
 		if (ret)
 			return ret;
 		data->domains[i] = &scs[i]->pd;
@@ -666,7 +666,11 @@ int gdsc_register(struct gdsc_desc *desc,
 			goto err_pm_subdomain_remove;
 	}
 
-	return of_genpd_add_provider_onecell(dev->of_node, data);
+	ret = of_genpd_add_provider_onecell(dev->of_node, data);
+	if (ret)
+		goto err_pm_subdomain_remove;
+
+	return 0;
 
 err_pm_subdomain_remove:
 	gdsc_pm_subdomain_remove(desc, i);
@@ -676,19 +680,8 @@ err_pm_subdomain_remove:
 
 void gdsc_unregister(struct gdsc_desc *desc)
 {
-	struct device *dev = desc->dev;
-	struct gdsc **scs = desc->scs;
-	size_t num = desc->num;
-	int i;
-
-	of_genpd_del_provider(dev->of_node);
-	gdsc_pm_subdomain_remove(desc, num);
-
-	for (i = 0; i < num; i++) {
-		if (!scs[i])
-			continue;
-		pm_genpd_remove(&scs[i]->pd);
-	}
+	of_genpd_del_provider(desc->dev->of_node);
+	gdsc_pm_subdomain_remove(desc, desc->num);
 }
 
 /*
-- 
2.56.0

