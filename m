Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889899;
	b=RJo43HYCeyRDm8zv4w0wslwwyVRVo2TO1RNMdMMaC1CsfapTzH8pCCV2Ddmxt51jmiyv
	 vpwsL06bFZEzCPiMIxFTi8SiPJl+KAJ5kfhHgYX6PeYodASQuE1Kx789tOvbK1BgkWwLz
	 YdZ/JeTrS7zk8zv31hcJoLAc6ApqmNfvBobHXVTlpzBa6RxndSHyWxd1f58euJGNkCXNX
	 +mfzBubX/eqwp1BqlK7TFH52jEZC8LzLjjE4o6/5n7KklanPp9N8/xs7HW5+igvjQ95os
	 3aEtmDX4ZEacRKlQU/mq+d6KFus+Hu5llkRJZh3gWLH/kK8UMnaxEcM8X4/jGQEWF1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=nN2VYALzjJt45tSJmCKa1CP1SRV93NN4vUCVSICPGhk=;
	b=qrrS1H1pp/tFO6bEzgrbgjjjjWsK6DEwEdRLaVI+YMfsrXkNtV2y8hkFvoyy2rtEes3x
	 mtr7MssGLerkmXXDXoUL7kuyKrXX1uTD/tTh0dKu4YvGKJmj7CYuDA4lXbMsO0O6Q66tj
	 4tRuBv2M8PAUrn7odwXu/JePNLsJkRR8+3J/M4trHvv1tfIFNFxwLuhb55dF1Pn2cGPbX
	 OueGJ0nxjsOD0ur/D8GVKHftrtT8GDE8CEDE9ILRhwVB0YzFFa9qfBg7JO/Lp5Sn/91h5
	 ewwahk5zfL5jGwvCa46iP6+pZnEYLyhoac8pJ7QWPYM5b/Dgp6PtqT4cvEChndgMH2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZ3ybdIw;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7D1606A334
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 21:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F7D1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bZ3ybdIw
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso287735c88.0
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 13:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889898; x=1798494698; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nN2VYALzjJt45tSJmCKa1CP1SRV93NN4vUCVSICPGhk=;
        b=bZ3ybdIwpe62HYCqlgec/LXMo8MUQWdn66objm5vWFrrkeQVNtvCnHtXcnENWVWJSW
         s7jXKajLYdlVJ6nAdmX647gGaO6WixK71ohmXPx9djqO5/kXgGWCzHvfr8wQAaDCy+Ez
         pazzuzmP1fY9lQoRyuR8U08W+PjX7gr9c+LlJZ4kNNVaohm1xMOcqLkItNHSWZIay5Aa
         dmBH1EkzJ6p7dxAlvqjPTKGDqbIsTGt6JlCnQKMv5PMTuIJkUh7ZwAwL7+hLgbumol3F
         EJmKjiO/37sImuqV69JUIVdLjomEe4fn6Ki0LxMwC2327u/4bwRAdHCLRsaMU6Znmcqq
         bz7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889898; x=1798494698;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nN2VYALzjJt45tSJmCKa1CP1SRV93NN4vUCVSICPGhk=;
        b=dP4x7iYtDTDJLt/4Ig4ixMyeyMPw2CCQqBIA5j34tye8/ygh7MOBOSasxVhZyKgB/Q
         AQM+pi24E+RsL2RH76aQXxt/Wv7TX2ZUBO5u6jA0r94tZRyG7ZPdUD5UwuE21rs0ZjHl
         Jj8c9/O1M5vzdSpJ9Nec270gJ5kb+5l+rDSrWbbK6sZ7NF7NkEfrIrJxnms/tqxhn/W9
         CA5QOpm9GD/PFAIAVSjIW3jNRfyVfzyH0cofIf3isTCgs1KS6pvjsyj41utz7sIVditI
         lqEuXyKBuQ+Z125BW2aIxRiqehzKrEZNlzowgjBjAuyNbFWAaw1y+5CoLDW+h68EtwsI
         1L6w==
X-Forwarded-Encrypted: i=1; AL+hErHHZlz1KEFdDKC0PBLkhszH9LAt5pykpaHXqgYSyTaawpSapwJ3z3e/XDXdCnJ61Z6Hg9qXdkg5Sg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEhBP0MI5hN5XaiIWAAovpxRC04FRtM5lpzJ85y1HkYegCmyEND
	qbQv8MtAnj9SnYem1i3vfMr1/35HUe6XUdpgqJIHi9x0nJLJ9rdYQluV
X-Gm-Gg: AZFdTZc0GKmiVK7ICl0OFZWP+n0rGlv23V4kdH0sWwx/e0IJUKayx4Wa9fqbzxJlQcA
	7rI9fEsJgoYcZgdHxUjx7KlFPR3rnIdLaH+SYmq2w/03iL2MFum3dLelHZ7vjOjCvjPF5zaYDsi
	vG2YQuSvfzI+/FFoEUr8EubvjbhpZt1QTmLOoa+oupfg0abHpDa4ciTAkv59whZpuXSDlHXayBy
	THoh+k7An0cNoe3w6LPWU6wqP4ayLnTlAOvjTq0BdMgGZ6XjiAND13Sk+DGK3xXjL22W6AKQHH+
	JJw61kOVt67d5FOYecz+UTd7x4eScxVg92b9beU/bLtKliz4q89PzuVPXYwIm9mvm7MsmLK9jts
	93rrhItB1xBtfc2ekH/iaL62G8KVMqiY+7e5NAiq04B4IBcwUyYMZyf4f0AKTcAUb1GDvPKi+pO
	c/kubnhCjFr7m2spRN9ILh9BdpXyfo18ZF/MXGO9XW6sFk7hCFLW9DJQD+W54cGW/uwS8Yp/TSf
	8vH1Ypb1hVlSbt7WHHUCElRz06NYPJC9YLdDb3W5/agHCbziCTgujH2iN8VJGGY6O22cVKih48g
	QSTvtPJ7YEQdHzhD5u66O9n4TncdGWJZ7+jz5bFY/UqFo/IKPbCRvUSekHo=
