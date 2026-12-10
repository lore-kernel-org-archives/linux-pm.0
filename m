Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903846;
	b=W3IGBFt5WuGW2PbRCOJP5zBxDKKHqHKK7DCQw0wW+2e6u/9jKW3OPiJ7SGWln5AneKFU
	 zc8tJVKxYAk3TjyTw39NUVKT5tIOjdVa5W2Fhu/0Dc6hcNkYxaAkjeYjVQWfJhMHoO2Rg
	 z3BQkZYPv6bRRgAFAbffXwGRh8T4khvCwS/pMTfGIPFBupCbbCk3WIeVbPeoX35mXkYq5
	 /zIKiWGqMG4EfkHiFbLnpNliAWcXxZQgJx/CfWvw86QEu/dOmtjfhlxviDoxPJABQDIR6
	 uoQ5478VcYoelnMvNnbxn5dwyP6bjMhMWrVuG8+oDtyCMPL5JtCux2lDgsw7hx4CZVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903846;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Rk66U3l0nNUbOpxigrElkRxibwaqKlZ00UvZAcmU+Rg=;
	b=vR7UVbG6AlLdzr7YQUbXok8LGaeAckhcAtiSHzg8mEDVKBMO+hveK9GCN15XqUM2/CxD
	 qWRV54BP5aeFgCFwbqRkI4uj3qNcPOnV3gPtq9awWQPUpTk25WLEP6Atu9R0AMCGiU+8h
	 Xyj78rOTMoOImNWxT24P/2Xzd5moheQ6LjD3nI4rRQU3uW2TLqdY8EUrCvd2Q1z5Vfkb5
	 Wx4iRwCYucjhHUMMDv7SMluAc0sYN1leSdANVCiOPkVDaq/3o88z4kO5zGJ0BxbJdqa7G
	 6t7WU30VeYMrAwkBQRZT3pzpl2TBo46b2yPnPjVxeqsz0x+TQ10sHs16AsBpl3OIn/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=aATGV0uM;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZSq+8k74;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B798F606A69E
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B798F606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=aATGV0uM;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZSq+8k74
Date: Thu, 10 Dec 2026 11:57:22 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903844;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Rk66U3l0nNUbOpxigrElkRxibwaqKlZ00UvZAcmU+Rg=;
	b=aATGV0uMB3Aik8Q+kA8ppD6umF149C7EpYpT2b4T5YROTbQlSqVU8Ut4oP+QGBNZ8vPaNl
	hET9B0YIjHZBDvJuIH6ivrdbUH1FCoqKaHys0uyTwAEuxg5KZF6H4qd3CwmCx7DuTyrwc5
	0cKeEYyPGiDSrTCdVDWt8g9O8jAZvgroFctGbXGYxsUfczrB52qiK3JpXhHgYUg7d6dVFi
	nV6bpowGKo2zLtFpnluVbXoXMsPfn7KyLgwwS6ECvzyzedN+QhWGaVYuaJh11sxE+O2t30
	zfaqTHtjqoZZyaUVx3QZ6UdPnjZoWFg1OuNSYw+qBz/paGcDQ1NKhAaDUoWMIA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903844;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Rk66U3l0nNUbOpxigrElkRxibwaqKlZ00UvZAcmU+Rg=;
	b=ZSq+8k749V+3R3aisEdBP2T/X69zyRZ++MRdB08/1e282kkVkZNwTklSvxMA4XnjyADO1c
	JikcopeXDxRrRMCA==
From: "thermal-bot for Christopher Hoover" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/rockchip: Support
 RK3308 SoC in the thermal driver
Cc: Christopher Hoover <ch@murgatroid.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Heiko Stuebner <heiko@sntech.de>
In-Reply-To: <20261130060147.4048953-3-ch@murgatroid.com>
References: <20261130060147.4048953-3-ch@murgatroid.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690384274.2286038.909523815070776530.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     94fa2ac3495813d0b592a71ba5691fb1894e57bc
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//94fa2ac3495813d0b592a71ba5691fb1894e57bc
Author:        Christopher Hoover <ch@murgatroid.com>
AuthorDate:    Sun, 29 Nov 2026 22:01:45 -08:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:19:02 +01:00

thermal/drivers/rockchip: Support RK3308 SoC in the thermal driver

The RK3308 TSADC has two channels: channel 0 senses the logic domain
and channel 1 the CPU, as used by the Rockchip vendor kernel.  It uses
the same register layout and code table as the RK3328 TSADC.

Add the RK3308 data, based on the RK3328 data with two channels.

Signed-off-by: Christopher Hoover <ch@murgatroid.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Link: https://patch.msgid.link/20261130060147.4048953-3-ch@murgatroid.com
---
 drivers/thermal/rockchip_thermal.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/thermal/rockchip_thermal.c b/drivers/thermal/rockchip_th=
ermal.c
index 5e32703..c161572 100644
--- a/drivers/thermal/rockchip_thermal.c
+++ b/drivers/thermal/rockchip_thermal.c
@@ -1189,6 +1189,28 @@ static const struct rockchip_tsadc_chip rk3288_tsadc_d=
ata =3D {
 	},
 };
=20
+static const struct rockchip_tsadc_chip rk3308_tsadc_data =3D {
+	/* logic, cpu */
+	.chn_offset =3D 0,
+	.chn_num =3D 2, /* two channels for tsadc */
+	.grf_required =3D false,
+	.tshut_mode =3D TSHUT_MODE_CRU, /* default TSHUT via CRU */
+	.tshut_temp =3D 95000,
+	.initialize =3D rk_tsadcv2_initialize,
+	.irq_ack =3D rk_tsadcv3_irq_ack,
+	.control =3D rk_tsadcv3_control,
+	.get_temp =3D rk_tsadcv2_get_temp,
+	.set_alarm_temp =3D rk_tsadcv2_alarm_temp,
+	.set_tshut_temp =3D rk_tsadcv2_tshut_temp,
+	.set_tshut_mode =3D rk_tsadcv2_tshut_mode,
+	.table =3D {
+		.id =3D rk3328_code_table,
+		.length =3D ARRAY_SIZE(rk3328_code_table),
+		.data_mask =3D TSADCV2_DATA_MASK,
+		.mode =3D ADC_INCREMENT,
+	},
+};
+
 static const struct rockchip_tsadc_chip rk3328_tsadc_data =3D {
 	/* cpu */
 	.chn_offset =3D 0,
@@ -1368,6 +1390,10 @@ static const struct of_device_id of_rockchip_thermal_m=
atch[] =3D {
 		.data =3D (void *)&rk3288_tsadc_data,
 	},
 	{
+		.compatible =3D "rockchip,rk3308-tsadc",
+		.data =3D (void *)&rk3308_tsadc_data,
+	},
+	{
 		.compatible =3D "rockchip,rk3328-tsadc",
 		.data =3D (void *)&rk3328_tsadc_data,
 	},
