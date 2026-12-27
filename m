Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343785;
	b=cZZGAZbIP3ln+OSaxQdUU3meJDzI0PSovRJVgAia8VgaMkdSXOXoU6OJzFk5PKj4PMDi
	 nBJ4jyMrvVDeF3e4BKbBARUdsXPAa22SGcAFyaPyP2DUt2Lzo3AxrrT0kHqBTAJxtudzY
	 lVGACRcEinaw+S35T971P4QriWit3ALOdHovuGA1YaSMp5bHKZhGWHFwp3FQnZSgTtIil
	 fmqxNDubedcIIa6hIZsyLKMSRgCzdd0RXQxTD0jm/uO3s4hxAkyE4hV8pAkS0ELCbfsNu
	 wNXIJ2bpPrAaxb+00E2S+pZGd6/fIuSOtkJo65e5TcnLCzRw+vV9okaUCGJb2guWoxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343785;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KcgmBz4Cd9PAt2Kh+d/srba067IHxVcFpqOh7yO0zu0=;
	b=tUO7sPqDSS9r+p2MHlg+0kf/AWYj04VC+sI+icF4ks8Z9IAf93Yp4AM75On6NzuL0Zou
	 42MUZoy4FQHJGOE06JuZpZJ5+3LEwqe322OxslmVVYbid+UCBAkco/uTeQms1ffQrU3B0
	 2DJoZRVpUqi3ZVQkEZSoofeXrVXZBqHSnFeJ/Uxu78LnEwKt03oWQTuyZhs+5YQYLxwCl
	 ABjJrYPYf/0IrroXm0cDGm37g1y7QvDPS2vES6yC3zKfrll8ca1EOa+Le0fwgSW8za1zD
	 gxG27LS9QDNwd8NwVBjUyc2DFu3qHeu43CvtLpB6ZFYR+nBBcdBY6Gv71D4N66KEHwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyNpcZ5N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD542606EC2A;
	Sun, 27 Dec 2026 03:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyNpcZ5N
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343785;
	b=0S7dfMdvXMpmOcX21RofZ/oPMWFcc5Gqa0/bxvhz67BkBGV6L04M2GMmKiL5HTolf/9j
	 rf5ybumgtllCA5jeuOghXMIeYYCN+PfpFggP0qNWdYjFOKBUJTwZSVFHcgynqu2YWyLZD
	 mrPmv0YqpqzBO7fANBX80MscvSxsElu0SX1bzEjyEtP18wUb3hn4ouscBaExmLqh+eZMv
	 EVJDUuevdtyPJxSMTSjG1BHgXH4Oe5DWf5OYRkxTYYNU41RGdDDeO6tgfFfp0qcujPPxM
	 ZQ4hiiTRsnAGS2P0ibm6CfNmcDPkvpxd4xo0mk7y/5YaJncrL9T+3h4BPu1HhIEt/DA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343785;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KcgmBz4Cd9PAt2Kh+d/srba067IHxVcFpqOh7yO0zu0=;
	b=Jmo/RtjV1t+O6n4ijMs1ZFTWiXsftjnPKSC8sqm6uSt//38bQZNCEJj4MLhhUYSoTnxv
	 0zxMuyTQkpP5IApcn7KOifm11PIkWukNi/MIRy/OBLf6Qi9Gx+oOUAPYziXIGFgTexVgW
	 682J0QG1CNeBwttKaZpZvghAGfVgE178G34YMlSsZEt/dFOkDuaB/jMZJP55R61GQsWA+
	 1mBmquRiuJFhoHkRqJqVqFlMFxwI27q6UtiIhnoCYC7YpJnX7CHa2oe33H6CgMEJ9ttdK
	 7VpPyrdWT1baQHpo8K3l2iXVelFhHf70gU0YDBiUT5DJmEiXI05c3b1Xe0mQIJJyywg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 695CF1F0181E;
	Sun, 27 Dec 2026 03:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343785;
	bh=KcgmBz4Cd9PAt2Kh+d/srba067IHxVcFpqOh7yO0zu0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oyNpcZ5NrzEdW+ME5jzhw85ccx1byutWdTTNKl5zwXTDEpcEKMf6z28ytyQqWN48a
	 qsfaMFbiPebPyq61dBzUQ+Bhb1/g50yH+mB5ZlCiEfTJan5F+bqeOQ9IoIbJ/EbexR
	 9V7Ap0oE70I3WrAa04cvT8hF58kYnxfWlQ9oIxlemh3JovvB8Vu+luXOFaaa1hd+lK
	 tRc1CygcqQPtkrPJFyishNCkv9+Nr+6/gqO8rwrXci6yRQ8iezSXUXxlTMvabXdjDw
	 IVMhOikK6rhLAkzA8VMYy6n1NpqhW4SYNPqILsqAeM9GBWUOJESgSxJaEyctG0j58z
	 ysLpJ/2P9YEQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7E0BD57F6D;
	Sun, 27 Dec 2026 03:56:06 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:33 +0200
