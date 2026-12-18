Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574832;
	b=nUj1nLLaX3J5CavFGKsqsqtfEBSL1vwcevSXAjQv96wPE2OETT3GijOeUf1OEJ2lJf6D
	 WPrcqW5Xkbd1nRnyqsOpb65/ii1tdoxMNaD2kGOGHbY2ZOJXF/ICiDiWxYDd5IS2sTlM8
	 X2LxE/v1mm/l0EGxQwI8mZvh7//7kdjT3qInnUTsp9OGdPpaGhsAKXf+P05+jR3oYen9u
	 jm21Vm73WCvQGoTTNH5PloHx2Afh1KSHubk/4cxNL35n11BaK8bqVS54tCLJgGMR1oce+
	 V5XPiDSFYBoxOY+J7IFkHGEEIFbGdKLAd3KQg9u7wkcdIoc+IoIXEDhQ8griSzIKDXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z3SofwncXnKoesQ+SOm3Dkvo7FQvlrBkM9kMYNEMAuE=;
	b=EFt/MA7Hm+6daHrf4fm9uM8bslPjTYJiZ4+hr4SDUdTwr9d5cEZgTSACU9MVvvJ2Y2kH
	 8k1FabtjP0uED5chfAyS2RNwNbzjsq3Jh8zx0/sQDSmiSg9XSlrwX2u7U9OY7+qQAQkvF
	 P7S4ztDcmIm6spb8TJfwP6dbzcWlqfum6WqeDgD5d5csdrHrOM0F1dvIWHAibQtpa2glY
	 5aPjhgjZQWAL/gxf5mHdbIxJ+LxtJOs+dzP5RS7VugmyeOpKNb+tzHID/yTpjis/q0gFu
	 xf4JYtL50Dw0qiHa5TGggQKP6HazqqDEu5TkW0cmf8i46kYfU4DoEm6d/3VMAWvg6lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWTwVS1F;
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C02C606A32E
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 06:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C02C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWTwVS1F
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b5e3f5d33eso863761c88.0
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 22:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797574830; x=1798179630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z3SofwncXnKoesQ+SOm3Dkvo7FQvlrBkM9kMYNEMAuE=;
        b=GWTwVS1FHjv9GponW6s6AyPBxqwItrGMXjh2vw7TgAVmXzNWQhw6e0fuY+i9r7bWlA
         nYQqmJm5L+VtQ4Am2w2rdQz6cN5tP8LM1fBbYipDW+WEPVbeu55qANh5u7YI77ZxX2gt
         h5krgB6GzXgb9HMzOt8QEhB0XQpZenlBKplugUhhtXKz0d1R6+SPaT3Br9IqGqZ+YUJP
         1vcjhMn7L7+0/fX0OSBfV2ZXfKhHf8Mb0Pl7nPjMP5TQJ4jFfjENwCtN0ZaZhg1XoEMG
         pdMi/JZ0GTjD/Mutd1Wx9DvIJ4kW1amLfRhQsI8ugGT7jtmmkuAZWho7s3Ge5C5HS773
         E3VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574830; x=1798179630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z3SofwncXnKoesQ+SOm3Dkvo7FQvlrBkM9kMYNEMAuE=;
        b=tuWNM3u5Mz9YBhecJ0OOJccEoiTcb2JjBTNtuvdctcRhGmwf2NkqiV/ituM32gUUuU
         Nc+bPhewzduczkumkeUTlHMGwWH9rXmYK71b5Pl0MQ0d7zVXHqkLBwT5V9C7lAM5bPV+
         mjBW2IMXWjXAd5cj6+3SkyErLxbUg+8G57SK0UAkLnT6Bkvs0E0a0N7ZjiZEmaoNJyTP
         YWLMa8SLEze8QPjbOfoewHjArmXerXC7r2bmilPhw4kUpiozhgp/Ib1BFR0tscrD7KbC
         l7130aHPK43U9QEZZSaxXKlZKhngvBbZBvEHpgW/ZNS2Y6fq9+P4kK1ZtH5AeGOH/0lL
         cNGw==
X-Forwarded-Encrypted: i=1; AL+hErEUC46HAu6GjTTjmL1STPNjENtEl9II43b6isa74eo9dCZXANJ3LfUxBMU6VT04ehMi5NsJL0IwrQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFCrhs58HFnOHDfhWkdTsJz59hC3jnEWw9W0Jep5N2S+f6MjEA+
	0la81Rt7CdZGorokteiFOtKWfJi+6UYI87cHfNdn65H4Yml1ERNxj3pw
