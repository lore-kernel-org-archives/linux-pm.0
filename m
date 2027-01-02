Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798898745;
	b=DNt7PSkEXF+JmlFzPKqU0E3+RdPPnjqJ6wmdZ/nQ6Yi0zzfWkpBCqInszlsadPQtJzfO
	 0UB4HH5HHe0TpPmkQnrP8W5Miek5EjffrlNKWvioyd3sY1j+gTRmF2okWIdt4Qfy87q95
	 8SyyQWvV3GqilxiWdHFupN985laKw2AzYX1wAP28ayeSavNAmb24aP5pLWLqrWht5vH+6
	 LJ2EylAbtExPDvyeEr1OgGBzKnOfqPJ0xacc0iANYm9SDptb2OgIRdF5ibJzxoUuIyIkV
	 JsUawTEhzx/jygnePsno57PVw/np0GnjQFA+Se0TqhZ0aMRrwMVfDlbY0GRdsBYDnJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798898745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iznORQnPh0l896eMOyHL5zzVDDxHPwKyq3qm16tzgNQ=;
	b=vvix/65E6SN8u2mCFpJ6dgHMsCVGEqw+ZswUuYU8aUPPqVRTy16j++eBhSrseRs/AJMU
	 a4MwiG8IIrSPhRuK+ORh12tYRjUSzJx4fkU5ye9E2KH6kTOAVNdMkjzsR4smrmGR7GIGW
	 g9s2fsVwfGxduaPEUVSINZoXR9HhSLbA24CcPqYOB+m1hpfTm8y6KUr/682hqx3dw0Q/S
	 HhsqQSZ5dJHXrX2YMeAOY3qDvnaft+pHftLo/O5ZKQKxbtyEMEOGcHCDNAJHJR3csxbjj
	 Rlj0k9c4aYELPKZH/XvI6T46NkMkMCRu3xTytz1NQ5KMgLv9kw7Nw/1N/JPzjnwM4sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzYWrm1P;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F2E606A686
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 14:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01F2E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzYWrm1P
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f79ad9e321so62567695ad.1
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 06:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798898744; x=1799503544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iznORQnPh0l896eMOyHL5zzVDDxHPwKyq3qm16tzgNQ=;
        b=FzYWrm1PfuqRQ2CE9MtRDbRHYwo3wAokHrI1z1j1qPnhuCCETxSL6A455e+AxMq+jq
         jqu3P2/ixhCv8Cz8GQpXo6fVQMkDkJ9H+7jQJISy/Km21QtomEiQLfdWqtOkhr7OnH0o
         eYgA1jRuX1EfopIuC956tlQ+Eoy46s1I06ODDYJCUdIRCi8VF3fr5tNfIbo8Mq82UWxp
         HhNwSWRCGl+iSKR5YytxKB28J7lj3neQGB6RXMhXXdRvXAMyQIy8MeWiFlJfOWhWWad/
         EZlHbtrC96Wdb1N0H+65PsnGklgAte+z9huQmz/nkwlKfGU1SHivjdvuRtuCw+fhYMA8
         +WEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798898744; x=1799503544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iznORQnPh0l896eMOyHL5zzVDDxHPwKyq3qm16tzgNQ=;
        b=jRJPYdhIMYtYPJIXVJH9Bxu5C5WpEWmq2nyaECKoElo13NXrYEy/5J9zpsZr9XXlgF
         HZHUMXyZltB+vITdJ0tLp3nUKkxCWpC2aU9vyerCVL4XqJ94+7neNzSvxTM0lm2aJPN7
         Q7HTAd/Ro5NO7M7l7XLQbegVoZddAxehFt6lBesXEGvJeJSSN4TUL91TfMIeuc0jUZ9B
         wugNcpA0+uxK5SLrEgzjcNPH/zYmh2Fe07e3z8dXdRv+8FSsizC2LiQ38J7n93nAI/3X
         CVzhaTpAzxw2dWYgLpXrjLVYE9rlKXdppBA3unXIDBDRjKXsb6uaD20VEOvivqiolURO
         CR6w==
X-Forwarded-Encrypted: i=1; AL+hErEslWVPbjhJbWJzINeeS6WXFDKXQRG8ArS9BM5po4T4A7bbpn8Q8chPsJsfFk5h11tiJLbVUi7oPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGxyDcbe9RiqTmvwGaOyD3wXoDIw41MiaYGQCNyGasXiZHZlEKf
	wcLlbYn9o304c3m4TcmSAkmz8Xnig/z0Lu1nA+SPESHs8Xr0DS0ldI7r
X-Gm-Gg: AZFdTZeU4pKLCtLm2+R3VnsxsN7oYmeC3w6vR6gRY1Yh16p/+ejJfg7thKIjERd2hob
	UMSQM030l8lnCEYj8uJeMpOFRnQHAnCWeEjVR7pz+LTHYiNf9hnDhuo9Rd/5RTuZJ6/b+lzUrRM
	yIxGxcxfAN6KP7WG71dLPrU5B4H6aiNYI9/mlLzPRTkvmq1qeiZ+k/Fqvr27zC7F7952ihY9+lJ
	EuhFoSwnaG0Y+mmwKa/RlOklMhKcOcaGjJRqnQ0q+rongGfg8w/AvsV63CVQphgQb6u444ElVQx
	uix0L7s/LXlXnMHNgDx2pMeW7sNu8Fwf2QkbdJ0pwbMwnFbTZL+RUO5y3hSSSJhHkVU9xj05Co7
	4YVYEewm0HtHiHyIwl89kVN5bFpoKvOM95Fp5U68DsettcHzEOV59iNzot7byghcjCvtk9VRAZj
	69nzOh/WiRtc20AyLoY9vMERXtElu6NX1JUw9PdGT4pcax8Fw2jO3IjUo1idwCa2Qf8Voj6aOpv
	L1zknSpMAE0GQztWGMYc5ioAJJ5YeGcL9ZZm6YZTeLuNjeMYVcmEu03mNp4i26f5uSH83/eeIrz
	rETnehc//BJndFfv6IqIEOuvdoz/F6XpHEF1OWwZ+sHBqi1zzkyNblAPUdY8Bkk7vL3YDa7gfWM
	8KipxRNK065eHqaInE/gVQ+ut+EB2rSU8boRREPbLeRg2DO/V
X-Received: by 2002:a17:902:fc86:b0:2cc:6018:f030 with SMTP id d9443c01a7336-2f77210e8f7mr278465355ad.14.1798898744403;
        Sat, 02 Jan 2027 06:05:44 -0800 (PST)
Received: from acemagic-m1.lan ([2401:7400:c804:b668:6336:cbd8:5c5c:5bf9])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm289341205ad.19.2027.01.02.06.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:05:44 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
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
Subject: [PATCH v2 4/7] reset: bcmbca-pmb: Add BCM47622 support
Date: Sat,  2 Jan 2027 22:03:59 +0800
Message-ID: <20270102140417.1204477-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102140417.1204477-1-hjf3108@gmail.com>
References: <20270102140417.1204477-1-hjf3108@gmail.com>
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

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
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
2.98.0

