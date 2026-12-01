Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135840;
	b=GJb9qViwxrrMf7u4E/MmG53V/78vGb1bUFO28Y17Kp3HUhjiXYmbiT9zRGTrMP+nIuGf
	 aqffbxKq6Ryq+HBix4lmBFeo4ICRojqBmviTvED1Qk+Lu7T14R4z5S7xKBor/u8XT+CvW
	 R6ESWjSZJPzL/tWXGhzXp81/R2yp9JMDVeHAf1ZNzsfgyVxoapWPOVj93EnTFWi4Y5VLv
	 UCmZUXfLVUVbFp97DEFid//A+qvw/ngdMNyNLOX71X3uqwmep3KR9PkGKXW8LpqCde1Ua
	 IWlvbxljgtAArYgmYqksiR8pQrBWHaZl5+7xJAWnmpqXyx4iA7gAB2i1NZ7FjtMiazA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135840;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=2zZpDNwFW8OSQ4KULzF0ZVTg7tCKAhCm76XVLSnitDM=;
	b=tD6AREA0VqAhvnh8JN/rEVbxtcnX5K/HeodjLlUl9XZTSMYAbEjvvmaQryqAYD+B+Lzo
	 7YAUBt06+7Uvys4X/HEwojcwrpi0Q0JNYNjQO4rruQkPBdfe+/j4xKVOVJur1lgfZ7cKz
	 zTAwcUVdzrra4z41Y9FGkqW5Ldi67dSPfb6Aq3TMTjkjfNkKyUGppvUCCpYAwvekQiElF
	 heYd+UgAqrBrTtKf87HXoMBZOcgJqc4j6fwgekwjILZ04iidhPOqPztooq+1JSrS19o2d
	 mMnfpY+S9M1yWhAIRMVDyi/uweHFIGAn2hVNwtBNvaO7FU+MobLogCpSZEzwLKreLLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=WA+sZo4N;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23EC4606A698
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 14:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23EC4606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=WA+sZo4N
DKIM2-Signature:  i=1; m=1; t=1796135837;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:As1I9A5LuWaaacR3QbOcEBOs1Jpi
   hjb3VBePhIXsTLWsrmqoUD8clvOzPtNSiwXmE2Ej/ZYCbnsm9au1dCJRFDi9JHI2Km89x3kD52T
   pgXhUtmA7JRRczd6nTUAp19k0rTYy3mKP50WAVmYsfESs7aTgdsW268E+9Q5L8xWUT6fgeKIN9p
   k27orst40+1h9hFoqGf2SwUrRxl8O4yh60io6X+lx0feu10bioApXCKqAqfq/rmPt7L6p9ZqqGx
   3C0FfKO0px28fJgftXS5RwSFNLzaSF2Xk/8tGXJ893zLJH+hXihKRYlcVMQjFd7V7ubfMvyVRmA
   sAF45jTsezNjMQ==;
Message-Instance:  m=1;
 h=sha256:
   ctt2eOrzgRCKeJwLyjyKYxEFRFi3iwXUhAwTHeUWsvU=:
   h0nLOIv+TJxSj8VgsvHCFh+d7yDhkMOmhmOZrCbex98=,
  sha512:
   k6Q3E3Je8msAQondPVl29vqkPQEwZ9c6zuuV+SQwwR69Y1cIjq4u08FLz7Fl33KXqYzgBQFxbXiBipqahwNkDg==:
   /q7h76Ez+q5zuSHZ8IogucxSq/bn44J3umRgP/0K5SCkCZBgCvIqBGZt6nkLEmgbD0W2aB8qGwA89UCg74aviw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796135828; x=1796740628; i=w_armin@gmx.de;
	bh=2zZpDNwFW8OSQ4KULzF0ZVTg7tCKAhCm76XVLSnitDM=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=WA+sZo4NmHQ8VoC64d2c80zCqRbd3ufnQN2cpGJCXLK6v1uIkJjyKidoFuCTTp94
	 AoHYX++S+nhJaZ5X9mGOl+jvQ2jO1WFUzY00PqEJNqwcQHZgHeNAib9KxTsKBbjGr
	 goD0Jco8/L2MqYNLwyIEpDsePdhDstEEI+/9mNldAM+nDUuXQC8kTWLp4JXb7tDy6
	 goIYlOcqgzLgzpEW7zsZr3PzA4WEJ/O0h5Nsb7ktGb8JJ6z6KYDPttgayjhnC2/cT
	 obqDucd+6Ozyh664mYnV/hf74xr/s3W6Tv0pJy6iTwWZH/j5PM5zqyLh5QQXxg+po
	 w4LvHzGPo4TMPbM+xw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MgesQ-1y8XXc0TXg-00jDOQ; Tue, 01
 Dec 2026 15:37:08 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bifangknt@qq.com,
	nicokessler@icloud.com,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	wse@tuxedocomputers.com