X-Gm-Gg: AZFdTZdgmq/z1skdG9nXhLjXQD5so1Hd/d2iA4PGr9AvZrPuMrirLNgO/gKiv3MGLH7
	wAMkP6hzoUpwtrlk9rleBaZxPmEjKSCZee9vQhhRJwhuvE8BBJURAqRHckh0u9j9hAMAnSq2lza
	MWNtws0KpzZH0Ee38+nL+g7N7b+bIg/opYZyw5Jqfm6oQaj1lyzzb4Rbr9VmrGLwFCjCdxmdAgr
	DrHlERkHi2rnhp9PHJ4Ns8bYouaMGFcFQCBM//VMQEJuIgJdIP2RLxz570CFgH5St2MlCJOiAnY
	GeOHPv6RHFIXE054ti7yojbeSDCFfNYdMtlr/QLWz1qu7FyKi8V526IZw+7kF3E5M0e8Z0757yM
	+94Ls3sfI7Ibv/tN6jOQO0M95tVs6beb5WQ0048jJsagnH/B/iRoXkdZ+ggtoESe622J54urDbb
	T62T+apD0jJy99FOqIzuubMf+emt6V/ufYxUdgU91tw2+ex9ZCONNMPcLwEZ4dHK2g/WJ/gl9OM
	4V1NCNI+s7lUGnUORo8T9dIs/mZc7vJOhlUA7rGe47boCTe6MkFIi7Si77zBE2cnT9WXROKPnWx
	zCImcom5QB8496jxo7EOFCJMSw6yjkyX2VyyPTRwHRFIaQ==
X-Received: by 2002:a05:7300:1484:b0:387:5be7:7a7 with SMTP id 5a478bee46e88-38a725c6f70mr5516362eec.12.1797574830455;
        Thu, 17 Dec 2026 22:20:30 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm25260699eec.5.2026.12.17.22.20.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:20:30 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-pm@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] power: supply: core: Interpolate the last interval in power_supply_vbat2ri()
Date: Fri, 18 Dec 2026 14:20:03 +0800
Message-ID: <20261218062003.2728167-3-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218062003.2728167-1-li.richking@gmail.com>
References: <20261218062003.2728167-1-li.richking@gmail.com>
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

Commit 093d27bb6f2d ("power: supply: core: Fix boundary conditions in
interpolation") fixed the descending lookup loop in
power_supply_temp2resist_simple() and power_supply_ocv2cap_simple(),
which stopped at table_len - 1 and clamped the entire final interval to
the last row.

power_supply_vbat2ri() still has the same loop bound. Any voltage in
(vbat2ri[table_len - 1].vbat_uv, vbat2ri[table_len - 2].vbat_uv],
including the upper endpoint of the last segment, terminates at
i = table_len - 1, sets high = low = table_len - 1 and returns the last
row without interpolating. On the Samsung EB585157LU charging table,
3.65 V returns 565000 uOhm instead of 534500 uOhm between 3.7 V
(504000 uOhm) and 3.6 V (565000 uOhm).

Search through table_len, clamp at both ends and keep using
fixp_linear_interpolate().

LLM tooling assisted with the table audit, KUnit test sweep and patch
drafting.

Fixes: e9e7d165b4b0 ("power: supply: Support VBAT-to-Ri lookup tables")
Cc: stable@vger.kernel.org
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Changes in v2:
- Keep calling fixp_linear_interpolate() instead of open-coding 64-bit
  interpolation locally (Linus Walleij).
- Link to v1: https://lore.kernel.org/r/20261217105111.1325580-1-li.richking@gmail.com

 drivers/power/supply/power_supply_core.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 4e8657f06bd0..e250a989fe88 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -1214,17 +1214,21 @@ int power_supply_vbat2ri(struct power_supply_battery_info *info,
 			return info->factory_internal_resistance_uohm;
 	}
 
-	/* Break loop at table_len - 1 because that is the highest index */
-	for (i = 0; i < table_len - 1; i++)
+	for (i = 0; i < table_len; i++)
 		if (vbat_uv > vbat2ri[i].vbat_uv)
 			break;
 
 	/* The library function will deal with high == low */
-	if ((i == 0) || (i == (table_len - 1)))
-		high = i;
-	else
+	if (i == 0) {
+		low = 0;
+		high = 0;
+	} else if (i == table_len) {
+		low = table_len - 1;
+		high = table_len - 1;
+	} else {
+		low = i;
 		high = i - 1;
-	low = i;
+	}
 
 	return fixp_linear_interpolate(vbat2ri[low].vbat_uv,
 				       vbat2ri[low].ri_uohm,
-- 
2.43.0

