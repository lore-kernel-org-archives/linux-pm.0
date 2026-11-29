Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960056;
	b=uI2jPJ7JSddzAVXXi/xr2IP0Jz4HqcR6k7jKcED2bJiIMGrdkNE1LaOITuesndBHyEcO
	 qxtRS9Gd/yayeAqN8IJ66+aG70Sus+pVvF0TSncpWzwDw6TBO8FWv6XdAOAok1bi2TXVg
	 4wlGYMKaDOP75X3wAG6tjr0n+ilxNI8rw/3NGqlKNTnsYrr1mKpXcNwV9AtUDXJoYtL+g
	 9rTRZHuXD/8kC5ZszgLQptdoSTHShAP8WILF0PoGwiTWfnkn3u8DbCEDlmEZVCytUOpu9
	 L5jL6v2Xdt7OqeXyVihM3BxPyszTMtCwb7jt6lt3L9zLNQ5LoRvEUnyIE2h3O+0LotA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c3HxvijRtd/BkrDSFYp9wkHwY0sZTchhhkV3xWdG9Ws=;
	b=UXfAyxYopHjMqU4pEL9VEXstF6QDcs/sQJCeUrQC26TNTzpXy4RrvggoKztuBlD5MxWf
	 C1yO377AsbaSpZS8G/3+ZScrHGeYL4Dfrtqvf+/OxPow9ML5/7XsubLmG+RqXWuhRN6tm
	 OX+Otue3TFTdMHHkgFx70G5jiABG6cpIov91uCidlgW/jHxIgEd6thG6IQQAA+vydsUrs
	 MZdteVVje2t/nxDW2fQGs/dW3m4bdfQ1y1mPrrxjbGIIgsYx2ODAFzQJF873aBTJoVS0V
	 RhHcAglkSk0WPoMDCnLjN3MKHMSubzv1JkGcNJpTqmUwFk4Wz1sHDzNcD116WPdn6XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ultMkePF;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A713E606A325
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 13:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A713E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ultMkePF
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so46520955e9.3
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 05:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960054; x=1796564854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c3HxvijRtd/BkrDSFYp9wkHwY0sZTchhhkV3xWdG9Ws=;
        b=ultMkePFvBOmUIO7TIWZZd4LpoWzgaT4Zpx/a7ed7R1em/MmZLAICXSZVeMf/CBaMQ
         hSLSvdAn2OXuMkohQMQBokmNOCzxz6jqxcEHNSFT72NB25k4vd+TkojYVD7bFjuyF9hk
         pM33soUlnXH8mfINK6kTo1AWJ3bDVmPtzhJJPyTQo+Fg1m4zOvxVct7nWYVeY7slUV21
         c4FxIrBHHsMqzBvNVgAorTrswVZoMk9QmDjYvEDvoh8gOKNU/9fRGoeI9lpVvTxcWXF2
         /JCs4xt81khkk10jO+isOIfvqbTSeHCnJoEPeTT/y7vPFefGJUbAvZs6rLcb7KF5t3Sp
         00Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960054; x=1796564854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c3HxvijRtd/BkrDSFYp9wkHwY0sZTchhhkV3xWdG9Ws=;
        b=bQM/tzw3/JjSJm5QzFm3c7PdqWcfdFgE4sGRLWBeAexTQ3M6cS47vGSsDI2Se8MsyF
         ym4f2gHMtKPfOSfVsdfNvGI3H9BiDzSx9FI34yHQrDW4YonSxu1v6PJCK2op166GankH
         G7xXOmOscJOzguNSlU3rnRH1F5ZMwHi1sMRp9S/ihSH3Ucot2R9G90UyZX4UV7ziy05n
         1nwUXJfUg4dfTZy0T4e4rxzUCWJA2HDcmKCBU/QM+5ODr+fOh4qSDyu6RDNYLhiAa0T9
         UDTqP5FMiXidAMR2mxCb84ZHxZS32iMTh3T6I9UNAaeIaZgSKeiziyvJYjYMtNIiWIiD
         4hlQ==
X-Forwarded-Encrypted: i=1; AL+hErFa3pX+Mh15VkFnAGeuoqmG8hNjMgtdMDUcPsF2tw0PeyLV3ciNqFx8+sutq0YgHAbX8CxWhVSg8A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/UiP/RrG0c+cNA/6qz+EM0HLAjT2Ox7lvo7w1jf0UZT9Gfe4Me
	p8qlcyrS8Ldoca3YxuW6+3crQXapFivc6EaUBryihSFU+VlimVieKy04
