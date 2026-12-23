Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797985151;
	b=GZa6yUF+pQgAeiCILHBvJhAe+sN89e07SoUDOxtemkB2AqA0aWXy652Xgd4ml8IiGOHB
	 DfefrFqDR3RosAlqzrp4kcLxmDhNRj0+19TGO7prr2c+Y4DhqVfjoXplEMAHMxfFTZ0SL
	 FCA9BIr0r+gcBLjE2B7doIU2tcBlq1CfhYF6m8nTPIE18MP8m3LuxnpVRNu5zfsF+K/C0
	 9C226VW5jEvuts8fhMLchU499tuPDDdZpgnZx08r0NEogcOLnFnz5oii//uwkKyDbQzwJ
	 9tV+mkHy9xR1CmI7GN7KJyBR+n0xGZxaJebt5J7TCF1YLGZH3/muohqtuSRxsaLPl2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985151;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YNIQ0iXMaK6Xm1zYAS5WDldQgMvHlgaawt/v6Rk5Xnc=;
	b=BR45x1/A2DJ9Bt/LGtcWP1sElEjXzQdKIhCTd6PW6MJuj3pCLWDJgY+8w5xDf/46/g8h
	 u9tYw2uXi+Xol8YHNmCTqUzEVXqGFgVP6q0gzRup55IUdHKPM04u8zaWzzB+TxH7CBxav
	 SMxlfWOE2PZBhiX32Y0+7zH/I7rkwbYdh2BwDa9j7IwXlCXvCmpawcA+yDXVBEvbRXtbO
	 cR4gf5nK5F2TWx2nbNmdUegkM9XPXxk4C+AM6SH+9X8INVROK7JYy/dNIi+jyzxSoYOed
	 +N1i81n4FWaajoUV1bNK6cEG6vud45j+/kmRzuBvl6rw/JCEbKChr0kwj1+hUhQKQag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UWVVnVA/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91594606A6B7;
	Wed, 23 Dec 2026 00:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWVVnVA/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797985151;
	b=14EwdcrSVtJXmZJGa3O1No+FOrFc1Ffqp9H3ECEDLjTwhO4+t0LUCHmXK/Op5Cl24Qb4
	 rCgszZvkaMBrILPAJ5DlpHYWYcdiSEMi3s/rkh5zb/DUmdL3uSewEm+lNOnIO6ppr1S9t
	 e+V1ss853XBWAWU29nS0ZxbEz//UAR8S4rYWcSWCUXpyzzLFksdW1AgzBM1YVohUBAmPH
	 hbu0Yv7LFUZxCHp/gXVe8hsIlTW23hrNCp1fm6GJV9shVvijWN1aSp7i/2zP/ii/4All5
	 XUI5WZuyJZEWWYrzEY4KyDGAGs5OuxkGrdSi+gYwJ/Ixpwze0/TuvigQdvDZLBjSo/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797985151;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YNIQ0iXMaK6Xm1zYAS5WDldQgMvHlgaawt/v6Rk5Xnc=;
	b=V1/UI9t0PiLUGaWOzPn6KxYrPRsKqc9nzeNKbcr4en/59akb9aO84TTXYUYu/ywNqhrI
	 yCVPQ4E9U15rfnsuKc502FXFZTGNxmJiZ/6fEvayYAb1JX8glyo9xtkaHAzzxk95q0+DD
	 HnjdkKn6o5IMtViNSsfx/hzS32FAUU5eTU0A+E8S6NAfLzVvr5FyDsDLaN5te17b1KbcY
	 zX6H5V35Gqa0No6vxtvtQVjw29xrBO47zhzyZ2RsklhaXSfUvESPE1iCHmgxD+2CQBFNY
	 RrVI+4mhQCet4PZ5AvKEKraa5UbOcW3wbgIHSMr29TCq9QvRryxruOBzaFkehO35zBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A6F321F000DE;
	Wed, 23 Dec 2026 00:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985151;
	bh=YNIQ0iXMaK6Xm1zYAS5WDldQgMvHlgaawt/v6Rk5Xnc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UWVVnVA/P18trSbpjwpwdmg2fT7S7qiEkTGHTapOggTpCpY8+rVs7F0pcYBKLhu4t
	 ghqGRyBMT2C6pBMvHd/0bJp5XAXyGMuzV85gIoMEQIfo4IVdhpoVnAjdjYd4xdGCKR
	 FzTdJSLR+fsqyTkVk0tBOB3hAE3XU1jMGglNOGJ4e8+KQzy/ELxJWRXYMXaF2lKysI
	 fOwwmLVizLQJX6Kp/LHEy3Ggh3gqrdqe8zIyNV+XSfyXZcl6FDSZ5kiCFhWxu5IWIB
	 4POyi6SdcBUNaUHSM3hyOFXhS7bhLlozfcq0vwrUXHNRapNY7DyMCzpuQau+Y8LDBq
	 qD0ddHfppdKJg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D39656C72;
	Wed, 23 Dec 2026 00:19:10 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Wed, 23 Dec 2026 02:19:08 +0200
