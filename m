Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796281920;
	b=K596Epn4hUXACeBLHej0PGH1LCg2OE2mSh8xWjFeCLoUENJrfS2OoNc4RMy1z6W15WwL
	 xGaLMIQWVX5W7u5QRgc3wiEEV3YgGw9D0IR+3J3vS/hFE2GiUcb4VU56mP+TaAAkg1AYl
	 cSLCMHfABw+PJwfbIBjaaL3fDMCzyJN5rugXkG/cwZ+1a5C7OSAt3V9Zr1/nufYwQkqxi
	 yZTBC/wrdyfjC3xHaZ2WHVcYvYGc37ceBCRPHz2EpbhORzmPIdyiTS4fBECQq3rMiNh9+
	 KdtzGauCmhPqatQkTXhHL28wBT44mnSIs8Ardvm7Z74CBNJ5QOIcZhavuZfwE/n2UDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281920;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=JG+e0hYz6khLiiAj7t9YVvrt7u6Gye/1hlQHzsp6bFM=;
	b=YFSL5SZqhZB05/yDTZUfUUNygNd/J540CjPN33pPW6XFpHNhkgHIriWg1RJUt2BJ0j5Y
	 7KVWWHKBLtTtOXzVA6eam3d7449OinHebDDuxGBQOSIRTnPPATpawXS0I2Izhs3DevFtr
	 cuy1xy7ABrsuTmnVhiCRF+zOfT91xP3gw99V8G3S/HfB9yLOsfJpU2W97y/rAKMHG38Dq
	 Jf1sOkQ11/N/Ib2PrTJdX66T6bJV4yIF6+nFI3LzOUkjx2E0VvdSqUouqOZoFhHNwIk28
	 fwcFzUeI2fRgNdnZ0uRy6P9xCKmA6k6VfjVSH6JraalNvnBG+jgtTUKcZ5Mvc4ypplg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzGkG++y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0385B606A322;
	Thu,  3 Dec 2026 07:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzGkG++y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796281919;
	b=Qg5FcI7dTuU6LvrIUjY4nvxkmEBoCJveIgeb51K0eHzJkqoYJUIK1q1SGgS8xuvd1PN9
	 0f79BF12gBRzGgTU8QMibAJo35nFXxrIUS890WOIe+j0oG+tFLtn6BhmRx5JqCGNy2q0K
	 qpvshoxC2cEoUJdU/f+1PTSZyXArKQw4PKNeQwmMwSvKZfxBK4EmA2WfPCQbUnWPb81U6
	 hudU8+ZWauLRn9xFqQ7aVhD1R1Uaqc8bfcVfFiHz+K8sABfuL1bmzN+EaPzW/ZQ0BHpiY
	 TNLUKYhp85LOhWnd0RZJuTuywkAGelM1/UIZnczocWHphU2D2KqQPJgaBan/iKC6Mkg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796281919;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=JG+e0hYz6khLiiAj7t9YVvrt7u6Gye/1hlQHzsp6bFM=;
	b=kXJw2G+hUi+74x89w6Ol48nRUegsGhKtw2VK3ilpGUlwSI1+alLaneAEUFd9LOhU3nCf
	 tOxbnguZDlGrBdNVFPXyQJM8XX9d6DKVw4fGlGG5dwnGQM+trUJPBl0AEpi3OFJOAyqvw
	 UkxZGt6cLI4MgumQn+ZBhn67ovPzm27brjWkPrHGmFHZznV5T/TTl1yo0pzrkc9DJ1d/V
	 GUIes+2cHh6YSQO0UvjyCCBgwB3UJ/cQRQKMgQFvDCjMRTLkB05AnRzI0XqBJvhPtc8y1
	 HooSjKUnL8BQjcQTNYwo9YeJMCfvju/JJ+nV2GUxbvoe2ZWBFXQRafxT6Px724mNIbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4F3021F00893;
	Thu,  3 Dec 2026 07:11:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796281919;
	bh=JG+e0hYz6khLiiAj7t9YVvrt7u6Gye/1hlQHzsp6bFM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=JzGkG++y9ZvobxdI9nhF9yNmb6uHfTf/vYXKArD8Xmi0EGGm1Fhde0TMzhaAfnCjy
	 i7ffeScjedxUY1eA6czNch+83hsNu9W9Nx4uhBUGVEIi/2/A2FhN2dUQv+uG97NYrs
	 XA4zGaoSNLltz6BhVH3DHYUKewfWnFVXwfvX7CMbTXSAQRf4G/bYxRTohMBUGTo55e
	 NgZVVMpljsDQ4VfNY3dObVXBmQ5VsEZCIVh3T0j/8TAhDLNJCMgEyrOmuOyGz2jBIz
	 3mUUTpS9BvTwQcsBs7rqOwsp/kz4vUbX/enQHRkQl9DLHjuxBj8+Li4fyAaXbwG4HM
	 6BRb22c4pl0qw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A386C4F82F;
	Thu,  3 Dec 2026 07:11:58 +0000 (UTC)
