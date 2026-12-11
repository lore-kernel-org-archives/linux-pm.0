Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005974;
	b=4XZd9isMRDQ5f4e947omNq4K/xdyI9KoD+9MHJMQ/0RNrQx+Yvv/L1Bz6PSszWl8HMDC
	 f2pMl0KU7i+WI/iKr1MiOi1rEL68qZFlKgqIN9XEDgKEMQTvjMhuJcuFEThTeJJc5eIEs
	 /eAssa9S3EPo1kSvXxKV/3JR3EGFmPcHnMKIJdLxQE1fOsXc0vzjwLOqPRNyC5fxgq9R3
	 B6aSLtqL/ikXoT1BxsccU/8x+hvVmvFmb7T84H5/jzoIvZWTJNBLz7ytdP2i2a4OdMP0b
	 XGMBIL0ELz6OkSoTfH1rhBssPQbiDGue00u6yDKNJjNUYB3lvbRrhu8H8V0Dwsllh7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cNHXOb0/yjhRf8rqXQ7hWdmMmGaBOTnX9G2CEvPvQBk=;
	b=c5h0qHBHzDj9BqriDg7HhvVgnuulF8up9PREvY0jQ+kVE6BWomR06uPB2UD78qBD814J
	 hd/VuUk59yp+j6+p3bMpmpmi2RUTZ1kTmk3fk1U02dYXkPYfbVNFjLPmitwKTEGNiwCKt
	 RA4XpNkcTOh1Bwy17xvk3i1eHmZi27zH6BfeQ09emmtTWo8a8UsEGZYNXSIp8u3VNFVPP
	 jRNAPX+mg4w0Yz+Z3WOq67yxYIK7eQUn1BoqhyjGL5ev9M/v4lfc+BqOjUcq5XmioemPD
	 Mxoa1Xc4QR0r8vcqWDUlLs89037O+IPFMJJEAg7W5+GZfOUn5ccIefmxczYhSCub5xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D9roaGg/";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91102606A331
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 16:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91102606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9roaGg/
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso9953885e9.1
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 08:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005972; x=1797610772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cNHXOb0/yjhRf8rqXQ7hWdmMmGaBOTnX9G2CEvPvQBk=;
        b=D9roaGg/sPxqsPYImcsQhtguU8+/2PWJPxK3rr0FZSJjsIqhWs7RjSRaSaskurc0c3
         Kd6z/h1bq+NkHamdRTETmZvOrFeYiCilwAazpf1mWxwlYZiZneZmxNirnRI+hhdK3c2+
         TTiKe0MDTp2p9WviB7+UDfvL18JoiJzS/s39HPPZrbTtO4I7zlhX3Nw8BNxSf98GFt/l
         D4hEyad4qGWVb6wAZ+Lxjj2kuMPKlgbilKLqW4wYlLARJWH7sA5D/bd3YmPnW4pTa27u
         hG2kmLd7+K7tq22vFJkknZ1bU/mhN8IXfrrxZB/1ok7Tt19kswXGZo1FFunOW7rZj5pZ
         FrAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005972; x=1797610772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cNHXOb0/yjhRf8rqXQ7hWdmMmGaBOTnX9G2CEvPvQBk=;
        b=wkKB3nMaA7GBCQP+zES+htT395DrIRJ+oNnIHLefgI2OZSOnXM6ZVR7ybV1nXXQxRG
         L+aLIUIWShQSbGHkZ+YBD3TmLDFuzJdGiEKH2JCSa6BE4Hn6TpQuqWI/YvIaBpR3vzXY
         ++6x8LcV6Q5oTEnq/8uSL90Px3H47+B7YE6ErwlrWc1sA0V4MZntGWzEJcd/YpIS4ZMu
         MbCr0u76Bkc9WERvVL3ZEdiH+l6r8NEbURrVhZomLqLuN+gTBeqgdfR01dOEh0YWxSrQ
         /mLgAlQeHp+q/ZQD1y7nQH5hBAamMutcQIgFB4SRSyWCgOmzNC3JgEq8L7qXebNdIuKo
         a4SA==
X-Forwarded-Encrypted: i=1; AL+hErFrxiIH4P0t7XuUPfZOAJDube1C2fIEHtccNnmV3VQ98E4lTFzvFOJywOl+KJCURHTrS0qFMu0D1g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+xyBoeSO/ckqwYk8rW858PbVhMoFRhTfONX3VnyOgiOF05irXs
	WKLw93+ha5F6DDUFq0H846UQ2vtMHpOzhSPdUmx3nlGDLFhwkJ5vk8zC
X-Gm-Gg: AZFdTZdxuLxEdY8ViBWQC5ObCe9KFG7pE/hL+sR7mQhwfD121ZYKVYggkYUsKmLAO3q
	tWj1X2uEbWpS8qhiNNbCfPjMYMDzuwD6ajNEarlvgEhUjzRjFzJuNcpL0sc3mIywPg5Jrg/k7fy
	QFT15YfvX5/HR+lL6sw2RQfrcT+6gMaYtIoIVO/qSwqhG4QGx8Fszb3a7OjVU52u9x0Ar7oKEb9
	ZbMpvIexgq0M56tGSWJZweLhRyyHog6BwEuh1oVUrfwTqdx7qZDoeGXFzIg0KDV6L0SGwkFUnYW
	TkrgFyvxAZ2LxB4+hC2/HfOz78wG5jo2oNVsl+nE/hVTB+ChoEvtd6yvQXF9WVpYkV3Tz8MSCer
	PbBLTmZE1TRWE8Z77MqLIG7vVBxcJa9CF6jTYfUWzrr3SQLViv+pqJkoaKrg2AHvpjg8UW8SQYD
	/ySVmLsB5QDRmYXZ3H/JWHzcT1yNB562Gd/nnFi01AepbV7KvwUATCa5MRNVCfdrC05wAZfUZrZ
	mCIE9zfNBrJF2Hdrl48A8cg8BzeojNwyoum7oHHgIIERSKBGlyso5/SY46SB3PS7jcUkAfTT3um
	6ION0ygeZeNh6NjPkrh8Rd41jDR+MFGriXiIcUwdz6cHNoP4vfL0j01YSaZiD9a9RUtuhrs6FA=
	=
X-Received: by 2002:a05:600c:19d4:b0:4bc:25d4:b8d7 with SMTP id 5b1f17b1804b1-4bc27be0f8emr61709395e9.29.1797005971855;
        Fri, 11 Dec 2026 08:19:31 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm83398405e9.3.2026.12.11.08.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:19:31 -0800 (PST)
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
Subject: [PATCH v3 6/7] usb: typec: ucsi: glink: Wake up the system on connector changes
Date: Fri, 11 Dec 2026 18:16:07 +0200
Message-ID: <20261211161608.1773-7-tvlad744@gmail.com>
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

Enable wakeup on the device, so that pmic_glink reports the UCSI
notifications as wakeup events: plugging a cable in or out brings the
system out of suspend-to-idle. User space can change it through
power/wakeup.

Jishnu Prakash proposed the same [1], with the event reported from the
callback, which now runs only after the system has resumed.

Link: https://lore.kernel.org/all/20260722-ucsi_glink_wakeup-v2-1-b43dee56df24@oss.qualcomm.com/ [1]
Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 74b7babe5d73..3205e5d53c10 100644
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
@@ -472,6 +473,11 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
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
-- 
2.43.0

