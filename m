Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960024;
	b=mgn2M6mBRW5B4gvnF+PaW16Xtcyjw5qPdpDXyVBzpRMcsX677Jycf7ofVsm/JSWXr6OK
	 kU4l7Gl6LT8Csc5Jk0eySjQkKsjh5iSCegu7lXjCiGHlfLJDrn/yo5J0/Mvnz4NGWiUS3
	 8Y/0u6l7ZIhtdCPwZx/DYKOg/O6av3Y+hcvGMh3B2Nx2JcL5u+DSimIwe7g7wV/UpPczT
	 N1/L8aTOLU5jg3GeVPbo7XPNZlOwy8T5vh1GRqLn+XESQoVIlInXcs/KKIkpgefXrFRQn
	 9c+ikdrsnpW5DBUVi9QExNOIu1EGZ57AL61z9WFjhculE2PFPt9fWhOO/j+Gm74tT3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mzvxv3kLP94OiBalWCEmhmurpp02pelzYldx5KNJKRk=;
	b=SYn5csjBSyjg1wPSv/VkDopaSLEQ/WK4oaiEHmZ+62prIjtDMejWpyF2X+pWJe9bfOkI
	 GAxlIzpbQYMXcrcBruwsQOO/NMJTgNZV+BrJa0NNCJcEuP6XiPEwSz/FEa882IDjtdKop
	 stGG+nsUj2LaG+vbOWJ8z2mRcJ81c2X89vuDL9J/t5iF/OlskTNTN0+G5NIT9GH8eMMcy
	 P2LKBRLi1LtNWNt3nUTU8X7BN/3doJVxKNW4zQKOLrFv1TnLwM0yjdoh0erSajCRcvjoI
	 j+yzOtpfs8eCi0Z2xVMXK1gTOhWpdt7OB+Kzf04/HfVWtNVWzQjanv49Pwzn98AUw8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmLFxkBI;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08D2606A31C
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 13:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B08D2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fmLFxkBI
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so87060885e9.1
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 05:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960022; x=1796564822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzvxv3kLP94OiBalWCEmhmurpp02pelzYldx5KNJKRk=;
        b=fmLFxkBIYhhrokpLnaGTbzBBxey0IyV6zcSblmVmLjQ4M+bEoRnNwpRSmkiUPg8H4e
         S+sk55nxUieQRif2QbXkgrfjPQhVpTf/VI3H8s3rljuwzLPW71GGQuBuAHsSUKwsUmqp
         cvhxQlBKVYm2/jgZyLWf38ndRsB+kYABvtHCuaEOpI5smL5EACBn3Xn8D0ClwyXs4EEO
         xpR5Aac4XIRTMoCQ2ZH14zxXNYfquWiQo3EiI6wLH9W90/MVNWE3oQDoj3mR2A1zS2qv
         zzXn4xrGLi2cTjWuoSCkDV0+QzbeBRq4akYRjRvcpSLdVR4K2/S5o+yWD3h1xNZUCgVE
         C3tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960022; x=1796564822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzvxv3kLP94OiBalWCEmhmurpp02pelzYldx5KNJKRk=;
        b=OEqwC7Hq1iECFnpr/UXeYAesSKrJcZoqAmqa2HWAdQNkIYCu9mWri6m+bxk7sEsjz3
         iO1c1kFHdkjZQbXv7mkLrN28SzHHZ+YkGDi+Rh+oEGBT3Dr+yq4dTq0GYq7VWTWXB0xG
         DSy+FLUI/bJ+NEGAKiKgjPMEkNMSFP76/wM3OfqJO+Ho6Ce52N54hpg0z1MMQEy+ZjlD
         fyilOovM2f0ZhfeknvE1B6ghdXqjJ/u5iXTPVXEgJlMi8g9HzBpVthqWJRhLCQ3Zug3Y
         GCerAT3T7YR1pPHTjWVI7/5tY7ZA7//HdEXL/hdsOQfwVctVOgqIYWDQP7O1zyJjPXdW
         CHBg==