Subject: [PATCH RFC 29/48] ASoC: codecs: msm8916-wcd-analog: Support
 devices created by the PMIC driver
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-29-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Sebastian Reichel <sre@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-sound@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1927;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RHVc5qelceudGsipvJagGWTqDgYIeymBeluzmtRSDc0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIw3SF7jpNACdcsPzd9sFaa67JGvfBno5T1Ih
 jYoEiST632JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMNwAKCRCLPIo+Aiko
 1UMJCACdb1Mw7vLHlY79+ephiYNIHsgLDBoHZZ0z0ht2Ak2pejriRbr7vXkmdhUcALRDn0suo0D
 YkDNZcNhMfFm2V0Y0bpWbWVM0T8rgOggObzDeiHMWrTlvStSX2ceMCaSgSeASj16s76mNAbPiF2
 2hkjrCge2yAUYw6tB1vgwSIbobolXb6DgQbUiQ5VqBOSaqv30YOxOmlDqKnBvybYzZ9eWf2k3Pv
 oMZVwlHV7OcEQH4zRCNPBEmJiX/75au7Qf3gRrNDL4jkrg/jhF43XW1JAbKTmBFliQ7uRiVb0en
 b4cfe/qsc8Vr0QqaM+dBC96sNwq41HfGJiTWXe/cAnF81/jv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver gets the initial register values from the OF match data. This
prevents it from being used if the codec is instantiated by the PMIC
driver, as such a device has no compatible property.

Use the helper which supports both cases and add a platform device ID
table, so that the driver can be matched and loaded for such devices.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 sound/soc/codecs/msm8916-wcd-analog.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/msm8916-wcd-analog.c b/sound/soc/codecs/msm8916-wcd-analog.c
index b7ce8e9447de..b771f80bea21 100644
--- a/sound/soc/codecs/msm8916-wcd-analog.c
+++ b/sound/soc/codecs/msm8916-wcd-analog.c
@@ -862,7 +862,7 @@ static int pm8916_wcd_analog_probe(struct snd_soc_component *component)
 	snd_soc_component_write(component, CDC_D_PERPH_RESET_CTL4, 0x01);
 	snd_soc_component_write(component, CDC_A_PERPH_RESET_CTL4, 0x01);
 
-	wcd_reg_init_data = of_device_get_match_data(component->dev);
+	wcd_reg_init_data = platform_get_match_data(to_platform_device(component->dev));
 
 	for (reg = 0; reg < wcd_reg_init_data->seq_size; reg++)
 		snd_soc_component_write(component, wcd_reg_init_data->seq[reg].reg,
@@ -1397,7 +1397,14 @@ static const struct of_device_id pm8916_wcd_analog_spmi_match_table[] = {
 
 MODULE_DEVICE_TABLE(of, pm8916_wcd_analog_spmi_match_table);
 
+static const struct platform_device_id pm8916_wcd_analog_spmi_id_table[] = {
+	{ .name = "pm8916-wcd-analog-codec", .driver_data = (kernel_ulong_t)&pm8916_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, pm8916_wcd_analog_spmi_id_table);
+
 static struct platform_driver pm8916_wcd_analog_spmi_driver = {
+	.id_table = pm8916_wcd_analog_spmi_id_table,
 	.driver = {
 		   .name = "qcom,pm8916-wcd-spmi-codec",
 		   .of_match_table = pm8916_wcd_analog_spmi_match_table,

-- 
2.47.3


