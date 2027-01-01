Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814390;
	b=PVv0KGSKLO4YSjbS8Rj38TlUalHjghbGNtb2kj9U+70LNPVBkMM45u5dtRJl1EfGA0w6
	 7IjwiM7X06sderkjyhaS6Yb0UOGAhOG1xo/G6eYxlnGMc3lpA6H9Py17XvCESTO8PeNcc
	 jfreRnRZ+K5Udt9kYbZxOUdMQuTs3bTM/Ubz4SwkiWmYRQZJTMUH7v6st0X5sqB8FvrcG
	 gmcOkNcp/LZb2ZQyKzgKW6YQqVi/V/jW8V31i/C865hqaBCVJp6ssOJv6JFHFaDkMuy/v
	 dZ07Hx9dlNUn5Ng6KNeeMLgDZXazNY6ZcWcrRr8O9vXoC7SIMWSotOGpeiOnyPEUIlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gf5kya0zENOzX42zNKjIzhP1SXC8zcx9LqhfFT2HXBk=;
	b=yoVRELxYSvNcbNIKqTTn36ePPfLWMd6eP/edSeYsgAlOdM/keXeKbm+yf3O/bJC1eZgb
	 XMiu6vBaW2/VnXJUV2krCELoNigmbnK7AFBCcg2Lcuc3KTkw58DJCUPCTMRKhJBpu2fS7
	 Rr6uSIPwjz9uDEMLvc8s4UkKdgtLHsyJo7bYYAaJvGagYO/6pVECUOTTQOBTb4mXYeGCx
	 /DTS07Cx8LObrO0quCGmi2bRsC7aIzMGBjKCIt8ug9wzjyd1yFYFiqhQTjy+OizjPr/pV
	 uuJlg4EOuPq0Q8zRzQSe0vKe/bfyKX0o6YePYaPwWqOemAKfk+z59KjjuhfZ+1vZ2bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uulrUkbG;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9761606A683
	for <linux-pm@vger.kernel.org>; Fri,  1 Jan 2027 14:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9761606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uulrUkbG
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bf4883872eso7818425e9.1
        for <linux-pm@vger.kernel.org>; Fri, 01 Jan 2027 06:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798814388; x=1799419188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gf5kya0zENOzX42zNKjIzhP1SXC8zcx9LqhfFT2HXBk=;
        b=uulrUkbGBgRGF2+PrqShrszGRKbuNB1vhVHtDZUOy+Js4ODd1D/j5cAZje+wJvGeq4
         q+NrAMc4igK8wlwpm01kJD/3yviSaqGInEsDb2QuaDTc/Nt5t6Sj1ReKbc2UON9ATAMY
         MqFLB62Vjh+tkWNd6vIczFLy+H6cCBJ7eFYzRMAM0iw0N3CoO9oUMuhztnCFgRtH7dWN
         Qt1YhpW8yEQPW9r3T6h7FsZr/AF2POwvtYG3xv7PGQO+1mIH6YP0JWhWuNYViEwvQPbJ
         naENJoJS5zBl0oIoWgERC7nFMxwFNpnhG11AY/6YR72wce/OdcyA36N5mI1BawO31sY0
         g6OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798814388; x=1799419188;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gf5kya0zENOzX42zNKjIzhP1SXC8zcx9LqhfFT2HXBk=;
        b=fZSujR+H+Q2RQ6W2eFLy4EIjLXW2UJhr8cu5qZQqY/H/a/SLO0dNSNKTAZSxn2TwHD
         Aq5z3MZDIui2oI4P4zKgT1wmDqiXVgkeckdGSypcG4S1Qxi2Oqocs7BwvB0JcaPSB7Cg
         Vl2O2fTqbMYpmVYKNA73wbgf7R0FsIeC32P4D0XXEnB6mf2vO1pbSilLbe08JbE9UU4A
         eEm6BVyl5occk2X3zCBARIXryu0HkvMubh6m+t1i/o5PsYDu+lhOgqCku6Af3/cXcfwM
         /uHU7woP0ZPwKozNesti29j41Z2DPJXhe+a5hDktcPJ0SE3HJnGkFFy+BHfhdCB2fgPv
         yMJA==
X-Forwarded-Encrypted: i=1; AL+hErF0GrbA1cRyLRGq65B+d2nRyteiRPa62KpppdoYIn8uHfEXAr7Vd2NWXQTaeicLK4Lq/ULm8URVBQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGhVqJplP20g20iFDEoa9zyCYE7JEoieRc764JXDjdabREVBMbs
	uiqNDEjBQUvIG2Q/B9lZJesT5M8qnYRwtIxC20oob/vC4hg00PU9ibob
