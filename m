Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798842728;
	b=yBX9CRs+yqH8u7j2dFRKCD4y07wLTCTjzl2LfH17jB4Vum6VDV4RV+m6qPcn9y1wCEg7
	 mMHA29JL9NmUVkF4eeSeAtu6BK2CNvD2gH206mtRus51YsaXCsgx07f9lkY1jvOT/MCxs
	 t75tVn3tD+otPyFPwfX9B+KAROeFl2xaLveRbYvITmLZpZNLGGryHlPYt5sqAa0nC1/l5
	 q2uJ2JP/d6n9Mog4zS6iz9cQf5VeAQE4In+Mlxs1zT0eaNg+GtMw14XUDTf5X1KcSeb5j
	 KDgpXup427oMFdedeoSLGPIT+o/zzCGZyrweooRpl0yAF9ZJbLOMjxJrObc/9J6Riaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842728;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=JxrBy8SF6f1R01Shj4KnLodQAirOBuYq0kyGzOI2XhQ=;
	b=hfFgUPdjBmEpiAN8oLEZVRT489ScIU7N6F7qJwRoIJSmEHP7IfY+T/bXhKD7ORERqC6T
	 /2R87pSEQL7ODmwDaWJRlfgUbWX+git0J8WN8smmM0LOJBAUpPj8DbHO9XulofmoRQr4q
	 GgXOfwMAfb3OlJpdWjLcOz8X+9KK9iSXC8z9gz17kW7Vm/6WHwCXIYWC09zZPNVDnx11g
	 pPEJl6/WBywgYoaw99/WudB0eOFsE6axeF9qnaekXqwZVtCOUVXgqoLXO706H8wJAvTXw
	 0QR4DWL+7hN9fuBl3oi2u4XaV1RfynoDVDBuTsPzG/Nx8HWmyLjfVPNStzE4pUXsQ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=bYIUdDbO;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4810606A684
	for <linux-pm@vger.kernel.org>; Fri,  1 Jan 2027 22:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4810606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=bYIUdDbO
Received: from abreu.speedport.ip (p57bd9057.dip0.t-ipconnect.de [87.189.144.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 816024C442F958;
	Fri, 01 Jan 2027 23:32:01 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Sebastian Reichel <sre@kernel.org>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-pm@vger.kernel.org
Subject: [PATCH] power: supply: sbs-battery: Warn about missing PEC only if it is used
Date: Fri,  1 Jan 2027 23:31:54 +0100
Message-ID: <20270101223155.160707-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798842721; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=JxrBy8SF6f1R01Shj4KnLodQAirOBuYq0kyGzOI2XhQ=; 
	b=bYIUdDbO25LDpELQwmReRgGlHHG8/Zj4cs6ttyiUnajzNPdBCsJg2tTrhH9yLU0RBP6+fZxkymbD
	k+6huKxRa3tKF/vo98CtmAbAD/2tmQtxPDJkz0MuDRSyRhZ2nTMaqOiZGAeD4/TmXBsbDBmVEsT/he
	7U78bixTJmjrMlnq3nAL2NkSJ6ueL2Gawkb+eIe0oOhxjY64v6ELfbE/9G0wLmCSGGJNe3faLHxXwc
	iB07pbxcqvN2OuL6XDx71Nj9a5gXPk95szMVGeTH7Ni3xPWNEza3HRsQfgULQYfwm/nZcyx30mo+tP
	wlAbdU2ZyXy43L+JQXQwRpqLe6PReQCw==

On the Acer Chromebook R13 (mt8173-elm), where the battery is behind the
I2C tunnel of the ChromeOS EC, the driver warns:

    sbs-battery 6-000b: I2C adapter does not support I2C_FUNC_SMBUS_READ_BLOCK_DATA.
                        Fallback method does not support PEC.

The fallback reads the length first and then the block, and returns the
same string. The only loss is the packet error checking (PEC). That does
not matter if PEC is not used for the battery, because the battery does not
support it, or because the driver disables it, as it always does behind the
ChromeOS EC tunnel. The tunnel cannot support such reads either, as the
length of each message is part of the request to the EC.

Print the warning only if PEC is enabled and is dropped for the read, and
put it on one line.

    I2C adapter does not support SMBus block reads, reading strings without PEC

Tested on the Acer Chromebook R13: The warning is gone, and `manufacturer`
and `model_name` in sysfs are still correct (`PANASONIC`, `AP15O5L`).

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Code and commit message were written by an LLM (Claude Opus 5.6 in Claude
    Code), which also ran the tests. The tested kernel was commit 4282ca8931bb8
    with this patch, further fixes, and an out-of-tree GPU driver.

 drivers/power/supply/sbs-battery.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/power/supply/sbs-battery.c b/drivers/power/supply/sbs-battery.c
index 853448ab28111..80048ff577339 100644
--- a/drivers/power/supply/sbs-battery.c
+++ b/drivers/power/supply/sbs-battery.c
@@ -366,9 +366,6 @@ static int sbs_read_string_data_fallback(struct i2c_client *client, u8 address,
 	retries_length = chip->i2c_retry_count;
 	retries_block = chip->i2c_retry_count;
 
-	dev_warn_once(&client->dev, "I2C adapter does not support I2C_FUNC_SMBUS_READ_BLOCK_DATA.\n"
-				    "Fallback method does not support PEC.\n");
-
 	/* Adapter needs to support these two functions */
 	if (!i2c_check_functionality(client->adapter,
 				     I2C_FUNC_SMBUS_BYTE_DATA |
@@ -433,6 +430,11 @@ static int sbs_read_string_data(struct i2c_client *client, u8 address,
 
 	if (!i2c_check_functionality(client->adapter, I2C_FUNC_SMBUS_READ_BLOCK_DATA)) {
 		bool pec = client->flags & I2C_CLIENT_PEC;
+
+		if (pec)
+			dev_warn_once(&client->dev,
+				      "I2C adapter does not support SMBus block reads, reading strings without PEC\n");
+
 		client->flags &= ~I2C_CLIENT_PEC;
 		ret = sbs_read_string_data_fallback(client, address, values);
 		if (pec)

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.56.1

