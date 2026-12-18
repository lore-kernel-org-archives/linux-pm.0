Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797635571;
	b=bb1RaIOiEuRHLJRMj49Sik7DJR9llULXaWlFvorVyHjoijj3ZPatM7gzDoqwEC//U9Ps
	 tZRGoNaowKzTG3MqLDqKOF8gkqhoFiAd4DRwF1VfGSbbB9tJXFht5gH3+L+OXIULO7OKf
	 kMpYyog3unAYwuwbCuZ6Y5abB4Stgwf8RT+FkQf4Mejk4qaJJhlBy92MWQ34HJcPkGk8l
	 5M06BK3vEQi8lmQCWp6J/A2v65Tzl2mzYbutGXOB54ivX89oyef0vy7JHvTOYct56Nr8r
	 J+cucoOaD05Kh3tstrJM2OHREokS2zTI9BmKqqezVKRWrl8AlzTelJn46cTcilcWNaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635571;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=7TRCp+2VmkhRuxqCB7gbUxTT8orfSfk9gEs25F6qoHg=;
	b=HkOIonoLzulaHXi4VQJ6WTJNPbgJSDVXjSd4QJfQS4IC8hMOzZhNBtfEfL15tD738HHK
	 RtIGHrzfseAcRNTgMpVCv+hm25FeieaUGHk8qBCZvH0x3LCuH73FInSay3LDd0Cuezt5H
	 X7eMljCXiWGcGRXrGkgMRuOWZR1j8qqU3NVQTm2ptex2fKLNjxdjEzAX9wT+UNRsHhpyL
	 XOlDuQapG6vR1YAxOPXq4XRtD45BpnwvCS5HuqVu904iEGJEuY5OwCX1jB2ZULxTRErIP
	 5r+zS/q38BsxAWXlFrcEZFESuDJ+u7GQejSLKQey43tC/ebu3dMdlBvg2L5fs40pGuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbHbWqWz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D0160A6F71;
	Fri, 18 Dec 2026 23:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbHbWqWz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797635571;
	b=LmC0Znz7ec4hHSWSq/330aQGbAU80WNuUvQxRpcq7EDMOybNwq1wr2ruSwAQcZGhVTWE
	 f/WHtmbhRvk5jDzyWZx/zMUdjVkB7B9m2rL1jXwHqHBM6wDZFxQWzpuAhBp9T383GTCBo
	 mxYXf+FZXnRWVI44nVSMnGTQqYGZf4co2U+fh4XCpSjO0c5OdAum73DGlyMngW0IIrJel
	 X+FSUHb3ktdv6mFCmRmZzXodaCqUV+qsLAXpGEi7zIB60sCy9uNSB5YR6qYBFN/pt3r67
	 2Bw2VAekHApu8gUTB7yDK0Jim3p62FiU8QfwpS0Bwc/34Y7LDPxSPLXbLgurJIh7ZBg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797635571;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7TRCp+2VmkhRuxqCB7gbUxTT8orfSfk9gEs25F6qoHg=;
	b=iYL3Cawci2TG+FFLPAf+/B087naUHFa0PszAUCvBovz3CGuUNBzj3PuG0I/BzUuJENzr
	 VasfNjGm54ejJEUt6CtSVL6OhVQaxH0aSUia7BiybF83/GkZrBPU5nPxRhC7jyRSc6U5s
	 zfwDFgYR3YLKsAfzmmcdNgAHx5ifAb2wxf5xECN97psE4EWreCfe5ag/QFGuxY1QHx2qP
	 as76Xn0wAL8Vbr3ZQQ8oNgTYUUIE3KobhLMpioHUNqrewGlIpnxXPKK+7Pb+3Pk0LsJHt
	 Ei4Bt9Y3CD+rfOXe3j1kNIlKF9/Uau/N3BT8ZkV3gfqz/ms6GUzLkrRc4YSSSdZ5cig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 204971F011DD;
	Fri, 18 Dec 2026 23:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797635571;
	bh=7TRCp+2VmkhRuxqCB7gbUxTT8orfSfk9gEs25F6qoHg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VbHbWqWzRXWGbdqJ9PpNo9FHjE56I9xOqRVcuoWso9O0Ljhz9q1aF1wSUQ60yCGPt
	 fR7bdogaxY+WQeNcTzHyrQZwkSwHFxXgWziyd1B8tARwKxhAtEmNh/AphBhHWg4/zs
	 2jJ0ag5EnUA+fNEnVMfI8jLpwZt0lIGG+4LqFh1rKifkmRnrRMr+5F6KhvlmMt13ig
	 hOVPU3Z8Mjj9hckmaAVkFV1czxTRyFLkD+rC3eRriDSsk2zwkHCMvWmXEOb03xCcoF
	 ExNpff/9s95ujFg75OuxUO/9T8nIQwE94MtFLvrvXTvy71IM8VXO2xYTJMJGvzw2L6
	 Pg9Y/TBr5y5Dw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F174C555E2;
	Fri, 18 Dec 2026 23:12:24 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:12:12 +0200
