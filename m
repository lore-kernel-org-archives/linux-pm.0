Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097650;
	b=kUatGcsesvYxLaajxN447FXld8cgVtmhyTRha30lWZUgk8HBF/g9cP9knFtLGoMmWRJV
	 2XMSTrLjPMd6HanV1j8JeOd++Y0xi8ZBZ4qLW0EGnWCdpw7qLhQOw1bZdgukCuowPGSz0
	 IXbg0plmCtmJII7tpSWcKIr60Lx++gC1gRtcIFGKC0rIguG/sCLvioxszEPr0jAEUSDJl
	 QvwmWgAlb8uacqb/RZzg9lSHG6nYernj/dt3zqYizafQ29LRvKmA3gjTajpNaMYKHenzi
	 etH135K1Vhh1BTiWGLOtSsMiJUSha2d8fpwH1VvH1jSXElCRdaTnCl3HRd+aHDSWIQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
	b=rbivzghUwoTi89ad9ICj7PBIkfaG+4MFr7cC0YYzGdnboEbEmsNF47FtDM1iWzU2wnxG
	 WUgZuqBG4LF3tqnvUAFF8jUQLxQGP+DtzGTbyY2owJth1YmNJULbK0pZFP0a2AbU9gVWi
	 iQBJ2LxH8Jw7G8+IM94mUbsGKqUKx7kTfc3S35po+Nw2Ycv9KbyrVOmjbGkBiYipNFkTL
	 3qFRlrjkWm5DPFx2G+5zvEokCmQbi472r1swY5oly870KS51D2Z8a6tB3ZPccvbPar8zO
	 d2b3kghHodsBV9oLi5eH6xERMAbGOuEht562D1xQO0v/uV0pCih91hhF0bxik2fxOEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kf6VjN0e;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E72A9606A327
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 07:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E72A9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kf6VjN0e
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a456f1491so30546eec.1
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 23:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798097649; x=1798702449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
        b=Kf6VjN0eXa11n+P2WOLx400y0qlU1wbHvo/ZMkZe66jfqRXOJbqC5xBOfh//PVgu4s
         CO7WMUT+RZZfxG2zHFZ1weHVCDGFO10+ZjuBgJmHv9knW6bX9Hi/eN5gX+Oe4p46bFbb
         KcotzJ4tLpCFAtXuSZpV1lJflKGSIqsXwBpudo8moJFAy6Xa1TGlrEsy99uGcct1SRuL
         dVKjIlZ0Su3sbtHmanFCqPpklhIhAnpjhg24XY8oi0gd3Om5PLhomxZg4k0sEqtlwTO0
         yLDil6q1eMzF7FJg//j55TXMJYhPJDdskK222q9HbkGTGd9dH6pWm4eJTWQHx9Nci+2E
         tbsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097649; x=1798702449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jm8Xsm5aaejMVQIm/GDiEuBEx6jZ5ISs8mzlBB911w4=;
        b=h+MaLww6k78l3cw/JdtRljYCU6EQSLMgxdmnhYdwNckitJJzmtDOu+xZ8yiiwaQESX
         ZWOzbpE5JLYg7GAJG4i5si+jEAsNx7tE1IFynybfHlha7WUTk0BbhTreSutipNCbzbaW
         VD0D26gnKyfsOHY2a0btcOIwvy5LksmBHTMaeXQ9ijlt1fVVajTqJBdxZWEcPWmNAPLn
         4MFl7YRTC46OInSLSb+7WlONtuoNufoS05LD1KDHxHj3vCIgEcSF0KCKiC580IrFOvVU
         ESF/otVWh++/7pZBGmcNVJ8lZoSs9rM7TjpqvsCOVKjRkYcfHoCurQZz7GL1ERiUvmiZ
         xyVA==
X-Forwarded-Encrypted: i=1; AL+hErH1iTIzfebacy6ENgS3IFix9/XqdS76pPvXSHm7iRDzZ58OqAYDOo3idTMLWfQOVntYHdwfgsF4YA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFn1yvHVz1SiKk+vsq67tP/FcMYzLIVgLL5ifbfdf5DJJL/0Kz+
	AoBtypysVWgJgORr1RW20Pts14VQsiym5epXuXNkDkxt8N3hbcRMlD5T
