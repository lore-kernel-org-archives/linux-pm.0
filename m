Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798560761;
	b=JOYMOrcf1dVz7zE96ADVOzpwj/cF2V62qSreNAbQq2dxutj4GkWQEljFSu+wBartAeDa
	 1kq8qMxG7l7DtDlZZrJc4BxO7PEv6pA0opOLjMj4js/p8XgzcPaOgpik433OLLZ4b/F4u
	 i8b7qNtbqSXnmxvsqWLZJrsKGtIpVMqVPVDQ2ge1DSthyEro8VeaFNPlh0pmRs97r/yPT
	 iKqhOb2AqRpHlI2y0vYp7TO6qAC04qqIn3loMPgv/EgF5tONbM7HlLvZeewL3eDZjC446
	 cV1uu6/KyYpxqoFAyfZBIgWRDK+aBcrPosIF/on3n5GGkmVxiLPowNQRxSHwJLVYzJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798560761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3Gj9hNrcAWN9EX4xbIyIcKJtshBOmSChM8j7+o/KML8=;
	b=TS4Kf0aGL5rR+h6qV5BykP9dd2rRFlm5mYCRFl6b+Quax0OolAKrdqyuqAmoEwljDPt6
	 vbgNTM7w7OJP8zFYFPTIxoe5zOTfqJHXBv7/EfHRGv5c3SwwV7dIVyFCwL9NldAJECyvo
	 W7yAecYJOy4SZxpw4M9kw17FBY/18MhSv8nuu91l8l4mDls1EzEqG+HjwEDiVr+qGk4OL
	 b5SdDErf8Zim524QAfimWrtCZOLqm7Fuh3FFS5xB0Lp5iFGkaclpQRvONeRvJLmyNXfiN
	 Moew+lojYngowGjsF3WHu/GhlopPhLLAuFFu2r1p2ipkClHWp0ooM4XkmiNROpCR1Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="is3iVa/g";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B065606A335
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 16:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B065606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=is3iVa/g
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso42383795e9.1
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 08:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798560759; x=1799165559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Gj9hNrcAWN9EX4xbIyIcKJtshBOmSChM8j7+o/KML8=;
        b=is3iVa/gFDv9MmcpjTutKgX9+Qs5SsfUEPkHPPwnu6Jw5KsWPqXl87Z7ikvKjbO2xa
         HTJ/qJ4OK8UmUY3mg07cIH6VT7FH/Cs0qqPyhZx81uZycphq1kx5JD+o3QTp78dXUmFT
         EbH0fIM2XkvUO3gh49XYj2egjW0NSz47KXSSw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798560759; x=1799165559;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Gj9hNrcAWN9EX4xbIyIcKJtshBOmSChM8j7+o/KML8=;
        b=iC4Q11XkLt488Iw631QRy96CISBVMW1BWPBe2mGwvtlX/ddi29k/qQJlw5FI2Rj+SB
         zoxbqHneGfaFnyN6RGXLxdj19TfQAgEscxmREJnP3tbShuxJE8oGikt5fmSON4IASg2B
         1+vXKU77cGJGAGqNiZy61sJ1MymEzQcAh/gDt8GCLbPYiQMYhJzk2pkd5DfplQLSx1J4
         D5fUCDA/6XEu89C4M5RdoRXXyu9ZKHaGibjGVYVIktthOVYXSvRBzWQ3zAtfvdELOF5C
         kaIxCaUx4ArjdBbjOQyAUJDI+1zLGQ3+ffYiGihhzUVOaCKLzBHj6UCCG1KFnBczvYFb
         j3RA==
X-Forwarded-Encrypted: i=1; AL+hErGnGDw88m6NL+hOCUiP9tT68lgr0VWQClmS/pMFVMVkc1oB/Q8EKMEPBMVEoBTUhErYA8OqW2S7hg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEaHOxpA04Z45Tn9NwYkJDmJjAkZGpi1QE9tIYJ4O6PS+R+aaVd
	tqXsNX7Of3TUZrNmWu1sYFqysJQ3OneHuyG7Z1lKdRV6mkIp+Eh6oDjbmIDmq1xCw30=
