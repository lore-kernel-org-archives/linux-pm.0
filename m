Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798226939;
	b=I6GG1ZdB98onSWHLUAcvBvaD+4MGYWcFGPLpz3UUvMg/m4Ekth9EMEb2/RlhntrRsYyS
	 5rJVYHHZRZjCpae0YbJFFEdVoHq2LyLIc3Td/yFrMqbYMo7uusqfOdCsxt6kdOwb8NdQB
	 VksDlvD2/kFCYBb2xJdjN5lPMu0B0Osqdj6GMQhSr3HPDkACUHHgpcdGuoqD4ziR1LMJk
	 mshBJcdlnh5hNP+oqdkr2dz29vTv9zQAo13ItCxrlq6wCZcTK87WW6M/9HylR1dWiTzPs
	 TRljHHOrhsTeNPVysyzpNV+8vXrUU5cOHZkkF4gCKx+i3s6fHUwKnUaPWlFByvgoLaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798226939;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=W51zd3OtQo7kmzhjQM9jjacw9W5LwouBN+tnXLjIbIA=;
	b=i7Wzos8/AHTOqGAtR2Y3u2D7RA3Oid+bKGzGzubu2Jybh4LKSTR1/2zcGQbPN2eCDEjS
	 QLepykL+bMGPIwIi609XKTJo6CynmBAGxVdca7XO4ezXNsN8idp3XN4SqeWvqPC7UkvoG
	 0YYmLDnjAjOwiYa9DhY6eg85giYkNSb0eGVqRzJ8Ro6ZHRd4fFUiqCzHLSZvj6pC5mWQD
	 ibKHVHuV3DprIq8o8Y1rV2A89d0R8C0F3QiE6H2xl5/4jlk6I0GsNetU6I25UKjfYtLUN
	 QsNmVGST9TitffJOuhFCmOwdXUwW/rTvYipOOHms8ABp4OsH4hSoSaM7yMMSY0PR7JA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i7HLvA/i";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5908E606A31A;
	Fri, 25 Dec 2026 19:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7HLvA/i
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798226939;
	b=xX/roi1AxpBg3Ia7p2BgXhfybWnJG/42TAA5pEdO4SJU/L5nEQj2UW3Ev8pfztFWb8UU
	 MUXD9JpREBuLZDcnCtGs4tCaM/GQ/Zd0ebfmm8dOBI5Xwai2oa+UgBjARucGQ4n7RgGdb
	 6YPpqjnNsT67eDA01grh/HN/SotoBiUyzbSSc2O+POXO1T6Vr22btnuec1jF1+uaSGTOz
	 CSdmzXvcBGxwiVhGaMjhiWmyyB6ynV0aNXP54WNQfElR1p70tKT2mhSVsjKFqCZEVZZNE
	 2lBkgMAbdby6xln39hdygFOSa/ti7cLPMdi0H2pwGgB8tU2/293DX27z0RI67yszRJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798226939;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=W51zd3OtQo7kmzhjQM9jjacw9W5LwouBN+tnXLjIbIA=;
	b=gzzhYOjhftayl/MDd5LoOBlYe6hpIvgLKaP/qjI4HuOk5BgBM0zV0aG8FwPfOG2hA1y+
	 c0/WJamayKzGpv/mjQemsPq98dE8vOZf2Mub5Gsa+mzV7hrS0orljFoRts3pktKkVzmC9
	 yeRuyCmZQkw/Ipus4g5tNAsgdiTCpSLLI3DhEp07zS9S3MyAk2HcEyMpV+mIi3d/6Eifb
	 p9+JlkAJBaz6cBNi2NlKRt1WnFqjGOXFoo/NIWQlu+deRS8/JcsMlOjfFVWbwhvAHX1mv
	 NhzQjO4kadBx2hZjhCdKcW+/uJQYjHoCOgIyWzJfi1TyGl+QcSzpLtpdqj/ZEOiUpmQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 65C8F1F000D9;
	Fri, 25 Dec 2026 19:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798226939;
	bh=W51zd3OtQo7kmzhjQM9jjacw9W5LwouBN+tnXLjIbIA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=i7HLvA/iy3b6/gQlcIIycdDolIxqzFatw59FUQfC0sDC/vXbv7GYPEoaUsU6SiM0B
	 luZPExhwPaa0fxuBA5mywC2lKAl3pk5ZLEfSQ/aFW+y8GlNbKViNr5gFdnj6paS3NH
	 rg4EC79dFaq0paXXoZq2YPDJzA6+TF9mCr9jO4dqfcBvMKRXS7Cp6woJ0/uMFUi8s7
	 Ru8EolSwqf5Cvn39NMHW1+WfSRhhp9jXeUaYSn3pEn6xPz73KECqCTky2qHcONQ3+o
	 D5QGzscOf7egKiP+JTDGAb1B++4+C9DPln2ebDPaES7gJXLZMmc8kx7233/GmGC/0F
	 m3G8BrLCejCRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B9AA557A44;
	Fri, 25 Dec 2026 19:28:57 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Subject: [PATCH v2 0/4] power: supply: qcom_smbx: Add DCIN input
