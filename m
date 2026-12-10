Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903843;
	b=M5vsrYcTS2+7oqO1SoBbCVK9LwTqsYvYgbDHnJlhEcDEgiXTxLDz6/zr22ZvZkGRHDDg
	 En8w2K/k3k6DY493Nb4XLwoBVlA0Sy0S3yitEhkxN96FQXURWl1RaoBU9rabXBE+TNYZU
	 y97E3CT1ajouP8rP+j1VPvNCHR+TKZQAAplEqU74H2yqR0tY5r8GiVU1zT9dTAc2CtI/O
	 s9W7P4tXToW1nofCFHGh9PfO8sZ9mrarE4uXGOuWfEn/JducelHW8SVu7khE8VQqF6oYi
	 ZnKb2GJk1WG0Sfqs4KlefGNVPuQsnKfbht3FlwVVRXWEWyZ0QmJVFbKyQY9I1ab1ySg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903843;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=YtodWrDDalI6aN94O6VRuXZWK/VnW667ByFEkTir56M=;
	b=cTxmntq8g7vUXnHEXmBf5CLr8VKozf+UghDSVOGsBTxr6SrIpWUhEt6TadixJ0+PCzTz
	 /lyXviNl29M4zrd8tn5zjnnxXDxa5Osc3xdcXVzcFRet+qxbKOhvBc8piFQnT4pNDLoTL
	 Hrw0sfvh6ihfbGy3gO8c5Ua/Mb8gNLaGnB4/M2Bogb4jH4jMCMi8sO432jNi767ogevnM
	 YYrZkQguwRGKTSGcvPGY9ort35tKDeduxPB3WotFupxwuv12i/0mxp1e0XxqK2GpcphEb
	 ZbXZCVkZD3yx1rKi2ssptX+1+9XWXenfATeQCuHNCxNMs9uusWZxKp89nYCv6ozJ08Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=C+ktSMj3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=5iRZkk3d;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55E3606A69E
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A55E3606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=C+ktSMj3;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=5iRZkk3d
Date: Thu, 10 Dec 2026 11:57:19 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903841;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YtodWrDDalI6aN94O6VRuXZWK/VnW667ByFEkTir56M=;
	b=C+ktSMj3dI5f+hc8SQa+7B+8Js8aG5KU+oOfNw04vtUXXIIew5SrIUUmNOJWEqLGHdWwma
	dyP9I/JzzW92rkBRpt4yKoKceRPwu+1SJg9gBopHxQroGJQbpF04+JtliX59XrGLqwfuA3
	qx/Dp+UNTIFgmlvORxIvIj14VwTA8n58segGP3bU1cqwHan1mq3LjuSzxwrAY9r5O8IYNw
	hyOpT0Ls0yUSzUisxVoQk6iR5h1U2ARNuN4qTi+oDIXfOyvDbHv3i9CRAQE2Jz15OUriSC
	OpEuslHvpBvU4pIYd3nJGIkcydgg2PFCIovCxYmhUcacLZHDlf09Q2gtIUXE9Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903841;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YtodWrDDalI6aN94O6VRuXZWK/VnW667ByFEkTir56M=;
	b=5iRZkk3dCQ+42uHN9XOKQphpMGbeiB1ySivosmW/DlDKTjsvms54K2mAQgvxFaueSA/7Ui
	ktxyxdGNHip27kDg==
From: "thermal-bot for Cunhao Lu" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject:
 [thermal: thermal/linux-next] thermal/drivers/rockchip: Add RK3572 support
Cc: Cunhao Lu <1579567540@qq.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>
In-Reply-To: <20261203-add-board-ok3572-c-thermal-v2-2-2f1032e09890@qq.com>
References: <20261203-add-board-ok3572-c-thermal-v2-2-2f1032e09890@qq.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690383975.2286038.12077414530846789942.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     153558c479a9dfde676bafd971a7d7a60ea72b0e
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//153558c479a9dfde676bafd971a7d7a60ea72b0e
Author:        Cunhao Lu <1579567540@qq.com>
AuthorDate:    Thu, 03 Dec 2026 15:10:27 +08:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:19:02 +01:00

thermal/drivers/rockchip: Add RK3572 support

Add support for the five TSADC channels on the RK3572: center,
GPU/NPU, DDR, little CPU cores and big CPU cores.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Link: https://patch.msgid.link/20261203-add-board-ok3572-c-thermal-v2-2-2f103=
2e09890@qq.com
---
 drivers/thermal/rockchip_thermal.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/thermal/rockchip_thermal.c b/drivers/thermal/rockchip_th=
ermal.c
index c161572..f0752bc 100644
--- a/drivers/thermal/rockchip_thermal.c
+++ b/drivers/thermal/rockchip_thermal.c
@@ -1325,6 +1325,31 @@ static const struct rockchip_tsadc_chip rk3568_tsadc_d=
ata =3D {
 	},
 };
=20
+static const struct rockchip_tsadc_chip rk3572_tsadc_data =3D {
+	/* center, gpu_npu, ddr, little_core, big_core */
+	.chn_offset =3D 0,
+	.chn_num =3D 5, /* five channels for tsadc */
+	.grf_required =3D false,
+	.tshut_mode =3D TSHUT_MODE_GPIO, /* default TSHUT via GPIO give PMIC */
+	.tshut_polarity =3D TSHUT_LOW_ACTIVE, /* default TSHUT LOW ACTIVE */
+	.tshut_temp =3D 95000,
+	.initialize =3D rk_tsadcv8_initialize,
+	.irq_ack =3D rk_tsadcv4_irq_ack,
+	.control =3D rk_tsadcv4_control,
+	.get_temp =3D rk_tsadcv4_get_temp,
+	.set_alarm_temp =3D rk_tsadcv3_alarm_temp,
+	.set_tshut_temp =3D rk_tsadcv3_tshut_temp,
+	.set_tshut_mode =3D rk_tsadcv4_tshut_mode,
+	.get_trim_code =3D rk_tsadcv2_get_trim_code,
+	.trim_slope =3D 923,
+	.table =3D {
+		.id =3D rk3588_code_table,
+		.length =3D ARRAY_SIZE(rk3588_code_table),
+		.data_mask =3D TSADCV4_DATA_MASK,
+		.mode =3D ADC_INCREMENT,
+	},
+};
+
 static const struct rockchip_tsadc_chip rk3576_tsadc_data =3D {
 	/* top, big_core, little_core, ddr, npu, gpu */
 	.chn_offset =3D 0,
@@ -1414,6 +1439,9 @@ static const struct of_device_id of_rockchip_thermal_ma=
tch[] =3D {
 		.data =3D (void *)&rk3568_tsadc_data,
 	},
 	{
+		.compatible =3D "rockchip,rk3572-tsadc",
+		.data =3D &rk3572_tsadc_data,
+	}, {
 		.compatible =3D "rockchip,rk3576-tsadc",
 		.data =3D (void *)&rk3576_tsadc_data,
 	},
