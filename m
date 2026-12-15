Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343992;
	b=4Cb/cg5W7kQCtSywOAh8UdCZH9ZZJYVgcxG6/TxkApZbS6fdHRaY09e3NWO0uyyw0me8
	 9laCqkzLR8zzQx5s5bEaS1MGgjZVRerpcCZM0flz60evI3+yEfQCRtz57CYjKOqEspNhF
	 20Mth2vAAMDmHGCPZznJb+R9RdXXE2EKfBqKyYOv/XKD6VXaIsENTTKgvxEpE8vI4CNIz
	 gllBWVaiiu87/GyBwIR86eFfCN9VeCoMEE/FYjJ7PW3UfcF3ioGizjQMHImtmoK4A+CVr
	 EVC56qhv7BE93e7mi/Bz71FiPhMk+H1qaz7NdpEsbw0kBb287/Q+LEFyKgkHwsbZWLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jdxb0cKVn4FKy7EiamIbOzHtf5mcxdISdCKzmho17DE=;
	b=NgSGGbZ8LlAebcOGLmtpdxUW1g6VClZ+x1HjymIytg/hDq50KiphTGy0BDXPnBW0mZmC
	 f6lgC7Z/Zp60csO34P430OPdIEKPzvbLPLvFyvUn2jFm+6Xy+GFtLoE013ALTS2c/JQm6
	 g1lsbHaRGCg8PKwG0c4H20l0HG0FgHhV5+PjS8yRIcV0n0Ra8ksN+Dts5IKZkCYqgLtXw
	 PTJz4H+I0EFo0qlT2Erzy6yNzcmfyWtW5UcdV4cpcVOzG1sGCQ+v9LyebhmPywbP+iOQ+
	 uVcRkxSkidSJzMhx5TBpq5/qH/hcrPMf0QvKUP224mIoEmLy783YUOzbHCJT/M+EnxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oettCebm;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C01606A680
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:13:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C01606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oettCebm
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e9316550d7so397655b3a.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 06:13:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343991; x=1797948791; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jdxb0cKVn4FKy7EiamIbOzHtf5mcxdISdCKzmho17DE=;
        b=oettCebm7l6rgWJeMdTulWuk0FEFrmz3WdNxodE9y2at2S2z8+FAYX0ybRQaByvJRH
         See+brFsfkHcrUrYiaJZn9il6kNawiPdVKXFBKb1XJx6xM6xxkDhzmT9yRifBHemq6q9
         JEjB9LfGKF9OKkt1IELMPExZaLGGiKfYu+Mm2EtKi94hL7I9XFn5TTAfl84eOI/pG24o
         4ap1VgsPu7g6uf5KcBFkNWVwhNQeu+Y7GTMh2IoCw6uGQOZyE3fZGYwsqCK9CGvGX9fm
         pyxGKKTROuukEzD9l0Rc0DCZjNPEy53ZOCsqK8MhpHPzuyRvyErqIQM7ztlBNBEoHhYy
         tmuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343991; x=1797948791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jdxb0cKVn4FKy7EiamIbOzHtf5mcxdISdCKzmho17DE=;
        b=AhipEHgRWRJRLu+3OpWDnZssUz/pl3P5siS1+Ijr7zPN0RrSa2Bnkzh8eKjzecLyh9
         XY/RvIo2ID/jrZLOg0MnQnH30NKBpxFg5Kc8Wtp3DmaTVgXEOard59rMSYXAwliuWJwC
         A+9tIgWoHDjMFEgfsoK2XgS8U+nBXJ3OFAi2Erwz8z0md55apYIE64eUP2FBohJj0K54
         3hbaIf5yBBv4XFCs8VJTh2s0EAb1dmPRgPRM93VA/8mh5Vugd9lf5d85Wbio/YOK3FTA
         yezejKvIkAjAY4br2ppFvF0DpzzaN0ECVYAvl/+moykKGU9k+b+ZuUCR8l5i2AQposf9
         jZYw==
X-Forwarded-Encrypted: i=1; AL+hErEuqAuqp0SeayUqxjQtF6T11QaQ0G2yvvDV9nDQlzwo87eRQ7+Q1HwTBi5SsebqX/iSWDddiiaa4Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uExf7ca3DIZ8DFA5JO/gYqxmKPhS4oBQRFT2MLsWJD1ArDO9Ukv
	hOTbPOS0dtoXyxOrBE02cMRD+7HUwpVgT9Dtrp3mIlYAFOSOxD5nKYUpJAJL7ngHqGAoFQ==
X-Gm-Gg: AZFdTZfyf5N3LCVYVB2WDKSdYP+SddONTanfDw8U24YTnSESj/dwCu6WCN0OVN1wdjM
	CUud7VL4ZxkRa8l8KqA1i/qcbRablnywLFmyOHP2qcN5KNxQiFVW+ty48TE0E23T2FfcR0NenPo
	PeCXFRp1EkcNY6HxzWCZGJeR1rjCFOgrhNZwXqgt/eo5PwCdbm0AFiuuI2rY9XL/4OkyO5y5nf7
	vd8Rkd1GWSRMRPqsr/2kBqNvCJPGmtV58miS2l832fJQ4RBXJdlRXhRbsuC3V7gg8V8NOKtMdux
	27Kx7kU1xkCx0Vw1W5Ts8Ztjgu3W8DBTSMjoX3hDhxY4M3zdem7RF2rK1vsuEaiZKA34UGkUHlB
	AW4XzzyDfCBNdsbRE5J15ZoJxmgd5Sx2JcgbE6/0c+KNhEY4Ed5fNdmIhEvO7oGs1GUynEXjf7G
	8cKisdM/ttdzfFOf5cT/9KqHUmPwhgcGi+C0tmIzJNOYPkJNgkQJRAyhjKvW2ANZm7pd1nQ3jBA
	5Tw8wOdLetCi+KGSh3PvB9h4/kjcdsmO+1iRMWWe/n6tHueT7st7oQs+1raTKZcyXsNpyr6rlPv
	F5TMTeAsf9wFweyO8RLC94FBlV5RzJwxHeLqGcuXj0DZemx2d8Ld4VKnaobowJrHANsheuFWgCQ
	2fw==
X-Received: by 2002:a17:90b:1c12:b0:3b4:c66c:ba01 with SMTP id 98e67ed59e1d1-3b8ea01a38fmr8525893a91.50.1797343991039;
        Tue, 15 Dec 2026 06:13:11 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:13:10 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 8/8] regulator: bq257xx: Add platform device ID table
Date: Tue, 15 Dec 2026 22:12:09 +0800
Message-ID: <20261215141210.617139-9-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the regulator sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 981dd162b635 ("regulator: bq257xx: Add bq257xx boost regulator driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index f45c14970332..8a0477244789 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -372,11 +372,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct platform_device_id bq257xx_reg_id[] = {
+	{ .name = "bq257xx-regulator" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_reg_id);
+
 static struct platform_driver bq257xx_reg_driver = {
 	.driver = {
 		.name = "bq257xx-regulator",
 	},
 	.probe = bq257xx_regulator_probe,
+	.id_table = bq257xx_reg_id,
 };
 
 module_platform_driver(bq257xx_reg_driver);