Subject: [PATCH v16 46/70] MAINTAINERS: Include new Qualcomm CPR drivers in
 the file list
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-46-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jon Hunter <jonathanh@nvidia.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, mfd@lists.linux.dev, 
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1268;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2Dr1j3PoD14ai6BVn1IbGo6xj2IvutukedjdfoHOKgk=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bq3j2+zt5vXGNLNqzz0hO7srfWs+9Au+DleVnBEb9W5
 Ud0/MjsZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBE4r6x/8+Mbp+/3XVNf/Qk
 rZXnxST1V91waj152V3V2f2raLZQCuf99o6WMzdTzi91aDwTWlp+Oupf2Lffgde7fp1dtPD15Jo
 k2Z+hJ+TsLnkw9IYlKNgt9V0oWJd2fGHrmUTXZSX2tu1Ns0LbHtVrtbCL1UysCXnE6lHaK9etcf
 K3WUhm3lJfpq7qFLmfCU/bVIJNOe44bIhR1ZrC/Fjz2b7cLbEP+KuTtm00sbjG9lV/rjdvwBPze
 g0JVtG6i8Vzz7kWL7GSPsjumbC5vW2VqvjuWxkeN/zLdoZqCz2N9Y/5ubC7z1rlhPdDw95/KVcX
 eie1hWq8lwlU0bRfILK2IWYix1znmXdv5rRdj9QrUwQA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com

From: Konrad Dybcio <konrad.dybcio@linaro.org>

Expand the Qualcomm Core Power Reduction section to include the files
concerning CPR3+ support.

Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 MAINTAINERS | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index fa56305fd424..42255b0ee9c0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23444,7 +23444,7 @@ F:	Documentation/accel/qaic/
 F:	drivers/accel/qaic/
 F:	include/uapi/drm/qaic_accel.h
 
-QUALCOMM CORE POWER REDUCTION (CPR) AVS DRIVER
+QUALCOMM CORE POWER REDUCTION (CPR) AVS DRIVERS
 M:	Bjorn Andersson <andersson@kernel.org>
 M:	Konrad Dybcio <konradybcio@kernel.org>
 L:	linux-pm@vger.kernel.org
@@ -23452,8 +23452,10 @@ L:	linux-arm-msm@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/power/avs/qcom,cpr.yaml
 F:	Documentation/devicetree/bindings/regulator/qcom,msm8996-kryo-ldo.yaml
-F:	drivers/pmdomain/qcom/cpr.c
+F:	Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
+F:	drivers/pmdomain/qcom/cpr*
 F:	drivers/regulator/qcom-kryo-ldo.c
+F:	include/soc/qcom/cpr.h
 
 QUALCOMM CPUCP MAILBOX DRIVER
 M:	Sibi Sankar <sibi.sankar@oss.qualcomm.com>

-- 
2.47.3