From: Cunhao Lu via B4 Relay <devnull+1579567540.qq.com@kernel.org>
Subject: [PATCH v2 0/2] thermal: rockchip: Add RK3572 support
Date: Thu, 03 Dec 2026 15:10:25 +0800
Message-Id: <20261203-add-board-ok3572-c-thermal-v2-0-2f1032e09890@qq.com>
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
X-B4-Tracking: v=1; b=H4sIAOEVEWsC/22NQQ6CMBAAv2L27Jp2EWw8+Q/DobSLVIVKi0RD+
 LsFrh4nmcxMEDk4jnDeTRB4dNH5LgHtd2Aa3d0YnU0MJKiQJDLU1mLldbDoH1l+IjQ4NBxa/US
 lzDGTXBeKckiBV+Dafdb4tdw4vqs7m2EpLkbj4uDDd72PcvG2kSD6NxolChSVqK3KdTrxpe8Px
 rdQzvP8A8W10bzLAAAA
X-Change-ID: 20261203-add-board-ok3572-c-thermal-88c431ef6825
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Cunhao Lu <1579567540@qq.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796281917; l=2021;
 i=1579567540@qq.com; s=20261015; h=from:subject:message-id;
 bh=VBMJ+YEYjBw7LWzvCQ4gIDKOy8Cp3u880e/WxZwWl54=;
 b=PHI8KcOFsmT4vmmLDg75h/Dzwjl0cnDnEQy8c23mUfgXNCp1r+ZBubxWxwOT9o0j7SkUV+T3z
 oAv9mvXE2DgBpTw7lR7b1xdm8/EM1UPoT2QJJ+hbvBSQ+V0dT9ER3/H
X-Developer-Key: i=1579567540@qq.com; a=ed25519;
 pk=sUTWrzlIwT4C7ctjNfVZAzzg0G7QUn2XxRGpYsw4RtM=
X-Endpoint-Received: by B4 Relay for 1579567540@qq.com/20261015 with
 auth_id=1177
X-Original-From: Cunhao Lu <1579567540@qq.com>
Reply-To: 1579567540@qq.com

This is one of the subsystem submissions for RK3572 support.

This series documents the RK3572 TSADC compatible and enables temperature
monitoring for its five sensor channels.

The RK3572 SoC has eight CPU cores: two Cortex-A73 cores and six
Cortex-A53 cores. It also integrates an Arm Mali-G310V2 MC1 GPU.
The OK3572-C board provides two Gigabit Ethernet ports, three USB3 Type-A
ports, a Type-C dual-role port, eMMC, microSD, and UART.

Testing was performed with Debian 13 minimal and Linux 7.3 on the
OK3572-C with the FET3572-C module.

Some files in this series are derived from the Forlinx OK3572-C BSP
Alpha1. Thanks to Forlinx for their support.
Thanks also to Rockchip's David Wu, Elaine Zhang, Finley Xiao, Frank
Wang, William Wu, and Ye Zhang for providing the driver source files.

Raw dmesg: see the v1 cover letter.

To: "Rafael J. Wysocki" <rafael@kernel.org>
To: Daniel Lezcano <daniel.lezcano@kernel.org>
To: Zhang Rui <rui.zhang@intel.com>
To: Lukasz Luba <lukasz.luba@arm.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Heiko Stuebner <heiko@sntech.de>
Cc: linux-pm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-rockchip@lists.infradead.org

Signed-off-by: Cunhao Lu <1579567540@qq.com>
---
Changes in v2:
- Split the original RK3572 support series by subsystem.
- Link to v1:
  https://patch.msgid.link/20261022-add-board-ok3572-c-v1-0-0b0fd85a31ee@qq.com

---
Cunhao Lu (2):
      dt-bindings: thermal: rockchip: Add RK3572
      thermal: rockchip: Add RK3572 support

 .../bindings/thermal/rockchip-thermal.yaml         |  2 ++
 drivers/thermal/rockchip_thermal.c                 | 28 ++++++++++++++++++++++
 2 files changed, 30 insertions(+)
---
base-commit: 52424a7805a05286743a5e9cb2dfe6548480b4af
change-id: 20261203-add-board-ok3572-c-thermal-88c431ef6825

Best regards,
--  
Cunhao Lu <1579567540@qq.com>