Date: Fri, 25 Dec 2026 20:28:52 +0100
Message-Id: <20261225-smbx-dcin-v2-0-fc07f2c9d1ab@ixit.cz>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NQQ6CMBAAv0L27Jp2DUY8+Q/CwW4XWROLaZGgh
 L9L8epxksnMDEmiSoJzMUOUUZP2YQXaFcDdNdwE1a8MZOhoiUpMDzehZw0o3BJ7snyqKlj9Z5R
 Wp61VNz9OL3cXHnIgG52moY/vbTba7P3rjhYNMhnHhqk8sL/opMOeP9Asy/IFwrMT8bIAAAA=
X-Change-ID: 20261225-smbx-dcin-ecf2cd21c899
To: Casey Connolly <casey.connolly@linaro.org>, 
 Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
 devicetree@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1875; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=1R8+ycaSXrfrci18ljdMcLIN7Xny3hoHBNZOvouwnRk=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrLsP3HLtdK6+KCvelLUe1UImwaA0jeq8NS3LUP
 CcGEAy7JHSJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCay7D9wAKCRBgAj/E00kg
 ctTKEADSJaVnMJ+FYUlqYfEkUj3pVar0AdZSItPqy+7+sKDxna4JconNa+Fz2lqjFWVCYCszlhD
 c9z/unxLCJZ70E1XhkICYBH61zMQKk792ujaJd61C55VkJDYvla5fsMhnqen9r7lqpJiXpRtTER
 raPqGqxkZ/FiBWsBugl1XdcSWVnbk+mqA/DkTk2t+WyqRPhjvBfaf1eFV2L1DT+wOjswwMnKJ5W
 cVYXIFmJ+fYSRjcIhACni+owZgo4hHfbQhW4/FeKMAruX+2a4xc8hzvXMZgn+pWuqVk3NBM9xlt
 EFjpD2cT6V+kBeM5T+n4orpGMueC60f825yTvKNYH4c51sP7EsBX+1K+6CKgfzO+VYzdEtf1cIf
 PrAPifyhBqjUExipGm9xmr+3drPm4Kg1fWo4hinb/ATwJ5u8OvD1oRlPTNULoianouDJ3C7ZAKf
 DgrDJAqahkJh7cQfSRZeP3czsVXAJtdRvPsXgT/JOdlKhukSAUJB9OM7Y1P8rrArp+nhlwDKZBO
 iP8IvmthzigcBDEkjyPjfO8xAtvRZ4XwqQZM6Ugczctiqpqc2TX7bPeSS5K4Y7NXqiBj5REZHKj
 0v5lAo9K5cpHFOOiTZkwtpxl+bCzU1FoRriYbMU0XkwFL90qnyiWcCi1rt1FC/4rNSHcnc8KezZ
 rGbJLicJJP+LQoQ==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz

Teach the Qualcomm SMB2 charger driver about the secondary DCIN input.
Will get useful for Pixel 3 / 3 XL wireless charging, but now mostly
a prerequisite for POWER_SUPPLY_PROP_CHARGE_BEHAVIOUR which is essential.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
Changes in v2:
- Picked up R-b from Krzysztof.
- Factor out smb_init_regs() into a separate preparatory patch so DCIN
  register initialization can be run conditionally.
- Report POWER_SUPPLY_PROP_ONLINE for any valid input (USBIN or DCIN) so
  power_supply_am_i_supplied() and fuel gauges reflect DCIN charging.
- Gate USBIN IIO ADC reads in smb_get_iio_chan() on USB being online to
  avoid RRADC timeouts and dropped uevents during DCIN-only charging.
- Move DCIN hardware init writes into a separate sequence run only when
  dcin-plugin is described in DT, and mask DCIN_AICL_REF_SEL_CFG with
  DCIN_CONT_AICL_THRESHOLD_CFG_MASK.
- Wire up DCIN suspend and input current limit in smb_set_property() for
  POWER_SUPPLY_PROP_STATUS and POWER_SUPPLY_PROP_CURRENT_MAX.
- Link to v1: https://patch.msgid.link/20261225-smbx-dcin-v1-0-c20bc0c253cd@ixit.cz

---
David Heidelberg (4):
      dt-bindings: power: supply: qcom,pmi8998-charger: Add DCIN plugin interrupt
      power: supply: qcom_smbx: Factor out smb_init_regs() helper
      power: supply: qcom_smbx: Configure the DCIN input
      arm64: dts: qcom: pmi8998: Add DCIN plugin interrupt to the charger

 .../power/supply/qcom,pmi8998-charger.yaml         |   3 +-
 arch/arm64/boot/dts/qcom/pmi8998.dtsi              |   6 +-
 drivers/power/supply/qcom_smbx.c                   | 226 ++++++++++++++++++---
 3 files changed, 204 insertions(+), 31 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261225-smbx-dcin-ecf2cd21c899

Best regards,
--  
David Heidelberg <david@ixit.cz>