X-Forwarded-Encrypted: i=1; AL+hErEhw4H4zcsgBQHQPMZuIqVC4bxZhEDxrtNBAHNomSX96RKcK+544B/lXVantQtnhRXR7Ok51FAgJw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8nOCspkinZuRbD+VuvhTlBdJf+5kii1EORxUDHCo8h3VVsViC4
	IrQRmr7j6hNJaa/fzKE0U07538bOC18onsF8VjNqcJm2HtA4vzO//AGA
X-Gm-Gg: AZFdTZcGhdwXx7fuRGJTsZr+X7Mccu/2sL5TtLht9l5irxwG+A+jPnlKWkyjTBx3irT
	GJrFlmOs0UhV1BcAyU5eHlHjRqW6XgEBmBBY7hsCo+quF7p21jAaFS6hJwv9D6AXs8JQDdvvz7H
	rNootWRfnvLGQRyZMMuURBw05ItLLncQVpFc78ZS4jH8S7zEQ5DdRcd0pAHAymNny/STt+VJRK8
	I4AHzdRD4zWli2UEmdD/Srbdhou9ckyVF59RPJmk+yxQqumFp0Ei1uldQNScTBGSkBlc8RDIhWX
	XnOmYjiDsJV4x42cYDXCl4/YZ6MT79eIVqCx50hBsw/GAlaMuLLiptV+tOFAuiKBm/jstzusgqK
	FGj6/QUtDNUn4G7P9VEbdzB5V1U50TUllekaHbGHMhD2H32FcgXZPEHIy53eYnFoZni7Xss7s5K
	coFupOJqSyLbj1byT+jq4BPfxNDJ/li/jMUW68O8gARjnDISf/I3MOErhQ6Nq6d0EXT0D9iNi+N
	owszpwKFLNOVZN8XK5Zi1/TVmgPMtKqTmzKyLXGuoNx/foRicnNVGBOeO6/44tutN9YX/lDIaVX
	rumY6DRZV97fKus5JTOIlol2dsq1ec19Pl2B7V2TZx5qNoya39aUEJV8
X-Received: by 2002:a05:600c:828e:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bb8878702emr647406115e9.0.1795960022039;
        Sun, 29 Nov 2026 05:47:02 -0800 (PST)
Received: from localhost.localdomain ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm891116685e9.3.2026.11.29.05.47.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:47:01 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/5] usb: typec: ucsi: glink: Wake up the system on connector changes
Date: Sun, 29 Nov 2026 15:44:40 +0200
Message-ID: <20261129134442.579-5-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261129134442.579-1-tvlad744@gmail.com>
References: <20261129134442.579-1-tvlad744@gmail.com>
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

Enable wakeup on the device, so that pmic_glink reports the UCSI
notifications as wakeup events: plugging a cable in or out brings the
system out of suspend-to-idle. User space can change it through
power/wakeup.

Jishnu Prakash proposed the same [1], with the event reported from the
callback, which now runs only after the system has resumed.

Link: https://lore.kernel.org/all/20260722-ucsi_glink_wakeup-v2-1-b43dee56df24@oss.qualcomm.com/ [1]
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 053571027182..a0e28ec715bd 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -7,6 +7,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/of_device.h>
+#include <linux/pm_wakeup.h>
 #include <linux/property.h>
 #include <linux/soc/qcom/pdr.h>
 #include <linux/usb/typec_mux.h>
@@ -462,6 +463,11 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
 		ucsi->port_orientation[port] = desc;
 	}
 
+	/* pmic_glink reports the notifications as wakeup events */
+	ret = devm_device_init_wakeup(dev);
+	if (ret)
+		return ret;
+
 	ucsi->client = devm_pmic_glink_client_alloc(dev, PMIC_GLINK_OWNER_USBC,
 						    pmic_glink_ucsi_callback,
 						    pmic_glink_ucsi_pdr_notify,
