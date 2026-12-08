Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796748280;
	b=Pjk610eiB4jWKpBApi3WFohQtRDWimLHOzsQc6Ct0SX9NzfVIVwRAxZiFGGYsXOM+t/r
	 dlxNjleWX9A4PMwijM9H1X6EuXU33pJ8rUhQxauVvJ8BEmq0zrkuXWmYmGB1LkKw/ASe/
	 Z4WOm4Eiw4p5+pyueB1o1+FOzwJs18myOn9ubKndjusmVACWIJNqGSiFdKs2MywcJK66h
	 XHw0CesvW9SkQwyLWUIVz5YqJcHQ1vxk6vfx43cerx59+HDZVGYz3Z6A7z7G8ccHM60SD
	 O1v8xn8e8uu0CR2Nn/Zos/DVbF7MHbBKJljGrNOU/LdXbZzTCYFpxMVyGZC2bPMiDHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748280;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8IE+IqKgXRB8sa7VnAu5QwGMwMzlrJ5hOiheveKzKwU=;
	b=CXB809wXZ+plSmVbBwKlx0mD/Uiir6jLN95rXmVY2iRi/VLezW57hRZRq6gFXrmNCBUV
	 OGUnEB0Y4CTykHkWCX8P0sU6Sk5tlxPUX40034SvZWBULyB2FYeQN45jLFwr/NaXvwM2j
	 LSp9czn9uAPl8mIkYzboZSmu7pUSI7YnpF3eIPnOp++MKkoZI6YDQ7x28ZhrLUCEJ10J8
	 CjZTD1IJBGuFGH5RCYvnIfbFxO0/4xgncLwzjclC5hVdOK3GV9wMTvyeXBQ1yMTCsKiYE
	 ppQJZ7FBJFBsTKsSzxYTbK04AaKvG/oVDzTNhrDnFhOtvxg/nvh11qojorIyFf/SqTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYdGvpE8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBBD606A693;
	Tue,  8 Dec 2026 16:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYdGvpE8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796748280;
	b=NLTMGD0nLPI47RC7GHJmdZs2Bf5Ot+YZxKnhEXAOEgKdjzPzt4WZmlEKCOK7nufB/2JT
	 G/pLMm9hR//0XV6wc1jciqwXA0yADb5U4qxNqewQm7TaXLHMNURjZGv1E7MLnYhgwK4ny
	 1VbT6Q7QnI3Cl1E8Xq+F8COz+d74PKzC8KYvUviKm2mAPwPbTXCTcMfHAt2FtNctbS850
	 m+zQskWNPLOnbrS3X7dhNQua2TeQGkmnK5gWpQqRVE0a1zXP3DoCWAvFxXe/gZIoldd5W
	 IGhyDuT+5uy0b0LPSgMRtccbPXVxmljNy52ibhOetlkyN5+wM7zhxVtJWqA5gFqRZEg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796748280;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8IE+IqKgXRB8sa7VnAu5QwGMwMzlrJ5hOiheveKzKwU=;
	b=2aPLl305kF197nV+vQMaqVuBbI4CjSgqUwDuDJkPIknl8TUL9O+fqZZQX8cDQy82w/rC
	 Mfzcfc2VC97MHjdmdHIl7y6pxYkt0UMr0sykho0vQDhUNrkAXwk2lKM3McPcXdhFzj9Fw
	 USrCvknV1ULJkPiQ0fFYQousa7l+j0ULFAmDJ9DszioXnygWBxMWGqtJuwjv8UZ1+yD+i
	 OQQaLOOZiyx40KXeOB0piXs/uHuTYf7OmCgQ6VJ+0PSUmkIfec503h86fcLLFFHAh8YH1
	 5wZHvy4Rok8tserSDy13jxDsAqJw3zI1mwDAPANjpHknW9407QY1ZNrwuN4CGx7vR9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BCDAA1F00A06;
	Tue,  8 Dec 2026 16:44:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748280;
	bh=8IE+IqKgXRB8sa7VnAu5QwGMwMzlrJ5hOiheveKzKwU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XYdGvpE8ZKR2sR6a216QgX3D/MrGX1HtQ5WIJTCoMHIPm1XgJhTe+s30j1G3Hh8WP
	 67MQrEVKEcD0JAzOGMh+pI6fLW7t7LjBQCUU9xuu+f5MFm5bF1GJimshwXCkOVExQ+
	 lHJiW2U+GeWiTjCeszVeRkykUhRGk+i57EHLxnbzTKrwwMOAzy7D2dYpd8YkVe7YVW
	 9aOlyCgM+7ndDc5OOPusbyS72qGnpHM+IYCMhFp9GeqZMeF1DrGfcW9peT8tJhXeKM
	 e9fgFIqSf6R1ttvHd/DjMUp+8dkT0emUw1tdzhTvJKziqPFwJ/HtWKsqMs63S0KMhi
	 pIiPHWL7pjKuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E6D551435;
	Tue,  8 Dec 2026 16:44:39 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Tue, 08 Dec 2026 17:44:34 +0100
