Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795940074;
	b=VYm73xCq4nf2DNbWH/x/tNgRQK+oRMmi+Z2yKAXLeXKF+JqByVWkSQ42PfbjqoV4G1cJ
	 jPRqBhqOuPfclriEiiUb62fBAdBaRUdusdStXoem1S+vBccXW4eNRwVO6IWPexgyAF9A0
	 xOA+nEuJ7sM4tflGqdUpGosgeaf9rc8Lx0sdtiUPr62p5/Dcy2XJC/uQ6Qt+PMzvQVGZU
	 WUMfOiH1LOJ1popG9s8/+gS5PjUhIXIUPqGIF2A4ErgF7XnxAYNnuTshKvyv9dZsyRVLn
	 NxJ0vPoNEskbvkk/9s4szaVCQMSl+Co2qdsAiqBS0xp6qi9X/IX1XCMelkK/Pe9FFLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795940074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/QvUUHq5MHgPDerkjfLFLDmIMtMc1CwI71GA0Np0Gx8=;
	b=eDXwHh36qrfRWBaR8kdQW5wWYO4JHb+A4zPuaFU88vYblguwAmsJo+OS8HSsr9Iawsj9
	 1nxtU07NWFGBbcN8TJF6eIeYnEnxrdeorpgZl+xEFPyO/aF+CUJQxPMzg3loIpiLqR3Y6
	 RsGpQnAyL4zGF1T3xU44vGur60QW3NpooUkXBMljL+osm1+SLFJD2xy5nRS2q3gy+tLW1
	 tiXZZDOUAkmCROZZQuEzAagJ4UxxN8UEuAYEv6zBMgbK032IWRDEh5aUBKIV+qp/iXuZg
	 noAsnJJ5izM39iLK2grfHYUKoNow1uJarqYUH8Z2772qQQ+ntRU0O+VjKlkbk1vliSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOBXOLOF;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73927606A31C
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 08:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73927606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IOBXOLOF
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b59dfe466bso1920150c88.1
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 00:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795940073; x=1796544873; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/QvUUHq5MHgPDerkjfLFLDmIMtMc1CwI71GA0Np0Gx8=;
        b=IOBXOLOFBCb5FhZ09B8l4nKyU7D362ho+nCHGMmuP8bcqD73vHFtCcPKegU/76XBmo
         qt83vjVp2OJiTZS+bValIbUuSWN9wwKJfaPAAKeniALDlFoDZHuIP7y0eS25Qk7YUSjg
         cPWi8D87XbOcP2YmItxVnDNoM5uEB309bOPl9h/dM4J7o0T0tu5BMjrHEvrofFdAbvFL
         ZJZn1zW4xE1726dl5mWfYrSIOMBso6O9ZJNDbVQQFT0HJBDuF7y0Oq+nKSsFGS27xSrC
         emNrezrnMYgosWvR06prBx1hfaoxrknrVgmL4EtZDTkDmeViFTYx0AY19XtSboahnIol
         Vk/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795940073; x=1796544873;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/QvUUHq5MHgPDerkjfLFLDmIMtMc1CwI71GA0Np0Gx8=;
        b=HFrKrEUJNtWbabZyxAUwLk8Z0/H6yTqjN3zx1fJgU8WVR0nRmN0J4R6YgLfwmLRBOk
         tm9aBeTyadHNxY0/+x/2pxqsJXahmRGYSA4tcW85dTt0mjit95Fsc0RpBWJJV2r+a96S
         anrhqXUXs7Qe2l8YKFP2dXUvwaF2J7R1et1wJLpfH2mDlQsdAC7vIIRLM6dXqrumC3d/
         otE3d86jGIfaCxCATjsxUtgu+nrCdKQgkybDQZq+wSTlZVa9t7hGaST0Q6Ka2Fn3ikIU
         fyoVABcu5WZ9ws9VH5xzMJZxaTDnEO4brojRB2W0So+EXrbIISJIk3IKq9zfZ+VBmqNV
         R/Ag==
