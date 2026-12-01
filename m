Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135840;
	b=j3qjpV42zqwR9XB1gCmwmgnJNesk7jPo7RKvAAzP2Zw60XzA8YOZfmI51gVlRahJfbwY
	 tnbqT0xONOe1X+imDgzcT/jTmpkH2YRAZ7ZWjtrFCNyXIFXzt3jq4tbXIWVhRqXR+vlDi
	 sOUylWPmNENDX42sfvu/xkTDAIJQiPOkr/g2jyV6IaylnGCDzK0exStxb+c5WHMYVVTtX
	 Gj4OXE5Hk5Fb/c97oxyHDYs8WW1Cqwt0AtFSo2NweJcL40SD2dQc8QFZFanncvRQZINZS
	 2hpjEzABm18N3E5XOJvgjdgkanVO5o9sebywiOUMmH+S+MnUHDDEa3Kmp1WjZ25cBbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135840;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=esYYnsyETGDWyapjCtIUV4G7NXe6Kiz/b/Qecj0FiRQ=;
	b=bnsB+BnwywEGN9UkmcbvdkMmi8sf7fuD5B2oJ4XSIiY8Jkzha0D+Iw3BKXbXcJ4ZxGKE
	 2mCidz9NigD0kQa/+ORXBXy/3AsvOWXhxaXMhAhsiirQDeazSV0IhQEp3ijWOSDN+Wbwt
	 DbKAdpXu+BODGepQOv+3UBV8/ppgVJS06MzKyIZYSojO+OTxy5ciG2IjxDfvfbPS6yJGj
	 LkGycXv4NMPmjsxJq3wMTDQibCihNHr836isw6Dgtqupjo6mvuR8KH+l3PvTRvLaJRlqY
	 8zUQ4fFhrEgvv69RkKBeFNoVLuxDr66BDJb6clIm/CjuaGl5/278xEyfUCFvZLyH6fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=OiHvjZW6;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AD8606A33C
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 14:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63AD8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=OiHvjZW6
DKIM2-Signature:  i=1; m=1; t=1796135837;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:CR4+JXuLTz3Nl8R+AxqL9SN+j0Q0
   7TgNZUM8ygkK48fQmD9JaCi3tkOopjupsjaNJFPqTsfKdUGFakjjelf00mIMW6C6nnVObTMh1MJ
   WQw/yY/RxOnDUjf2Ht5CJ2ktLssUWA5TAWnhKYr2Lr4WtpyfmSPLkjJsjVEmfDaRZWFSJ/Lqgrp
   zFvw+gW9ujhKevtiKGyx7y93lUnjlq0dYjZt5ncMRzlHRnbekNfreea2ZAuUQ7lCYcq5TBCa+lj
   G85oUo08gHtmta2TbD02n0VHyUC3hmqipIhvrp9P1sKh/C1OKa/3s6dhJy697HYiP2KZPO0CH/b
   Ip5WauzodltrLg==;
