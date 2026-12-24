Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132182;
	b=IlcDlwsbocdOw/ue+ixXXvZ4izgT23rakel3fKdckW3S57qvzhJjEbPQY4hmqXxYdaRV
	 CG6dKd7riJ1dPMfGt+MptvfGBfxDsDEJNYU3CZrlbplsih1kEV98qtTReMXNw0FJq9QR6
	 MhR3aIxoWivFy8bw0jFLQr90lm1Cy/nRYKiej4QgQumeRkvDhqIYOjlbGB2C1zQqQXkAJ
	 QK0pSGd/rsYvLkQC8kvH0Y9yvtmeHds1PBOsQFhBiIazWdxFKUiaRBN9GwBijewsmONpn
	 5QWaQVbAcDev76OGDQXoSehf6qVCIsAYTWGcxS4Un9nnndI3GQL9n7FsmTWxvI/i+6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+R7PoU8DxS94KMMEKH9mhAw4k0o1dPzXYWu7ZiAnjBg=;
	b=TWfE4N0ZulaQsvbpNcemRLHKHszo7TAuwfv3qQuKQ2aMmsLMj+xyECAHJYoHvoo6n031
	 fLeIqavOAw0kpYFWniSX5NJYAbJh9j0wOx6h8+fRfZ/A5C+i7agWGHKGMgF3B8gKkAeBW
	 PuFTigVRcTDRg9NHYgaAuudMI2SkUgCMAb6Q9r4W1ZEwbQpYIfw4lH0E9NZzAanWThYAL
	 hRXbZBJoQekPfTqVK+zLMClWdCBR53s5vfPMJWEAMJ1/573yKGMHL4GiZNVJmnaa/wk5D
	 5ehQzwnIsn85ewiwtJS4D6TpaCHYukQnhPAcavWPqHg4aXCr07u76c3nu88pUG5/Ftw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L93EyAr6;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D55606A31A
	for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 17:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D55606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L93EyAr6
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38af265f23cso5983922eec.1
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 09:09:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132181; x=1798736981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+R7PoU8DxS94KMMEKH9mhAw4k0o1dPzXYWu7ZiAnjBg=;
        b=L93EyAr6hkswb2cm7rdCE4gRCt5qEsWLz0ioN2t0TxAx9ySgngwlN+elem338T+zMJ
         zCIF37aXKVoTDIsNYn4RYWAiLPH8MYKVGwEPA/FIdbZAE52AF/+YaxS0p5IfgJmZs8A1
         xFd+8biwWRsigwAcjckcddZq1y5kI79D0DRl0DCdfnYKxQt5u2EcL02ndB5UEigJWaTS
         cIaeqIWSmL73+nyNozvmCOZCy10QFjx/LlwW/e9/2O4WIIRtEMYEc3NvEHiRdTPYQpdZ
         9etEk5QIluTpU9oQI+CrNK88QT9S3zrvqRTJ1IysOQLgFUujW5E08DGd85Bzqsl6dHe4
         l29Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132181; x=1798736981;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+R7PoU8DxS94KMMEKH9mhAw4k0o1dPzXYWu7ZiAnjBg=;
        b=2ZAxjqZcx6xUslE0ktz4IPnxnnBWqbRAQ2/9im9/j2JCX9V4N8fKgc0lrN9z/0j+ZI
         Gxbdz4uUGnydXroqm9fjdlfI+ONk+Rg+XetVKozKvSyAr9BlnC1koS9cezPOKfhid5Sb
         +3/nvTy0PQVqWMTSm82Z3tqSsoxx7yft79mWKLlHneuAZ8PnS6gQJD643ks4y+mDDU75
         p2yDhbBpezaQh/xlkqHHM3QFSDx2E7rr/KAxpeAZ4BHUQQaX2V8B9zT8s8WZpGqbbInN
         URUFgyrevyGW6Z02XVcESIiklNPN7NiXs3cPsYx0RmUM/zBjTEH5vQyhSWT12PKbJqBh
         eXoA==
