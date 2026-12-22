Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797930493;
	b=vlMWkp3oh1xOJEnCkZu8QohhloNPEVtutc56G6Ttc9ytkGpLqr7UwHotaixARMRnfb0R
	 w86Uo+FK/k8S/18QSpwPvEtO/D8DLl4CL4xh0fMd9p59PV0LGjswI5HhJh3NpeXNIgMNW
	 rbZcZ+ODL+SY82wZAAzCzwXJ7gpeLHqiPCvgCq5dMFMfRliIcK3gQL+mg3GilqeuHFm7c
	 nlIeLGO6PHEvcnITguHQBzDte2rfwcurQr5ukIQlekF1Yzj/mZlygx88VcPGZT6m+yT8X
	 FCqbxHjCYPS6J27DNNjt1UwBSNKS3ao70DvT+9p5yy38J1R27AlWifvA62aCbGjt5AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930493;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1q57OPghgyKlr6oY3KTeZMn0XVIldXx7kGzKU8lCkSw=;
	b=QJGppfWS+hhxWNOX7XUZxZMZipTJspW2xPXX+myiAvRyXjA0gVMPH+7kfp+zXwNJIwoq
	 7btwVih/0rPKyoAgzO6FtkN/TAKf+Kq2eb6daSmbl4ZS/xtpvkx45hYENVA9eGR+YLRmk
	 0JXSZDDL3mqXLlNJYu80xLyzsHEeRdrOtVnDd94/jVbwMqmBNrJmU6mtBlW9C3q0uLmlp
	 xSn+LVp/f6PlasYbYy2V0EsnPKmlzJOZ2w86LUgKMtUlU0rUHsF0FrZp5ZF8F8lOusRsN
	 E44U2AQZWSZkldOPSfpUzzOe+fQKWfQl+Dt28/bh8hw9+1iwplZUO3CZ/RtC2edALHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcfTxmaw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6304B606A33D;
	Tue, 22 Dec 2026 09:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcfTxmaw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797930493;
	b=vdwXIcMjrDCQfpHNa9M5Z+rP/jhbRFxNfjiCESR7qU/2UoXrl6g6YsiHESl5C0DtjOYw
	 ZMIKDf6HOUOK2CKiheCtmPle4m+qxOstotWnP2RaSiuFQbCXM561HCv/76nXpW6MonUDf
	 JjwmJbXjmZfGQ6ExfkIaDoYxFwCphLk5Ir38jKsFEawVCEvAaIyuk3XbR94IiwfelOGA7
	 3YlvpUBEwTmW3qCHyeclvheRguUGp5lmWCbwv8qvhYyLrjcHRzypbA9tTIKfOGlRMaya4
	 hhRR8J56BFtnxc82++xZXRqCiTmbaq2+8HsTlNc3KP58llZH20Lr/QnWwYXy2ix3BjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797930493;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1q57OPghgyKlr6oY3KTeZMn0XVIldXx7kGzKU8lCkSw=;
	b=jSyu0PDA8DrX9Ou5VNmB+OR90xoievuSIW0w1azKNA231RlhllHC0pgXa5dCjHzySFNH
	 ChMVFfcOvDv5uUM15Z7+kd1R/jnk1L/OXgA24Ng4vAB5nGDfsxWNkk4VO+TC0fsKqIZ/X
	 eDWKmmw9i/bnHHI8xKcENb9Hhv+lpUlqQ4M3GUrXsHfI/1JIV0SLKOxD4HQUstfx4tlUF
	 t9csNF9xPCmprkHytP2U3SHMG1TSrx1OFRtevtu2xRQUOEilf76kVkFL5sJ9DGKS3P+8c
	 iioMSNkuJ0qFq0dRqZoZYvvKTWzfU9q84V2OH32nXWpN5zFWr3pi8sYI/WL7o//LbYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B77151F000DB;
	Tue, 22 Dec 2026 09:08:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797930493;
	bh=1q57OPghgyKlr6oY3KTeZMn0XVIldXx7kGzKU8lCkSw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XcfTxmawRK+lz8gmnL/z4LvXuMVmyx919aGSEkBA/GaGiTJMWY/qA3gCyg3WP/zZk
	 +9Oqq6gAAq2xJWW+mxt7XeE39xCgcX+MWWkI0hGj/paHrT7XCKNqy/X8Sdm5y8T91a
	 3F/9QiykgDomAGACJls7TnuJ3cZ+4NvFKPhPFPC1JelGtFPU9SrsaiXB4LAVqV7DIO
	 kNrS93pR2HbDYXGm69gcz7ixqoZ+FFLf0m6Ld83lriZpaXLPKclRP25GElDdSX+8bB
	 nZmJ8CZhMuufDxCEsdTl2Kb4EQ/vthJGTJzJinhtQgENgSkgy5vJIVnkuDncXo9Ovj
	 zCIwafzpxtiQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 45C02566ED;
	Tue, 22 Dec 2026 09:08:12 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 09:08:11 +0000
