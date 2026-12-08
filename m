Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742147;
	b=mpVPQEVPMAvfK8QnD3L7VkLwMF+cWEecDLSQibbE4aPqRDE3ZnwGINihpUhOcUIuHyfB
	 SzklA0a22NUxRDGHccBmZEqbWwQ4kHURrE14oepd52njbu7sxnQtPUiaURULBB8CZ7lA3
	 21KyzQpXaoLAvPSor6+ND4JUtT54AWKhg9XJq/KkYJJvZfjqczxAAb0B4cadenf3KuAmT
	 bQWhvFZL3f/eGbEftoWqlW/lK3tdsTLNTT2tf7MH7RqQOpPs2+PZp9BTk3bRIt4pIzP/m
	 Bc/XMvsfG3O8+8nY9p+vGa7P5MAQK4VrIZt1kuVfA/2djAdpHMy9sWpx+TOyAZ+n9KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqQ5LJaIt83O2fHnqlFjd8zjSL3eNgM4XbEux3UM9wg=;
	b=az69fwXuuXoWMj6yA0q1ubOjbTge13l0PAo3qhoT3HfGALV6m7iuOAJsCX30SYk2H3Ph
	 nnCCCVb+V4hwZkB7xDq26LVaz+J9UuRF1Hsfp/42qSPK4VIxxHFFqooLJAcKYmdTR27u8
	 1+9z1o74IYOAAZGRFpgJz9RJNFKZl6aFwieDSs6kFXYgNv5EMcgQ5+rBBLyhUVsgc1N69
	 bf5gUvC9MbRiZgS1ImV6dXxwO0wzO3yPvo+uZLAJlgWt/Ce+bELsZzBuhOYk+P9SITRQS
	 B13NJ/PpygshwXshuhmu0w8lnBbGOlMihzU2wORbqLyeBEIi8tRYQnv83FYXiXJ6XEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="psB/WIe3";
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C039606A680
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 15:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C039606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=psB/WIe3
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e060f22dc2so1578719b3a.0
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 07:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742147; x=1797346947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqQ5LJaIt83O2fHnqlFjd8zjSL3eNgM4XbEux3UM9wg=;
        b=psB/WIe3QQ8Xusz17vkUdr89JpwjweyEFWKAaqUueZoFaOVOwHU9SXaRrL9vZm4aEF
         dCmvEA9KV44aSgAdpky1M/28jgTdnCD9Cku3qrPXShH4L65IpOG75fBd4ffY2wM8OlsQ
         iq++Puci/vOvq1ryKsuAzH/d96njUSTEX328X1hz1zlB9wufn/6JZKc/9ZMq1zecda0w
         wgbEWtFqoHvcEYhshNFJ+73tJFFGVmmbPPsFzL11Et0x2m9YG8nA+xZgKopLZVfROwpa
         tOgEhhWDIOo5rRsq7e9vf2wpeaYJN+fu5S1uJhL1wzMGaTucbpIXgi2q6OtLTqfg/mP9
         /sQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742147; x=1797346947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqQ5LJaIt83O2fHnqlFjd8zjSL3eNgM4XbEux3UM9wg=;
        b=MERx2Ns6iQIFjPqc5f0z6uMX/fweEZ1tnEoJenFqMJARwymTa8MwReKLjPSQSwZamC
         Gi+vMY1/A1nmUS3LmQ2/Wpzu4VD7bd4ttUg4lXfWHqz3o5LjVvjdEQr+fn1s6fjsVo7S
         m6sp/YTzdmuYoQu6YliVEbNGlaG0OvMJG1jrdFQ61jx9M+mJvuMH0qpf1LjU8AF7hL2z
         wzu9MdgwXZKTqx9B9k3dqmOUsnWBCRLQ0ZiQ/EugN7+IDYd6rjOInHlZnVEd2+OnTN7q
         FLzRDcmBsfbk09K68Ja+M9omYu4BBFncny1sC12xHhBUF/qW4E7CpBALO1TPjw6TbItX
         Hvlw==
X-Forwarded-Encrypted: i=1; AL+hErFWSi9ixVvDLxrDpxkuCt3CjgyJojAozxPE7uj+XOKl+XWL+XIpXsKkQIHLe58UC1FIRAKSJPBfyg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEz7pkWLrAPXoPEGmYEe/gEVXqDiyqq2dYCOf3S1cwBtO7PwebK
	Ofx884GWKc1gXPsR+AC3EegKtLbH6hY1bhcYRG+IjQ/1RiMLvagdU4FrVQJccg==
X-Gm-Gg: AZFdTZfgSkHQbFfeMEHVuIcwmShVDhRd1/XnjXrZ1EsH7+SthzMOUtaZE3s3KH4lvgA
	4hrRX6t76VyLJpS6A70eY4zkjdJ8ihRZK2xq+X3sCWDICENe5BNWjh5tAa+HjUKbgdbR+YFxYSS
	0rGWwfl/XVikE9jTVT5utc958vhYYFPzWR6uJf/TAz9Mc4QMUH9smonMIVsym0bZmHpZD5nYQvE
	TCb3/RKliuJHvCr563iSZFgergL2aXoyix1s++1Oa+tPi1U9gNn/roORx0HEIaiajZv3AHZD5qp
	9AIuNThgUpUwQOXNJUFBbjai+zy551nKCeT5CI+PulgQaR8nneYWQe9arWjPJ6ySVPq5DhuC4/v
	VwBxCoyQ/ELq7Ke4EcoM5Ab+LZOkSWvP2xrcgoSVjm5no9hZPQdGW1OTa7evZEQuVfvu1RvcLdZ
	ZC7M/em6TKs8VcPUEAb00Fl/ZCoiwCfGlYUO9CzW6lTsoYcP0hIICduR1FcH9anl7HFdDlE+0xQ
	pV3yAl3c8GdZqin0WKP3nWZ58Aa02P1cGbCftFN2ogJt5AnWR9uBetniqcemhtJ/OXUpkFwojZq
	+8IIEhkXTxAcEWLT9OFum+lVZZl50INh6XnRqo0C3p4s6go7MKajzlp2o1uf7DYuqTemfoEfPwk
	ACm6azb75wr6L4wnI0w==
X-Received: by 2002:a17:90b:55c8:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b5e064f801mr11234617a91.56.1796742146374;
        Tue, 08 Dec 2026 07:02:26 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:25 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 7/8] power: supply: bq257xx: Add platform device ID table
Date: Tue,  8 Dec 2026 23:01:45 +0800
Message-ID: <20261208150146.591931-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the charger sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/power/supply/bq257xx_charger.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 373e1c8dccb1..81448b565a1b 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -1351,12 +1351,19 @@ static void bq257xx_charger_shutdown(struct platform_device *pdev)
 	pdata->chip->bq257xx_hw_shutdown(pdata);
 }
 
+static const struct platform_device_id bq257xx_chg_id[] = {
+	{ .name = "bq257xx-charger" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_chg_id);
+
 static struct platform_driver bq257xx_chg_driver = {
 	.driver = {
 		.name = "bq257xx-charger",
 	},
 	.probe = bq257xx_charger_probe,
 	.shutdown = bq257xx_charger_shutdown,
+	.id_table = bq257xx_chg_id,
 };
 module_platform_driver(bq257xx_chg_driver);
 