X-Gm-Gg: AZFdTZfXw+jFFHDL9SXrafWwo7Q8Z/7iYTt2JHG0LhDx+UD8FU0PHkQLFDGlx6cT4tn
	L6s6aBeQVIMbE5Ks1mai4k0aLH69ly67a/zY6GvfF6cq+89p+PiuPpmDtgx9dVjJrX2AsCYsb9E
	BNAJ9uyrFVd0DRECDAq1npx0F77JfegsK2V2pQQ31PHXV9f3RRVoJAN6Z3dTQucHPRnVvYgv5Gv
	MbUdb+VFUJSrxxC9vUPTCWmsyLybXeIULkfK9W0iZx0ZeinRKibSQ2SExdXDslY37KDBodM/l8M
	GnpbgWn6PWVbenIHHcm9jGjSOKcPbD5Ca6zZoi7PrGQQp0fDPZrqglDjEPvgXzunu/1QreNdX/1
	tK5/ugYVY2rauJwPoO7oAtdbvnrX/Vo2OlrXJ16TPS8+EkrC9bnt9DDvyw67MyniHKi9kVn4kxa
	QdPEMQAw2WpAMUrVdRL2RwgYIQUvMeYR7hJPd9EY485gdQAGVOQAwNAGvCBTZ4ArsU6P1u0llFC
	7Rz8kZ2qyOne9/gFW+Ptn2z12FG/8Tvr9Se5iTNcHBdzx+ye+S/a3N7MtF1RqcZn89VaHKoOexQ
	Fjm/nx2LUNCGA9KYoOc/xuvBKuVb/JPhBbbzXbU/aSPswcOY0ftthWjhgaAbXtldvDHLMIA42Zg
	Ligvs6mSJUMyTSLPvXKsE5BInWsAmb6MwwtDJ0YNo9DvkRwhEblC15+tOxogPjNj48w==
X-Received: by 2002:a05:7300:7241:b0:38a:cc6b:bb94 with SMTP id 5a478bee46e88-38b18205e4emr10537789eec.6.1798097648923;
        Wed, 23 Dec 2026 23:34:08 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm1348958eec.27.2026.12.23.23.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:34:08 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [PATCH 4/7] reset: bcmbca-pmb: Add BCM47622 support
Date: Thu, 24 Dec 2026 15:32:56 +0800
Message-ID: <20261224073316.285601-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224073316.285601-1-hjf3108@gmail.com>
References: <20261224073316.285601-1-hjf3108@gmail.com>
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

Add the PVTMON acquisition reset of the BCM47622.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/reset/reset-bcmbca-pmb.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/reset/reset-bcmbca-pmb.c b/drivers/reset/reset-bcmbca-pmb.c
index 80159b92de88..c5f64d88e03b 100644
--- a/drivers/reset/reset-bcmbca-pmb.c
+++ b/drivers/reset/reset-bcmbca-pmb.c
@@ -16,6 +16,7 @@
 #include <linux/reset-controller.h>
 #include <linux/string_choices.h>
 
+#include <dt-bindings/reset/brcm,bcm47622-pmb.h>
 #include <dt-bindings/reset/brcm,bcm6846-pmb.h>
 
 struct bcmbca_pmb_reset_block {
@@ -110,6 +111,28 @@ static const struct bcmbca_pmb_reset_variant bcm6846_pmb_variant = {
 	.num_groups = ARRAY_SIZE(bcm6846_pmb_reset_groups),
 };
 
+static const struct bcmbca_pmb_reset_block bcm47622_pvtmon_reset = {
+	.bus = 0,
+	.device = 2,
+	.offset = 17,
+	.mask = BIT(0),
+	.deassert_value = BIT(0),
+};
+
+static const struct bcmbca_pmb_reset_group bcm47622_pmb_reset_groups[] = {
+	[BCM47622_RESET_PVTMON] = {
+		.name = "PVTMON",
+		.blocks = &bcm47622_pvtmon_reset,
+		.num_blocks = 1,
+		.assert_hold_us = 1000,
+	},
+};
+
+static const struct bcmbca_pmb_reset_variant bcm47622_pmb_variant = {
+	.groups = bcm47622_pmb_reset_groups,
+	.num_groups = ARRAY_SIZE(bcm47622_pmb_reset_groups),
+};
+
 /* Best effort: never restart a partially reset group. */
 static void bcmbca_pmb_reset_cleanup(struct bcmbca_pmb_reset *rst,
 				     const struct bcmbca_pmb_reset_group *group)
@@ -208,6 +231,7 @@ static int bcmbca_pmb_reset_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id bcmbca_pmb_reset_of_match[] = {
+	{ .compatible = "brcm,bcm47622-pmb-reset", .data = &bcm47622_pmb_variant },
 	{ .compatible = "brcm,bcm6846-pmb-reset", .data = &bcm6846_pmb_variant },
 	{ }
 };
-- 
2.53.0