X-Gm-Gg: AZFdTZexvZU+sFZV66xOH/Al1hixuqMpaQTXxtuYFDng1XzeDUg/s0cudOK5dEbtapf
	wWxj94qp/uyfvMfmyqbV/4Xf6LwFFEbnCQFdMhePRN8srtjGTa3dVMloR5SKbbMJtsbHOBGF4ie
	x9AqoC2Q7Dj7bzseszMBkkdzRCUtkyV+qxCyfK1nPS/E+lMHDYuBqHhl4c0RIUwaE7qxNLEplVN
	mbNqBROj7IrDtdXolwep5pL0jlsD01UF1U1tCI6YRMUEaJy786TUDdswIM0SXKnpHwRydDiYCsS
	cO0ghiVGkRbCv+ToCZQSN87TJuN8RDv9ii9uZXYzRAUyNAYA1t3c/Vs+4E2hglWXfGyFMtpJPmU
	RWb/RF6/Z9eTMOhWPAZYNylyAdks/XJDeu53dMgpKV/7begsHPYRULtpY4sJo1L5CkZVOwVcc9E
	Pu3AvIuYdO3rHWV/qXCvMjk8mIgtVcRyvEnvo6Ce5+WqgFUwEo6mRPYfdp74CHgwvhsTZOW9MEq
	+ZTlvVkE4UiU6Il/GAmDnOyazWWcr1JzUzzykMDBubwSaZf0NLTvuNpRo6zHnN+CYxfftYfICtj
	W3CD1BmKMt+O6KicgMktTP4m2dq4PY5UaT4D+Q64AQs7T/4VASiE7R+szboACbp+33718Y7Ags1
	xshALvXZ+pYaNrj/Ib2DCR2cKY/ClFunZ3/WlmDLv49SIYGSjieHEuM5Hcqo2kuF1dSrOP1XAuo
	RFjBX4xFCdAJTXugRdXGNycKLuiJj1DqIac3uk29cBtxuQ
X-Received: by 2002:a05:600c:3e8c:b0:4bd:a0a3:4dac with SMTP id 5b1f17b1804b1-4bdcf8ccb48mr354538155e9.21.1798560759377;
        Tue, 29 Dec 2026 08:12:39 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm504749205e9.1.2026.12.29.08.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:12:38 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: michael@amarulasolutions.com,
	Lucas Stach <l.stach@pengutronix.de>,
	Peng Fan <peng.fan@nxp.com>,
	linux-amarula@amarulasolutions.com,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Ming Qian <ming.qian@oss.nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org
Subject: [PATCH] pmdomain: imx8m-blk-ctrl: detect boot-on domains on i.MX8MP MEDIA
Date: Tue, 29 Dec 2026 17:12:27 +0100
Message-ID: <20261229161234.381463-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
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

The domains left on by the bootloader are detected only on the i.MX8MN
DISP blk-ctrl. Enable the detection on the i.MX8MP MEDIA blk-ctrl too,
so that the display pipeline set up by U-Boot to show a splash screen
is no longer reset.

SFT_RSTN does not reset to 0 on this blk-ctrl, but CLK_EN does, so a
domain left on can still be told from one that is off. Reword the
comment of the flag, which only covered the i.MX8MN.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---
Tested on the Engicam i.Core MX8M Plus FE C.TOUCH 2.0, with the LVDS
display left on by U-Boot and with a U-Boot that does not use it.

 drivers/pmdomain/imx/imx8m-blk-ctrl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
index 4f961dd74c09..b51c733acb47 100644
--- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
@@ -89,7 +89,7 @@ struct imx8m_blk_ctrl_domain {
 
 struct imx8m_blk_ctrl_data {
 	int max_reg;
-	/* SFT_RSTN and CLK_EN reset to 0, so a domain left on can be detected */
+	/* SFT_RSTN and CLK_EN tell if a domain was left on by the bootloader */
 	bool boot_state_readable;
 	notifier_fn_t power_notifier_fn;
 	const struct imx8m_blk_ctrl_domain_data *domains;
@@ -1008,6 +1008,7 @@ static const struct imx8m_blk_ctrl_domain_data imx8mp_media_blk_ctl_domain_data[
 
 static const struct imx8m_blk_ctrl_data imx8mp_media_blk_ctl_dev_data = {
 	.max_reg = 0x138,
+	.boot_state_readable = true,
 	.power_notifier_fn = imx8mp_media_power_notifier,
 	.domains = imx8mp_media_blk_ctl_domain_data,
 	.num_domains = ARRAY_SIZE(imx8mp_media_blk_ctl_domain_data),
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
branch: imx8mp-media-boot-on

-- 
2.43.0

