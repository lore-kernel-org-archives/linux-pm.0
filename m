Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797678336;
	b=WUJjUNeESolFc9Vnd6r6ZnX1oCiYKFcNeq5/0XirOf1k7q7SUh72wMV0HKH4Hr1dJr0h
	 gqRziQ6Lx3pfpd7q1J6JY+A8PV9bDCPqBkpOGgDSmSrjKW/ON0KcX154hUY7kb3bB+2xP
	 6Awyc85z9roQ3PVRhq3UIsN1CiN4ldhRwG5NgEZH25ed7eW9X0MaP5gTjKvbRP6baZ/bt
	 gG53wJ/GJL0NWeFlXkgP3By6g/tf2ILjNvwuw1VgGnp3oFCH4IpoP2Xf4y+JJ2uWVkOuk
	 h3O6tvqFmNkGeQ42ByBYDIBBS8ZUe+PBYfiDfX/cqHNW3ToixF6hH6pAQe1F8ERN3cQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678336;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dgD8D7OOufNqlKIWuVW/MVnUA2n8d5wD7zOj+w3tSQI=;
	b=R6Sb5MnKi9R+wkJbhJ1FEkqEZ6GkCpnOFDcMoQsCm5zFrOxri1rwHeygF0Sv40NS6skq
	 /xhwsE8iwjedeiXeS/bcumdnfGwqkuScVC2bDOucMF2T32hEmGF3z9nOHOB6+GmAPVAJq
	 +28s8DLc0k9ufwZMUI8gHhAiWtMpq3Iy+2QhRT/nnH5yGagx+G7FdOY273zqZGMWC8nM3
	 JDDvP7y8DZaTvQ1Ntq3rfn0LcpWeP8dvhqeefKn0Q0unHzNHNtPxtv6tor3yY5+MDvXEw
	 qLnO4NzSsb8Uv9HD32SfwU5fjG+DLz9sJYXIfIdzXeStvy7p5sqluNbT4DUKtt16JjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5QakoFj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D9C606A337;
	Sat, 19 Dec 2026 11:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5QakoFj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797678336;
	b=ZFeaAcE/RnrA58RZ9lpPxXHziGdumTEWQigLkzgHyFQwLcCCW33hXyFioSQAxyugKajG
	 3wUl6n4uvxdkodpgv2b5LXd7FQJuZhn1XoYgZyCupEji7q0PPn7HPy8Wbf678gsThw2WU
	 DxYpzJ+TcEqtolBpJVWIEmmB51/yjDhna+P5mxAoJqxHCyFk2i64oOiIpHXgoFOplFgKw
	 xftzTFYxFWW6HD2I1jkmvFjNnaxhy28hgZLd9dfjwmqxUs7jN7VP2Vk4zbrvhzt7gVo2w
	 HIFH5ekeQrYoOxAjMENQLQLrQQhSRuo9zqSH5z5ueZdQ2gmM5ZkHg2L9twQr87PSTkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797678336;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dgD8D7OOufNqlKIWuVW/MVnUA2n8d5wD7zOj+w3tSQI=;
	b=npFfXfjZiqcxKDmPXkGDaqMue/iMl56xQgYcwL4Y601LXMi/FKWkmq7BLhywJrqf8lP7
	 5vSKnZdUwdYHvVneqG1s6h0D0Oj7u643v4jJoQmb4oNFFJYEaQ4ROJ4sBTJSheDuvkauF
	 Qa+jWFoIxbC28Tc7y4NBNNH9t3BcTfgoE2yaB+fuH+/UZrDkc4p1XYWFUz5j3CeN4ydwc
	 430PGkc0oWxO4BPwFLS2zIcwAbNtwZGf8cWQM5ZJuQx7GlJ5CMGc+gKmKwllbEl3ZgZuh
	 rc/ooY6guTqrIfT4FP+xJq/gVKchMcmSH1I/8l0pe/X41AIhKlqc+c36nRPGiJ03oaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 597AB1F000DB;
	Sat, 19 Dec 2026 11:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797678336;
	bh=dgD8D7OOufNqlKIWuVW/MVnUA2n8d5wD7zOj+w3tSQI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z5QakoFjX+3G0pV/Jv2zcRmq5UIazOx0giYwLjMRadO+q+fFWB6VU49HdJWlgOSGn
	 GnzywcCufMmnPJ644KJhhUCGzyTmz7PiXkrUUyzg0dbbX3KcODlGBjwEtBqs6osppX
	 USi+rrxD2AslBAGnH+p26yq6U1dKPDm2Yhu9HUHvKmYF8FkfIEtzbo71IZvyuTZCBR
	 WOOioYI88RrlfHrxn1Haj7erAscQk7K+oCW2uo/UECilQqrw9gJs/9rnwZ5PEJIa9+
	 WhR2GCZlvNTXvB8ROxNTXzIPHSTCvslaMqpEI5Xn4MP4su8zR1flXMFMdedsHZ11d8
	 7jNmybf1vI2OQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DA3C555840;
	Sat, 19 Dec 2026 11:05:34 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 11:05:35 +0000
Subject: [PATCH 2/2] pmdomain: amlogic: meson-secure-pwrc: Add SC2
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
Message-Id: <20261219-sc2-pmdomain-v1-2-2f7aaddbde47@gmail.com>
References: <20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com>
In-Reply-To: <20261219-sc2-pmdomain-v1-0-2f7aaddbde47@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Ulf Hansson <ulfh@kernel.org>
Cc: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jianxin Pan <jianxin.pan@amlogic.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797678335; l=2483;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=FdhhE8XBt5DYYSz2OFozfr1DuC3rj1WNeq+zZamldJI=;
 b=OD8Fb8ZGLJreNWbJUAeglvF92zBHKU4QYVYBYP111TQTvUSVyUkW6C35JY3rmdiyj3BXl1BBM
 kdB9kCRrWfsBfJne+KFCroG6sRtLw9WrRJiD+x3kRpTTZ2Bs3rWuBzm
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
index 53e3fa10328e..54791f728469 100644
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
+		.compatible = "amlogic,meson-sc2-pwrc",
+		.data = &meson_secure_sc2_pwrc_data,
+	},
 	{
 		.compatible = "amlogic,s6-pwrc",
 		.data = &amlogic_secure_s6_pwrc_data,

-- 
2.43.0