X-Received: by 2002:a05:7023:e5c:20b0:1c7:592a:50a7 with SMTP id a92af1059eb24-1c7592a5501mr2712734c88.23.1797889898431;
        Mon, 21 Dec 2026 13:51:38 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:51:38 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:02 +0300
Subject: [PATCH v2 2/6] mfd: zx297520v3: Add socsys to the mfd host driver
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
Message-Id: <20261222-zx29usb-v2-2-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
In-Reply-To: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2283;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=HgSZJqEBsRffV/BGAs7vERANn2+/pLnv1LelUvGSqn0=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8cI8aas/z+f35Rb01HSBYHy43UTBSf56Ian
 z3peTVAzUWJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHBsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiKDTBAAqlpB7PSxJOkaVV9J07GU4iih3JVuHvC
 8O9vnW06KLD95OnxRmnciuVmWZg52r/RDu0fz7i0GbZVr/1nf5HTCwFlzS0P3LNOcEcgpweF5wj
 /gtfy5tAwz4KrXfKa+FEvCBIx00uFzhobHkJQbS5004sVXflXfue/UdoC9eXiKZbT56AWWVeA6J
 0cvcfBmiiAktnKV/fuUw+llIIsQOKj+2KopAW0wpgtZaKLbB8MheeoQZYTM0V6Tyn7j4nQSbK3U
 +tXyZ9qrkC6va0DurG3Qvc6VlmMJSRB0lu++V0OG3euf1ZixWNbmhVZypMwBdAIG04p9nX83Bg9
 fbMUMkStSqmDRCuohKcjjGfgVmLXeq5F9zB1GsXmIB4iaOsRmgXOeMl3ALcDVe4PCQUFIIkISN4
 J6kggJVDR0reo/g6u0PLJGIvcnkIervegoQatREyKwN5nKG+xvdB/QH/P3t1rKjnYICqsXt8gSi
 FyvNjMnJQRC++GJ2T4Zek4B+/lv/Ey2IXwGt4J7yzTKCv/XY2q/cYpOcouL93uJMY+wQ07I2R01
 MECOWhJQUSDv5aGYudhsIdedpRaOWf1Oau4QLp61M5hrPArMmDAmRFf/FRpESlcuZO8wNOXzDj0
 iTa84fLEXbbcBxmZJ/fZzG+cidGTud/zQnl8ivVsD8i+1P+PsWek=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

This patch adds the parts of the zx297520v3 socsys controller, that can
be exposed via established driver APIs to the MFD host driver, so that
drivers in the respective subsystems can consume them. For now this is
only a power domain controller, which controls power for USB, GSM and
possibly a cryptographic engine.

The socsys registers also contain reset controls for the ethernet PHY
and switch. This patch does not yet add it, it will come later.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>

---

v2: Removed the reset child for now, as no driver is submitted in this
patch series. I'll add it later when implementing ethernet support for
this SoC.
---
 drivers/mfd/zte-zx297520v3-crm.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/mfd/zte-zx297520v3-crm.c b/drivers/mfd/zte-zx297520v3-crm.c
index 7c29a860be3f..2db985bc0a4a 100644
--- a/drivers/mfd/zte-zx297520v3-crm.c
+++ b/drivers/mfd/zte-zx297520v3-crm.c
@@ -23,6 +23,7 @@ enum zx_device_type {
 	TYPE_TOPCRM,
 	TYPE_MATRIXCRM,
 	TYPE_LSPCRM,
+	TYPE_SOCSYS,
 };
 
 static const struct mfd_cell zx297520v3_topcrm_cells[] = {
@@ -42,6 +43,10 @@ static const struct mfd_cell zx297520v3_lspcrm_cells[] = {
 	MFD_CELL_NAME("zx297520v3-lspreset"),
 };
 
+static const struct mfd_cell zx297520v3_socsys_cells[] = {
+	MFD_CELL_NAME("zx297520v3-socsys-power"),
+};
+
 static int zx297520v3_crm_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -77,6 +82,11 @@ static int zx297520v3_crm_probe(struct platform_device *pdev)
 					     "Failed to deassert reset control\n");
 		break;
 
+	case TYPE_SOCSYS:
+		cells = zx297520v3_socsys_cells;
+		num_cells = ARRAY_SIZE(zx297520v3_socsys_cells);
+		break;
+
 	default:
 		return -ENODEV;
 	}
@@ -88,6 +98,7 @@ static const struct of_device_id of_match_zx297520v3_crm[] = {
 	{ .compatible = "zte,zx297520v3-topcrm", .data = (void *)TYPE_TOPCRM },
 	{ .compatible = "zte,zx297520v3-matrixcrm", .data = (void *)TYPE_MATRIXCRM },
 	{ .compatible = "zte,zx297520v3-lspcrm", .data = (void *)TYPE_LSPCRM },
+	{ .compatible = "zte,zx297520v3-socsys", .data = (void *)TYPE_SOCSYS },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, of_match_zx297520v3_crm);

-- 
2.56.1