Subject: [PATCH v2 2/2] pmdomain: amlogic: meson-secure-pwrc: Add SC2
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
Message-Id: <20261222-sc2-pmdomain-v2-2-9fd7065c6aec@gmail.com>
References: <20261222-sc2-pmdomain-v2-0-9fd7065c6aec@gmail.com>
In-Reply-To: <20261222-sc2-pmdomain-v2-0-9fd7065c6aec@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Ulf Hansson <ulfh@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jianxin Pan <jianxin.pan@amlogic.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797930490; l=2477;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=9YkFcXTb2YHjDyKJHEJ4cl/cMwUztUwygCi9VC3ycEE=;
 b=BgUmV3MFsionp85eDKBWRolxKIAcRRze95oTGtDu0In5luomEwXRxnE0glU/rljtwSTxrvM9T
 kI3x2O2DHUpDI0zk3WmgP9UIolWo1g36WIfZ+aM+NHGSYMnkvtJw8sr
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

Add the power domains of the Amlogic SC2 (S905X4) SoC. The domain list
and the always-on ethernet domain follow the Amlogic vendor kernel.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 drivers/pmdomain/amlogic/meson-secure-pwrc.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/pmdomain/amlogic/meson-secure-pwrc.c b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
index 53e3fa10328e..1016a947264e 100644
--- a/drivers/pmdomain/amlogic/meson-secure-pwrc.c
+++ b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
@@ -13,6 +13,7 @@
 #include <dt-bindings/power/meson-a1-power.h>
 #include <dt-bindings/power/amlogic,c3-pwrc.h>
 #include <dt-bindings/power/meson-s4-power.h>
+#include <dt-bindings/power/amlogic,sc2-pwrc.h>
 #include <dt-bindings/power/amlogic,t7-pwrc.h>
 #include <dt-bindings/power/amlogic,a4-pwrc.h>
 #include <dt-bindings/power/amlogic,a5-pwrc.h>
@@ -264,6 +265,21 @@ static const struct meson_secure_pwrc_domain_desc s4_pwrc_domains[] = {
 	SEC_PD(S4_AUDIO,	0),
 };
 
+static const struct meson_secure_pwrc_domain_desc sc2_pwrc_domains[] = {
+	SEC_PD(SC2_DSP,		0),
+	SEC_PD(SC2_DOS_HCODEC,	0),
+	SEC_PD(SC2_DOS_HEVC,	0),
+	SEC_PD(SC2_DOS_VDEC,	0),
+	SEC_PD(SC2_DOS_WAVE,	0),
+	SEC_PD(SC2_VPU_HDMI,	0),
+	SEC_PD(SC2_USB_COMB,	0),
+	SEC_PD(SC2_PCIE,	0),
+	SEC_PD(SC2_GE2D,	0),
+	/* ETH is for ethernet online wakeup, and should be always on */
+	SEC_PD(SC2_ETH,		GENPD_FLAG_ALWAYS_ON),
+	SEC_PD(SC2_AUDIO,	0),
+};
+
 static const struct meson_secure_pwrc_domain_desc s6_pwrc_domains[] = {
 	SEC_PD(S6_DSPA,		0),
 	SEC_PD(S6_DOS_HEVC,	0),
@@ -524,6 +540,11 @@ static const struct meson_secure_pwrc_domain_data amlogic_secure_c3_pwrc_data =
 	.count = ARRAY_SIZE(c3_pwrc_domains),
 };
 
+static const struct meson_secure_pwrc_domain_data meson_secure_sc2_pwrc_data = {
+	.domains = sc2_pwrc_domains,
+	.count = ARRAY_SIZE(sc2_pwrc_domains),
+};
+
 static const struct meson_secure_pwrc_domain_data meson_secure_s4_pwrc_data = {
 	.domains = s4_pwrc_domains,
 	.count = ARRAY_SIZE(s4_pwrc_domains),
@@ -574,6 +595,10 @@ static const struct of_device_id meson_secure_pwrc_match_table[] = {
 		.compatible = "amlogic,meson-s4-pwrc",
 		.data = &meson_secure_s4_pwrc_data,
 	},
+	{
+		.compatible = "amlogic,sc2-pwrc",
+		.data = &meson_secure_sc2_pwrc_data,
+	},
 	{
 		.compatible = "amlogic,s6-pwrc",
 		.data = &amlogic_secure_s6_pwrc_data,

-- 
2.43.0


