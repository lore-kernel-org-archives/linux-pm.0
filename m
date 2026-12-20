Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797770676;
	b=Blezk4lxlQ2T5ClcAHuERE5UHjdzYUQ0TGTKasU8cXkToW2g4SNDlmz8qwSNRQ6MTo3V
	 mVEHvijalvDO6q+qDfnU8vnztXniGPBdenNDcrQXt8c0lG3W8A5qISTbNNfXX2AXjcj5L
	 jnWh2sCxi1Kc72N3A4045NpqVgQG0N3Pud6vcYobR5vc7DtguhsLCXIXAGuNkm8uIPssH
	 BfF6dGo7pzEG6IlAmbOTFt/1wNGeDVoBIc6zhW9UoTj71nrh62yozjMDgOwpB0moSiMNq
	 JhZWbKk3+HA7A5UnPiYQt2JBqXRK8qrux4JpLFR7EGkZXypFbFJkIx7ClSbl8kSqKYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797770676;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D75o3CTGJ3hrpF0GC65AH/eYwxIJWgk5VO/yTG+MQM4=;
	b=WR8bnW5Z/Qe6ocuClvXSyiZZSW2TuPZ1PNFWeSiLfI8QoYtpaQteEREsPdddXDDFuzy5
	 xbyv/CS4bi7uRQmBwytCANNSXWqcdAD65WH9QgjFbTRJLd73qynnp+ezbqSFJuWzoHvAd
	 wBQPWVhyvoX955RAKvqX7sRMfCLIP+WGm3S15nB7drfiViL7fDolanDbsTJSsk7R4M9j0
	 ySy9Nioss34xBCFTIeSjyY459oRT/q4RMtt11UVtg3W1dLdUEqcWUZXEH/xviGVh4UJiu
	 kWFuzMNN+dMS1Zx/HpQRU9P/IvCMGpidMRTDwWLRUbkNibWHynBoUGcYNs3oahZrrsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oZau1cH/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF35F606A31A;
	Sun, 20 Dec 2026 12:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZau1cH/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797770675;
	b=DBW1VtGy5jxfMImARfui3i5WWWASOV5qTrdluwciT0ByhK1E2n+QZ1v97bHcX+M5+Ox2
	 56wGQvQf3A+8XdafkJVM63EyhUR9mhAnSmDNY/yW93EV1pNvcC5Pen/zeMTkBoAcfmzvC
	 EUVh4Aa07vrlrVIngolIscwt8j7WRC9RbmDs6f1vmUjF8kmADbImk000zoCjUYW7+uFi7
	 0xMccjndzK8f8yOmh+Eh7CJ3S9ZGygoafWAnonAt2bRr1ASBOi0NoRgEI/qo/01Lj5A0R
	 cj7Y6w8tFkabnqgw1saY3/pLbLXL48CkuEjaVStIs3xuSYlbMNZOe4IEL6YM3RBbi5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797770675;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D75o3CTGJ3hrpF0GC65AH/eYwxIJWgk5VO/yTG+MQM4=;
	b=fim45kqqZ8yeVeQG1H7EITnAhF/BqmbfDlnmlI2RWNsEvXVP4vQGGBm5djr1KiUWy4uU
	 e2aty4bFMdiMzL05BogPE6MJgKoH8Hc9BLHPpiRUdCrl54zKL3AXjgU8CxCfsYVdUWtT9
	 q39a1eJB3jFcKF1TuKHy2F3ApXXCohFeyNcJO0T4Ek+ZKQUYjf09nPnpCff8K2C/Kyltr
	 OPaPd046xv08yIsT1Cu8sGNHPsS3M6yvDVbte6/9+aOWWZVIh4hF5adxuSqUBvJq3PSa1
	 8uGmUzLPx0I9SHC1bGxru5FitYXWzU57my8UjnHX3IytX5yYQpgKtSv+NfM4/d2t+uA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8C3FC1F000D9;
	Sun, 20 Dec 2026 12:44:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797770675;
	bh=D75o3CTGJ3hrpF0GC65AH/eYwxIJWgk5VO/yTG+MQM4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oZau1cH/QtD+gLaeoWjAb4C6XVx9M2qHnHjzhO32XMDce1QBtS0bt7ycx2HZRZ8B8
	 3besS+VXGEmkKHCQ5yi2iolePQjzla1p2Jo7K36QXRq2Uf6cipSZFqPlij1QIITiFd
	 Jy77rcmyyI4Ie8yL1GCeoFBQVsAJy+p73oXebZaXgNW4vY6s4SO6i9RYNuPClO7u/n
	 vJLYXw4KSSPwfL84MfU+jHHc1xsC4b6lRDY7nbOFyOC2lZIEH75ghYVh5QDGjhGpHp
	 ulebasfaa+t5VZIDotpgoWrmfxlCuv0JthG4jAOLIZYh9FZVS/l4DSzxUsI995Y0M2
	 9eBWB0MAHcj4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DDE8D55CA5;
	Sun, 20 Dec 2026 12:44:33 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Sun, 20 Dec 2026 13:44:33 +0100
