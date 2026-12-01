Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135885;
	b=06szzNfYKMY7WIPfIlDLOocSanrJfLLTgKPSkMkypBKn0wj1v/u0WWTUdWYYuWFDMQNp
	 NKhpPL4QuI/oALtDwnEVg9KA3N0JT/a2FoeLe4n9yn1G7jzthmRWAs9s0cHPgG2/ZzBKv
	 kGcDv3KIQ8mEUImQuRHCVMU1MtAICV+LITMq0IdyFYt0wBQob4xO5EkB3zldRQqas6815
	 3rrzZtm/11M4miiM0raOIRnnK9CQEgjw/bD2Tif6aPa0/O4jy+ZnP/cq9kQUmFJS81cZS
	 2MeOiSalKos/yJveTvuWanfm/ufG9IA98ah4PcQd/GEfgO19g5yQ1gPQWunkBW/opmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135885;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=5/CzByBNnwct0Hy25FkLVa+42+71+JDSZagHao7d5yY=;
	b=nXrOawJqVNNFGdRI4AdkpEdNQMixzzX+pCXcIwCJD6EJKuPGH1AHZpH+sApQXiG9yyyy
	 1CxQjWsBd/JS0b/D6m5b5pyF2lhSYFlZ4mUvLGNDOcsfZxhk+mMhF5ZCsAXOWNswjt9U/
	 UEpTiow3wbwS9Q9pmQ8rqCxGHlIry1SxvC1cbAu5W1LOawk1xSLGaIqBuK7eND8PFQm80
	 2QiC5p19QStREEuOL8ZtjhEnP4Dg1RD1ktzTf4bTuxUmZdhTsbeBbwPCgLutAcltFUSJI
	 Ph6z6edTe3O9Gq79gN1K/u2VPJcT9gnh947xoN++JQLKAE6XM9mxmygcXUvtUpiS2rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=ApNe5P5c;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C6D606A32D
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 14:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3C6D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=ApNe5P5c
DKIM2-Signature:  i=1; m=1; t=1796135882;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:b818iZvgjEKLL+KiaucZceSnsL38
   lQs7XXkrpux33JKb+a3B38y5Fjbx1EW7rvnerRbWqfbB+hF94RUp59jH44uPZu2JfNjHic0KALs
   1H1U2e2Uxi7Ey2/QAolYIb8meF3C9bvgUfj5gg4hpF2SzWwVehQJaoHsJ+EB71CanB+hfLnlyHw
   jiHPkUB754EUfhYwDE377qIUhi9BL/zxnP1k7oLoH94vYSeg/+nI9A/mjHLewaAUJy5FKSzrKyc
   7HedNZNsjpWAHj/4/KyoTvZmeBLD7ZJx9KJlnzbl0bWPLUDZKiNkEZgQCm6FSoy7GpePcwd8+GI
   Waxy0Lw1rr10ng==;
Message-Instance:  m=1;
 h=sha256:
   e0sJwJBqdfZck+tcRlHivjvwKQnv/mR5CPNDPliqEbM=:
   CecZ9JjVdEf1nwEiSZ/bZJ2TE00f1SDihk9ZWyPxl4A=,
  sha512:
   rrvhmY1N0HRqd+5eZBUYXpUepT3NhpuknYdOhlSZClAoGjp14spj28le7hBiv3RUOTm4JFeGFcTMxI7hoSSKkA==:
   TmWzbvW7DqL74rOHtIdlYA4JBqAYHFu7Nu2y7xfrzokXr98/RUnWAJgdFQDbhvL5AqOAAiLvxwXVyZSkGLOTRw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796135833; x=1796740633; i=w_armin@gmx.de;
	bh=5/CzByBNnwct0Hy25FkLVa+42+71+JDSZagHao7d5yY=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=ApNe5P5cFchMzlJSyDUN2N+g2THUZjVHzodxIzM1bymdxstbMMubjgxM4v/0nwOB
	 PrFfGh3ubRdIbhz2S68u40LnRK8rJLa7H6MRbBhXA5Ods140zDWuMmnEJqM0RLEri
	 C5QzTUWPGi0O3hgy9IjOw9S5U0I7wqf1AjFKXkL3LeIqEdB/vSMkazpmZIRICiL2X
	 Es659Qklan6Awy9Gd2LFGya02D2t3QOPGCPoGoYX4ET2SWs4P/vq+h6ISHhJVw0EL
	 eYy1o+iIoN7KWdSj9YbpRvHx930I9tbnSF0rL60PaBupY2P9GmKzKiaaTDImXIL+A
	 YJ8qUzlz0kfQGQXQzQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1M6Ue3-1xaqkS04nh-00EdFe; Tue, 01
 Dec 2026 15:37:13 +0100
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
Subject: [PATCH v3 7/9] platform/x86: uniwill-laptop: Add support for MECHREVO Yilong15Pro
Date: Tue,  1 Dec 2026 15:34:43 +0100
Message-ID: <20261201143645.312632-8-W_Armin@gmx.de>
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
X-Provags-ID: V03:K1:R+pc9ZV+MlpfR/Bk7o2b2ePyRWKPBOgdjUPiteihbi7TdEBk+LW
 l3c0Ss79QkloBWzAEsaLsHZ3Xx1pv9USW8r2Uhun+Jvy+g4RRevSUhiziFv6HNAdpO+6vPY
 uaayyZ84sDFawS5Cc3dLIkmNG8iDS4NZj9gX/yrcKXycBEKs4YqIVGMLo9kTGeHE/e37L1k
 vIrSuGR+kmKajJMJGC3cQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:NJ6QnRFtnQo=;hIgw3EADdxDMY2lxQ0VlTiu+WIf
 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
 21rf+K0hj9yM=

A user reported that the MECHREVO Yilong15Pro works with this driver.
Add it to the DMI whitelist to let the driver automatically load on
this device.

Reported-by: Bi Fang <bifangknt@qq.com>
Closes: https://lore.kernel.org/platform-driver-x86/tencent_D521DAA244039D=
BFC3919D4EFD176E383607@qq.com
Tested-by: Bi Fang <bifangknt@qq.com>
Reviewed-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 drivers/platform/x86/uniwill/uniwill-acpi.c | 24 +++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platfor=
m/x86/uniwill/uniwill-acpi.c
index 7244e0ef8b2f..89ce1b30a9ed 100644
=2D-- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -2781,6 +2781,22 @@ static struct uniwill_device_descriptor machenike_l=
16p_descriptor __initdata =3D {
 	.kbd_led_max_brightness =3D 4,
 };
=20
+static struct uniwill_device_descriptor mechrevo_yilong15pro_descriptor _=
_initdata =3D {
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
@@ -3134,6 +3150,14 @@ static const struct dmi_system_id uniwill_dmi_table=
[] __initconst =3D {
 		},
 		.driver_data =3D &machenike_l16p_descriptor,
 	},
+	{
+		.ident =3D "MECHREVO Yilong15Pro",
+		.matches =3D {
+			DMI_MATCH(DMI_SYS_VENDOR, "MECHREVO"),
+			DMI_EXACT_MATCH(DMI_BOARD_NAME, "GM5HG0A"),
+		},
+		.driver_data =3D &mechrevo_yilong15pro_descriptor,
+	},
 	{
 		.ident =3D "XMG FUSION 15 (L19)",
 		.matches =3D {
=2D-=20
2.56.1