X-Forwarded-Encrypted: i=1; AL+hErF3OMzEZuApcjEocUKIEX04/yVpIskJP37HFYYj+0JLCQzLW6qG+ltrAyaG7EMu47uQXbWw2RQWxA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+IUckDJTSb/ueaNZYc5UPPVB3KBVvBEDFns1tyO5LWwAoMrYEa
	jQ07vMg5EXZN1bpqQbGE1V3aMq13BWhjqR0sYHmmsOA80msHTBGd6XTS/rTV8g==
X-Gm-Gg: AZFdTZdTgMokPUl543pRXuQkOKS8TSzvZYRx7mJNmNVim8DsMrMkyvuBxGNuL3fEbZx
	oJAE8ohCIJjvmSiWLX3G2xcwGWqDzZXKIICizbkqWDy6dYwnDF0yhpfWVIiVxGYPdwzfgfPHd+t
	k/Ae0U+VKRiXL8UI2OJIwHrp7Rs95sZJA5JzfR6aOQ1+4q5AI0bToe4aZoTpVPtQbqjWQyWr4Tv
	0qxz/SsGeOeOIqodpCwXwsSepbMZ5ppvWWKJyvbR93BzUMr8v9HVGIf4akIhJF+cOBiB4dJfwuJ
	rpvU/y4BNxdzSFZNfcs6TVpRpm2m79AoEiSreebCnx2q/8MGdO0/dNeki/H5v7wh7hVZfjZhKt+
	rIXyzttrqa/fa3o1KccZN1C9lg+85g4EZOuDEvnbu8JeFZC0XytMAU9Vqnf7BrrK+zQzGrCSPlz
	O7S9/LqaOLrUMcBoT8qAXeCo8rI4p1sZfjbnZ/nUvnTDzwlxfuaOKVWYjwJHwTdmne9UJs7BPQ9
	Mr3SdCg2lLq/xAUzaiTDyTM2u7y7xdMjkLaAHsqFO0Ufs4hbw8VcFmeu1TQYSUpQRRadRqSztQx
	w2C75yPa1us//hcgWL3+QwEwlQ0NwmnSDBrzC9sGM2VJB4c=
X-Received: by 2002:a05:7022:906:b0:1a4:c892:b14f with SMTP id a92af1059eb24-1b556904c50mr38228179c88.29.1795940073377;
        Sun, 29 Nov 2026 00:14:33 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm15513968c88.7.2026.11.29.00.14.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 00:14:33 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] thermal/drivers/airoha: put the chip-scu node on syscon lookup failure
Date: Sun, 29 Nov 2026 15:14:27 +0700
Message-Id: <20261129081427.3141090-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

en7581_thermal_probe() takes a reference on the "airoha,chip-scu" node.
The other exits drop it with of_node_put(), but the
syscon_node_to_regmap() failure path returns without dropping it.

Drop the reference on that path as well.

Fixes: 42de37f40e1b ("thermal/drivers: Add support for Airoha EN7581 thermal sensor")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/thermal/airoha_thermal.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/airoha_thermal.c b/drivers/thermal/airoha_thermal.c
index e328b6a0cf53..f41a29d560a4 100644
--- a/drivers/thermal/airoha_thermal.c
+++ b/drivers/thermal/airoha_thermal.c
@@ -572,8 +572,10 @@ static int en7581_thermal_probe(struct platform_device *pdev,
 		return -EINVAL;
 
 	priv->chip_scu = syscon_node_to_regmap(chip_scu_np);
-	if (IS_ERR(priv->chip_scu))
+	if (IS_ERR(priv->chip_scu)) {
+		of_node_put(chip_scu_np);
 		return PTR_ERR(priv->chip_scu);
+	}
 
 	for (i = 0; i < AIROHA_THERMAL_FIELD_MAX; i++) {
 		struct regmap_field *field;
-- 
2.25.1