Subject: [PATCH v3 4/9] platform/x86: uniwill-laptop: Expose battery health and cycle count on all devices
Date: Tue,  1 Dec 2026 15:34:40 +0100
Message-ID: <20261201143645.312632-5-W_Armin@gmx.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201143645.312632-1-W_Armin@gmx.de>
References: <20261201143645.312632-1-W_Armin@gmx.de>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:1kZ2GqYfBxrMeo7o3R9MGI14iiz3Es57fWu7t/0eu8nOj6yU3Pi
 VYGqR845HzEFuoustNB5ASjZOqusr0M0tCMYY50w+Pij7eF1TIfAnt4NhvWby3URlSqQwo1
 tGVeOACSTYylfA9I1ZgaRpTCikxxrUoIsDS4Va2KQJM7dCK6QFc8s9Z6o06N1vI1Ae0xgja
 yTueDsMmC+RK57XLDNafQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:pUZOBJFlcjY=;fQg+HZxij707zWD8xPLuLa/8ioc
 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
 9Ac=

We can assume that all passive battery properties (health and cycle
count) are available on all devices if the underlying EC interface
is supported. Rework the battery extension initialization code to
always register a power supply extension with at least those two
properties.

Reviewed-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 drivers/platform/x86/uniwill/uniwill-acpi.c | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platfor=
m/x86/uniwill/uniwill-acpi.c
index 01d90e94ee1d..179588ccd739 100644
=2D-- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -2171,6 +2171,7 @@ static int uniwill_battery_init(struct uniwill_data =
*data)
 	u32 charge_types =3D BIT(POWER_SUPPLY_CHARGE_TYPE_TRICKLE) |
 			   BIT(POWER_SUPPLY_CHARGE_TYPE_STANDARD) |
 			   BIT(POWER_SUPPLY_CHARGE_TYPE_LONGLIFE);
+	int i =3D 0;
 	int ret;
=20
 	if (uniwill_device_supports(data, UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT))=
 {
@@ -2195,7 +2196,7 @@ static int uniwill_battery_init(struct uniwill_data =
*data)
 				return ret;
 		}
=20
-		data->extension_props[0] =3D POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THRES=
HOLD;
+		data->extension_props[i++] =3D POWER_SUPPLY_PROP_CHARGE_CONTROL_END_THR=
ESHOLD;
 	} else if (uniwill_device_supports(data, UNIWILL_FEATURE_BATTERY_CHARGE_=
MODES)) {
 		ret =3D devm_mutex_init(data->dev, &data->charge_type_lock);
 		if (ret < 0)
@@ -2205,28 +2206,26 @@ static int uniwill_battery_init(struct uniwill_dat=
a *data)
 		if (ret < 0)
 			return ret;
=20
-		data->extension_props[0] =3D POWER_SUPPLY_PROP_CHARGE_TYPES;
+		data->extension_props[i++] =3D POWER_SUPPLY_PROP_CHARGE_TYPES;
 		data->standard_extension.charge_types =3D charge_types;
 		data->cycle_count_extension.charge_types =3D charge_types;
-	} else {
-		return 0;
 	}
=20
-	data->extension_props[1] =3D POWER_SUPPLY_PROP_HEALTH;
+	data->extension_props[i++] =3D POWER_SUPPLY_PROP_HEALTH;
 	/* Needs to come last */
-	data->extension_props[2] =3D POWER_SUPPLY_PROP_CYCLE_COUNT;
+	data->extension_props[i++] =3D POWER_SUPPLY_PROP_CYCLE_COUNT;
=20
 	data->standard_extension.name =3D DRIVER_NAME;
 	data->standard_extension.properties =3D data->extension_props;
 	/* POWER_SUPPLY_PROP_CYCLE_COUNT is usually already provided by the ACPI=
 battery */
-	data->standard_extension.num_properties =3D ARRAY_SIZE(data->extension_p=
rops) - 1;
+	data->standard_extension.num_properties =3D i - 1;
 	data->standard_extension.get_property =3D uniwill_get_property;
 	data->standard_extension.set_property =3D uniwill_set_property;
 	data->standard_extension.property_is_writeable =3D uniwill_property_is_w=
riteable;
=20
 	data->cycle_count_extension.name =3D DRIVER_NAME;
 	data->cycle_count_extension.properties =3D data->extension_props;
-	data->cycle_count_extension.num_properties =3D ARRAY_SIZE(data->extensio=
n_props);
+	data->cycle_count_extension.num_properties =3D i;
 	data->cycle_count_extension.get_property =3D uniwill_get_property;
 	data->cycle_count_extension.set_property =3D uniwill_set_property;
 	data->cycle_count_extension.property_is_writeable =3D uniwill_property_i=
s_writeable;
@@ -2251,11 +2250,6 @@ static int uniwill_notifier_call(struct notifier_bl=
ock *nb, unsigned long action
=20
 	switch (action) {
 	case UNIWILL_OSD_BATTERY_ALERT:
-		if (!uniwill_device_supports_any(data,
-						 UNIWILL_FEATURE_BATTERY_CHARGE_LIMIT |
-						 UNIWILL_FEATURE_BATTERY_CHARGE_MODES))
-			return NOTIFY_DONE;
-
 		mutex_lock(&data->battery_lock);
 		list_for_each_entry(entry, &data->batteries, head) {
 			power_supply_changed(entry->battery);
=2D-=20
2.56.1