Subject: [PATCH 14/14] arm64: dts: qcom: sdm845: add the 2764.8 and 2784.0
 MHz big-cluster OPPs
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
Message-Id: <20261223-qcom-cpufreq-hw-fixes-v1-14-5ac11efbcc23@oss.qualcomm.com>
References: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
In-Reply-To: <20261223-qcom-cpufreq-hw-fixes-v1-0-5ac11efbcc23@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1480;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=fBVJgDDRP9FQBOPDLyJaihPNAPKER1PBomGMXE8nE0A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxN4e8ogXdftqmPS9OeyBTGkwHMjvQCWYqfln
 RIssEURQfqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTeAAKCRCLPIo+Aiko
 1c8+B/9mogcPS2o64Oohgt/O9Kki0X4C1BVuJTOoBwjgwr1GwadRlXgFq84WzYjbEXsZ6ZPDioR
 TOQiFzut92aV4dM+NsyyukaDeziItMH23hsDyd670MdsS1Pr/Hkhm1VSxI+coen3giGGS6GurBl
 QqhtFdps4fwfyLMbS4z2zElJD95I7niIlzzwz/BvGr40eSScCs327Cg/vR+3o22Xp6iY96FEc0y
 cxwUAJ0LFeCCN0qUrUrq5x5IAtEORKTb6jIFiIpGEqPTz2Tc2k7wIcELutG5dQo1kBWOslHLrBM
 bh5qIERaw1lC5bBqSLt6IdiGZY8UfGNy/EfVYX6m48W1qKXH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The big-cluster LUT of Qualcomm SDM845 has turbo rows at 2707.2, 2764.8,
2784.0 and 2803.2 MHz, but the OPP table only covers 2803.2 MHz, so
cpufreq can't use the others.

Add OPPs for 2764.8 and 2784.0 MHz, which the hardware runs at their
nominal frequency while a single core is active. Vote the same bandwidth
as for the neighbouring 2745.6 and 2803.2 MHz OPPs, following the
downstream frequency-to-bandwidth maps, which keep the same votes from
2745.6 MHz up.

Leave out 2707.2 MHz: with one core active, requesting it runs the
cluster at about 2646 MHz, slower than requesting 2649.6 MHz, which then
runs at about 2704 MHz.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sdm845.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
index c69fe753fabe..99981bf86511 100644
--- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
@@ -635,6 +635,16 @@ cpu4_opp31: opp-2745600000 {
 			opp-peak-kBps = <7216000 25497600>;
 		};
 
+		opp-2764800000 {
+			opp-hz = /bits/ 64 <2764800000>;
+			opp-peak-kBps = <7216000 25497600>;
+		};
+
+		opp-2784000000 {
+			opp-hz = /bits/ 64 <2784000000>;
+			opp-peak-kBps = <7216000 25497600>;
+		};
+
 		cpu4_opp32: opp-2803200000 {
 			opp-hz = /bits/ 64 <2803200000>;
 			opp-peak-kBps = <7216000 25497600>;

-- 
2.47.3