X-Gm-Gg: AZFdTZchRUbXaBGLcp57IJlZNpZav7dNvFIEHZVnlyoClpRIJdoz8Z8a+U5eSn8bcQ5
	8c2gLOHv0MpkNL61Po3MM+KU+4loFHQEBYq8dG98VGAXWPI0nPNrPRdFWmDmT/OC3WZmJf2BhUE
	otPh/2UvBcvuSUayUr2Yi0ZOtEAjo6v35eEtqczGI4ea7nHCQjoG00Z8FS46ETcalVQeSwv9T2y
	4QuHu6GvuLxb2ZM8k2W6g2AuqTudeZLUfgNIkmk3ZzNlIubuilATVU1+iJUTV+ibQp75aFQmtkF
	SbsVy+qZu8+/2MgGikerxY/711lwDStPzfCKFASjW72TbIWhul7cLx4CDlKBSP7weF/JlLs1wYc
	YS+qD13Feg9p6x5E54G92i9Fukbe6gRl7BkqeWFcYuJ5Cx8DokeC9v8N0JAaAFS3czFGqUTss+3
	WXO1GAQkazo/RRkcSCUs8xTNG7Re9mp8+jFvAu0dlZmhas7QQPotVMGZGLctu4jnBKxepoLBbWq
	KPlaSe5PU19W4L2GaKAHrJprEEiYTD5553J1nEkqoNA0sVLRlF+7N2pN1IG19H50CsRx3KGCRlZ
	qZ6pQVjqVhK2Jc05V41VzsiGauyCeZY/fTkfdbBHekrK5XqsIEkChJO0
X-Received: by 2002:a05:600c:c4a2:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bb88807d87mr621864915e9.7.1795960054072;
        Sun, 29 Nov 2026 05:47:34 -0800 (PST)
Received: from localhost.localdomain ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1337555215e9.14.2026.11.29.05.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:47:33 -0800 (PST)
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
Subject: [PATCH v2 5/5] power: supply: qcom_battmgr: Allow charger changes to wake up the system
Date: Sun, 29 Nov 2026 15:44:41 +0200
Message-ID: <20261129134442.579-6-tvlad744@gmail.com>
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

Most notifications of the battery manager report battery status, which
is not worth a wakeup. Changes of the USB and wireless charger, like
plugging one in, can be.

Make the device wakeup capable, with a filter for the charger
notifications. Leave wakeup disabled by default, it is up to user space
through power/wakeup.

Do this only for the SM8350 and SM8550 firmware, as the SC8280XP and
X1E80100 firmware sends no notification when a charger changes.

Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/power/supply/qcom_battmgr.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
index 69473ea753f6..9902192b2921 100644
--- a/drivers/power/supply/qcom_battmgr.c
+++ b/drivers/power/supply/qcom_battmgr.c
@@ -9,6 +9,7 @@
 #include <linux/mutex.h>
 #include <linux/nvmem-consumer.h>
 #include <linux/of_device.h>
+#include <linux/pm_wakeup.h>
 #include <linux/power_supply.h>
 #include <linux/property.h>
 #include <linux/soc/qcom/pdr.h>
@@ -1723,6 +1724,20 @@ static void qcom_battmgr_sm8350_callback(struct qcom_battmgr *battmgr,
 	complete(&battmgr->ack);
 }
 
+static bool qcom_battmgr_is_charger_notification(const void *data, size_t len, void *priv)
+{
+	const struct qcom_battmgr_message *msg = data;
+	unsigned int notification;
+
+	if (le32_to_cpu(msg->hdr.opcode) != BATTMGR_NOTIFICATION ||
+	    len != sizeof(msg->hdr) + sizeof(msg->notification))
+		return false;
+
+	notification = le32_to_cpu(msg->notification) & 0xff;
+
+	return notification == NOTIF_USB_PROPERTY || notification == NOTIF_WLS_PROPERTY;
+}
+
 static void qcom_battmgr_callback(const void *data, size_t len, void *priv)
 {
 	const struct pmic_glink_hdr *hdr = data;
@@ -1896,6 +1911,13 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
 	if (ret)
 		return ret;
 
+	if (battmgr->variant == QCOM_BATTMGR_SM8350 ||
+	    battmgr->variant == QCOM_BATTMGR_SM8550) {
+		device_set_wakeup_capable(dev, true);
+		pmic_glink_client_set_wakeup_filter(battmgr->client,
+						    qcom_battmgr_is_charger_notification);
+	}
+
 	pmic_glink_client_register(battmgr->client);
 
 	return 0;
