Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006006;
	b=suXEI8iJME5/0kAR9W/dPZp2R1dZtdYwsPdWMR4FeaRjxDSnPlMtqhXHnx/dZzIfdbEw
	 wCus8p1LyuhQgtW4ZTlTHInXdzsFteuBgPlQuZ9Vb2G37uj13MhAP0M9dfg0lUkrufmgK
	 +e5NgWPQ5ZlGSaQqVjduZ934jC0eRtsLMmP01sae8WTSdE0niw5KiCWZsfSO1tIvxR+fl
	 Tks1Q2NWR+ipQs6sG6pULYE8Yb70omYihq5om6msA5TqYrE4ITCyHruXbNHiipxtvliv7
	 XmpTTRVQG2tCml2d/1J2bggdpGQx2qZR13pctFWJqMfUM9pBgKVBzw/hByTSMGYJ4pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A2c8fQQkvEp9k4f5lN31Zqn73FN1S04czgB2K1RTAhE=;
	b=vz7kncKeKi3w4l53gSQx1bEB/B5+bd9AUscOJtj79yRjXE8RrwmBH3aiVTY+NZQBIebZ
	 FBrcwU0sfuKUmh2G3fgwRhnD8nHTq1ygXNclgeqkdgmDBXyKeYoqzoNq0pG+SPDlNk34q
	 4S4A+AjFZOzCGZXqphBnX7SJHEOyzhJQ4C9K7Q5lEAR+Zi7vBUwlp71kn2mMHWdnZA2GL
	 jOP6bRBAKBOIqRBeJqVfpMltl454qXOuUBuMVCaEUR7t0h4LeE1YaUhRbibwqcv7lO8Uy
	 6b4cu+8yr+WV5hSd90Wrm5XCbGw7GDV4YJvdV4CPmk/Gypu24qgkII7rB4JqTD4C1OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mlrp/R1O";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136E0606A327
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 16:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 136E0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mlrp/R1O
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso720869f8f.0
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 08:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006004; x=1797610804; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A2c8fQQkvEp9k4f5lN31Zqn73FN1S04czgB2K1RTAhE=;
        b=Mlrp/R1OfT22+FjabU5pldVMq1HAxQCXk3lEtp79qgaZ8vO9SViHJEG3cXQ4nNLGDl
         I4aoueeaswUG9OeUbKtnhP4JCKt6oxzXmqaMBY6G+8zWAymkWuIAS72wYPqY5FCrJcx8
         2OgYWlYXzvUOCwQ4UQ8gLzSayoD1gMh3PRfnbjMkPJI9LAhKWKbBG+ju8svVvwc0jC3u
         hDlUBIbqDCmLoxkSCf8ilxFvbnbmX8Fr0njkbVpDg7bFW3f+eIzBqKfhcoTETMucT1mO
         zD6Td41Otz9iogkEF+0tucpbdQFP86iWY4sPGekD6+wZy6o6Mba4Q97hh876do3HHWLq
         tqKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006004; x=1797610804;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A2c8fQQkvEp9k4f5lN31Zqn73FN1S04czgB2K1RTAhE=;
        b=psYtmBIBydL6Vepp0vizQSIYNqOs4kUdrGbtLW0QyaIwEILziKmtKrih8eu4fYvGt2
         Y826mEBxFHTJl8B4PoJ7Z5zqe1qcot5ri7nGLedlowQiUwAK1FbqMVVlN5IwIhhGpeEJ
         BHusZFYbOS48LAx0PVPFJOVh9HigHXkhQHCHXqB/JSbC6NKMrNYkX5Df579wXZCTiPfK
         39+6xfYtHwlMvTOpktQITey9hJEUNzU16I6Yeefxdp1NPtz8b51Z1OkzUfbaj52GC4r2
         Cf5abwH8H2aSUMZtvpNpP5IiDCbeQj9BHerEYnAkTVH2FbWS6sFLKUM/OED9OzKKL2BO
         KCJA==
X-Forwarded-Encrypted: i=1; AL+hErEUPZdjLx4Zl5D7AXCHBpUes0jSZxfkENnoSm0Ygqub5IX0Db/CdxUy2RzHKt2uF0bxFW7APv8ePQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGQvS7WRwJOYUbukB4W6ILsv/9q0bTIQV4uohySLW5pNUm2DEhR
	WlWxJ2nPf4yU6j32QHSw6EXdrDEHWFkMI9QoFKJPXXaLtbbui367o4j/
X-Gm-Gg: AZFdTZcj6LqgNzYJSlQBW+r6Qnv6kOHf0RIjNs+k1GYffk117i3qYrqfJMcBlPdz2Ag
	N8gplqTEpKE53WfGJTex9cnu1Ztseq40Ez3rIuEU3wyxTSKdL/AwYmEtdnm/PkOh5hvxoHFAayP
	XStpHP3cABTE00CN2ccHXtAl7G6p+lYj4xTIwsdWbh+1f2tXqeTFJmlsJwnLAJpK/zysl49iNqg
	O4l4oaKfXPcE1SCE8kKyWw7n5hbgyPCOxwvgJtAoW1NE5aECkI0X8Exa9CRerXm4Nqe/u54Gqyc
	X/qszjPjn7l9Wg6v0GEJ61eGtOwv21dMj1WaNOOUcvOp9RBKKb2dSh8iW8Sog/KAOMMn1eBePzT
	ZqWmTdYbOHX9B+MVQz1wZFAL617hQfsNOvDmFoHwBMqm+K8LInVdw6rV2hJRkH/pX08RPAdXSHb
	Ii2NtMKbvXwXvi6+nIPtCT08CRJpMxUL+Up+mAnNDmnpOyXznxnB3FrMxJvNgimir/s2m7e4HhJ
	QcYt6eMVqC5krhyQzcEMKxTJWtdsJp2ZdqVE/VKmjcOKNkvC6617OHcXoLwBKtzmQn3H1n4UGeI
	vBVRpoEMt52UWsx2TujgI4Q5Q/Smcqws3Cw7Dmvza0Pf8R0ZAd/UthGBluragw7tw8UoM/LCWw=
	=
X-Received: by 2002:a5d:5955:0:b0:4b8:6c3e:95e9 with SMTP id ffacd0b85a97d-4e33f502058mr4044701f8f.28.1797006004323;
        Fri, 11 Dec 2026 08:20:04 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f8b90sm6388213f8f.1.2026.12.11.08.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:20:04 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 7/7] power: supply: qcom_battmgr: Allow charger changes to wake up the system
Date: Fri, 11 Dec 2026 18:16:08 +0200
Message-ID: <20261211161608.1773-8-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261211161608.1773-1-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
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

Do not do this for the SC8280XP and X1E80100 variants, as their
firmware sends no notification when a charger changes.

Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/power/supply/qcom_battmgr.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
index 69473ea753f6..146cbdd88280 100644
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
 
+	if (battmgr->variant != QCOM_BATTMGR_SC8280XP &&
+	    battmgr->variant != QCOM_BATTMGR_X1E80100) {
+		device_set_wakeup_capable(dev, true);
+		pmic_glink_client_set_wakeup_filter(battmgr->client,
+						    qcom_battmgr_is_charger_notification);
+	}
+
 	pmic_glink_client_register(battmgr->client);
 
 	return 0;
-- 
2.43.0