Message-Instance:  m=1;
 h=sha256:
   76eAt3cvBkZTy0Jeb/5APkMkMRheYu0R4at/Qfy6obA=:
   jgoATCQAkZVC9iaDXL9Bu1+2gNaI/fxezclN6/771Aw=,
  sha512:
   2Tcoa8SZMbU/T7eHjInpMxz6D48VARlQuo9NpjnWGCS+SdyEXgMjAB6c6SY1SVk7R1yf/KPxIFWEQngmVd4orQ==:
   V3mZ1FHrjI8DOpqnUUKW/nH+0qXYGcM10jcsXLFGuJfWCxfxAzO0WWehxFPkyAY8h8SaXTvdRH3RaQqzQoSofA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796135834; x=1796740634; i=w_armin@gmx.de;
	bh=esYYnsyETGDWyapjCtIUV4G7NXe6Kiz/b/Qecj0FiRQ=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=OiHvjZW6Y7uF/vl2rycrM8BrYanL86mFw5cNP4k4LSX//uWg47IP6TRTTw8iq4Ab
	 /kw1yjFldpZPq6So+j58C7h2wwZS3z/FhTnK9cteYwoV/cq1JR9xU0C3rbpQ9ONMi
	 r8gRtA2kxLB9gSbhCKm5XeH3O15nvmW5RyR9ierogBq1rF4QBNj1OEk+WAC7D1YQI
	 7jHetAdwtsbtyBeXtqLWGPHICKrue/ccxSMtxXK0Rwtbwze1Xl3SDt3Y7qndfmMfr
	 6gaOXjeXqIzQ9yAw90LFJZ+Sx2P0U6JRhuhZiH1vM608ggz3TyzWecau/BbHZMyki
	 RsIOXYQTQCYvQDxvxw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MS3mz-1xwHOU3ruV-00JcQ6; Tue, 01
 Dec 2026 15:37:14 +0100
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
Subject: [PATCH v3 8/9] platform/x86: uniwill-laptop: Add MECHREVO JIAOLONG Series-X6xR55xK
Date: Tue,  1 Dec 2026 15:34:44 +0100
Message-ID: <20261201143645.312632-9-W_Armin@gmx.de>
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
X-Provags-ID: V03:K1:ertwfgH3jf44L9YHWOKn8HHfMmYLpx4l0cTqMYUsyAFSkfPcMgj
 n9veaFef57tnizG5sASPSX0hp9spzXbzWyNAD747z7Rzmjb92T98NOoC41gF59NX7iEqI6u
 ORuHTubiAd8hfjiP6qb2mTWx7qr3n0sc5i4RA647ZyDQQ2ZaKRaAKeIt1kfauQZT0gr+ray
 sDavMuNbsw33m6Hkncctg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:gNTxFvH44ng=;30j+H2C6b9zLVQV9s+WiSgVJpfL
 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

The MECHREVO JIAOLONG Series-X6xR55xK is similar to the TUXEDO
Stellaris 16 Gen7, but also supports RGB keyboard backlight. Add
the necessary device descriptor for it.

Closes: https://github.com/Wer-Wolf/uniwill-laptop/issues/20
Reviewed-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 drivers/platform/x86/uniwill/uniwill-acpi.c | 24 +++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platfor=
m/x86/uniwill/uniwill-acpi.c
index 89ce1b30a9ed..44163d31537a 100644
=2D-- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -2797,6 +2797,22 @@ static struct uniwill_device_descriptor mechrevo_yi=
long15pro_descriptor __initda
 	.kbd_led_max_brightness =3D 4,
 };
=20
+static struct uniwill_device_descriptor mechrevo_jiaolong_series_x6xr55xk=
 __initdata =3D {
+	.features =3D UNIWILL_FEATURE_FN_LOCK |
+		    UNIWILL_FEATURE_SUPER_KEY |
+		    UNIWILL_FEATURE_BATTERY_CHARGE_MODES |
+		    UNIWILL_FEATURE_CPU_TEMP |
+		    UNIWILL_FEATURE_GPU_TEMP |
+		    UNIWILL_FEATURE_PRIMARY_FAN |
+		    UNIWILL_FEATURE_SECONDARY_FAN |
+		    UNIWILL_FEATURE_NVIDIA_CTGP_CONTROL |
+		    UNIWILL_FEATURE_KEYBOARD_BACKLIGHT |
+		    UNIWILL_FEATURE_AC_AUTO_BOOT |
+		    UNIWILL_FEATURE_USB_POWERSHARE,
+	.kbd_led_single_color =3D false,
+	.kbd_led_max_brightness =3D 4,
+};
+
 static struct uniwill_device_descriptor lapqc71a_lapqc71b_descriptor __in=
itdata =3D {
 	.features =3D UNIWILL_FEATURE_SUPER_KEY |
 		    UNIWILL_FEATURE_LIGHTBAR |
@@ -3158,6 +3174,14 @@ static const struct dmi_system_id uniwill_dmi_table=
[] __initconst =3D {
 		},
 		.driver_data =3D &mechrevo_yilong15pro_descriptor,
 	},
+	{
+		.ident =3D "MECHREVO JIAOLONG Series-X6xR55xK",
+		.matches =3D {
+			DMI_MATCH(DMI_SYS_VENDOR, "MECHREVO"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "JIAOLONG Series-X6xR55xK"),
+		},
+		.driver_data =3D &mechrevo_jiaolong_series_x6xr55xk,
+	},
 	{
 		.ident =3D "XMG FUSION 15 (L19)",
 		.matches =3D {
=2D-=20
2.56.1

