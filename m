Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273750;
	b=pGmrzlIIE+EXh07sjlt3PIVo4Z6zDQg8n52NUefepnA4d8VXzSHr7T6qeHVDGlBTAgSm
	 NqwwZMvh7Fp+xNmwwkdURuLs2d++TOk96ud4NHED0LQ0GPOLCfqb1Ju39803r6stjRhoz
	 FJ+l2gY1MB0My6fSvTkIDkgsO2VMQmqefsj3ml7vEa7MA1rFZ+0vVF1FbFUCUamYJA36/
	 +16/+rB3eYBXcP+2XiL4t3084X9949d02qwgYls2VdFGCaEWRgtFIxgRX3TrJyOcqAGay
	 LbP2bPEjhQ4ot32PMM1ChYqlYucvIugRlijpHmo3oX8rk1h48t3IA8EXVJOlUQVQwoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Tz9QEF3auLGiuRf6bFNkF11Tby7OaEjp4tW2PDv6l8E=;
	b=a8/hFD1B0fokWTtZNfs8wUghwsQbxT6/rA0njNipWgl+VMAsX1tFnBD2QX8fp/j1kaQG
	 uTM5InubXvafVTAumIONkPGV01NC+XdmloHQ4TJ0rIEgHQ2WVMXg1b/mbswFrFRSLY7vb
	 Ho0H7dFj6BNUwu+8Qak4dvVVZ6655O2m/dYfk8U1EhRjk4JKyjcNNaawsCycxpmECF6Xc
	 OUfV2sR0XzpfiemArPdcb1r7z6LrpdRT1+86T1NqDzdnrtZkc63wFzVH20rOyq+Dy46wC
	 s89CIWibbowTY/E/kwNg73JEipsW/01nYmt6JDS08jVqQGFMHXjEYH8t1x672kTtSKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t+BT+yDh;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59CB4606A6A4
	for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 08:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59CB4606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=t+BT+yDh
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so1597320a12.2
        for <linux-pm@vger.kernel.org>; Sat, 26 Dec 2026 00:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273749; x=1798878549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tz9QEF3auLGiuRf6bFNkF11Tby7OaEjp4tW2PDv6l8E=;
        b=t+BT+yDhAZGo1Gc2ykI94tYgmvYXDLzNep98fFW6I8QCx1rP6xj5+g0F3rf/Pz7J/5
         DWczRbBRQCRjSbrPqutwDW9B5m7nchWoKGSYykD0u9/iD4MFNosgxH7FdGOwYqGmMbSw
         JGE2OvZidg9eZjK+3FGKLhDvpDCsoWBIn8z9o+r6WoeUTl0yz0OIaDfXOqedzy9bjcNi
         E7A6ofLl3LzE+bf5TOcd7c97ZozwgGFSicAx2FmlwcM/w5hGZihl8TTFsucTc0d631+8
         vZyYtcTvYyx82YCfc+4Qa9ymDbVQJut9aojskosJD8Zg1RtFLy5Tk/ZBr+j7OTRAs6UK
         5bAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273749; x=1798878549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tz9QEF3auLGiuRf6bFNkF11Tby7OaEjp4tW2PDv6l8E=;
        b=0rKImCzjnhqO6q4n/sbjm07SANUGlfqebiZQo0ce6SKSgZF8R00lYLy6htNnwObVvy
         8LkF1AezgOQk6Zu/Mv5idVZB3iw+18AdzgqXTgY2qvAMXBrSTe0B5/tdn8Cu1vDLYe6t
         0bs/KecE08MIXXYyZm4Omy6VpsZF5m3JwLyA3Lmgf8liE73Y2V8tufjPavnUCVhhDhHm
         wyaeTS4pyVj/6M/ULAuRpHF9rURbItbDUaIGK0DtN5YT2gDWnC76jpoOAUkysHJkdNix
         MVjRo80WZzSDWtQ6tal/0IiaXq29sqIZI6rTS2FgyFy8y/PYeI/QwjV6FQIu4XD3ZjNp
         BfmA==