X-Gm-Gg: AZFdTZeo37Me0UlaHWCTE5T3kSNDdTzf76qm5Eurtnn4aER04vIwYFY4k38IqbXkI2v
	ljp40PEdTJu/8CVSIeYlirMQRSEIAC3QG3dZAat8of3u385cTnOX7RY4L1kDejPrK4NL9oDoDa7
	80LZddBZKGj+77jTYjXGHlO7QOrjw9EINg9OHJFNKev2TVMA840B1ekJnn1Xuez9f41iN94Fe6Z
	yDNXTm+i26SZQsqLLGdMVrcreqd72wUiSt0S0+bMDvnCDXptMkJ9gG4EUGVdOKfsIz5uQC2Ci31
	tYjHHxdWvIoHVOFbXxBXxEvqtRLb3ozYCk3xD8hb5n/NFM9EnDJspi4+c2xMEaATNI7g7YccN2M
	ONDcDekzfH/YSG1QMgWn901aLHJcqtcrAG68wIEhddtww7Rhk3rn+WIig+heyboGBSglmfMCOpr
	irqakXeTJLWogPzfpQ+6X6PDZdxiYmeYGgaDLaelwU6U8smvV5aWhAw7jfU8cwdDQLNZ3trXMVW
	mbQO0clSvBGMJJV0j7reu5/U0RiAsZ9kHNI+PBs4Vb/I1l2XOtUblwXaK5aSOAaYD3a/ApiooPj
	06/QK+Vjq6LxT9JwH25croxE4TbQFu+Yg6hQUZE+PWrooTOLf8HrL4+OwkaqTLQ1+QI1fcds
X-Received: by 2002:a05:600c:8b6c:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bdcf8e8545mr496611265e9.34.1798814387913;
        Fri, 01 Jan 2027 06:39:47 -0800 (PST)
Received: from user-MacBookAir.. ([79.117.177.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm779299555e9.10.2027.01.01.06.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:39:47 -0800 (PST)
From: Constantino <brainlessvibecoding@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Orson Zhai <orsonzhai@gmail.com>,
	Baolin Wang <baolin.wang7@gmail.com>,
	Chunyan Zhang <zhang.lyra@gmail.com>
Cc: Chen Yongzhi <yongzhi.chen@unisoc.com>,
	linux-pm@vger.kernel.org,
	Constantino <brainlessvibecoding@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] power: supply: sc27xx: Fix the sign of CURRENT_NOW
Date: Fri,  1 Jan 2027 15:39:45 +0100
Message-ID: <20270101143945.975770-1-brainlessvibecoding@gmail.com>
X-Mailer: git-send-email 2.43.0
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

sc27xx_fgu_get_cur_now() reads the current into a u32. For a discharging
battery the value is below SC27XX_FGU_CUR_BASIC_ADC and the subtraction
wraps around. Since sc27xx_fgu_adc_to_current() takes an s64, that is no
longer truncated to a negative value, and CURRENT_NOW is garbage: 2076 A
for a battery discharging with 170 mA, for example.

Read the current into an int, as sc27xx_fgu_get_current() does.

Fixes: ac31585fca31 ("power: supply: sc27xx: prevent adc * 1000 from overflow")
Cc: stable@vger.kernel.org
Signed-off-by: Constantino <brainlessvibecoding@gmail.com>
---
Tested in QEMU (2076389360 before, -170000 after) and on a Nokia C01
Plus (SC2721, 7.2.9, out-of-tree 32-bit port). Not tested on an SC2731.

Found, fixed and described with an AI coding assistant.

 drivers/power/supply/sc27xx_fuel_gauge.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/power/supply/sc27xx_fuel_gauge.c b/drivers/power/supply/sc27xx_fuel_gauge.c
index 0999fc5bc662..213b7fbb0bcf 100644
--- a/drivers/power/supply/sc27xx_fuel_gauge.c
+++ b/drivers/power/supply/sc27xx_fuel_gauge.c
@@ -403,8 +403,7 @@ static int sc27xx_fgu_get_vol_now(struct sc27xx_fgu_data *data, int *val)
 
 static int sc27xx_fgu_get_cur_now(struct sc27xx_fgu_data *data, int *val)
 {
-	int ret;
-	u32 cur;
+	int ret, cur;
 
 	ret = regmap_read(data->regmap, data->base + SC27XX_FGU_CURRENT_BUF,
 			  &cur);

base-commit: 0573359ca7a313cfe272982d817e128af914aac5