Subject: [PATCH] power: supply: bq27xxx: Warn on unrecognized replacement
 batteries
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
Message-Id: <20261220-op6-bq27541-repl-v1-1-cc5c59e305ce@ixit.cz>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ7CIBBA0as0s3YSh7YYvIpxIWWoYwxF0MaEc
 HexXb7F/wUyJ+EM565A4lWyLKGBDh1M91uYGcU1gzoqTYoMLlGjfanTOBAmjk8kz2aw5HtyHlo
 WE3v5bsvLdXf+2AdP7/8Hav0BeNUfC3QAAAA=
X-Change-ID: 20261219-op6-bq27541-repl-1fe94b1f31df
To: =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
 Sebastian Reichel <sre@kernel.org>, 
 Rinat Muhamedgaliev <rinat.muhamedgaliev@gmail.com>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>, 
 linux-pm@vger.kernel.org, phone-devel@vger.kernel.org, 
 Marco Mattiolo <marco.mattiolo@hotmail.it>, 
 David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4007; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=g2MWmBY7daNfCydW+wZqku5DTDKpQ8xk8LRqCVwTYwk=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrJ82x2tfI3VQZ/DNKbwmtiOQqqeHP14TB5MVcJ
 0fa2yHNv/6JAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCayfNsQAKCRBgAj/E00kg
 cqXND/wJSR/JUAYKMb5owx43h6HH2p/+PzJP2vPafulgFeEtcSAWfPpZDKIhHh57sVMBE8Wfy2o
 DNcIwWwQn14kfOoTLolhyuXVScGc1+MWKx0VRhw899w7IY87eBkpsqIUKlyhG8mX5L3AfG1Opfb
 Ouio6VvXFD3UCZNmDAhWV7GvNu0o7WiHsCc4V1qlR5iiOkm2a7Sr5cbEY27WNcZ53y4N+UMHA0k
 lO0ThoKMmHsZHKU0++wtTuN/bCwakmPHBmU/3eleYc3BCm26h0ThWE1bDm8+pPwESBJtpXVeuUf
 khryZk9LNRv9LG/2eJ7yDnGyB6gsXAcxHl1Mxg1QE2E3wteaB2IRjFRS+G2Y9rrFeYP/d9vSA+i
 q+MkgfWB1JG0qyCSPR2MDU0y2RLYZ8tJrlMUFO3LdiYI6vVW46CLJ7GWQa1cTYniLvjS3DcO2GW
 iYWO+L1wsYbocSrteTL93GQXmBNkFKaNzbT1TKqbIfwQjH1cdLz/GmoPNtJRByTkZF+gqPQQf6V
 aGxjewKIlyhmxbX7xfJqrQR+5ApHYAcjNmmDPDHMqkaKUDNc7U3w5WDjONm9QSWxK9TDNdCDeHF
 1SV7nZawU62iPLDfuEXYno83GIGo85A5qeYuBpo0TXLzZhcTE0nv7sFqUfnSJhnZRxC4lxK1lkF
 +UTXDlbH6h2vw7w==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 8bit

From: David Heidelberg <david@ixit.cz>

Rejecting batteries with an unrecognized device type can prevent
replacement batteries that previously worked from being used.

While the detected fuel gauge is non-genuine, there is no need to
hard-fail. Keep supporting these batteries, but emit a warning to
notify the user that an unrecognized replacement part is being used.

Captured dmesg output:
  bq27xxx-battery 10-0055: unrecognized DeviceType 0x7411