X-Forwarded-Encrypted: i=1; AL+hErHLhUSp9v7AzHn6QPYL6OxjDZ6OYO8vbJncypMq2YtDOtsKxjdeYlH90u/SloS3CWSRdSULnA5hFg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE9+3Ad8WojUSnuL0OmuAveBKFqvTDZFwzLBfdRS3qioSx8erk/
	vYJECxqnpt4a7JgZ3jUWusr3ywvAfJozUzfCO60D0ilB8vQyLWJfhVxA
X-Gm-Gg: AZFdTZdDX0dPCAfPiLg+UTjN7bFLK43l8F2FDhwg3Fi9awfz59RNuAY3MsR5pXXD4y5
	/Nxgg5t4SFQ/f+SGX0/qF+1gHimEOn2ASewQEe8/zcSHU9smf5Cw0WB9X/6AEaQi16V85QlfI5e
	aRq3uQKgPBx71nkEPQYve8JOMepaxibed830KNkcj34XKXohH4+d+xyUzvGuopTvqCmFobpr+6h
	tV0gSp8abz01VyBqUBgRj05remsyNA38IaRaBrFVW4/3SUjyAol+gtIXPbnc53gwlhULaHCahA+
	6gVJnjTTxR2vhsranW8tZIs2vno0tv3mL/drD3zklBDQIJgDBtzCZpAAMgbdP7OB9/3A1iwSimn
	xB3ViF4IEKtLwWWtmA9J/RFU3A7yYWVWYrOwOhbrtU80SnG6Vz4QWvHdwo6pGZqJp29tdEpniFd
	qNx0Swic340vaUeNSHCQqGgqsmhQxVVpCfdJ33qQS0vjfBUNcbnDN+0MWG5ljDjox1kHbhCVUf1
	0P5uzodXZP/F3M6LrCo6YIZFf42RM3JDq+MQs9FEFlBnSI6O6iy4MMa8E91VTuWf4742ijnueHy
	e6t990a1MD2feNozfbGk5tOo7/LWBuqzs9CvSd4uvv0VGw==
X-Received: by 2002:a05:7301:e81:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38b277ea270mr13984812eec.20.1798132181262;
        Thu, 24 Dec 2026 09:09:41 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm52872410eec.10.2026.12.24.09.09.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:09:40 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Frank Li <Frank.Li@nxp.com>,
	Peng Fan <peng.fan@nxp.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] thermal/drivers/imx91: resume device before devm clock teardown
Date: Fri, 25 Dec 2026 00:09:34 +0700
Message-Id: <20261224170934.1874273-1-congnt264@gmail.com>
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

imx91_tmu_probe() enables tmu->clk with devm_clk_get_enabled(), while
imx91_tmu_runtime_suspend() disables and unprepares it. On unbind, the
device is runtime suspended before imx91_tmu_action_remove() and the
devm clock cleanup run, writing TMU registers with the clock off and
disabling an already-disabled clock.

Add a devm action right after devm_pm_runtime_enable() to resume the
device before runtime PM is disabled and the clock is cleaned up.

Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/thermal/imx91_thermal.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/thermal/imx91_thermal.c b/drivers/thermal/imx91_thermal.c
index 081e9f812886..4f14c1b9685d 100644
--- a/drivers/thermal/imx91_thermal.c
+++ b/drivers/thermal/imx91_thermal.c
@@ -172,6 +172,18 @@ static void imx91_tmu_action_remove(void *data)
 	imx91_tmu_enable(tmu, false);
 }
 
+static void imx91_tmu_pm_runtime_resume(void *data)
+{
+	struct device *dev = data;
+	int ret;
+
+	ret = pm_runtime_get_sync(dev);
+	if (ret < 0)
+		dev_err(dev, "Failed to resume device (%pe)\n", ERR_PTR(ret));
+
+	pm_runtime_put_noidle(dev);
+}
+
 static irqreturn_t imx91_tmu_alarm_irq(int irq, void *data)
 {
 	struct imx91_tmu *tmu = data;
@@ -315,6 +327,10 @@ static int imx91_tmu_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = devm_add_action_or_reset(dev, imx91_tmu_pm_runtime_resume, dev);
+	if (ret)
+		return ret;
+
 	tmu->tzd = devm_thermal_of_zone_register(dev, 0, tmu, &tmu_tz_ops);
 	if (IS_ERR(tmu->tzd))
 		return dev_err_probe(dev, PTR_ERR(tmu->tzd),
-- 
2.25.1

