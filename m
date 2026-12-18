Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797635578;
	b=OxxYkPMVGvzy2LAOjFI4Ct8mE8YoZ7wSlNp/xYuKdvpPKF7YfhB2hKA3DXOjJ9g+Ue6n
	 9L6h9Yjtn5niHDKhkmGwklBXzYyd2ACpaIAfThpzwvPiYw+81y5wBRIWDNvqbGtRA6t6R
	 Sn0a2kSELOHQPcVQiqXUKtmK9zWY6FXmKjcyExzZ0aVQf1SAB+WOKmsZPGAzZYa+8pk/V
	 zTFeVnkCtIH7w3q+GA1tIXsQW+Xwu73C1eg6wqoxIg+UsgxjkvcEO8nnPYM4gHdS/A3Cl
	 fjY+8p3Osq54yk2B86VUM0ZlkO+gAefJdytPSct0/eaShFxT7kgBlYUWMMJfvUUDtxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635578;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3tRELy2Xv1zqKw4DFDihGPrKXbWEuAkFFM6MbUZjHdc=;
	b=HeBIiWTgtIVikPilrq5soqcLeEVI/yyeGFTfGh3zwEPsOssSZ+oLRWjLWUJ3TZ7Jppks
	 WOQ+ww4nX49XvONau/G30FNb0ZLAU4jFxincYNERTu4ixfrX4TKNdKKJHzbH7ttqR/xM2
	 LPL5Sb7RPgRKQPcGepA5brkGOzQkzGykAOMb4Cjkeod41y+zJPU1R6rnhj+2wfiJJCOim
	 N7u+taQsnSodbTTAVEB3uiCHco+W6rhJXTClY0sGwBPnVxcTF7t2h7tnGfVJMH14C9nYF
	 dc5Mb9pTP9h13B0Ed0g9aWqfvz1wRvtvvmlxI4K9JwMm88cCggdLTsjlg5vpH1d2s1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arrCIOxB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC5D60738CB;
	Fri, 18 Dec 2026 23:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arrCIOxB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797635578;
	b=LC4sqj/aIQxa3fZLAPMTvsMsA4GSHR/f4Yl9PBzaowYoD6aI9ObWgnr0eluW3bJNu6gn
	 1fjjChYEqIDwSqCLymYkVFW1TO2WoDBEXa1mcmgxuPz716NBfwFF+lLx3z+0fCGDs+AEq
	 Jn2F269yUK9RYH168sokf6JhiyKeQf/Ufeu5Iuel3YQ/SATEPOloFUE+Cqj0t9fpH+7/F
	 ZLXaGFggMVO5o+3TyOucZ5yGzizKL/Do42xEOtjKiMd0C9lonGy7GFy/IBOFbHkPb1uBS
	 aQmkkU6i0qdzSrAE6itKOspFY6FAn2ODkMHPSzPx7QF1gGVAt61qEBVKzFnVN5T1CSw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797635578;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3tRELy2Xv1zqKw4DFDihGPrKXbWEuAkFFM6MbUZjHdc=;
	b=vyWjZaQ1dbB9yGzP8ag2RhnFO5dZ9qauEp/43mAuJ0hFYbrNjMil+dkc6ArVCaN/+9Yw
	 jHJH0xILNDSTrjynSpaJAZocCAZpxzj8Hn6qup1iU9264DSJZoRnUXIcBEbMO1dyZ7DNX
	 WdxtmBJ8d0fzxTk3F31GbdDjaFYnFsmpuyT6D0IOKwGrTZvxrlNMBiv9mWSWJSHwOSUWW
	 oV3/aniQ+cLpAzkTWpV1A8yo8iTXkS2gWOS2PnmcYce8531lldyshkUepcgEiWGhD55nN
	 mzb20u/XWcS5bLGJG+fpkI8Ah7D5hP2vWFVpPCWVOd/3ElMi2QCeXxxaLFPXbdx222w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4D5641F011CA;
	Fri, 18 Dec 2026 23:12:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797635578;
	bh=3tRELy2Xv1zqKw4DFDihGPrKXbWEuAkFFM6MbUZjHdc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=arrCIOxBrsTyVcag9q8Nce4V9acywdIR7gQKgERLiw7zZ413kAhRrWlprdqVQbv9y
	 11K0X4n8Ii1dnSlysAYMUbmo2GMypxFJmClFMViTPNZfWniFapBUxcRXoaTWcYZ7j+
	 XUY16lcE15GmJr615azwfaRKf+xpJGjEbgr7UHbaNQ1WkVwtT2rzBgkF1GVKo6U/+8
	 Ql8+Vf4X22ESUsCT5Buf1tMM/OaW/Ipwv3z7QJ+UN2bYmQwv8BA/MwZ1oXIkNP+IJi
	 ZNXiIGDGzbsg+UnakqPwyktRk8ZaxT1bSbkBVgfcpvvz8utD94uLe2LQY2VjljyC5T
	 H6qYyInI32Irg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A875A55611;
	Fri, 18 Dec 2026 23:12:27 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:12:24 +0200
Subject: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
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
Message-Id: <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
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
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1022;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=tZE135czk4qdE6TGoGH6D4PaJSXr4Gt+uryovdPVmtw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb3Ca9y/I61zdFYFt7GIPtdLLsmfIeDtpoP6A
 O+AxPn3S9OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9wgAKCRCLPIo+Aiko
 1ViPB/9y93WMlF1BunOo3LQn2hh3TWzeFnHZNfGuokT2E3WYAkrwjzscXQCgEjHJEjCsO9JIqG1
 4KD5i+7ig7/8NT/5IpHfhOHSF9gf7rjRDsd2Wgq/0hTbyHkMHrGeR9HWDR9GoSBd9teKxm7lApi
 hVVo2aLFT9lqnDWiW0r0yDn15bCtPY/MyZgmHLfIJrg65kPl30AbETO4Ffm+YHbA+dB9u/IZOc/
 rTRu+H7uLMVoUb9lqZJlXbgfKYBzgZJ3vi/IoBy4mKy2HK/i6FVeMSzsRhaOV/lDcsNBu5kn0R3
 cG9+Sx1jUEb3pkCpOvD1sPYBKQW6R3nqfMIi7rSTBjF054/0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
scales the rail, the top corner can ask for more than the regulator
allows.

Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/apq8096sg-db820c.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/apq8096sg-db820c.dts b/arch/arm64/boot/dts/qcom/apq8096sg-db820c.dts
index f3ab5a7c6e53..0ac7e9e20517 100644
--- a/arch/arm64/boot/dts/qcom/apq8096sg-db820c.dts
+++ b/arch/arm64/boot/dts/qcom/apq8096sg-db820c.dts
@@ -13,3 +13,7 @@ / {
 	compatible = "arrow,apq8096sg-db820c", "arrow,apq8096-db820c",
 		"qcom,apq8096-sbc", "qcom,apq8096sg", "qcom,apq8096";
 };
+
+&vdd_gfx {
+	regulator-max-microvolt = <1065000>;
+};

-- 
2.47.3


