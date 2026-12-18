Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797635581;
	b=LFGwcOYdE5/HYpOCKF/Wxq+LfsXilSEVnP/t+fNfVHvT1FvUAEHEd6nJRf8L6OqFSDX+
	 /cbTRrFwYE/G+Z8Km9y62EHar8xpcv9YiStxYzbP9CFQ4PbbbQcgIC92Hz9n46Ed5CsLn
	 vUesZpaydnRlTvb7buPxOsMDLOd0+xtcQyqAoX7IKpMiS1GOcpLzsWxfKFC8swSIkx8MF
	 nW4DauA49r5b4H956q0byoctVkUonYnK5QvHYL6cbuUk9e4Ow2qJGdQI5H26o7+KaQeqt
	 SaukLTCXY2TYS9NwQGetIsoFzLABJJQdPU9mDDLbhrIjky9dTYVddO6h7aIi+sF0cPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635581;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=H2M1wL9jLsZD7oCM3XgDNQWT9XHvNtNGrZUTSzmjO0M=;
	b=PYMpgQjQHkX+tOl6msn3YVkL/bkcpTZ9Epmj7yaApzVPM94meB+02hN9XNSVxgIJSR6p
	 tyKt+kTQKWkGqZdMCFmMKrM1e4sdV6sdfFbNvrE4+CY+CDGtS6+mq846FkUTqVtRBAS1G
	 lpnVOGIgU+YhrneZbQAr2q55R6QdeUycK0SCOA5P5Kst2wZBy0UKWNxCsWsR8DHAhcnus
	 LI8df1bkaLNkqP1BfLY4p25AgjB4ylSqpHLuuZbhZnORCZ9pz5SRf73sVVV/ZAySB77qE
	 P8gahLosXoHgyi8Ao9RQ0fklZoysVXstkqHkO8DvJ7QRTb2liH4LdoZbgk927DXuqwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Me15Zasx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB7AC606B1E4;
	Fri, 18 Dec 2026 23:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Me15Zasx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797635581;
	b=NPR0maKhqVlKZ5RIg5NoSVs1ROoTmdDR996vEZDHCPJgRBr0F1UHzbBl2k9wDNFgg9A3
	 LUYzrPDwFF95joeQINsIlwAVQq7cUZuu0dwlqkaciHKc0/cBDVVc99HGYjKhkHBhck7rB
	 8BmzzdMS5yLgN2xOcnM/O+jTbPKoWY7mXVo9EEhcO0LHoYHLMR6PahY0vamyjR56kCGOr
	 WoJmy97wUEa6jjBbi3MTSppkkTte6eRLmLAUbhwdzmIsuvTnXYP6vF0nHCX2i75k0QWZs
	 2cWFeRQOIZr+Dtd7T9JoZm56c5FJtra7Ut94cy/E4t5H11pNAXZZWigSGCxge7qyvJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797635581;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=H2M1wL9jLsZD7oCM3XgDNQWT9XHvNtNGrZUTSzmjO0M=;
	b=Cs8DAyeSnxnRyJH1aiHLlyENBhr621cBs1T9gddKOypycVZsv7thr6/ntoIn5bgA0wDh
	 yg+XQhOeFRqBW57oJ5rrTF2BS0P3pjp0a807SSuaRHMLbBs/nkYPFzAstBrrU91+Yr5sP
	 9/zewSBivtwzhzMT3kksaJvBZsqsM0JNDveaTCSEo5MTME2VdhpE/XhH1elqZvZDyApzY
	 PuQZZbS6ugnrHt2sikOzcphDgXqrOg5RCsER9Rj0hk/6D9RPhb4TtwHB/pGVlv1O3v2PK
	 pe1mo0mnnxBorAbF0eH1RGV7eyW46isSPmEO7zL0Y+53ZEShY9vgTHc6KE4ri/eW2FA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA3F41F00AEC;
	Fri, 18 Dec 2026 23:12:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797635581;
	bh=H2M1wL9jLsZD7oCM3XgDNQWT9XHvNtNGrZUTSzmjO0M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Me15ZasxlIcEKpR0MIygjq75BYw2rXLKXbQ+xj0Wd1lgVQlhAXFXupwNV4KQGI6SX
	 zz1fLeGml4GNR9XLsT8zD+asDB52lD2oV26qTVD8vukCa+T9D+43HUNiBeE0aPzOL2
	 7orp9MvypUvoWRZJqwBKLbKCZ9OGySGJKX2/3DnOTbl5Qs4l6B1N+N9C2009Jd9uYu
	 Qr74TTxJMGxvRBnboGaR5t5VdsWo7HsMqvvY9q3ZcGPWr18eisa9dBk7srdHBoCNVW
	 YfUeTgatq4hjKqllF/J887mEYPgSJg5/yHrVIs8EhXqvefHmVX9wr/cMOQl66BK8n6
	 7973l3raJEZZQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 649795561C;
	Fri, 18 Dec 2026 23:12:28 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:12:27 +0200
Subject: [PATCH v16 61/70] arm64: dts: qcom: msm8996: add CPU cooling maps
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
Message-Id: <20261219-cpr3-gfx-v16-61-34de6f321794@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1986;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=WVqycHwS0/wok1AZ1WfSZtN08dfMgaJY7Y2x5m+zY6I=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb3E9XeCWD7ZZznbclm7Gx/WiW4kHbv2rGkme
 ueds3H43XGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9xAAKCRCLPIo+Aiko
 1VvnCACfGi9SASxYbxha2IaagutePhjTG4nkkLa00q7/MlpgVz/IXQnTyCV/eHHJNRagk2ezHmg
 R0HG5JbwIz3h3iNnHxqVj+B1E7KCuXRFYi3y5qvbePfMi6AmDBh64aWQhX8qzBITC+rZ6tIr6TG
 x+LaYvJsLBDvXIWIgzAL1IBTlFZhZ/MbrrbcEKtj7DqLWgrdkDnOmBG03kB5y+KIFwt/SGRiQel
 cxVz/FqeRgrL+WgLTrqIYCC881+sm4avlFVXDNQn2y9lJ9THoo9Xjvz7MV5xcin98mOnGELuFsN
 elWg8OJm2TYcuWCzOOK+aUOETRmGZtBD+0SwKqCTQeAh8khq
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The CPU thermal zones have passive trips but no cooling devices, so
nothing slows the CPUs down and a sustained load on all cores runs the
SoC into the critical trip and a thermal shutdown.

Add cooling maps throttling the cluster of each zone at its passive trip.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8996.dtsi | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/qcom/msm8996.dtsi
index 23aedd4f237d..a997553f748c 100644
--- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
@@ -4753,6 +4753,14 @@ cpu0_crit: cpu-crit {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu0_alert0>;
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		cpu1-thermal {
@@ -4773,6 +4781,14 @@ cpu1_crit: cpu-crit {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu1_alert0>;
+					cooling-device = <&cpu0 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu1 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		cpu2-thermal {
@@ -4793,6 +4809,14 @@ cpu2_crit: cpu-crit {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu2_alert0>;
+					cooling-device = <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		cpu3-thermal {
@@ -4813,6 +4837,14 @@ cpu3_crit: cpu-crit {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&cpu3_alert0>;
+					cooling-device = <&cpu2 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>,
+							 <&cpu3 THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-top-thermal {

-- 
2.47.3