Subject: [PATCH 2/2] arm64: defconfig: Enable Maxim MAX1720x fuel gauge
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
Message-Id: <20261208-pixel3-max1720x-v1-2-827edcc51ca5@ixit.cz>
References: <20261208-pixel3-max1720x-v1-0-827edcc51ca5@ixit.cz>
In-Reply-To: <20261208-pixel3-max1720x-v1-0-827edcc51ca5@ixit.cz>
To: Sebastian Reichel <sre@kernel.org>, 
 Dimitri Fedrau <dimitri.fedrau@liebherr.com>, 
 Dimitri Fedrau <dima.fedrau@gmail.com>, 
 Thomas Antoine <t.antoine@uclouvain.be>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>, 
 linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=995; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=V9gAFGFIHMUjxk71Duob0p74GWhe0W6hjd8ItVl4vlo=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGDP14rJrVbE1zKm26+QfGbwjmX1d3oNsxBA0C
 1QOZWNWC4CJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxgz9QAKCRBgAj/E00kg
 ctqWEACUqjDR7Z3DEQMmhysbvPgiA+Z+ubG275R5FmDwl/whq351flhOCCJWQW84sUiRZB7pgJb
 XAcBNVIpsp0OLIj7NOHoRpJfyjWiAACXS4Z38xUfHR4OuFzDCwQyeZp57himV1LSO6aX15jucrz
 rXWqTIHISOHchgXKI9w3WUV1jcVz+5DXeYaap/XxqyihGA0HV5Q4c9TrXE6indwKy0abhx/Cm5Y
 v3G7HvtAU7UDarJ/2qBUijvcTkGHgO3pq1D0pnAmeftL8EU2LXKVh8I+t5QTcLvz5jTT2pnPK4F
 nXUBbPcEI8gOoCmL4UjoaT/eOM4ycB1DJeeIBU5Pok7iPW6dmw+jYCuDVQFtGF0oqRv7J2TurHU
 t4zrK2k52jf2E68e0C3zf3S/VYTgiVaDdR8KAjYC/1/CLwxvZmnYjpdt0fBAj/r2p0ENQSVClbh
 /QJdsxjrrgjDyWjFQsNBtHm81pbiAF5o3jhKGZ0KPLScNHo6piKtM+BPv79MS99Be5F2V0wdtau
 5d8YplbOwCFOsoaPe7WNDsXXsx0J2rONqg32Sxt5DAzK4OcQ2rpuiECeNtlVLpw/B2Pcib1HfpF
 /62j9GlOScP4t6/MzyS7ogRnCGXZ4d6gBTTI3gppfA7o/eCLcVj3L/XZLbCWL6xBSJY+16+QkJW
 ykXbZfZq9L30hIA==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Enable the Maxim MAX17201/MAX17205 fuel gauge driver as a module, as
used on Google Pixel 3 (blueline) and Pixel 3 XL (crosshatch).

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 815d609dcab7f..252737400e368 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -758,16 +758,17 @@ CONFIG_POWER_RESET_XGENE=y
 CONFIG_POWER_RESET_SYSCON=y
 CONFIG_POWER_RESET_SYSCON_POWEROFF=y
 CONFIG_SYSCON_REBOOT_MODE=y
 CONFIG_NVMEM_REBOOT_MODE=m
 CONFIG_BATTERY_QCOM_BATTMGR=m
 CONFIG_BATTERY_SBS=m
 CONFIG_BATTERY_BQ27XXX=y
 CONFIG_BATTERY_MAX17042=m
+CONFIG_BATTERY_MAX1720X=m
 CONFIG_CHARGER_MT6360=m
 CONFIG_CHARGER_BQ25890=m
 CONFIG_CHARGER_BQ25980=m
 CONFIG_CHARGER_RK817=m
 CONFIG_SENSORS_ARM_SCMI=y
 CONFIG_SENSORS_ARM_SCPI=y
 CONFIG_SENSORS_GPIO_FAN=m
 CONFIG_SENSORS_JC42=m

-- 
2.55.0