Reported-by: Marco Mattiolo <marco.mattiolo@hotmail.it>
Link: https://gitlab.com/sdm845-mainline/linux/-/work_items/72
Fixes: 15687e5a48e7 ("power: supply: bq27xxx: detect bq27541 behind bq27411 compatible")
Signed-off-by: David Heidelberg <david@ixit.cz>
---
kernel:
  bq27xxx-battery 10-0055: Non-genuine fuel gauge detected!
  bq27xxx-battery 10-0055: detected DeviceType 0x7411 instead of expected 0x0421
  bq27xxx-battery 10-0055: data memory update not supported for chip

upower:
Device: /org/freedesktop/UPower/devices/battery_bq27411_0
  native-path:          bq27411-0
  vendor:               Texas Instruments
  power supply:         yes
  updated:              dom 20 dic 2026, 11:37:45 (10 seconds ago)
  has history:          yes
  has statistics:       yes
  battery
    present:             yes
    rechargeable:        yes
    state:               discharging
    warning-level:       none
    energy:              8,448 Wh
    energy-empty:        0 Wh
    energy-full:         12,2056 Wh
    energy-full-design:  16,72 Wh
    voltage-min-design:  3,2 V
    voltage-max-design:  4,4 V
    capacity-level:      Normal
    energy-rate:         0,7436 W
    voltage:             3,885 V
    charge-cycles:       302
    time to empty:       11,4 hours
    percentage:          63%
    temperature:         19,2 degrees C
    capacity:            73%
    technology:          lithium-ion
    icon-name:          'battery-full-symbolic'
  History (charge):
    1797763005  63,000  discharging
    1797762968  64,000  discharging
  History (rate):
    1797763065  0,744   discharging
    1797763035  0,757   discharging
    1797763005  1,606   discharging
    1797762968  3,221   discharging
    1797762968  0,000   unknown
  History (voltage):
    1797763065  3,885   discharging
    1797763035  3,878   discharging
    1797763005  3,827   discharging
    1797762968  3,704   discharging
    1797762968  0,000   unknown
---
 drivers/power/supply/bq27xxx_battery.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/power/supply/bq27xxx_battery.c b/drivers/power/supply/bq27xxx_battery.c
index 5cc00501492d9..5d5018396879e 100644
--- a/drivers/power/supply/bq27xxx_battery.c
+++ b/drivers/power/supply/bq27xxx_battery.c
@@ -88,16 +88,17 @@
 #define BQ27XXX_SEALED			0x20
 #define BQ27XXX_SET_CFGUPDATE		0x13
 #define BQ27XXX_SOFT_RESET		0x42
 #define BQ27XXX_RESET			0x41
 #define BQ27XXX_DEVICE_TYPE		0x0001
 
 #define BQ27411_DEVICE_TYPE		0x0421
 #define BQ27541_DEVICE_TYPE		0x0541
+#define BQ27541_COMPAT_DEVICE_TYPE	0x7411
 
 #define BQ27XXX_RS			(20) /* Resistor sense mOhm */
 #define BQ27XXX_POWER_CONSTANT		(29200) /* 29.2 µV^2 * 1000 */
 #define BQ27XXX_CURRENT_CONSTANT	(3570) /* 3.57 µV * 1000 */
 
 #define INVALID_REG_ADDR	0xff
 
 /*
@@ -1200,16 +1201,21 @@ static int bq27xxx_battery_check_device_type(struct bq27xxx_device_info *di)
 
 	switch (ret) {
 	case BQ27411_DEVICE_TYPE:
 		detected_chip = BQ27411;
 		break;
 	case BQ27541_DEVICE_TYPE:
 		detected_chip = BQ27541;
 		break;
+	case BQ27541_COMPAT_DEVICE_TYPE:
+		detected_chip = BQ27541;
+		dev_warn(di->dev,
+			 "Non-genuine fuel gauge detected!\n");
+		break;
 	default:
 		dev_err(di->dev, "unrecognized DeviceType 0x%04x\n", ret);
 		return -ENODEV;
 	}
 
 	if (detected_chip == di->chip)
 		return 0;
 

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261219-op6-bq27541-repl-1fe94b1f31df

Best regards,
--  
David Heidelberg <david@ixit.cz>