X-Forwarded-Encrypted: i=1; AL+hErFhadRC2OV3TpkvXwPvmCmvGFBzdRAcJq0gFUMbMVBYwiix+PN97uMY2YKKrHGvSzfzJQkU1LQbkQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHw1ZnReRcmrhuWhbz3sRIvewSv2sQcjl2C3msF77Mxjae+eG+S
	LWxvO41p0fQZXzREgiA2ZneXi688jXvwz1IOTjCsL6uZ/SRMyZJa7uZ6oy2a5TFw9Ci2LLTajM0
	gdEd/FPU=
X-Gm-Gg: AZFdTZf+2BZv9Kywb3KLVWdjJigkV0dk4/8vj2h/W12oeEM9YpDowjMSDL/xNHslBgF
	2FoejzGtWKF6wIAUqqcecSX+AYrf9CZ8sy5+tOu5K3BJID7Y4aTUGP5/1KUjGvr3lYqA+bLxmb1
	5B5pcLMNxBzO4yqU1OidSd90iPyL6v5cmb9SyRa+taDDtdGWI6A/+zgnfCzT2zB40RSjggQFFBV
	oJ92hHVNN69wa/XezPHnf+7wEV8VTx290m3xCPfq9y7mjGyWolx4SiWKzNqulqQUZkjNsYrtsh+
	HOOrHJCRDjp/wRbBSObU2z6XnYSgD7uHiwqCDX92qEHXMC8ES62MMDkernKgvKKBX7QIgmhzAAx
	5iSP9mN3AweaPoux4KLb+4CQh7i3atRGdPzJZPEh7/A8m4mC/hzb+6wrSB4Sl/QwlaVqiCvGP7W
	GCHkV7hK9y5NaI06cq/mqMyxfs6715CXzMGIeaSRpAXLNbHaIsqUa+BM8cpzICPcbyJMhpoH4H4
	EuCPnW8uSdfjZFbOAJ1Ib0EKk/QH7+CuY2BcoIPRFy8DQdu0A6jWELf5Udjb6Si0jTr+lOHR2kx
	USE/BjS2mDyYbQraVAfTVPy/Hw/NqnxunOxuMay17mrTSK/zZF4G4pdRZY7ynU/8IPE4QEl4Iuz
	ZgF1sGBUZ9bnnL7D2IcZ9Dn9PBTT/oyb/+n26m8k=
X-Received: by 2002:a05:6402:4445:b0:6c5:fa3:fa39 with SMTP id 4fb4d7f45d1cf-6d2fff9067cmr7349486a12.35.1798273748848;
        Sat, 26 Dec 2026 00:29:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:28:58 +0000
Subject: [PATCH v9 5/9] pmdomain: samsung: use dev_err() instead of
 pr_err()
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-gs101-pd-v9-5-82aed26e3e52@linaro.org>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
In-Reply-To: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2

dev_err() gives us more consistent error messages, which include the
device. Switch to using dev_err().

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 3005364fc8f5..7c0237aae31c 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -32,6 +32,7 @@ struct exynos_pm_domain_config {
  */
 struct exynos_pm_domain {
 	struct regmap *regmap;
+	struct device *dev;
 	struct generic_pm_domain pd;
 	struct of_phandle_args parent;
 	u32 local_pwr_cfg;
@@ -50,8 +51,9 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	pwr = power_on ? pd->local_pwr_cfg : 0;
 	err = regmap_write(pd->regmap, pd->configuration_reg, pwr);
 	if (err) {
-		pr_err("Regmap write for power domain %s %sable failed: %d\n",
-		       domain->name, power_on ? "en" : "dis", err);
+		dev_err(pd->dev,
+			"Regmap write for power domain %s %sable failed: %d\n",
+			domain->name, power_on ? "en" : "dis", err);
 		return err;
 	}
 
@@ -82,8 +84,8 @@ static int exynos_pd_power(struct generic_pm_domain *domain, bool power_on)
 	}
 
 	if (err)
-		pr_err("Power domain %s %sable failed: %d\n", domain->name,
-		       power_on ? "en" : "dis", err);
+		dev_err(pd->dev, "Power domain %s %sable failed: %d\n",
+			domain->name, power_on ? "en" : "dis", err);
 
 	return err;
 }
@@ -168,6 +170,8 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	if (!pd)
 		return -ENOMEM;
 
+	pd->dev = dev;
+
 	pd->pd.name = exynos_get_domain_name(dev, np);
 	if (!pd->pd.name)
 		return -ENOMEM;

-- 
2.98.0.rc2.307.g244b56dba8-goog

